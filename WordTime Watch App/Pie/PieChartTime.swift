//
//  PieChartTime.swift
//  WordTime Watch App
//
//  Created by Stuart Rankin on 12/29/26.
//

import SwiftUI

/// Draw overlapping pie charts (or segments) to represent a clock (with hours and minutes) as proportional
/// values.
struct PieChartTime: View
{
    let Hour: Int
    let Minute: Int
    
    var body: some View
    {
        ZStack
        {
            PieTime(End: .degrees(Double(Minute) / 60.0 * 360.0),
                    Multiplier: 1.35)
                .foregroundStyle(.yellow)
            // A 12-hour dial: like a clock hand, the hour advances with the minutes.
            PieTime(End: .degrees((Double(Hour % 12) + Double(Minute) / 60.0) / 12.0 * 360.0),
                    Multiplier: 0.95)
                .foregroundStyle(.red)
        }
    }
}

#Preview
{
    PieChartTime(Hour: 10, Minute: 53)
}
