//
//  WordTimeApp.swift
//  WordTime Watch App
//
//  Created by Stuart Rankin on 12/29/26.
//

import SwiftUI

@main struct WordTime_Watch_AppApp: App
{
    @State private var MainClock = CommonClock()
    
    var body: some Scene
    {
        WindowGroup
        {
            ContentView()
                .environment(MainClock)
        }
    }
}
