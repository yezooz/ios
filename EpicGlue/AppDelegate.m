//
//  AppDelegate.m
//  EpicGlue
//
//  Created by Marek on 05/03/2015.
//  Copyright (c) 2015 Only Epic Apps. All rights reserved.
//

#import <CocoaLumberjack/CocoaLumberjack.h>
#import <ECSlidingViewController/ECSlidingViewController.h>
#import "AppDelegate.h"
#import "RightMenuViewController.h"
#import "Settings.h"
#import "Amplitude.h"
#import "Analytics.h"
#import "ItemManager.h"
#import "SubscriptionManager.h"
#import "UserManager.h"
#import "User.h"

@interface AppDelegate ()

@end

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
//    UIStoryboard *storyboard = [UIStoryboard storyboardWithName:@"Main" bundle:nil];

    [[UINavigationBar appearance] setTintColor:[UIColor colorWithRed:0.137 green:0.347 blue:0.559 alpha:1.000]];
    
    
    
//    
//    UINavigationController *rootViewController = [storyboard instantiateInitialViewController];
//    RightMenuViewController *rightViewController = [storyboard instantiateViewControllerWithIdentifier:@"RightMenuViewController"];
//
//    if ([UIDevice currentDevice].userInterfaceIdiom == UIUserInterfaceIdiomPad) {
//        // For iPad Only...
//        _splitController = [[UISplitViewController alloc] init];
//        _splitController.viewControllers = [NSArray arrayWithObjects:rootViewController, rightViewController, nil];
//        if ([_splitController respondsToSelector:@selector(setPreferredDisplayMode:)])
//            _splitController.preferredDisplayMode = UISplitViewControllerDisplayModeAllVisible;
////        self.window.rootViewController = _splitController;
//    }
//    else {
//        // For iphone Only..
//        ECSlidingViewController *slidingController = [ECSlidingViewController slidingWithTopViewController:rootViewController];
//        slidingController.underRightViewController = rightViewController;
//        // configure anchored layout
//        //        slidingController.anchorRightPeekAmount  = 100;
//        slidingController.anchorLeftRevealAmount = 250;
//        [rootViewController.view addGestureRecognizer:slidingController.panGesture];
//
//        self.window.rootViewController = slidingController;
//    }

    // Initialize managers
    [ItemManager instance];
    [SubscriptionManager instance];
    UserManager *um = [UserManager instance];

    // Amplitude
    if ([um isLoggedIn]) {
        [[Amplitude instance] initializeApiKey:AnalyticsTokenAmplitude userId:um.user.username];

        [Analytics event:EVAppOpen];
    } else {
        [[Amplitude instance] initializeApiKey:AnalyticsTokenAmplitude];

        [Analytics event:EVAppOpenAnonymous];
    }

    [DDLog addLogger:[DDASLLogger sharedInstance]];
    [DDLog addLogger:[DDTTYLogger sharedInstance]];

    return YES;
}

- (void)applicationWillResignActive:(UIApplication *)application {
    // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
    // Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
    // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
    // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
}

- (void)applicationWillEnterForeground:(UIApplication *)application {
    // Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
    [Analytics event:EVAppReopen];
}

- (void)applicationDidBecomeActive:(UIApplication *)application {
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
}

- (void)applicationWillTerminate:(UIApplication *)application {
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    // Saves changes in the application's managed object context before the application terminates.
    [self saveContext];

    if ([[UserManager instance] isLoggedIn]) {
        [Analytics event:EVAppClose];
    } else {
        [Analytics event:EVAppCloseAnonymous];
    }
}

#pragma mark - Core Data stack

@synthesize managedObjectContext = _managedObjectContext;
@synthesize managedObjectModel = _managedObjectModel;
@synthesize persistentStoreCoordinator = _persistentStoreCoordinator;

- (NSURL *)applicationDocumentsDirectory {
    // The directory the application uses to store the Core Data store file. This code uses a directory named "OnlyEpicApps.EpicGlue" in the application's documents directory.
    return [[[NSFileManager defaultManager] URLsForDirectory:NSDocumentDirectory inDomains:NSUserDomainMask] lastObject];
}

