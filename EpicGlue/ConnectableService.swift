//
// Created by Marek Mikuliszyn on 23/06/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

import Foundation

// TODO: That entire Services module seems off, not really thought-through
protocol ConnectableService {
    var token: String { get set }
    var user: User { get set }
    optional var clientId: String { get }
    optional var clientSecret: String { get }
    optional var tokenType: String { get }
    optional var scope: String { get }
    optional var expiresIn: Int { get }
    optional var callbackUrl: NSURL { get }
    optional var accessTokenUrl: NSURL { get }
    optional var refreshToken: NSURL { get set }

    func name() -> String
    func authUrl() -> NSURL

    func processResponse(response: [String:AnyObject])

    func toPayload() -> [String:AnyObject]
    func getUserInfo(success: (ServiceUserInfo) -> Void)

    // ???
    func getLists()
    func getCounters()

    // ???
    func subscribeTo(source: Source)
    func subscribeTo(source: Source, value: String)
    func subscribeTo(source: Source, value: String, profile: UserServiceProfile)

    // ???
    func connect(service: ConnectableService)
    func disconnect(service: ConnectableService)
}