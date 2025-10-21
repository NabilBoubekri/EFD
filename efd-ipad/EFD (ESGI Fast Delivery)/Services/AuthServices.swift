
import Foundation

class AuthServices{
    static let shared = AuthServices()
    private init() {}
    
    struct LoginResponse: Codable {
        let id: Int
        let username: String
        let role: String
        let accessToken: String
    }
    func login(username: String, password: String, completion: @escaping (Result<Users, Error>) -> Void){
        // À faire, affichage mock temporaire
        DispatchQueue.global().asyncAfter(deadline: .now() + 1) {
            if username == "admin" && password == "admin123" {
                let admin = AdminUser(id: 1, username: "admin", permissions: ["manage_livreurs", "assign_tournees"])
                              completion(.success(admin))
                          } else if username == "livreur" && password == "livreur123" {
                              let livreur = LivreurUser(id: 2, username: "livreur", assignatedPlanning: ["Tournee M", "Tournee A"])
                              completion(.success(livreur))
                          } else {
                              let error = NSError(domain: "", code: 401, userInfo: [NSLocalizedDescriptionKey: "Identifiants incorrects"])
                              completion(.failure(error))
                          }
        }
        }
    }
