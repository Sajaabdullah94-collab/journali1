//
//  ContentView.swift
//  journali1
//
//  Created by saja on 05/05/1447 AH.
//
//
//  ContentView.swift
//  journali1
//
//  Created by saja on 05/05/1447 AH.
//
import SwiftUI

//struct Journal {
//    let id = UUID()
//    let title: String
//    let content: String
//    let date: String
//    var isChecked: Bool = false
//}

struct ContentView: View {
    @State private var showNewJournal = false
    @State private var journals: [Journal] = []
    @State private var searchText = "Search"
    
    // Ù…ØªØºÙŠØ±Ø§Øª Ø§Ù„ÙÙ„ØªØ±
    @State private var showFilterMenu = false
    @State private var sortByBookmark = false
    @State private var sortByDate = false
    
    // ðŸ†• Ù…ØªØºÙŠØ±Ø§Øª Ø§Ù„Ø­Ø°Ù
    @State private var showDeleteAlert = false
    @State private var journalToDelete: Journal?

    // ØªØ·Ø¨ÙŠÙ‚ Ø§Ù„ÙÙ„ØªØ± ÙˆØ§Ù„ØªØ±ØªÙŠØ¨
    var filteredJournals: [Journal] {
        var result = journals
        
        // Ø§Ù„Ø¨Ø­Ø«
        if !searchText.isEmpty {
            result = result.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.content.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        // Ø§Ù„ÙÙ„ØªØ±Ø© ÙˆØ§Ù„ØªØ±ØªÙŠØ¨
        if sortByBookmark {
            result = result.filter { $0.isChecked }
        }
        
        if sortByDate {
            result = result.sorted { $0.date > $1.date }
        }
        
        return result
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                // MARK: Header
                HStack {
                    Text("Journali")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.white)
                    Spacer()
                    if #available(iOS 26.0, *) {
                        HStack(spacing: 12) {
                            // Ø²Ø± Ø§Ù„ÙÙ„ØªØ±
                            Button(action: {
                                withAnimation(.spring(response: 0.3)) {
                                    showFilterMenu.toggle()
                                }
                            }) {
                                Image(systemName: "line.3.horizontal.decrease")
                                    .font(.title2)
                            }
                            Button(action: { showNewJournal = true }) {
                                Image(systemName: "plus")
                                    .font(.title2)
                                // .frame(width: 104, height: 48)
                                
                            }
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 25)
                                .fill(Color(.systemGray6).opacity(0.12))
                                .glassEffect(.clear.interactive())
                            
                        )
                    } else {
                        // Fallback on earlier versions
                    }
                }
                .padding(.horizontal)
                .padding(.top, 20)
                
                // Ù‚Ø§Ø¦Ù…Ø© Ø§Ù„ÙÙ„ØªØ±
                if showFilterMenu {
                    FilterMenuView(
                        sortByBookmark: $sortByBookmark,
                        sortByDate: $sortByDate,
                        showFilterMenu: $showFilterMenu
                    )
                    .transition(.move(edge: .top).combined(with: .opacity))
                }

                Spacer()
                
                
                // MARK: Empty State or List
                if journals.isEmpty {
                    VStack(spacing: 16) {
                        Image("splashpage2")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 150, height: 150)
                        Text("Begin Your Journal")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.color)
                        Text("Craft your personal diary, tap the plus icon to begin")
                            .font(.system(size: 17))
                            .foregroundColor(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    Spacer()
                } else {
                    List {
                        // ðŸ†• Ø§Ø³ØªØ®Ø¯Ø§Ù… indices Ù„Ù„ÙˆØµÙˆÙ„ Ù„Ù„Ø¹Ù†ØµØ± Ø§Ù„Ø£ØµÙ„ÙŠ
                        ForEach(journals.indices, id: \.self) { index in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(journals[index].title)
                                        .font(.headline)
                                        .foregroundColor(.white)
                                    Text(journals[index].date)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                Button(action: {
                                    journals[index].isChecked.toggle()
                                }) {
                                    Image(systemName: journals[index].isChecked ? "bookmark.fill" : "bookmark")
                                        .renderingMode(.template)
                                        .foregroundColor(journals[index].isChecked ? .color : .gray)
                                        .font(.title2)
                                        .scaleEffect(journals[index].isChecked ? 1.1 : 1.0)
                                }
                                .buttonStyle(.plain)
                            }
                            .listRowBackground(Color.black)
                            // ðŸ†• Ø¥Ø¶Ø§ÙØ© Swipe Ù„Ù„Ø­Ø°Ù
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button(role: .destructive) {
                                    journalToDelete = journals[index]
                                    showDeleteAlert = true
                                } label: {
                                    Image(systemName: "trash")
                                }
                            }
                        }
                    }
                    .scrollContentBackground(.hidden)
                }

                // MARK: Search Bar
                if #available(iOS 26.0, *) {
                    HStack {
                        Image(systemName: "magnifyingglass").foregroundColor(.gray)
                        TextField("Search your journals...", text: $searchText)
                            .foregroundColor(.white)
                            .textFieldStyle(PlainTextFieldStyle())
                        Image(systemName: "mic.fill").foregroundColor(.gray)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 30)
                            .fill(Color(.systemGray6).opacity(0.2))
                            .glassEffect(.clear.interactive())
                    )
                    .padding(.horizontal)
                    .padding(.bottom, 10)
              
