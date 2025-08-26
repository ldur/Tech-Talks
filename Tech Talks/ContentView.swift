//
//  ContentView.swift
//  Tech Talks
//
//  Created by Lasse Durucz on 26/08/2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State private var selectedTab = 0

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1, green: 0.1, blue: 0.1),
                    Color(red: 0.05, green: 0.05, blue: 0.05)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                headerView
                
                // Main content
                TabView(selection: $selectedTab) {
                    homeView
                        .tag(0)
                    
                    searchView
                        .tag(1)
                    
                    libraryView
                        .tag(2)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                
                // Bottom navigation
                bottomNavigationView
            }
        }
        .preferredColorScheme(.dark)
    }
    
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Good Evening")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("Welcome back to Tech Talks")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "person.circle.fill")
                    .font(.title2)
                    .foregroundColor(.white)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
        .padding(.bottom, 20)
    }
    
    private var homeView: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Recently played section
                VStack(alignment: .leading, spacing: 16) {
                    Text("Recently Played")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 20)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(items.prefix(5), id: \.self) { item in
                                recentlyPlayedCard(for: item)
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
                
                // Made for you section
                VStack(alignment: .leading, spacing: 16) {
                    Text("Made For You")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 20)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        ForEach(items.prefix(6), id: \.self) { item in
                            madeForYouCard(for: item)
                        }
                    }
                    .padding(.horizontal, 20)
                }
                
                // Popular talks section
                VStack(alignment: .leading, spacing: 16) {
                    Text("Popular Tech Talks")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 20)
                    
                    VStack(spacing: 12) {
                        ForEach(items.prefix(5), id: \.self) { item in
                            popularTalkRow(for: item)
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }
            .padding(.bottom, 100)
        }
    }
    
    private var searchView: some View {
        VStack(spacing: 20) {
            // Search bar
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                
                Text("What do you want to listen to?")
                    .foregroundColor(.gray)
                
                Spacer()
            }
            .padding()
            .background(Color(red: 0.15, green: 0.15, blue: 0.15))
            .cornerRadius(8)
            .padding(.horizontal, 20)
            
            // Browse categories
            VStack(alignment: .leading, spacing: 16) {
                Text("Browse All")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: 16) {
                    categoryCard(title: "AI & ML", color: .purple)
                    categoryCard(title: "Web Dev", color: .orange)
                    categoryCard(title: "Mobile", color: .blue)
                    categoryCard(title: "DevOps", color: .green)
                    categoryCard(title: "Data Science", color: .pink)
                    categoryCard(title: "Cybersecurity", color: .red)
                }
                .padding(.horizontal, 20)
            }
            
            Spacer()
        }
        .padding(.top, 20)
    }
    
    private var libraryView: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Your Library")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer()
                
                Button(action: {}) {
                    Image(systemName: "plus")
                        .foregroundColor(.white)
                }
            }
            .padding(.horizontal, 20)
            
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(items, id: \.self) { item in
                        libraryItemRow(for: item)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .padding(.top, 20)
    }
    
    private var bottomNavigationView: some View {
        HStack(spacing: 0) {
            ForEach(0..<3) { index in
                Button(action: {
                    selectedTab = index
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: tabIcon(for: index))
                            .font(.title2)
                            .foregroundColor(selectedTab == index ? .white : .gray)
                        
                        Text(tabTitle(for: index))
                            .font(.caption)
                            .foregroundColor(selectedTab == index ? .white : .gray)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding(.vertical, 12)
        .background(Color(red: 0.05, green: 0.05, blue: 0.05))
        .overlay(
            Rectangle()
                .frame(height: 0.5)
                .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2)),
            alignment: .top
        )
    }
    
    // MARK: - Helper Views
    
    private func recentlyPlayedCard(for item: Item) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            RoundedRectangle(cornerRadius: 8)
                .fill(LinearGradient(
                    gradient: Gradient(colors: [.purple, .blue]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(width: 140, height: 140)
                .overlay(
                    Image(systemName: "play.fill")
                        .font(.title)
                        .foregroundColor(.white)
                )
            
            Text("Tech Talk #\(items.firstIndex(of: item) ?? 0 + 1)")
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.white)
                .lineLimit(2)
        }
        .frame(width: 140)
    }
    
    private func madeForYouCard(for item: Item) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            RoundedRectangle(cornerRadius: 8)
                .fill(LinearGradient(
                    gradient: Gradient(colors: [.orange, .red]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(height: 120)
                .overlay(
                    VStack {
                        Spacer()
                        HStack {
                            Text("Daily Mix")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding(.horizontal, 12)
                        .padding(.bottom, 12)
                    }
                )
        }
    }
    
    private func popularTalkRow(for item: Item) -> some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 48, height: 48)
                .overlay(
                    Image(systemName: "play.fill")
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 2) {
                Text("Tech Talk #\(items.firstIndex(of: item) ?? 0 + 1)")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                
                Text("Speaker Name")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "ellipsis")
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 8)
    }
    
    private func categoryCard(title: String, color: Color) -> some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(LinearGradient(
                gradient: Gradient(colors: [color, color.opacity(0.7)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ))
            .frame(height: 100)
            .overlay(
                VStack {
                    Spacer()
                    HStack {
                        Text(title)
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        Spacer()
                    }
                    .padding(.horizontal, 12)
                    .padding(.bottom, 12)
                }
            )
    }
    
    private func libraryItemRow(for item: Item) -> some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 48, height: 48)
                .overlay(
                    Image(systemName: "music.note")
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 2) {
                Text("Saved Talk #\(items.firstIndex(of: item) ?? 0 + 1)")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                
                Text("Added \(item.timestamp, format: Date.FormatStyle(date: .abbreviated, time: .omitted))")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Button(action: {}) {
                Image(systemName: "ellipsis")
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 8)
    }
    
    // MARK: - Helper Functions
    
    private func tabIcon(for index: Int) -> String {
        switch index {
        case 0: return "house.fill"
        case 1: return "magnifyingglass"
        case 2: return "book.fill"
        default: return "house.fill"
        }
    }
    
    private func tabTitle(for index: Int) -> String {
        switch index {
        case 0: return "Home"
        case 1: return "Search"
        case 2: return "Library"
        default: return "Home"
        }
    }

    private func addItem() {
        withAnimation {
            let newItem = Item(timestamp: Date())
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
