//
//  ContentView.swift
//  efd-client
//
//  Created by Nabil Boubekri on 26/11/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .task {
          let client = ApiClient(endpoint: Endpoint(method: .GET, path: ""))

                  do {
                      let result: [Messsage] = try await client.fetchData()
                      print(result)
                  } catch {
                      print(error)
                  }
        }
    }
    }

#Preview {
    ContentView()
}

struct Messsage: Decodable {
  let message: String
}
