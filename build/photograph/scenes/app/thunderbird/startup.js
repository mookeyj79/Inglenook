// Runs inside Thunderbird at start, in the scene only: the recipe's install step
// sets up autoconfig to load this file when run.sh names it in INGLENOOK_TB_STARTUP.
// It enables the theme the recipe dropped into the profile, standing in for the
// README's last install steps (Add, and the theme is enabled), opens the Inbox in place
// of the account page, and selects the newest message, as a click on it would. It sets no color.
Services.obs.addObserver(function startScene() {
  Services.obs.removeObserver(startScene, "mail-startup-done");
  const { AddonManager } = ChromeUtils.importESModule("resource://gre/modules/AddonManager.sys.mjs");
  AddonManager.getAddonsByTypes(["theme"]).then(themes => {
    for (const theme of themes) {
      if (theme.scope == AddonManager.SCOPE_PROFILE && !theme.isActive) theme.enable();
    }
  });

  const { MailServices } = ChromeUtils.importESModule("resource:///modules/MailServices.sys.mjs");
  const inbox = MailServices.accounts.localFoldersServer.rootFolder.getChildNamed("Inbox");
  const win = Services.wm.getMostRecentWindow("mail:3pane");
  const openInbox = tries => {
    const pane = win.gTabmail?.currentAbout3Pane;
    if (pane?.folderPane?.getRowForFolder?.(inbox.URI)) {
      pane.displayFolder(inbox.URI);
      win.setTimeout(() => selectNewest(pane, 40), 250);
    } else if (tries > 0) win.setTimeout(() => openInbox(tries - 1), 250);
  };
  const selectNewest = (pane, tries) => {
    if (pane.threadTree?.view?.rowCount > 0) {
      pane.threadTree.selectedIndex = 0;
      pane.threadTree.table.body.focus();
    } else if (tries > 0) win.setTimeout(() => selectNewest(pane, tries - 1), 250);
  };
  openInbox(40);
}, "mail-startup-done");
