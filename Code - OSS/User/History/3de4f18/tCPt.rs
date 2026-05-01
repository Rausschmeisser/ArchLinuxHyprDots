use gtk4::prelude::*;
use libadwaita as adw;
use adw::prelude::*;
use adw::Application;
use webkit2gtk::{WebView, WebViewExt};

const APP_ID: &str = "dev.local.mybrowser";

fn main() {
    // Adwaita muss vor GTK initialisiert werden
    adw::init().expect("Adwaita konnte nicht initialisiert werden");

    let app = Application::builder()
        .application_id(APP_ID)
        .build();

    app.connect_activate(build_ui);
    app.run();
}

fn build_ui(app: &Application) {
    let webview = WebView::new();
    webview.load_uri("https://example.com");

    let window = adw::ApplicationWindow::builder()
        .application(app)
        .title("My Browser")
        .default_width(1280)
        .default_height(800)
        .content(&webview)
        .build();

    window.present();
}