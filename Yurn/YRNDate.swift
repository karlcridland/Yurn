//
//  YRNDate.swift
//  Yurn
//
//  Created by Karl Cridland on 28/03/2026.
//

struct YRNDate: Equatable {
    
    var year, month, day: Int
    
    init(year: Int, month: Int, day: Int) {
        self.year = year
        self.month = month
        self.day = day
    }
    
    init? (from string: String) {
        let parts = string.split(separator: "/").map(\.description)
        guard let year = Int(parts[0]), let month = Int(parts[1]), let day = Int(parts[2]) else {
            return nil
        }
        self.year = year
        self.month = month
        self.day = day
    }
    
    static func == (lhs: YRNDate, rhs: YRNDate) -> Bool {
        return lhs.year == rhs.year && lhs.month == rhs.month && lhs.day == rhs.day
    }
    
    static func < (lhs: YRNDate, rhs: YRNDate) -> Bool {
        return (lhs.year, lhs.month, lhs.day) < (rhs.year, rhs.month, rhs.day)
    }
    
    static func > (lhs: YRNDate, rhs: YRNDate) -> Bool {
        return (lhs.year, lhs.month, lhs.day) > (rhs.year, rhs.month, rhs.day)
    }
    
    static func <= (lhs: YRNDate, rhs: YRNDate) -> Bool {
        return !(lhs > rhs)
    }
    
    static func >= (lhs: YRNDate, rhs: YRNDate) -> Bool {
        return !(lhs < rhs)
    }
    
}
