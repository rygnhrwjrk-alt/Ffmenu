#import <UIKit/UIKit.h>
#import "MenuViewController.h"
#import "FFMenu.h"

static MenuViewController *gMenuVC = nil;
static UIWindow *gOverlayWindow = nil;

static void setupOverlayIfNeeded(void) {
    if (gOverlayWindow != nil) {
        return;
    }

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (gOverlayWindow != nil) {
            return;
        }
        UIWindowScene *activeScene = nil;
        for (UIScene *scene in [UIApplication sharedApplication].connectedScenes) {
            if ([scene isKindOfClass:[UIWindowScene class]] &&
                scene.activationState == UISceneActivationStateForegroundActive) {
                activeScene = (UIWindowScene *)scene;
                break;
            }
        }

        if (activeScene != nil) {
            gOverlayWindow = [[UIWindow alloc] initWithWindowScene:activeScene];
        } else {
            gOverlayWindow = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
        }

        gOverlayWindow.windowLevel = UIWindowLevelAlert + 1;
        gOverlayWindow.backgroundColor = [UIColor clearColor];
        gOverlayWindow.userInteractionEnabled = YES;

        gMenuVC = [[MenuViewController alloc] init];
        gOverlayWindow.rootViewController = gMenuVC;
        gOverlayWindow.hidden = NO;
    });
}

%ctor {
    setupOverlayIfNeeded();
}
