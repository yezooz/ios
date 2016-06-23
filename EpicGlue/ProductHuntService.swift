//
// Created by Marek Mikuliszyn on 23/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct ProductHuntService: ConnectableService {
    let service: Service = ServiceType.ProductHunt
    let token: String
    let expiresIn: Int
    let scope: String
    let tokenType: String
    let user: Dictionary

    func processResponse(response: [String:String]) {
        self.token = response["access_token"]
        self.scope = response["scope"]
        self.tokenType = response["token_type"]

        let f = NSNumberFormatter()
        f.numberStyle = NSNumberFormatterDecimalStyle
        self.expiresIn = f.numberFromString(response["expires_in"])

        DDLogDebug("%@", object)
    }

    func authUrl() -> NSURL {
        let url = "https://api.producthunt.com/v1/oauth/authorize?client_id=\(self.clientId)&redirect_uri=\(self.callbackUrl)&response_type=code&scope=public+private"
        return NSURL(string: url)
    }

    func toPayload() -> [String:String] {
        return [
                "service": self.service,
                "username": self.user["username"],
                "user_id": self.user["id"],
                "token": self.token,
                "token_type": self.tokenType,
                "scope": self.scope,
//                "expiry_date": [[NSDateFormatter ISO8601] stringFromDate:expiryDate]
        ]
    }

    func clientId() -> String {
#if DEBUG
        return "4860891ff86ee932071e1a4c0baa6bfbcb99b377c0d4e6e7535dd02719e05de8";
#else
        return "95930b15327364434d9c5f1e0c58f38bf1ef397f56f84f415f9ecfe4e0934e54";
#endif
    }

    func clientSecret() -> String {
#if DEBUG
        return "37c646b2137ba823737eb8f1527eb59cfa5949b1cae5a686cf7bcb989df5a588";
#else
        return "2731295d17ae4b2b7e507d8fed13cf919c60cd739fda6194650fe31d9979f30f";
#endif
    }

    func accessTokenUrl() -> String {
        return NSURL(string: "https://api.producthunt.com/v1/oauth/token")
    }

    func callbackUrl() -> String {
        return "epicglue://product_hunt"
    }

    func getUserInfo(success: (ServiceUserInfo) -> Void) {
        let userInfo: ServiceUserInfo = ServiceUserInfo()
        userInfo.userId = self.user["id"]
        userInfo.username = self.user["username"]

        success(userInfo)
    }
}