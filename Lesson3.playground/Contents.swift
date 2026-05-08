import UIKit

var greeting = "Hello, playground"

// 1
func printHelloWorld() {
    print("Hello, world!")
}

printHelloWorld()

func printHi(_ name: String) {
    print("Hello, \(name)")
}

printHi("Misha")

func printGreet(_ name: String) -> String {
    return "Hello! \(name)"
}

print(printGreet("Misha"))

// 2
func countSymbols(_ name: String, _ surname: String) -> Int {
    return name.count + surname.count
}

print(countSymbols("Angelina", "Baluch"))

// 3

func countSquareOfNumber (_ number: Int) -> Int {
    return number*number
}

print(countSquareOfNumber(9))

// 4

func countAreaOfCircle (radius: Double, index: Int) -> Double {
    return radius * radius * Double.pi
}

print(countAreaOfCircle(radius: 7, index: 0))

// 5

func checkTimeOfday(hour: Int) {
    if hour >= 0 && hour <= 6 || hour >= 23 && hour <= 24 {
        print("It's a night!")
    } else if hour >= 7 && hour <= 22 {
        print("It's a day!")
    }
}

checkTimeOfday(hour: 8)
checkTimeOfday(hour: 23)

// 6

func season(month: Int) -> String {
    if month == 12 || month == 1 || month == 2 {
        return "winter"
    } else if month >= 3 && month <= 5 {
        return "spring"
    } else if month >= 6 && month <= 8 {
        return "summer"
    } else if month >= 9 && month <= 11 {
        return "autumn"
    } else {
        return "invalid month"
    }
}

print(season(month: 8))

// 7

func splitPhone (_ phone: String) {
    let countryCode = phone.prefix(4)
    let operatorCode = phone.dropFirst(4).prefix(2)
    let number = phone.dropFirst(6)
    
    print(countryCode)
    print(operatorCode)
    print(number)
}

splitPhone("+375293262211")

    


    


