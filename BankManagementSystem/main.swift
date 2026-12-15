import Foundation

// MARK: - Banking Errors

enum BankingError: Error {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
    case minimumBalanceViolation        // CHANGED (new)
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
    var balance: Double

    init(accountNumber: Int, accountHolder: String,
         address: Address, balance: Double) {

        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.address = address
        self.balance = balance
    }

    func deposit(_ amount: Double) throws {
        guard amount > 0 && amount.isFinite else {
            throw BankingError.invalidAmount
        }

        balance += amount
    }

    func withdraw(_ amount: Double) throws {
        guard amount > 0 && amount.isFinite else {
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

// MARK: - Savings Account

class SavingsAccount: BankAccount {

    static let minimumBalance: Double = 1000        // CHANGED (was an instance let)

    override func withdraw(_ amount: Double) throws {

        guard amount > 0 && amount.isFinite else {
            throw BankingError.invalidAmount
        }

        // CHANGED: not enough money at all
        guard amount <= balance else {
            throw BankingError.insufficientBalance
        }

        // CHANGED: money exists, but it would drop below the minimum
        guard balance - amount >= SavingsAccount.minimumBalance else {
            throw BankingError.minimumBalanceViolation
        }

        try super.withdraw(amount)
    }

    override func displayDetails() {
        super.displayDetails()

        print("Account Type   : Savings Account")
        print("Minimum Balance: \(SavingsAccount.minimumBalance.currency)")   // CHANGED
        print("--------------------------------")
    }
}

// MARK: - Current Account

class CurrentAccount: BankAccount {

    let overdraftLimit: Double = 5000

    override func withdraw(_ amount: Double) throws {

        guard amount > 0 && amount.isFinite else {
            throw BankingError.invalidAmount
        }

        guard amount <= balance + overdraftLimit else {
            throw BankingError.insufficientBalance
        }

        balance -= amount
    }

    override func displayDetails() {
        super.displayDetails()

        print("Account Type   : Current Account")
        print("Overdraft Limit: \(overdraftLimit.currency)")
        print("--------------------------------")
    }
}

// MARK: - Currency Extension

extension Double {
    var currency: String {
        String(format: "₹%.2f", self)
    }
}

// MARK: - Account Manager

class AccountManager {

    private var accounts: [Int: BankAccount] = [:]

    // Create Account

    func createAccount(
        name: String,
        accountNumber: Int,
        address: Address,
        initialDeposit: Double,
        accountType: String
    ) throws {

        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
        }

        guard initialDeposit >= 0 && initialDeposit.isFinite else {
            throw BankingError.invalidAmount
        }

        let account: BankAccount

        switch accountType {

        case "savings":
            // CHANGED (new): opening deposit must meet the minimum balance
            guard initialDeposit >= SavingsAccount.minimumBalance else {
                throw BankingError.minimumBalanceViolation
            }

            account = SavingsAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                address: address,
                balance: initialDeposit
            )

        case "current":
            account = CurrentAccount(
                accountNumber: accountNumber,
                accountHolder: name,
                address: address,
                balance: initialDeposit
            )

        default:
            throw BankingError.invalidAmount
        }

        accounts[accountNumber] = account

        print("Account created successfully!")
    }

    // Find Account

    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }

    // Deposit Money

    func depositMoney(accountNumber: Int, amount: Double) throws {

        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.deposit(amount)

        print("Deposit successful!")
        print("New balance: \(account.balance.currency)")
    }

    // Withdraw Money

    func withdrawMoney(accountNumber: Int, amount: Double) throws {

        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.withdraw(amount)

        print("Withdrawal successful!")
        print("Remaining balance: \(account.balance.currency)")
    }

    // Transfer Money

    func transferMoney(
        from senderNumber: Int,
        to receiverNumber: Int,
        amount: Double
    ) throws {

        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }

        guard let sender = findAccount(senderNumber),
              let receiver = findAccount(receiverNumber) else {
            throw BankingError.accountNotFound
        }

        guard amount > 0 && amount.isFinite else {
            throw BankingError.invalidAmount
        }

        // Withdraw using the sender's account rules.
        try sender.withdraw(amount)

        // Deposit into receiver account.
        do {
            try receiver.deposit(amount)
        } catch {
            // Restore sender balance if deposit fails.
            sender.balance += amount
            throw error
        }

