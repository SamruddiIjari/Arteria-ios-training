<<<<<<< HEAD
import Foundation
=======
<<<<<<< HEAD
//import Foundation

//  
//    
////    closure with string parameters
//
//    let welcome = { (name:String) -> String in
//        return "Welcome \(name)"
//    }
//    let result = welcome("Sam")
//    print(result)
//    
//    /*losure with multiple return values -- done using tuples*/
//    
//    let cal = { (a:Int, b:Int) -> (Int,Int) in
//        return (a+b ,a*b)
//    }
//    let result = cal(10,20)
//    print("Sum: ",result.0)
//    print("Product: ",result.1)
//    
//    let mul = { (a: Int, b: Int) -> Int in
//        return a*b
//
//    }
//    let res = mul(10,20)
//    print(res)
//
//    let pri = {
//        (a: Int, b: String) -> (Int, String) in
//        return (a,"Hello \(b)")
//    }
//    let res1= pri(23,"Sam")
//    print(res1.0)
//    print(res1.1)
//
//    for i in 1...5{
//        for j in 1...i{
//            print("*",terminator: "")
//        }
//        print()
//    }
//}
//
////
////let numbers = [3,25,6,7]
//////print(a.sorted(by: >))
////
////func closureByDesc (first: Int, second: Int) -> Bool{
////    return first > second
////}
////let sortedArray = numbers.sorted(by: closureByDesc(first:second:))
////print(sortedArray)
////
////let array = [4,-5,2,3,45]
////let sortedArray2 = array.sorted(by: { $0 > $1})
////print(sortedArray2)
////
////
////let multiplied = array.map({$0 * 2})
////print(multiplied)
////
//
////let multiply = {(a: Int,b: Int) -> Int in
////    return a*b
////}
////print(multiply(2, 3))
//
//
//
//
////struct Student{
////    var name: String
////    var marks: Int
////}
////
////let students=[Student(name: "Shama", marks: 20), Student(name: "Priya", marks: 30), Student(name: "Rita", marks: 40)]
////
////let sortedBasedOnMarks = students.sorted(by: {$0.marks < $1.marks})
////
////print(sortedBasedOnMarks)
//
////var symbol = "*"
////for i in 1...5 {
////    for j in 1...i{
////        print(symbol,terminator: " ")
////    }
////    print()
////}
//
//
//
//
////Arrrays
////var names: [String] = ["Amit","RAhul","Priyanka"]
////names.append("Ram")
////names.insert("Shama", at: 3)
////names[1]="Ram"
////print(names)
////
////
////for name in names {
////    print(name.count)
////}
//
//
//
//
//
////Set -> Unique values
////var numbers: Set<Int> = [1,4,5,6,7,4]
////numbers.insert(38)
////let result = numbers.remove(1) // return type of remove is optional
////print(result!)
////print(numbers)
////print(numbers.contains(5))
//
//
//
//
////Dictonary [key value pair]
////var students = ["rahul" : 34, "Priya": 45]
////print(students["rahul"]!)
////students["Ram"] = 56 //added a new property to the dictonary
////print(students)
////
////var student: [String : Int] = ["Sam":23,"Rahul":45,"Ram":67]
////print(student)
////student.removeValue(forKey: "Shama") //removed a value from dictonary
////print(student)
////print(student.keys)
////print(student.values)
//
//
//
//
//
////Example Problem - Task
////enum Subjects: String,CustomStringConvertible{
////    case java,swift,sql
////
////    var description: String{
////        return rawValue
////    }
////}
////
////struct Student{
////    var name: String
////    var subjects: [Subjects:Int]
////}
////
////let student1 = Student(name: "Ram", subjects: [.java : 34, .swift:80, .sql:80])
////
////let student2 = Student(name: "Rahul", subjects: [.java : 35, .swift:50, .sql:40])
////
////print(student1)
////print(student2)
////
////func calculateMarks(student: Student) -> Int{
////    var totalMarks: Int = 0
////    for marks in student.subjects{
////        totalMarks += marks.value
////    }
////    return totalMarks
////}
//
////print(calculateMarks(student: student1))
//
//
//
//
//
//
//class Box: Equatable, Comparable{
//    var name: String
//    
//    init(_ name: String) {
//        self.name = name
//        print("in init")
//    }
//    
//    deinit{
//        print("Object is destroyed")
//    }
//    
//    static func == (lhs:Box, rhs:Box)-> Bool{
//            lhs.name == rhs.name
//        }
//    
//    static func < (lhs:Box, rhs:Box)-> Bool{
//        lhs.name < rhs.name
//    }
//
//}
//
//do{
//    let b1 = Box("box1")
//    let b2 = Box("box2")
//    
//    let boxes = [b1, b2]
//    let result = boxes.sorted()
//    print(result)
//
//}
//
//
//
//
////Inheritance
//class Animal{
//    func speak(){
//        print(".....")
//    }
//}
//
//class Dog: Animal{
//    override func speak(){
//        print("woof")
//    }
//}
//
//let animal: Animal=Dog()
//animal.speak()
//class Box{
//    let name:String
//    init(_ name1: String) {
//        name = name1
//        print("in init")
//    }
//    deinit{
//        print("object is destroyed")
//    }
//}
//    do{
//        let b = Box("box1")
//        let boxes=[b]
//    
//    }
//
////class Animal{
////    func speak(){
////        print("...")
////    }
////}
////class Dog : Animal{
////    override func speak(){
////        print("Bow-bow")
////    }
////}
////
////let animal:Animal=Dog()
////animal.speak()
=======
//
//  main.swift
//  Day02
//
//  Created by Samruddi Ijari on 12/12/26.
//
>>>>>>> 097717f927333ca94c9ac97cabbae4c9b0ae2973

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

<<<<<<< HEAD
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
=======
>>>>>>> 5c55325c8df529f3ea40873c908174508312e892
>>>>>>> 097717f927333ca94c9ac97cabbae4c9b0ae2973
