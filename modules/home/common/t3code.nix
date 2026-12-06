{ pkgs, ... }:
{
  programs.t3code = {
    enable = true;
    package = pkgs.t3code;
    # Keep settings editable in the UI; Home Manager deep-merges declared values on activation.
    mutableUserSettings = true;
    mutableClientSettings = true;

    userSettings = {
      defaultTheme = "iris";
      projectSettingsFolded = true;
      enableAgentDeviceAccess = true;
      enableDeviceSupport = true;
      idleCompaction = "onReturn";

      providerInstances = {
        antigravity = {
          driver = "antigravity";
          displayName = "Antigravity";
          enabled = true;
          config = {
            binaryPath = "agy";
          };
        };
        claudeAgent = {
          driver = "claudeAgent";
          enabled = true;
        };
        codex = {
          driver = "codex";
          enabled = true;
        };
      };
    };

    clientSettings = {
      language = "zh";
      notificationMode = "off";
      inAppNotificationsEnabled = false;

      appearanceContrast = 100;
      panelAnimationDurationMs = 0;
      glassOpacity = 80;
      chatWidth = "comfortable";
      effortDisplay = "label";
      environmentIdentificationMode = "artwork";

      fontSizeInterface = 16;
      fontSizePrompt = 14;
      fontSizeCode = 13;
      fontSizeTerminal = 12;
      fontSmoothing = true;
      wordWrap = true;
      mathRenderingEnabled = false;

      boringSidebarEnabled = true;
      boringSidebarMultilineRows = false;
      sidebarWorkingShelfEnabled = true;
      sidebarProjectGroupingMode = "repository";
      sidebarProjectSortOrder = "updated_at";
      sidebarThreadSortOrder = "updated_at";
      proactivePanelsEnabled = false;
      toolCallVisibility = "showAll";
      threadDetailsUsageEnabled = false;
      timestampFormat = "locale";

      diffColorScheme = "red-green";
      diffFilesCollapsed = true;
      diffIgnoreWhitespace = true;
      diffLayout = "split";

      composerRichTextEnabled = true;
      persistComposerContextStrip = false;
      sendShortcut = "enter";
      followUpBehavior = "steer";
      showSkillsInSlashMenu = true;
      pullRequestLinksOpenInApp = true;

      confirmQuit = "hold";
      confirmThreadArchive = false;
      confirmThreadDelete = true;
      confirmThreadUnpin = false;

      browserAutoShowFloatingPreview = true;
      browserLinkTarget = "system";
      snapShotEnabled = false;
    };
  };

  home.sessionVariables = {
    T3CODE_TELEMETRY_ENABLED = "false";
    T3CODE_OTEL_SDK_DISABLED = "true";
  };
}
