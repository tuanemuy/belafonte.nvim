// Belafonte: A warm, muted color theme
use std::collections::HashMap;

#[derive(Debug, Clone)]
pub enum Variant {
    Auto,
    Dark,
    Light,
}

#[derive(Debug, Clone)]
pub struct ThemeConfig {
    pub variant: Variant,
    pub transparent: bool,
    pub terminal_colors: bool,
}

impl Default for ThemeConfig {
    fn default() -> Self {
        Self {
            variant: Variant::Auto,
            transparent: false,
            terminal_colors: true,
        }
    }
}

pub struct ThemeManager {
    config: ThemeConfig,
    loaded: bool,
}

impl ThemeManager {
    pub fn new(config: ThemeConfig) -> Self {
        Self {
            config,
            loaded: false,
        }
    }

    pub fn load(&mut self, palette: &HashMap<String, String>) -> bool {
        let variant = match &self.config.variant {
            Variant::Auto => "dark",
            Variant::Dark => "dark",
            Variant::Light => "light",
        };

        for (group, color) in palette.iter() {
            if !color.is_empty() {
                let hex = if color.starts_with('#') {
                    color.to_owned()
                } else {
                    format!("#{}", color)
                };
                println!("Setting {} to {}", group, hex);
            }
        }

        self.loaded = true;
        self.loaded
    }
}
