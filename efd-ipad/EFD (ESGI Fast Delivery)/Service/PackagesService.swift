//
//  PackagesService.swift
//  EFD (ESGI Fast Delivery)
//
//  Created by ATTOUNGBRE Hallya on 18/12/2025.
//


import Foundation

final class PackagesService {

    static let shared = PackagesService()
    private init() {}

    private var accessToken: String? {
        UserDefaults.standard.string(forKey: "access_token")
    }

    func fetchAllPackages() async throws -> [Package] {

        guard let token = accessToken else {
            throw URLError(.userAuthenticationRequired)
        }

        let url = URL(string: "\(APIConfig.baseURL)/packages")!
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        if http.statusCode == 401 {
            throw URLError(.userAuthenticationRequired)
        }

        guard (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
       // print("liste package service:",String(validating: data, as: UTF8.self)!)

        return try JSONDecoder.iso8601WithMilliseconds.decode([Package].self, from: data)
        
    }
    
    
    func createPackage(
        trackingId: String,
        weight: String,
        status: PackageStatus,
        pickupAddress: CreateAddress,
        deliveryAddress: CreateAddress
    ) async throws {

        guard let token = UserDefaults.standard.string(forKey: "access_token") else {
            throw URLError(.userAuthenticationRequired)
        }

        let url = URL(string: "\(APIConfig.baseURL)/packages")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        //convertir weight !!
        
        let weightValue: Double = Double(weight)!

        let body: [String: Any] = [
                "trackingId": trackingId.isEmpty ? nil : trackingId,
                "weight": weightValue,
                "status": status.rawValue,
                "pickupAddress": [
                    "street": pickupAddress.street,
                    "city": pickupAddress.city,
                    "postalCode": pickupAddress.postalCode,
                    "country": pickupAddress.country
                ],
                "deliveryAddress": [
                    "street": deliveryAddress.street,
                    "city": deliveryAddress.city,
                    "postalCode": deliveryAddress.postalCode,
                    "country": deliveryAddress.country
                ]
            ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (_, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            
            print("error:\(response)")
            throw URLError(.badServerResponse)
            
        }
        
        print("package créé")
    }
    
    
    func updatePackageStatus(
        packageId: String,
        status: PackageStatus
    ) async throws {

        guard let token = UserDefaults.standard.string(forKey: "access_token") else {
            throw URLError(.userAuthenticationRequired)
        }

        let url = URL(string: "\(APIConfig.baseURL)/packages/\(packageId)")!
        var request = URLRequest(url: url)
        request.httpMethod = "PATCH"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = [
            "status": status.rawValue
        ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (_, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
    }
    
    
    func deletePackage(packageId: String) async throws {

        guard let token = UserDefaults.standard.string(forKey: "access_token") else {
            throw URLError(.userAuthenticationRequired)
        }

        let url = URL(string: "\(APIConfig.baseURL)/packages/\(packageId)")!
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let (_, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
    }



}
