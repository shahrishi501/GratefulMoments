//
//  Badge.swift
//  GratefulMoments
//
//  Created by Rishi Shah on 04/12/25.
//

import Foundation
import SwiftData

//Using a timestamp
// even if a moment is deleted the badges are not relocked

@Model
class Badge {
    var details: BadgeDetails
    var moment: Moment?
    var timestamp: Date?
    
    init(details: BadgeDetails) {
        self.details = details
        self.moment = nil
        self.timestamp = nil
    }
}


extension Badge {
    static var sample: Badge {
        let badge = Badge(details: .firstEntry)
        badge.timestamp = .now
        return badge
    }
}
