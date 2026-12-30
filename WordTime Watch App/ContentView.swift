//
//  ContentView.swift
//  WordTime Watch App
//
//  Created by Stuart Rankin on 12/29/26.
//

import SwiftUI

/// Main view for the program. Has three types of clock - a simple word clock, a more
/// sophisticated word clock (coded by Claude), and a pie chart clock. Switch between clock
/// types by tapping the view on the watch.
struct ContentView: View
{
    @State var TimeMode = TimeModes.SimpleText
    @Environment(CommonClock.self) private var MainClock
    var Translator = TimeTranslator()
    
    var body: some View
    {
        VStack(alignment: .center)
        {
            Spacer()
            switch(TimeMode)
            {
                case .SimpleText:
                    Text(Translator.UpdateTime(NewHour: MainClock.ClockHour,
                                               NewMinute: MainClock.ClockMinute))
                    .font(.system(size: 48))
                    .lineLimit(3)
                    .minimumScaleFactor(0.5)
                    .multilineTextAlignment(.center)
                    
                case .BetterText:
                    Text(Translator.NaturalTime(Hour: MainClock.ClockHour,
                                                Minute: MainClock.ClockMinute))
                    .font(.system(size: 48))
                    .lineLimit(3)
                    .minimumScaleFactor(0.5)
                    .multilineTextAlignment(.center)
                    
                case .PieChart:
                    PieChartTime(Hour: MainClock.ClockHour, Minute: MainClock.ClockMinute)
            }
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        // A clear layer over the whole screen, including beside the clock, takes the taps
        // without changing the layout of the content.
        .overlay
        {
            Color.clear
                .contentShape(.rect)
                .ignoresSafeArea()
                .onTapGesture
            {
                TimeMode = TimeModes.NextMode(After: TimeMode)
            }
        }
    }
}

#Preview
{
    ContentView()
        .environment(CommonClock())
}

enum TimeModes
{
    case SimpleText
    case BetterText
    case PieChart
    
    static func NextMode(After: TimeModes) -> TimeModes
    {
        switch After
        {
            case .SimpleText:
                return .BetterText
            case .BetterText:
                return .PieChart
            default:
                return .SimpleText
        }
    }
}