//
                } else {
                    // Fallback on earlier versions
                }
            }
            
            // ðŸ†• MARK: Delete Alert Overlay
            if showDeleteAlert {
                Color.black.opacity(0.5)
                    .ignoresSafeArea()
                    .onTapGesture {
                        showDeleteAlert = false
                    }
                
                VStack(spacing: 20) {
                    Text("Delete Journal?")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Text("Are you sure you want to delete this journal?")
                        .font(.system(size: 15))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                    
                    HStack(spacing: 12) {
                        // Ø²Ø± Cancel
                        Button(action: {
                            withAnimation {
                                showDeleteAlert = false
                                journalToDelete = nil
                            }
                        }) {
                            Text("Cancel")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.gray.opacity(0.3))
                                .cornerRadius(30)
                        }
                        
                        // Ø²Ø± Delete
                        Button(action: {
                            withAnimation {
                                if let journal = journalToDelete {
                                    journals.removeAll { $0.id == journal.id }
                                }
                                showDeleteAlert = false
                                journalToDelete = nil
                            }
                        }) {
                            Text("Delete")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red)
                                .cornerRadius(30)
                        }
                    }
                }
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color(.systemGray).opacity(0.2))
                )
                .frame(width: 320)
                .transition(.scale.combined(with: .opacity))
                .animation(.spring(response: 0.3), value: showDeleteAlert)
            }
        }
        .sheet(isPresented: $showNewJournal) {
            AddJournalSheet(journals: $journals)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }
}

// MARK: Filter Menu Component
struct FilterMenuView: View {
    @Binding var sortByBookmark: Bool
    @Binding var sortByDate: Bool
    @Binding var showFilterMenu: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            // Sort by Bookmark
            Button(action: {
                sortByBookmark.toggle()
                if sortByBookmark {
                    sortByDate = false
                }
                withAnimation(.spring(response: 0.3)) {
                    showFilterMenu = false
                }
            }) {
                HStack {
                    Text("Sort by Bookmark")
                        .foregroundColor(.white)
                        .font(.system(size: 17))
                    Spacer()
                    if sortByBookmark {
                        Image(systemName: "checkmark")
                            .foregroundColor(.color)
                    }
                }
                .padding()
                .background(Color(.systemGray6).opacity(0.2))
            }
            
            Divider()
                .background(Color.gray.opacity(0.3))
            
            // Sort by Entry Date
            Button(action: {
                sortByDate.toggle()
                if sortByDate {
                    sortByBookmark = false
                }
                withAnimation(.spring(response: 0.3)) {
                    showFilterMenu = false
                }
            }) {
                HStack {
                    Text("Sort by Entry Date")
                        .foregroundColor(.white)
                        .font(.system(size: 17))
                    Spacer()
                    if sortByDate {
                        Image(systemName: "checkmark")
                            .foregroundColor(.color)
                    }
                }
                .padding()
                .background(Color(.systemGray6).opacity(0.2))
            }
        }
        .background(Color.black.opacity(0.95))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
        )
        .padding(.horizontal)
        .padding(.top, 8)
    }
}

// MARK: Add New Journal Sheet
struct AddJournalSheet: View {
    @Environment(\.dismiss) var dismiss
    @Binding var journals: [Journal]
    @State private var title = "Title"
    @State private var content = ""
    @State private var showDiscardAlert = false

    private var currentDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter.string(from: Date())
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                // MARK: Top Buttons
                HStack {
                    Button(action: { showDiscardAlert = true }) {
                        Image("cancel")
                          //  .font(.title2)
                           // .foregroundColor(.white)
                    }
                    Spacer()
                    Button(action: saveJournal) {
                        Image("checkmark")
                           // .font(.title2)
                           // .foregroundColor(.white)
                            .padding(8)
                       
                            
                    }
                }
                .padding(.horizontal)
                .padding(.top, 14)

                // MARK: Journal Inputs
                TextField("Title", text: $title)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.color)
                    .padding(.horizontal)

                Text(currentDate)
                    .foregroundColor(.gray)
                    .padding(.horizontal)

                ZStack(alignment: .topLeading) {
                    TextEditor(text: $content)
                        .scrollContentBackground(.hidden)
                        .background(Color.black)
                        .foregroundColor(.white)
                        .padding(.horizontal)
                    if content.isEmpty {
                        Text("Type your Journal...")
                            .foregroundColor(.gray)
                            .padding(.horizontal, 24)
                            .padding(.top, 14)
                    }
                }

                Spacer()
            }
            .blur(radius: showDiscardAlert ? 3 : 0)

            // MARK: Discard Alert
            if showDiscardAlert {
                Color.black.opacity(0.4).ignoresSafeArea()
                VStack(spacing: 16) {
                    Text("Are you sure you want to discard changes on this journal?")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                    VStack(spacing: 12) {
                        Button(action: { dismiss() }) {
                            Text("Discard Changes")
                                .fontWeight(.semibold)
                                .foregroundColor(.red)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white.opacity(0.15))
                                .cornerRadius(18)
                        }
                        Button(action: { showDiscardAlert = false }) {
                            Text("Keep Editing")
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white.opacity(0.15))
                                .cornerRadius(18)
                        }
                    }
                }
                .padding()
                .frame(width: 300)
                .background(Color.black.opacity(0.8))
                .cornerRadius(20)
                .shadow(radius: 20)
                .transition(.scale)
                .animation(.easeInOut, value: showDiscardAlert)
            }
        }
    }

    private func saveJournal() {
        let newJournal = Journal(
            title: title.isEmpty ? "Untitled" : title,
            content: content,
            date: currentDate, isChecked: false
        )
        journals.append(newJournal)
        dismiss()
    }
}

#Preview {
    ContentView()
}


