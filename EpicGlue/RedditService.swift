//
// Created by Marek Mikuliszyn on 23/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

struct RedditService: ConnectableService {
    let service: Service = ServiceType.Reddit
    let token: String
    let expiresIn: Int
    let scope: String
    let tokenType: String
    let user: Dictionary

    func processResponse(response: [String:String]) {
        self.token = response["access_token"]
        self.refreshToken = response["refresh_token"]
        self.tokenType = response["token_type"]
        self.scope = response["scope"]

        let f = NSNumberFormatter()
        f.numberStyle = NSNumberFormatterDecimalStyle
        self.expiresIn = f.numberFromString(response["expires_in"])

        DDLogDebug("%@", object)
    }

    func authUrl() -> NSURL {
        let url = "https://www.reddit.com/api/v1/authorize?client_id=\(self.clientId)&redirect_uri=\(self.callbackUrl)&response_type=code&state=eg&duration=permanent&scope=identity+mysubreddits+history+vote"
        return NSURL(string: url)
    }

    func toPayload() -> [String:String] {
        return [
                "service": self.service,
                "username": self.user["username"],
                "user_id": self.user["id"],
                "token": self.token,
                "token_refresh": self.refreshToken,
                "scope": self.scope,
//                "expiry_date": [[NSDateFormatter ISO8601] stringFromDate:expiryDate]
        ]
    }

    func clientId() -> String {
#if DEBUG
        return "Pmnsdh1MM6Ds7g";
#else
        return "I9dGOuAyo-tQgw";
#endif
    }

    func clientSecret() -> String {
#if DEBUG
        return "";
#else
        return "";
#endif
    }

    func accessTokenUrl() -> String {
        return NSURL(string: "https://www.reddit.com/api/v1/access_token")
    }

    func callbackUrl() -> String {
        return "epicglue://reddit"
    }

    func getUserInfo(success: (ServiceUserInfo) -> Void) {
//        AFHTTPRequestOperationManager *api = [AFHTTPRequestOperationManager manager];
//        [api.requestSerializer setValue:[NSString stringWithFormat:@"bearer %@", self.token] forHTTPHeaderField:@"Authorization"];
//        [api.requestSerializer setValue:@"EpicGlue DEV" forHTTPHeaderField:@"User-Agent"];
//
//        [api  GET:@"https://oauth.reddit.com/api/v1/me" parameters:nil success:^(AFHTTPRequestOperation *operation, NSDictionary *responseObject) {
//            ServiceUserInfo *userInfo = [[ServiceUserInfo alloc] init];
//
//            // TEMP
//            userInfo.userId = responseObject[@"id"];
//            userInfo.username = responseObject[@"name"];
//            self.user = @{
//                @"id" : userInfo.userId,
//                @"username" : userInfo.username
//            };
//
//            success(userInfo);
//        } failure:^(AFHTTPRequestOperation *operation, NSError *error) {
//            DDLogInfo(@"failed %@", error.localizedDescription);
//        }];
    }
}