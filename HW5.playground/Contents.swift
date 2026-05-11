import UIKit

var greeting = "Hello, playground"

// 1

enum Currency: String {
    case usd = "USD"
    case eur = "EUR"
    case byn = "BYN"
}


func getExchangeRate(from:Currency, to:Currency) -> Double? {
    switch (from, to) {
    case (.usd, .eur):
        return 0.8496
    case (.eur, .usd):
        return 1
    case (.usd, .byn):
        return 2.8073
    case(.eur, .byn):
        return 2.8073
    case (.byn, .usd):
        return 1
    case (.byn, . eur):
        return 0.8496
    default:
        return nil
    }
}

print(getExchangeRate(from: .usd, to: .eur))


func convertCurrency(amount:Double, from:Currency, to: Currency) -> Double? {
    guard let rate = getExchangeRate(from: from, to: to) else {
        return nil
    }
    return amount * rate
}
if let result = convertCurrency(amount: 15, from: .usd, to: .byn) {
    print("Converted amount: \(result)")
} else {
    print("Not found")
}

// 2
 
enum Grade : Int {
    case A = 90
    case B = 80
    case C = 70
    case D = 60
    case F = 50
}

func getLetterGrade(score: Int) ->
Grade? {
    guard score >= 0 && score <= 100 else {
        return nil
    }
    switch score {
    case 90...100:
        return .A
    case 80...89:
        return .B
    case 70...79:
        return .C
    case 60...69:
        return .D
    default:
        return .F
    }
}

func printExamResult(name: String, score: Int) -> String {
    guard let grade = getLetterGrade(score: score) else {
        return "\(name)received invalid score:\(score)"
    }
    return "\(name) received \(grade) (Score:\(score))"
}

print(printExamResult(name: "Angelina", score: 75))
