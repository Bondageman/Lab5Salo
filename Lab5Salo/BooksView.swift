//
//  BooksView.swift
//  Lab5Salo
//
//  Created by ІПЗ-31/1 on 14.11.2025.
//

import SwiftUI

struct BooksView: View {
    @StateObject private var vm = BooksViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    TextField("Enter book title", text: $vm.searchQuery)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button("Search") {
                        Task { await vm.search() }
                    }
                }
                .padding()
                
                if vm.isLoading {
                    ProgressView()
                }
                
                List(vm.books) { book in
                    NavigationLink(destination: BookDetailView(book: book)) {
                        VStack(alignment: .leading) {
                            Text(book.title ?? "No Title")
                                .font(.headline)
                            Text(book.author_name?.joined(separator: ", ") ?? "Unknown author")
                                .font(.subheadline)
                            Text("Year: \(book.first_publish_year ?? 0)")
                                .font(.caption)
                        }
                    }
                }
            }
            .navigationTitle("OpenLibrary Search")
            .task {
                await vm.search()
            }
        }
    }
}

#Preview {
    BooksView()
}
