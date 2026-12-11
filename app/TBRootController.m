#import "TBRootController.h"
#import "TBThemeListController.h"
#import "TBSettingsController.h"
#import "TBStatusController.h"
#import "TBGlass.h"
#import "TBToast.h"

@interface TBRootController () <UITabBarControllerDelegate>
@end

@implementation TBRootController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.delegate = self;
    self.view.backgroundColor = [UIColor clearColor];

    TBThemeListController *themes = [[TBThemeListController alloc] initWithStyle:UITableViewStyleInsetGrouped];
    UINavigationController *nav1 = [[UINavigationController alloc] initWithRootViewController:themes];
    nav1.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"主题"
                                                    image:[UIImage systemImageNamed:@"square.grid.2x2.fill"]
                                                      tag:0];

    TBSettingsController *settings = [[TBSettingsController alloc] initWithStyle:UITableViewStyleInsetGrouped];
    UINavigationController *nav2 = [[UINavigationController alloc] initWithRootViewController:settings];
    nav2.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"设置"
                                                    image:[UIImage systemImageNamed:@"slider.horizontal.3"]
                                                      tag:1];

    TBStatusController *status = [[TBStatusController alloc] init];
    UINavigationController *nav3 = [[UINavigationController alloc] initWithRootViewController:status];
    nav3.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"状态"
                                                    image:[UIImage systemImageNamed:@"waveform.path.ecg"]
                                                      tag:2];

    // 导航栏全透明，磨砂从 window 透上来
    UINavigationBarAppearance *ap = [[UINavigationBarAppearance alloc] init];
    [ap configureWithTransparentBackground];
    ap.backgroundColor = [UIColor clearColor];
    ap.shadowColor = [UIColor clearColor];
    for (UINavigationController *nav in @[nav1, nav2, nav3]) {
        nav.navigationBar.standardAppearance = ap;
        nav.navigationBar.scrollEdgeAppearance = ap;
        nav.navigationBar.compactAppearance = ap;
        nav.navigationBar.translucent = YES;
        nav.view.backgroundColor = [UIColor clearColor];
        TBAttachFrostContainer(nav.view);
    }

    // 使用 iOS 系统原生底栏外观
    UITabBarAppearance *tabAp = [[UITabBarAppearance alloc] init];
    [tabAp configureWithDefaultBackground];
    self.tabBar.standardAppearance = tabAp;
    if (@available(iOS 15.0, *)) {
        self.tabBar.scrollEdgeAppearance = tabAp;
    }
    self.tabBar.translucent = YES;

    self.viewControllers = @[nav1, nav2, nav3];
}

#pragma mark - UITabBarControllerDelegate

- (void)tabBarController:(UITabBarController *)tabBarController didSelectViewController:(UIViewController *)viewController {
    (void)tabBarController;
    (void)viewController;
    [TBToast dismissNow];
}

@end
