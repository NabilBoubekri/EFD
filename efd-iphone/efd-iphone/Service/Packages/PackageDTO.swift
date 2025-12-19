//
//  PackageDTO.swift
//  efd-iphone
//
//  Created by ATTOUNGBRE Hallya on 15/12/2025.
//


import Foundation

struct PackageDTO: Decodable {
    let id: String
    let trackingId: String
    let status: String
    let weight: String?
    let clientId: String?
    let tour: TourStop?
    let createdAt: Date
    let updatedAt: Date
    let deliveryAddress: AddressDTO
}




struct TourStop: Decodable {
    let id: String
    let sequence: Int
    let plannedEta: Date?
    let completedAt: Date?
    let tour: Tour?
}

struct Tour: Decodable {
    let id: String
    let date: Date
    let status: String
    let courierId: String
}

struct Address: Decodable {
    let id: String
    let street: String
    let city: String
    let postalCode: String
    let country: String
    let lat: String?
    let lng: String?
}
    

    enum CodingKeys: String, CodingKey {
        case street, city, postalCode, lat, lng
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        street = try container.decode(String.self, forKey: .street)
        city = try container.decode(String.self, forKey: .city)
        postalCode = try container.decode(String.self, forKey: .postalCode)

        // lat peut être String ou Double
        if let latDouble = try? container.decode(Double.self, forKey: .lat) {
            lat = latDouble
        } else if let latString = try? container.decode(String.self, forKey: .lat),
                  let value = Double(latString) {
            lat = value
        } else {
            lat = nil
        }

        // lng peut être String ou Double
        if let lngDouble = try? container.decode(Double.self, forKey: .lng) {
            lng = lngDouble
        } else if let lngString = try? container.decode(String.self, forKey: .lng),
                  let value = Double(lngString) {
            lng = value
        } else {
            lng = nil
        }
    }
}


final class PackagesAPI {

    static func fetchPackages(completion: @escaping ([Delivery]) -> Void) {
        let url = URL(string: "https://nonresonant-sickeningly-tonie.ngrok-free.dev/packages")!

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data else { return }

            let dtos = try! JSONDecoder().decode([PackageDTO].self, from: data)

            let deliveries = dtos.map { Delivery(from: $0) }

            DispatchQueue.main.async {
                completion(deliveries)
            }
        }.resume()
    }

    static func deliver(trackingId: String, completion: @escaping () -> Void) {
        let url = URL(
            string: "https://nonresonant-sickeningly-tonie.ngrok-free.dev/packages/tracking/\(trackingId)/deliver"
        )!

        var request = URLRequest(url: url)
        request.httpMethod = "PATCH"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "photoUrl": "qr-scan",
            "lat": 48.8566,
            "lng": 2.3522,
            "notes": "Scan QR livreur"
        ]

        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        URLSession.shared.dataTask(with: request) { _, _, _ in
            DispatchQueue.main.async {
                completion()
            }
        }.resume()
    }

}
