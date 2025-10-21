import Foundation

final class SessionManager {
    
    static let shared = SessionManager()
    private init() {}
    
    private let tokenKey = "accessToken"
    private let userRoleKey = "userRole"
    private let usernameKey = "username"
    
    var currentUser: Users?
    var accessToken: String? {
        get {
            UserDefaults.standard.string(forKey: tokenKey)
        }
        set {
            UserDefaults.standard.setValue(newValue, forKey: tokenKey)
        }
    }
    
    func saveSession(user: Users, token: String) {
        self.currentUser = user
        self.accessToken = token
        
        UserDefaults.standard.setValue(user.username, forKey: usernameKey)
        UserDefaults.standard.setValue(user.role.rawValue, forKey: userRoleKey)
    }
    
    func loadSession() {
        guard let username = UserDefaults.standard.string(forKey: usernameKey),
              let roleString = UserDefaults.standard.string(forKey: userRoleKey),
              let role = UsersRole(rawValue: roleString) else {
            return
        }
        
        if role == .admin {
            currentUser = AdminUser(id: 0, username: username, permissions: [])
        } else {
            currentUser = LivreurUser(id: 0, username: username, assignatedPlanning: [])
        }
    }
    
    func logout() {
        currentUser = nil
        accessToken = nil
        
        UserDefaults.standard.removeObject(forKey: tokenKey)
        UserDefaults.standard.removeObject(forKey: usernameKey)
        UserDefaults.standard.removeObject(forKey: userRoleKey)
    }
}