- (NSManagedObjectModel *)managedObjectModel {
    // The managed object model for the application. It is a fatal error for the application not to be able to find and load its model.
    if (_managedObjectModel != nil) {
        return _managedObjectModel;
    }
    NSURL *modelURL = [[NSBundle mainBundle] URLForResource:@"EpicGlue" withExtension:@"momd"];
    _managedObjectModel = [[NSManagedObjectModel alloc] initWithContentsOfURL:modelURL];
    return _managedObjectModel;
}

- (NSPersistentStoreCoordinator *)persistentStoreCoordinator {
    // The persistent store coordinator for the application. This implementation creates and return a coordinator, having added the store for the application to it.
    if (_persistentStoreCoordinator != nil) {
        return _persistentStoreCoordinator;
    }

    // Create the coordinator and store

    _persistentStoreCoordinator = [[NSPersistentStoreCoordinator alloc] initWithManagedObjectModel:[self managedObjectModel]];
    NSURL *storeURL = [[self applicationDocumentsDirectory] URLByAppendingPathComponent:@"EpicGlue.sqlite"];
    NSError *error = nil;
    NSString *failureReason = @"There was an error creating or loading the application's saved data.";
    if (![_persistentStoreCoordinator addPersistentStoreWithType:NSSQLiteStoreType configuration:nil URL:storeURL options:nil error:&error]) {
        // Report any error we got.
        NSMutableDictionary *dict = [NSMutableDictionary dictionary];
        dict[NSLocalizedDescriptionKey] = @"Failed to initialize the application's saved data";
        dict[NSLocalizedFailureReasonErrorKey] = failureReason;
        dict[NSUnderlyingErrorKey] = error;
        error = [NSError errorWithDomain:@"YOUR_ERROR_DOMAIN" code:9999 userInfo:dict];
        // Replace this with code to handle the error appropriately.
        // abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
        DDLogInfo(@"Unresolved error %@, %@", error, [error userInfo]);
        abort();
    }

    return _persistentStoreCoordinator;
}

- (NSManagedObjectContext *)managedObjectContext {
    // Returns the managed object context for the application (which is already bound to the persistent store coordinator for the application.)
    if (_managedObjectContext != nil) {
        return _managedObjectContext;
    }

    NSPersistentStoreCoordinator *coordinator = [self persistentStoreCoordinator];
    if (!coordinator) {
        return nil;
    }
    _managedObjectContext = [[NSManagedObjectContext alloc] init];
    [_managedObjectContext setPersistentStoreCoordinator:coordinator];
    return _managedObjectContext;
}

#pragma mark - Core Data Saving support

- (void)saveContext {
    NSManagedObjectContext *managedObjectContext = self.managedObjectContext;
    if (managedObjectContext != nil) {
        NSError *error = nil;
        if ([managedObjectContext hasChanges] && ![managedObjectContext save:&error]) {
            // Replace this implementation with code to handle the error appropriately.
            // abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
            DDLogInfo(@"Unresolved error %@, %@", error, [error userInfo]);
            abort();
        }
    }
}

#pragma mark - UISplitViewController

//- (BOOL)splitViewController:(UISplitViewController *)splitViewController
//collapseSecondaryViewController:(UIViewController *)secondaryViewController
//  ontoPrimaryViewController:(UIViewController *)primaryViewController {
//
//    if ([secondaryViewController isKindOfClass:[UINavigationController class]]
//        && [[(UINavigationController *)secondaryViewController topViewController] isKindOfClass:[DetailViewController class]]
//        && ([(DetailViewController *)[(UINavigationController *)secondaryViewController topViewController] detailItem] == nil)) {
//
//        // Return YES to indicate that we have handled the collapse by doing nothing; the secondary controller will be discarded.
//        return YES;
//
//    } else {
//
//        return NO;
//
//    }
//}



@end
