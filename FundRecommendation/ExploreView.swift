//
//  ExploreView.swift
//  FundRecommendation
//
//  Created by János Mucsi on 1/1/26.
//

import SwiftUI

struct Post: Codable, Identifiable, Hashable {
    let id: String
    let title: String
}

struct PostDetailView: View {
    let post: Post

    var body: some View {
        VStack(spacing: 20) {
            Text(post.title)
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Post ID: \(post.id)")
                .font(.title2)
                .foregroundStyle(.gray)
            Spacer()
        }
        .padding()
        .navigationTitle("Post \(post.id)")
    }
}

struct ExploreView: View {
    let header: String
    let subheader: String

    @State private var posts: [Post] = []
    @State private var isLoading = true
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            Group {
                if isLoading {
                    ProgressView("Loading...")
                } else if let error = errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                } else {
                    List(posts) { post in
                        NavigationLink(value: post) {
                            VStack(alignment: .leading) {
                                Text(post.title)
                                    .font(.headline)
                                Text("ID: \(post.id)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Foo...")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    VStack {
                        Text(header).font(.headline)
                        Text(subheader).font(.subheadline).foregroundColor(.gray)
                    }
                }
            }
            .navigationDestination(for: Post.self) { post in
                PostDetailView(post: post)
            }
        }
        .task {
            await fetchPosts()
        }
    }

    func fetchPosts() async {
        guard let url = URL(string: "http://localhost:3000/posts") else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            posts = try JSONDecoder().decode([Post].self, from: data)
            isLoading = false
        } catch {
            errorMessage = "Failed to load posts: \(error.localizedDescription)"
            isLoading = false
        }
    }
}

#Preview {
    ExploreView(header: "Preview Header", subheader: "Preview Subheader")
}
