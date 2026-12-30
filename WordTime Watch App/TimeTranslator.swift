//
//  TimeTranslator.swift
//  WordTime Watch App
//
//  Created by Stuart Rankin on 12/29/26.
//

import Foundation

/// Container for functions to translate the time into words. Other than `NaturalTime`, all code by Stuart.
@MainActor class TimeTranslator
{
    /// Show hours on a 24-hour clock instead of a 12-hour clock. Always false for now.
    var Use24HourTime = false
    
    /// Simple word clock.
    /// - Parameter NewHour: The hour portion of the time.
    /// - Parameter NewMinute: The minute portion of the time.
    /// - Returns: Time in words.
    func UpdateTime(NewHour: Int, NewMinute: Int) -> String
    {
        if NewHour < 0 || NewMinute < 0
        {
            return "Negative Time"
        }
        // On a 12-hour clock, both midnight (0) and noon (12) are "twelve".
        let DisplayHour = Use24HourTime ? NewHour : (NewHour + 11) % 12 + 1
        let HourString = WordFromValue(DisplayHour)
        let Minute1 = WordFromValue(NewMinute)
        let MinuteString = Minute1.replacing("-", with: "-\n")
        var CurrentTime = "Timeless"
        if NewMinute == 0
        {
            CurrentTime = "\(HourString)\no'clock"
            return CurrentTime
        }
        var PrefixString = ""
        if NewMinute < 10
        {
            PrefixString = "o"
        }
        
        CurrentTime = "\(HourString)\n\(PrefixString) \(MinuteString)"
        return CurrentTime
    }
    
    /// The time as someone might say it, such as "Almost quarter past three", eg, fancy, wordy time. Coded by Claude.
    /// - Parameters:
    ///   - Hour: The hour on a 24-hour clock, 0 through 23.
    ///   - Minute: The minute, 0 through 59.
    /// - Returns: The time to the nearest five minutes, qualified with "almost" or
    ///   "just after" when the minute isn't exact.
    func NaturalTime(Hour: Int, Minute: Int) -> String
    {
        guard (0 ... 23).contains(Hour), (0 ... 59).contains(Minute) else
        {
            return "Timeless"
        }
        // The nearest multiple of five (up to 60), and how far the real minute is from it.
        let Nearest = (Minute + 2) / 5 * 5
        let Offset = Minute - Nearest
        // Past the half hour, people count down to the next hour.
        let NamedHour = Nearest > 30 ? (Hour + 1) % 24 : Hour
        let HourName = switch NamedHour
        {
            case 0: "midnight"
            case 12: "noon"
            default: WordFromValue(NamedHour % 12)
        }

        var Phrase = switch Nearest
        {
            // "Noon" and "midnight" stand alone, without "o'clock".
            case 0, 60:
                NamedHour % 12 == 0 ? HourName : "\(HourName) o'clock"
                
            case 15:
                "quarter past \(HourName)"
                
            case 30:
                "half past \(HourName)"
                
            case 45:
                "quarter to \(HourName)"
                
            case ..<30 :
                "\(WordFromValue(Nearest)) past \(HourName)"
                
            default:
                "\(WordFromValue(60 - Nearest)) to \(HourName)"
        }

        if Offset < 0
        {
            Phrase = "almost \(Phrase)"
        }
        else if Offset > 0
        {
            Phrase = "just after \(Phrase)"
        }
        return Phrase.prefix(1).uppercased() + Phrase.dropFirst()
    }

    /// Given a value (whether hour or minute), convert it into an English word.
    /// - Parameter Value: The value to convert.
    /// - Returns: English word equivalent to `Value`.
    private func WordFromValue(_ Value: Int) -> String
    {
        var FinalValue = Value
        guard let TimeWord = Words[FinalValue] else
        {
            return "Out of time"
        }
        return TimeWord
    }
    
    /// Dictionary from `Int`s to words. (So to speak.)
    let Words: [Int: String] =
    [
        0: "o",
        1: "one",
        2: "two",
        3: "three",
        4: "four",
        5: "five",
        6: "six",
        7: "seven",
        8: "eight",
        9: "nine",
        10: "ten",
        11: "eleven",
        12: "twelve",
        13: "thirteen",
        14: "fourteen",
        15: "fifteen",
        16: "sixteen",
        17: "seventeen",
        18: "eighteen",
        19: "nineteen",
        20: "twenty",
        21: "twenty-one",
        22: "twenty-two",
        23: "twenty-three",
        24: "twenty-four",
        25: "twenty-five",
        26: "twenty-six",
        27: "twenty-seven",
        28: "twenty-eight",
        29: "twenty-nine",
        30: "thirty",
        31: "thirty-one",
        32: "thirty-two",
        33: "thirty-three",
        34: "thirty-four",
        35: "thirty-five",
        36: "thirty-six",
        37: "thirty-seven",
        38: "thirty-eight",
        39: "thirty-nine",
        40: "forty",
        41: "forty-one",
        42: "forty-two",
        43: "forty-three",
        44: "forty-four",
        45: "forty-five",
        46: "forty-six",
        47: "forty-seven",
        48: "forty-eight",
        49: "forty-nine",
        50: "fifty",
        51: "fifty-one",
        52: "fifty-two",
        53: "fifty-three",
        54: "fifty-four",
        55: "fifty-five",
        56: "fifty-six",
        57: "fifty-seven",
        58: "fifty-eight",
        59: "fifty-nine",
    ]
}
