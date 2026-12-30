//
//  PieTime.swift
//  WordTime Watch App
//
//  Created by Stuart Rankin on 12/29/26.
//

import SwiftUI

/// Draws a segment of a circle. Used to represent percent time passed over an interval.
struct PieTime: Shape
{
    var Start: Angle = Angle(degrees: 0.0)
    var End: Angle
    var Multiplier: Double = 1.0
    
    func path(in rect: CGRect) -> Path
    {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = (min(rect.width, rect.height) / 2) * Multiplier
        
        var path = Path()
        path.move(to: center)
        path.addArc(center: center,
                    radius: radius,
                    startAngle: Start - .degrees(90), // Shift so 0° is at 12 o'clock
                    endAngle: End - .degrees(90),
                    clockwise: false
        )
        path.closeSubpath()
        return path
    }
}

#Preview
{
    PieTime(End: Angle(degrees: 90.0))
}
