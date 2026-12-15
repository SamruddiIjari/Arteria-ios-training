
import Foundation

enum BankingError: Error {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
}

protocol AccountOperations {
    func deposit(_ amount: Double) throws
    func withdraw(_ amount: Double) throws
    func displayDetails()
}

struct Address {
    var city: String
    var state: String
    var pinCode: String

    init(city: String, state: String, pinCode: String) {
        self.city = city
        self.state = state
        self.pinCode = pinCode
    }

    func displayAddress() {
        print("City           : \(city)")
        print("State          : \(state)")
        print("PIN Code       : \(pinCode)")
    }
}

class BankAccount: AccountOperations {
    let accountNumber: Int
    let accountHolder: String
    let address: Address
    private(set) var balance: Double

    init(accountNumber: Int, accountHolder: String, address: Address, balance: Double) {
        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.address = address
        self.balance = balance
    }

    func deposit(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        balance += amount
    }

    func withdraw(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard amount <= balance else {
            throw BankingError.insufficientBalance
        }
        balance -= amount
    }

    func displayDetails() {
        print("--------------------------------")
        print("Account Number : \(accountNumber)")
        print("Account Holder : \(accountHolder)")
        address.displayAddress()
        print("Balance        : \(balance.currency)")
        print("--------------------------------")
    }

    deinit {
        print("Account \(accountNumber) released from memory")
    }
}

extension Double {
    var currency: String {
        String(format: "₹%.2f", self)
    }
}

class AccountManager {
    private var accounts: [Int: BankAccount] = [:]

    func createAccount(name: String, accountNumber: Int, address: Address, initialDeposit: Double) throws {
        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
        }

        guard initialDeposit >= 0 else {
            throw BankingError.invalidAmount
        }

        let account = BankAccount(
            accountNumber: accountNumber,
            accountHolder: name,
            address: address,
            balance: initialDeposit
        )

        accounts[accountNumber] = account
        print("Account created successfully!")
    }

    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }

    func depositMoney(accountNumber: Int, amount: Double) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.deposit(amount)
        print("Deposit successful! New balance: \(account.balance.currency)")
    }

    func withdrawMoney(accountNumber: Int, amount: Double) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.withdraw(amount)
        print("Withdrawal successful! Remaining balance: \(account.balance.currency)")
    }

    func transferMoney(from senderNumber: Int, to receiverNumber: Int, amount: Double) throws {
        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }

        guard let sender = findAccount(senderNumber),
              let receiver = findAccount(receiverNumber) else {
            throw BankingError.accountNotFound
        }

        guard amount > 0 else {
            throw BankingError.invalidAmount
        }

        guard sender.balance >= amount else {
            throw BankingError.insufficientBalance
        }

        try sender.withdraw(amount)
        try receiver.deposit(amount)

        print("Transfer successful!")
    }

    func displayAccount(_ accountNumber: Int) {
        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }

        account.displayDetails()
    }

    func displayAllAccounts() {
        guard !accounts.isEmpty else {
            print("No accounts available.")
            return
        }

        print("\nACCOUNT NUMBER     NAME          CITY          BALANCE")

        for account in accounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber
        }) {
            print("\(account.accountNumber)    \(account.accountHolder)    \(account.address.city)    \(account.balance.currency)")
        }
    }
}

func performTransaction(
    operation: () throws -> Void,
    completion: (Bool) -> Void
) {
    do {
        try operation()
        completion(true)
    } catch {
        printError(error)
        completion(false)
    }
}

func printError(_ error: Error) {
    switch error {
    case BankingError.accountNotFound:
        print("Error: Account not found!")
    case BankingError.invalidAmount:
        print("Error: Invalid amount!")
    case BankingError.insufficientBalance:
        print("Error: Insufficient balance!")
    case BankingError.accountAlreadyExists:
        print("Error: Account already exists!")
    case BankingError.sameAccountTransfer:
        print("Error: Cannot transfer to the same account!")
    default:
        print("Unexpected error!")
    }
}

let bank = AccountManager()
var isRunning = true

while isRunning {
    print("""
    ====================================
         BANK ACCOUNT MANAGEMENT
    ====================================
    1. Create Account
    2. View Account Details
    3. Deposit Money
    4. Withdraw Money
    5. Transfer Money
    6. Display All Accounts
    7. Exit
    Enter your choice:
    """)

    guard let choice = readLine(),
          let option = Int(choice) else {
        print("Invalid menu choice!")
        continue
    }

    switch option {
    case 1:
        print("Enter account holder name:")
        let name = readLine() ?? ""

        print("Enter account number:")
        guard let number = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter city:")
        let city = readLine() ?? ""

        print("Enter state:")
        let state = readLine() ?? ""

        print("Enter PIN code:")
        let pinCode = readLine() ?? ""

        print("Enter initial deposit:")
        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }

        let address = Address(
            city: city,
            state: state,
            pinCode: pinCode
        )

        performTransaction(operation: {
            try bank.createAccount(
                name: name,
                accountNumber: number,
                address: address,
                initialDeposit: amount
            )
        }, completion: { success in
            if success {
                print("Welcome, \(name)!")
            }
        })

    case 2:
        print("Enter account number:")
        if let number = Int(readLine() ?? "") {
            bank.displayAccount(number)
        } else {
            print("Invalid account number!")
        }

    case 3:
        print("Enter account number:")
        guard let number = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter deposit amount:")
        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {
            try bank.depositMoney(accountNumber: number, amount: amount)
        }, completion: { success in
            if success {
                print("Transaction completed.")
            }
        })

    case 4:
        print("Enter account number:")
        guard let number = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter withdrawal amount:")
        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {
            try bank.withdrawMoney(accountNumber: number, amount: amount)
        }, completion: { success in
            if success {
                print("Transaction completed.")
            }
        })

    case 5:
        print("Enter sender account number:")
        guard let sender = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter receiver account number:")
        guard let receiver = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }

        print("Enter transfer amount:")
        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {
            try bank.transferMoney(from: sender, to: receiver, amount: amount)
        }, completion: { success in
            if success {
                print("Money transferred successfully!")
            }
        })

    case 6:
        bank.displayAllAccounts()

    case 7:
        isRunning = false
        print("Thank you for using our banking application!")

    default:
        print("Invalid choice!")
    }
}
