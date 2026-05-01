use adw::prelude::*;
use adw::Application;
use gtk4 as gtk;
use webkit2gtk::WebView;

const APP_ID: &str = "dev.local.mybrowser";

fn main() {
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