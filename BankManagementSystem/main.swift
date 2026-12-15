import Foundation

enum BankingError: Error {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
    case minimumBalanceViolation
}

protocol AccountOperations {
    func deposit(_ amount: Double) throws
    func withdraw(_ amount: Double) throws
    func displayDetails()
}

enum TransactionType:String{
    case openingDeposit="Opening deposit"
    case deposit="Deposit"
    case withdrawl="Withdrawl"
    case transfer="Transfer"
}

struct Transaction{
    let id:Int
    let type:TransactionType
    let amount:Double
    let date:Date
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

    var transactions:[Transaction]=[]
    var nextTransactionID=1
    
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
    
    func recordTransaction(type:TransactionType , amount:Double){
        let transaction = Transaction(
    id:nextTransactionID,
    type:type,
    amount:amount,
    date:Date()
    )
        transactions.append(transaction)
        nextTransactionID += 1
    }
    func  displayTransactionHistory(){
        print("\n ==== Transaction History :Account \(accountNumber) (\(accountHolder))=====")
        
        guard !transactions.isEmpty else
        {
            print("No Transactions Found")
            return
        }
        print("Id"  +   "Type" + "Amount"  + "Date")
        for transaction in transactions {
            let id=String(transaction.id)
            let type=transaction.type.rawValue
            let amount = transaction.amount.currency
            let date=transaction.date
            
            print("\(id)\(type)\(amount)\(date)")
        
        }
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



class SavingsAccount: BankAccount {

    static let minimumBalance: Double = 1000

    override func withdraw(_ amount: Double) throws {

        guard amount > 0 && amount.isFinite else {
            throw BankingError.invalidAmount
        }
        guard amount <= balance else {
            throw BankingError.insufficientBalance
        }

      
        guard balance - amount >= SavingsAccount.minimumBalance else {
            throw BankingError.minimumBalanceViolation
        }

        try super.withdraw(amount)
    }

    override func displayDetails() {
        super.displayDetails()

        print("Account Type   : Savings Account")
        print("Minimum Balance: \(SavingsAccount.minimumBalance.currency)")
        print("--------------------------------")
    }
}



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



extension Double {
    var currency: String {
        String(format: "₹%.2f", self)
    }
}



class AccountManager {

    private var accounts: [Int: BankAccount] = [:]

 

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

 

    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
    }

 

    func depositMoney(accountNumber: Int, amount: Double) throws {

        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.deposit(amount)

        print("Deposit successful!")
        print("New balance: \(account.balance.currency)")
    }



    func withdrawMoney(accountNumber: Int, amount: Double) throws {

        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }

        try account.withdraw(amount)

        print("Withdrawal successful!")
        print("Remaining balance: \(account.balance.currency)")
    }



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

        try sender.withdraw(amount)


        do {
            try receiver.deposit(amount)
        } catch {
          
            sender.balance += amount
            throw error
        }

        print("Transfer successful!")
        print("Sender Balance  : \(sender.balance.currency)")
        print("Receiver Balance: \(receiver.balance.currency)")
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

    case BankingError.minimumBalanceViolation:       // CHANGED (new)
        print("Error: Savings account must maintain a minimum balance of ₹1000!")

    default:
        print("Unexpected error!")
    }
}


func input() -> String {
    return (readLine() ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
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
    7.Transaction History
    8.Exit
    ====================================
    Enter your choice:
    """)

   
    guard let choice = readLine() else {
        print("Input ended. Exiting.")
        break
    }


    guard let option = Int(choice.trimmingCharacters(in: .whitespacesAndNewlines)) else {
        print("Invalid menu choice!")
        continue
    }

    switch option {



    case 1:

        print("Enter account holder name:")
        let name = input()

        print("Enter account number:")

        guard let number = Int(input()) else {
            print("Invalid account number!")
            continue
        }

        if bank.findAccount(number) != nil {
            print("Error: Account already exists!")
            continue
        }

        print("Enter city:")
        let city = input()

        print("Enter state:")
        let state = input()

        print("Enter PIN code:")
        let pinCode = input()

        print("Enter initial deposit:")

        guard let amount = Double(input()) else {
            print("Invalid amount!")
            continue
        }

        print("""

        Select Account Type:
        1. Savings Account
        2. Current Account
        """)

        guard let typeChoice = Int(input()) else {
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



    case 2:

        print("Enter account number:")

        if let number = Int(input()) {
            bank.displayAccount(number)
        } else {
            print("Invalid account number!")
        }

    
    case 3:

        print("Enter account number:")

        guard let number = Int(input()) else {
            print("Invalid account number!")
            continue
        }

        print("Enter deposit amount:")

        guard let amount = Double(input()) else {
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



    case 4:

        print("Enter account number:")

        guard let number = Int(input()) else {
            print("Invalid account number!")
            continue
        }

        print("Enter withdrawal amount:")

        guard let amount = Double(input()) else {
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

    
    case 5:

        print("Enter sender account number:")

        guard let sender = Int(input()) else {
            print("Invalid account number!")
            continue
        }

        print("Enter receiver account number:")

        guard let receiver = Int(input()) else {
            print("Invalid account number!")
            continue
        }

        print("Enter transfer amount:")

        guard let amount = Double(input()) else {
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



    case 6:

        bank.displayAllAccounts()

    case 7:
        print("Enter account number")
        if let number=Int(input()){
            if let account = bank.findAccount(number){
                account.displayTransactionHistory()
            }
            else{
               print("Account not found")
            }
        }
        else{
            print("Invalid account")
        }

    case 8:

        isRunning = false

        print("Thank you for using our banking application!")

    default:

        print("Invalid choice!")
    }
}

