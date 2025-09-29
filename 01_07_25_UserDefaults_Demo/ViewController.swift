//
//  ViewController.swift
//  01_07_25_UserDefaults_Demo
//
//  Created by Vishal Jagtap on 29/09/25.
//

import UIKit

class ViewController: UIViewController {

    var userDefaults : UserDefaults = UserDefaults.standard
    
    var employee : [String : Any] = ["empId" : 1032,
                                     "empName" : "Het",
                                     "empCity" : "Ahemdabad"]
    
    var foodItems : [String] = ["Idli","Dosa","Upma","Samosa","Vadapav"]
    var numbers = [23,12,14,34,90]
    var book = Book(bookId : 1542,
                    bookName : "Swift",
                    bookAuthor: "Chris Lattner",
                    bookPrice: 766.23)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        storeDataInUserDefaults()
        retriveDataFromUserDefaults()
    }
    
    func storeDataInUserDefaults(){
        
        userDefaults.set("Shrikrishna", forKey: "student_name")
        userDefaults.set(102, forKey: "roll_number")
        userDefaults.set(true, forKey: "is_present")
        
        userDefaults.set(foodItems, forKey: "food_items")
        
        userDefaults.set(employee, forKey: "employee_details")
        userDefaults.set(numbers, forKey: "numbers")
        
        let encodedData = try! JSONEncoder().encode(book)
        userDefaults.set(encodedData, forKey: "book_details")
    }

    func retriveDataFromUserDefaults(){
        let extractedStudentName = userDefaults.string(forKey: "student_name")
        
        let extractedStudentRollnumber = userDefaults.integer(forKey: "roll_number")
        
        let extractedIsPresent = userDefaults.bool(forKey: "is_present")
        
        let extractedFoodItems = userDefaults.stringArray(forKey: "food_items")
        let extractedNumbersArray = userDefaults.array(forKey: "numbers")
        
        print(extractedStudentName!)
        print(extractedStudentRollnumber)
        print(extractedIsPresent)
        
        for eachfoodItem in extractedFoodItems!{
            print(eachfoodItem)
        }
        
        for eachNumber in extractedNumbersArray!{
            print(eachNumber)
        }
        
        let data = userDefaults.data(forKey: "book_details")
        let book1 = try! JSONDecoder().decode(Book.self,
                                              from: data!)
        print(book1)
        
        let extractedEmpDetails = userDefaults.dictionary(forKey: "employee_details")
        for (k,v) in extractedEmpDetails!{
            print("\(k) -- \(v)")
        }
    }
}
