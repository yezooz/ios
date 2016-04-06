//
// Created by Marek Mikuliszyn on 04/04/16.
// Copyright (c) 2016 Only Epic Apps. All rights reserved.
//

#import "TwitterService.h"
#import "Constants.h"


@implementation TwitterService

+ (NSString *)name {
    return Twitter;
}

- (NSURL *)authUrl {
    NSString *baseUrl = @"https://api.twitter.com/oauth/request_token";
    NSString *url = [NSString stringWithFormat:@"%@?oauth_callback=%@", baseUrl, [self callbackUrl]];
    return [NSURL URLWithString:url];
}

//- (NSString *)authorizationString {
////    OAuth oauth_consumer_key="eVgB2VmLwKZnGLZ4BgEH0mZta", oauth_nonce="fb8e063e339373a363acfca3b7c4bcd6", oauth_signature="y2b2HIf7CnmBttBWw2mTXOxjT%2B8%3D", oauth_signature_method="HMAC-SHA1", oauth_timestamp="1459973738", oauth_token="74512696-LOhaA3X53BprHFC0OhrtsmxZGrzJHcDJCW4ymYWPd", oauth_version="1.0"
//    NSDictionary *params = @{
//            @"oauth_consumer_key": [self clientId],
//            @"oauth_nonce": [self generateNonce],
//            @"oauth_signature": @"",
//            @"oauth_signature_method": @"HMAC-SHA1",
//            @"oauth_timestamp": @"1459973738",
//            @"oauth_token": @"74512696-LOhaA3X53BprHFC0OhrtsmxZGrzJHcDJCW4ymYWPd",
//            @"oauth_version": @"1.0"
//    };
//}

- (NSString *)generateNonce {
    CFUUIDRef theUUID = CFUUIDCreate(NULL);
    CFStringRef string = CFUUIDCreateString(NULL, theUUID);
    CFRelease(theUUID);
    return (__bridge NSString *) string;
}

- (void)processResponse:(NSDictionary *)response {

}

- (NSString *)clientId {
#ifdef DEBUG
    return @"eVgB2VmLwKZnGLZ4BgEH0mZta";
#else
    return @"YaPufDcj2x1XE8AcRCYJnIWNh";
#endif
}

- (NSString *)clientSecret {
#ifdef DEBUG
    return @"rE84LmfT3hRemy9PTaMHP1zJyAtKYrno64xpuSBhmCBvnEjzNM";
#else
    return @"lmzmU35hA6XwDdwkZjdFT5PazmSiT0YscPJB5s2D1B2eZP6yaC";
#endif
}

- (NSString *)callbackUrl {
    return @"epicglue://twitter";
}

@end