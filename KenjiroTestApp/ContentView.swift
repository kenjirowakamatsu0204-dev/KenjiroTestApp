//
//  ContentView.swift
//  KenjiroTestApp
//
//  Created by Kenjiro Wakamatsu on 2026/03/09.
//

import SwiftUI

// MARK: - メインの画面（タブ切り替え）
struct ContentView: View {
    var body: some View {
        TabView {
            // 1つ目のタブ：切り替え式の時計
            WorldClockView()
                .tabItem {
                    Label("World Clock", systemImage: "globe")
                }
            
            // 2つ目のタブ：一覧リスト
            TimeListView()
                .tabItem {
                    Label("List", systemImage: "list.bullet")
                }
        }
    }
}

// MARK: - タブ1：World Clock ビュー
struct WorldClockView: View {
    @State private var selectedTimeZone = TimeZone(identifier: "Asia/Tokyo")!
    
    var body: some View {
        VStack(spacing: 40) {
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                VStack(spacing: 8) {
                    Text("Current Time")
                        .foregroundStyle(.secondary)
                        .font(.headline)
                    
                    // 日付表示（YYYY/MM/DD 曜日）
                    Text(context.date, format: .dateTime.year().month(.twoDigits).day(.twoDigits).weekday(.wide))
                        .font(.title3)
                        .foregroundStyle(.primary)
                        // 日本語のフォーマット（曜日など）を強制するための環境変数
                        .environment(\.locale, Locale(identifier: "ja_JP"))
                        .environment(\.timeZone, selectedTimeZone)
                    
                    // 時刻表示
                    Text(context.date, format: .dateTime.hour().minute().second())
                        .font(.system(size: 50, weight: .bold, design: .monospaced))
                        .environment(\.timeZone, selectedTimeZone)
                }
            }
            
            // ボタン部分
            HStack(spacing: 15) {
                Button("Tokyo") {
                    selectedTimeZone = TimeZone(identifier: "Asia/Tokyo")!
                }
                
                Button("San Francisco") {
                    selectedTimeZone = TimeZone(identifier: "America/Los_Angeles")!
                }
                
                Button("Raleigh") {
                    selectedTimeZone = TimeZone(identifier: "America/New_York")!
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

// MARK: - タブ2：List ビュー
struct TimeListView: View {
    // リストに表示する都市名とタイムゾーンのIDの配列
    let timeZones = [
        ("Tokyo", "Asia/Tokyo"),
        ("San Francisco", "America/Los_Angeles"),
        ("Raleigh", "America/New_York")
    ]
    
    var body: some View {
        NavigationStack {
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                List(timeZones, id: \.1) { city, identifier in
                    let tz = TimeZone(identifier: identifier)!
                    
                    HStack {
                        Text(city)
                            .font(.headline)
                        
                        Spacer()
                        
                        // リストの右側に日付と時刻を表示
                        VStack(alignment: .trailing, spacing: 4) {
                            Text(context.date, format: .dateTime.year().month(.twoDigits).day(.twoDigits).weekday(.wide))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .environment(\.locale, Locale(identifier: "ja_JP"))
                            
                            Text(context.date, format: .dateTime.hour().minute().second())
                                .font(.title2.weight(.bold))
                                .monospacedDigit() // 数字の幅を等間隔にしてガタつきを防ぐ
                        }
                        .environment(\.timeZone, tz)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("World Time List")
        }
    }
}

#Preview {
    ContentView()
}
