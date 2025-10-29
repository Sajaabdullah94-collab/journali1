//
//  model.swift
//  journali1
//
//  Created by saja on 05/05/1447 AH.
//
import SwiftUI
import Foundation

class Journal{
    let id = UUID()
    let title: String
    let content: String
    let date: String
    var isChecked: Bool = false
    

    init(title: String, content: String, date: String, isChecked: Bool) {
        self.title = title
        self.content = content
        self.date = date
        self.isChecked = isChecked
    }
    
}
