#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface FFMenuConfig : NSObject

@property (nonatomic, assign) BOOL aimAssistEnabled;
@property (nonatomic, assign) BOOL speedBoostEnabled;
@property (nonatomic, assign) BOOL overlayVisible;

+ (instancetype)sharedInstance;

@end
