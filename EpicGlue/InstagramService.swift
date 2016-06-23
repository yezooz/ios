//
// Created by Marek Mikuliszyn on 23/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct InstagramService: ConnectableService {
    let service: Service = ServiceType.Instagram
    let token: String
    let user: [String:String]

    func processResponse(response: [String:String]) {
        let accessToken = response["access_token"] as! String

        var object = [String: String]
        for group: [String] in accessToken.componentsSeparatedByString("&") {
            let keyValue: [String] = group.componentsSeparatedByString("=")
            object[keyValue[0]] = keyValue[1]
        }

        self.token = object["oauth_token"]
        self.user = [
                "id": object["user"]["id"],
                "website": response["user"]["website"],
                "profile_picture": response["user"]["profile_picture"],
                "bio": response["user"]["bio"],
                "full_name": response["user"]["full_name"],
                "username": response["user"]["username"]
        ]

        DDLogDebug("%@", object)
    }

    func authUrl() -> NSURL {
        let url = "https://api.instagram.com/oauth/authorize?client_id=\(self.clientId)&redirect_uri=\(self.callbackUrl)&response_type=code"
        return NSURL(string: url)
    }

    func toPayload() -> [String:String] {
        return [
                "service": self.service,
                "username": self.user["username"],
                "user_id": self.user["id"],
                "token": self.token
        ]
    }

    func clientId() -> String {
#if DEBUG
        return "9fb281a3fc0b4fb383c1767e0623f671";
#else
        return "31eddad528cc4eed9e5cb2e79d0dff3e";
#endif
    }

    func clientSecret() -> String {
#if DEBUG
        return "269931ada8484bb39a51f961abb34ad9";
#else
        return "f62d65f310894b80964225c7783f7c88";
#endif
    }

    func accessTokenUrl() -> String {
        return NSURL(string: "https://api.instagram.com/oauth/access_token")
    }

    func callbackUrl() -> String {
        return "epicglue://instagram"
    }

    func getUserInfo(success: (ServiceUserInfo) -> Void) {
        let userInfo: ServiceUserInfo = ServiceUserInfo()
        userInfo.userId = self.user["id"]
        userInfo.username = self.user["username"]

        success(userInfo)
    }
}