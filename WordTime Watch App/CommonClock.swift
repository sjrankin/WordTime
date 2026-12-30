//
//  CommonClock.swift
//  WordTime Watch App
//
//  Created by Stuart Rankin on 12/29/26.
//

import SwiftUI

import Observation

/// Clock common to all consumers who need it. The hour and minute are published via observation.
@MainActor @Observable class CommonClock
{
    private var TimerTask: Task<Void, Never>?
    public var ClockHour: Int = 0
    public var ClockMinute: Int = 0
    
    /// Initialize. Use current time as initial time. Start the timer.
    init()
    {
        // Set the time now so the first frame is not 0:00.
        TimeParts()
        StartTimer()
    }
    
    /// Start the timer. It runs in its own task. Clock updates once a second.
    func StartTimer()
    {
        StopTimer()
        TimerTask = Task
        {
            while !Task.isCancelled
            {
                do
                {
                    try await Task.sleep(for: .seconds(1))
                }
                catch
                {
                    // Canceled task.
                    break
                }
                TimeParts()
            }
        }
    }
    
    /// Stop the timer.
    func StopTimer()
    {
        TimerTask?.cancel()
        TimerTask = nil
    }
    
    /// Publish the hour and minute from the current time.
    func TimeParts()
    {
        let Cal = Calendar.current
        let parts = Cal.dateComponents([.hour, .minute], from: Date())
        guard let Hour = parts.hour, let Minute = parts.minute else
        {
            return
        }
        ClockHour = Hour
        ClockMinute = Minute
    }
}
