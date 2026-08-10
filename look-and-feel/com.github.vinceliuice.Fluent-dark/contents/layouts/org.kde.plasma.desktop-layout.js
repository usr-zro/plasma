var panel = new Panel();
var panelScreen = panel.screen;

panel.location = "bottom";
panel.alignment = "center";
panel.floating = false;
panel.hiding = "alwaysvisible";
panel.opacity="translucent";

// height setup
panel.height = 2 * Math.floor(gridUnit * 2.25 / 2)

// Kickoff (Start Menu)
var kickoff = panel.addWidget("org.kde.plasma.kickoff");
kickoff.currentConfigGroup = ["Shortcuts"];
kickoff.writeConfig("global", "Alt+F1");
kickoff.currentConfigGroup = ["General"];

// Icon Manager
var iconBar = panel.addWidget("org.kde.plasma.icontasks");
iconBar.currentConfigGroup = ["General"];
iconBar.writeConfig("launchers", [
    "applications:org.kde.konsole.desktop",
    "preferred://filemanager",
    "preferred://browser"
]);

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
dClock.writeConfig("showDate", true);
dClock.writeConfig("use24hFormat", "2");

// Show Desktop
panel.addWidget("org.kde.plasma.showdesktop");
