//
//  SettingsScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import SwiftUI

struct SettingsScreen: View {
    @State var viewModel: SettingsVM
    
    var theme: Theme{
        viewModel.state.user.theme
    }
    
    var body: some View {
        VStack{
            
            Text("Theme:  \(theme.rawValue)")
            
            Button{
                if theme == .light {
                    viewModel.onTheme(.dark)
                } else {
                    viewModel.onTheme(.light)
                }
            } label: {
                Text("Change")
            }
        }
    }
}
