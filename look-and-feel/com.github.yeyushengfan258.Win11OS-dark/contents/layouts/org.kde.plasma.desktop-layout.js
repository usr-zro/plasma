var panel = new Panel();
var panelScreen = panel.screen;

panel.location = "bottom";
panel.alignment = "center";
panel.floating = true;
panel.hiding = "normal";

// height setup
panel.height = 2 * Math.floor(gridUnit * 2.25 / 2)

panel.addWidget("org.kde.plasma.panelspacer");

// AndromedaLauncher
var menu = panel.addWidget("AndromedaLauncher");
menu.currentConfigGroup = ["Shortcuts"];
menu.writeConfig("global", "Alt+F1");

menu.currentConfigGroup = ["General"];
menu.writeConfig("activationIndicator", "false");
menu.writeConfig("defaultPage", "1");
menu.writeConfig("isFloating", "true");
menu.writeConfig("launcherPosition", "1");
menu.writeConfig("launcherPositioning", "1");
menu.writeConfig("offsetPanel", "0");
menu.writeConfig("offsetScreenEdge", "0");
menu.writeConfig("pinnedPage", "0");
menu.writeConfig("useGlow", "false");
menu.writeConfig("useGreeting", "true");
menu.writeConfig("useIndicator", "false");

// Icon Manager
var taskBar = panel.addWidget("org.kde.plasma.icontasks");
taskBar.currentConfigGroup = ["General"];
taskBar.writeConfig("launchers", [
    "applications:org.kde.konsole.desktop",
    "preferred://filemanager",
    "preferred://browser"
]);

panel.addWidget("org.kde.plasma.panelspacer");

// Language / IME Panel Logic
var langIds = ["as","bn","bo","brx","doi","gu","hi","ja","kn","ko","kok","ks","lep","mai","ml","mni","mr","ne","or","pa","sa","sat","sd","si","ta","te","th","ur","vi","zh_CN","zh_TW"];

if (langIds.indexOf(languageId) != -1) {
    panel.addWidget("org.kde.plasma.kimpanel");
}

// System Tray
panel.addWidget("org.kde.plasma.systemtray");

// Digital Clock
var dClock = panel.addWidget("org.kde.plasma.digitalclock");
dClock.currentConfigGroup = ["Appearance"];
dClock.writeConfig("showDate", "true");
dClock.writeConfig("use24hFormat", "2");

// Show Desktop
panel.addWidget("org.kde.plasma.showdesktop");
