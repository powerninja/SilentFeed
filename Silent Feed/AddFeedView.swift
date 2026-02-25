//
//  AddFeedView.swift
//  Silent Feed
//
//  Created by 小西琢斗 on 2026/02/24.
//

import SwiftUI

struct AddFeedView: View {
    @Environment(\.dismiss) var dismiss
    @State private var url = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("RSS URL", text: $url)
            }
            .navigationTitle("RSS追加")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("保存") {
                        print("保存: \(url)")
                        dismiss()
                    }
                }
            }
        }
    }
}
