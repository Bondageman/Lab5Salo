import Foundation
import Combine

@MainActor
final class BooksViewModel: ObservableObject {
    @Published var books: [Book] = []
    @Published var searchQuery: String = "swift"
    @Published var isLoading = false
    
    let service = NetworkService.shared
    
    func search() async {
        guard !searchQuery.isEmpty else { return }
        isLoading = true
        
        do {
            let result = try await service.searchBooks(query: searchQuery)
            self.books = result
        } catch {
            print("Error: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
}
