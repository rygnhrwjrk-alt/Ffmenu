#import "MenuViewController.h"
#import "FFMenu.h"

@implementation FFMenuConfig

+ (instancetype)sharedInstance {
    static FFMenuConfig *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[FFMenuConfig alloc] init];
        instance.overlayVisible = YES;
    });
    return instance;
}

@end

@interface MenuViewController ()
@property (nonatomic, strong) UIView *menuPanel;
@end

@implementation MenuViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];

    self.menuPanel = [[UIView alloc] initWithFrame:CGRectMake(24, 90, 260, 180)];
    self.menuPanel.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.85];
    self.menuPanel.layer.cornerRadius = 12.0;
    self.menuPanel.layer.borderWidth = 1.0;
    self.menuPanel.layer.borderColor = [UIColor cyanColor].CGColor;

    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(14, 12, 232, 24)];
    titleLabel.text = @"FFCheatMenu";
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.font = [UIFont boldSystemFontOfSize:16];
    [self.menuPanel addSubview:titleLabel];

    UISwitch *aimSwitch = [[UISwitch alloc] initWithFrame:CGRectMake(190, 52, 51, 31)];
    [aimSwitch addTarget:self action:@selector(aimChanged:) forControlEvents:UIControlEventValueChanged];
    [self.menuPanel addSubview:aimSwitch];

    UILabel *aimLabel = [[UILabel alloc] initWithFrame:CGRectMake(14, 56, 165, 24)];
    aimLabel.text = @"Aim Assist";
    aimLabel.textColor = [UIColor lightGrayColor];
    aimLabel.font = [UIFont systemFontOfSize:14];
    [self.menuPanel addSubview:aimLabel];

    [self.view addSubview:self.menuPanel];
}

- (void)aimChanged:(UISwitch *)sender {
    [FFMenuConfig sharedInstance].aimAssistEnabled = sender.isOn;
}

- (void)toggleMenu {
    BOOL nextHidden = !self.menuPanel.hidden;
    self.menuPanel.hidden = nextHidden;
}

@end
