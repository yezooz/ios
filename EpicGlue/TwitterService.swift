//
// Created by Marek Mikuliszyn on 22/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct TwitterService: ConnectableService {
    let service: Service = ServiceType.Twitter
    let token: String
    let tokenSecret: String
    let xAuthExpires: String?
    let user: [String:String]

    func processResponse(response: [String:String]) {
        let accessToken = response["access_token"] as! String

        var object = [String: String]
        for group: [String] in accessToken.componentsSeparatedByString("&") {
            let keyValue: [String] = group.componentsSeparatedByString("=")
            object[keyValue[0]] = keyValue[1]
        }

        self.token = object["oauth_token"]
        self.tokenSecret = object["oauth_token_secret"]
        self.xAuthExpires = object["x_auth_expires"]
        self.user = [
                "id": object["user_id"],
                "username": object["screen_name"]
        ]

        DDLogDebug("%@", object)
    }

    func authUrl() -> NSURL {
        let url = "https://api.twitter.com/oauth/request_token?oauth_callback=\(self.callbackUrl())"
        return NSURL(string: url)
    }

    func toPayload() -> [String:String] {
        return [
                "service": self.service,
                "username": self.user["username"],
                "user_id": self.user["id"],
                "token": self.token,
                "token_secret": self.tokenSecret,
        ]
    }

    func clientId() -> String {
#if DEBUG
        return "eVgB2VmLwKZnGLZ4BgEH0mZta";
#else
        return "YaPufDcj2x1XE8AcRCYJnIWNh";
#endif
    }

    func clientSecret() -> String {
#if DEBUG
        return "rE84LmfT3hRemy9PTaMHP1zJyAtKYrno64xpuSBhmCBvnEjzNM";
#else
        return "lmzmU35hA6XwDdwkZjdFT5PazmSiT0YscPJB5s2D1B2eZP6yaC";
#endif
    }

    func callbackUrl() -> String {
        return "epicglue://twitter"
    }

    func getUserInfo(success: (ServiceUserInfo) -> Void) {
        let userInfo: ServiceUserInfo = ServiceUserInfo()
        userInfo.userId = self.user["id"]
        userInfo.username = self.user["username"]

        success(userInfo)
    }
}