        print("Transfer successful!")
        print("Sender Balance  : \(sender.balance.currency)")
        print("Receiver Balance: \(receiver.balance.currency)")
    }

    // Display Single Account

    func displayAccount(_ accountNumber: Int) {

        guard let account = findAccount(accountNumber) else {
            print("Account not found!")
            return
        }

        account.displayDetails()
    }

    // Display All Accounts

    func displayAllAccounts() {

        guard !accounts.isEmpty else {
            print("No accounts available.")
            return
        }

        print("\n========== ALL ACCOUNTS ==========")

        print("ACCOUNT NUMBER     NAME          CITY          BALANCE")

        for account in accounts.values.sorted(by: {
            $0.accountNumber < $1.accountNumber
        }) {

            print("\(account.accountNumber)          \(account.accountHolder)          \(account.address.city)          \(account.balance.currency)")
        }

        print("==================================")
    }
}

// MARK: - Transaction Handling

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

// MARK: - Error Handling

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

    case BankingError.minimumBalanceViolation:       // CHANGED (new)
        print("Error: Savings account must maintain a minimum balance of ₹1000!")

    default:
        print("Unexpected error!")
    }
}

// MARK: - Input Helper  // CHANGED (new): trims spaces/newlines from every input

func input() -> String {
    return (readLine() ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
}

// MARK: - Main Program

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
    ====================================
    Enter your choice:
    """)

    // CHANGED: stop the program when input ends, instead of looping forever
    guard let choice = readLine() else {
        print("Input ended. Exiting.")
        break
    }

    // CHANGED: trim the menu choice
    guard let option = Int(choice.trimmingCharacters(in: .whitespacesAndNewlines)) else {
        print("Invalid menu choice!")
        continue
    }

    switch option {

    // MARK: Create Account

    case 1:

        print("Enter account holder name:")
        let name = input()                                   // CHANGED

        print("Enter account number:")

        guard let number = Int(input()) else {               // CHANGED
            print("Invalid account number!")
            continue
        }

        // CHANGED (new): stop early if this account number is already used
        if bank.findAccount(number) != nil {
            print("Error: Account already exists!")
            continue
        }

        print("Enter city:")
        let city = input()                                   // CHANGED

        print("Enter state:")
        let state = input()                                  // CHANGED

        print("Enter PIN code:")
        let pinCode = input()                                // CHANGED

        print("Enter initial deposit:")

        guard let amount = Double(input()) else {            // CHANGED
            print("Invalid amount!")
            continue
        }

        print("""

        Select Account Type:
        1. Savings Account
        2. Current Account
        """)

        guard let typeChoice = Int(input()) else {           // CHANGED
            print("Invalid account type!")
            continue
        }

        let accountType: String

        switch typeChoice {

        case 1:
            accountType = "savings"

        case 2:
            accountType = "current"

        default:
            print("Invalid account type!")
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
                initialDeposit: amount,
                accountType: accountType
            )

        }, completion: { success in

            if success {
                print("Welcome, \(name)!")
            }
        })

    // MARK: View Account Details

    case 2:

        print("Enter account number:")

        if let number = Int(input()) {                       // CHANGED
            bank.displayAccount(number)
        } else {
            print("Invalid account number!")
        }

    // MARK: Deposit Money

    case 3:

        print("Enter account number:")

        guard let number = Int(input()) else {               // CHANGED
            print("Invalid account number!")
            continue
        }

        print("Enter deposit amount:")

        guard let amount = Double(input()) else {            // CHANGED
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {

            try bank.depositMoney(
                accountNumber: number,
                amount: amount
            )

        }, completion: { success in

            if success {
                print("Transaction completed.")
            }
        })

    // MARK: Withdraw Money

    case 4:

        print("Enter account number:")

        guard let number = Int(input()) else {               // CHANGED
            print("Invalid account number!")
            continue
        }

        print("Enter withdrawal amount:")

        guard let amount = Double(input()) else {            // CHANGED
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {

            try bank.withdrawMoney(
                accountNumber: number,
                amount: amount
            )

        }, completion: { success in

            if success {
                print("Transaction completed.")
            }
        })

    // MARK: Transfer Money

    case 5:

        print("Enter sender account number:")

        guard let sender = Int(input()) else {               // CHANGED
            print("Invalid account number!")
            continue
        }

        print("Enter receiver account number:")

        guard let receiver = Int(input()) else {             // CHANGED
            print("Invalid account number!")
            continue
        }

        print("Enter transfer amount:")

        guard let amount = Double(input()) else {            // CHANGED
            print("Invalid amount!")
            continue
        }

        performTransaction(operation: {

            try bank.transferMoney(
                from: sender,
                to: receiver,
                amount: amount
            )

        }, completion: { success in

            if success {
                print("Money transferred successfully!")
            }
        })

    // MARK: Display All Accounts

    case 6:

        bank.displayAllAccounts()

    // MARK: Exit

    case 7:

        isRunning = false

        print("Thank you for using our banking application!")

    default:

        print("Invalid choice!")
    }
}
