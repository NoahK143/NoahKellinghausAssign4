//
//  BillSplit.swift
//  NoahKellinghausAssign4
//
//  Created by Kellinghaus, Noah M. on 4/4/26.
//

import Foundation

class BillSplit {
    var bill: Double
    var tipPercent: Double
    var people: Int
    
    init(bill: Double, tipPercent: Double, people: Int) {
        self.bill = bill
        self.tipPercent = tipPercent
        self.people = people
    }
    
    func amounts() -> (tip: Double, total: Double, perPerson: Double) {
        let totalTip = bill * (tipPercent / 100.0)
        let totalBill = bill + totalTip
        let costPerPerson = totalBill / Double(max(1, people))
        
        return (totalTip, totalBill, costPerPerson)
    }
}
