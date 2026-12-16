#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

// Stage 0: verify that the tweak is injected into TikTok only.
// UI behavior will be added after inspecting the exact TikTok IPA/build,
// because changing idiom/traits globally without knowing TikTok's layout
// implementation can break navigation, profile, inbox and settings screens.

%ctor {
    @autoreleasepool {
        NSString *bundleID = NSBundle.mainBundle.bundleIdentifier ?: @"unknown";
        if ([bundleID isEqualToString:@"com.ss.iphone.ugc.Ame"]) {
            NSLog(@"[TikTok-iPhone-UI] Diagnostic bootstrap loaded in TikTok. UIKit idiom: %ld",
                  (long)UIDevice.currentDevice.userInterfaceIdiom);
        }
    }
}
