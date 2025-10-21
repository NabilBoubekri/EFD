

import Foundation

enum UsersRole: String, Codable {
    case admin = "admin"
    case livreur = "livreur"
}

class Users: Codable{
    var id: Int
    var username: String
    var password: String
    var role: UsersRole
    
    init(id: Int, username: String, role: UsersRole){
        self.id = id
        self.username = username
        self.password = ""
        self.role = role
    }
}

class AdminUser: Users {
    
    var permissions: [String]
    
    init(id: Int, username: String, permissions: [String]) {
        self.permissions = permissions
        super.init(id: id, username: username, role: .admin)
    }
    required init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.permissions = try container.decode([String].self, forKey: .permissions)
            try super.init(from: decoder)
        }

        private enum CodingKeys: String, CodingKey {
            case permissions
        }
}

class LivreurUser: Users {
    var assignatedPlanning: [String]
    init(id: Int, username: String, assignatedPlanning: [String]){
        
    self.assignatedPlanning = assignatedPlanning
    super.init(id: id, username: username, role: .livreur)
}
    required init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.assignatedPlanning = try container.decode([String].self, forKey: .assignatedPlanning)
            try super.init(from: decoder)
        }

        private enum CodingKeys: String, CodingKey {
            case assignatedPlanning
        }
}
