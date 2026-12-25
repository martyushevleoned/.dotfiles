static char *font = "JetBrainsMono Nerd Font Mono:pixelsize=14:antialias=true";
static int borderpx = 0;
static float cwscale = 1.0;
static float chscale = 1.0;
static char *shell = "/home/leoned/.local/bin/fish";

/* One Dark */
static const char *colorname[] = {
	"#282c34", "#e06c75", "#98c379", "#e5c07b",
	"#61afef", "#c678dd", "#56b6c2", "#abb2bf",
	"#5c6370", "#e06c75", "#98c379", "#e5c07b",
	"#61afef", "#c678dd", "#56b6c2", "#ffffff",

	[256] = "#61afef", /* cursor */
	[257] = "#282c34", /* reverse cursor */
	[258] = "#abb2bf", /* foreground */
	[259] = "#282c34", /* background */
};

#define FULLSCREEN_KEY XK_F11
