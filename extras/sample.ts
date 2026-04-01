// Belafonte: A warm, muted color theme
import { resolve, join } from "node:path";

interface ThemeConfig {
  variant: "auto" | "dark" | "light";
  transparent: boolean;
  terminalColors: boolean;
}

const DEFAULT_CONFIG: ThemeConfig = {
  variant: "auto",
  transparent: false,
  terminalColors: true,
};

class ThemeManager {
  private config: ThemeConfig;
  private loaded = false;

  constructor(opts?: Partial<ThemeConfig>) {
    this.config = { ...DEFAULT_CONFIG, ...opts };
  }

  async load(palette: Record<string, string>): Promise<boolean> {
    const variant =
      this.config.variant === "auto" ? "dark" : this.config.variant;
    const colors = palette[variant] ?? {};

    for (const [group, value] of Object.entries(colors)) {
      if (typeof value === "string" && value.length > 0) {
        this.applyHighlight(group, value);
      }
    }

    this.loaded = true;
    return this.loaded;
  }

  private applyHighlight(group: string, color: string): void {
    const hex = color.startsWith("#") ? color : `#${color}`;
    console.log(`Setting ${group} to ${hex}`);
  }
}

export { ThemeManager, type ThemeConfig };
