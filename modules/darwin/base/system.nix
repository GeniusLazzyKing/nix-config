# modules/darwin/base/system.nix — macOS 系统偏好（对齐 ryan4yin/nix-config 的 modules/darwin/system.nix）
# 说明：默认项只取“通用、低风险”的部分；键盘重映射等个人向的项不放这里。
{ ... }:

{
  # sudo 支持 Touch ID
  security.pam.services.sudo_local.touchIdAuth = true;

  system.defaults = {
    # 菜单栏时钟 24 小时制
    menuExtraClock.Show24Hour = true;

    # Dock
    dock = {
      autohide = true;
      show-recents = false;
      mru-spaces = false;
      expose-group-apps = true;
      # 触发角：左上 Mission Control、右上桌面、左下 App 窗口、右下锁屏
      wvous-tl-corner = 2;
      wvous-tr-corner = 4;
      wvous-bl-corner = 3;
      wvous-br-corner = 13;
    };

    # Finder
    finder = {
      _FXShowPosixPathInTitle = true;
      AppleShowAllExtensions = true;
      FXEnableExtensionChangeWarning = false;
      QuitMenuItem = true;
      ShowPathbar = true;
      ShowStatusBar = true;
    };

    # 触控板
    trackpad = {
      Clicking = true;
      TrackpadRightClick = true;
      TrackpadThreeFingerDrag = true;
    };

    # 全局
    NSGlobalDomain = {
      "com.apple.swipescrolldirection" = true;
      "com.apple.sound.beep.feedback" = 0;
      AppleInterfaceStyle = "Dark";
      AppleKeyboardUIMode = 3;
      ApplePressAndHoldEnabled = true;
      InitialKeyRepeat = 15;
      KeyRepeat = 3;
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
      NSNavPanelExpandedStateForSaveMode = true;
      NSNavPanelExpandedStateForSaveMode2 = true;
    };

    # nix-darwin 未直接覆盖的偏好
    CustomUserPreferences = {
      ".GlobalPreferences" = {
        AppleSpacesSwitchOnActivate = true;
      };
      NSGlobalDomain = {
        WebKitDeveloperExtras = true;
      };
      "com.apple.finder" = {
        AppleShowAllFiles = true;
        ShowExternalHardDrivesOnDesktop = true;
        ShowHardDrivesOnDesktop = true;
        ShowMountedServersOnDesktop = true;
        ShowRemovableMediaOnDesktop = true;
        _FXSortFoldersFirst = true;
        FXDefaultSearchScope = "SCcf";
      };
      "com.apple.desktopservices" = {
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };
      "com.apple.spaces" = {
        "spans-displays" = true;
      };
      "com.apple.screensaver" = {
        askForPassword = 1;
        askForPasswordDelay = 0;
      };
      "com.apple.screencapture" = {
        location = "~/Desktop";
        type = "png";
      };
    };

    # 登录窗口
    loginwindow = {
      GuestEnabled = false;
      SHOWFULLNAME = true;
    };
  };
}
