#include "debug.h"
#include "glib.h"
#include "window.h"
#include <gtk/gtk.h>
#include <stdio.h>

static void PrintTest(GtkWidget *widget, gpointer data) {
    (void)widget;
    const char *text = gtk_editable_get_text(GTK_EDITABLE(data));
    g_print("%s\n", text);
}

static void activate(GtkApplication *app, gpointer user_data) {
    (void)user_data;
    GtkWidget      *window;
    GtkWidget      *button;
    GtkWidget      *input;
    GtkWidget      *label;
    GtkCssProvider *provider = gtk_css_provider_new();
    GtkWidget      *box = gtk_box_new(GTK_ORIENTATION_VERTICAL, 8);

    Window          window_info = {500, 500, "cweather"};

    gtk_css_provider_load_from_path(provider, "css/style.css");
    gtk_style_context_add_provider_for_display(gdk_display_get_default(), GTK_STYLE_PROVIDER(provider),
                                               GTK_STYLE_PROVIDER_PRIORITY_APPLICATION);
    window = gtk_application_window_new(app);
    gtk_widget_add_css_class(window, "window");
    gtk_window_set_title(GTK_WINDOW(window), window_info.window_title);
    gtk_window_set_default_size(GTK_WINDOW(window), window_info.window_width, window_info.window_height);

    label = gtk_label_new("Enter the city name");
    gtk_widget_add_css_class(label, "srcLbl");
    gtk_widget_set_halign(label, GTK_ALIGN_CENTER);
    gtk_widget_set_valign(label, GTK_ALIGN_CENTER);
    gtk_box_append(GTK_BOX(box), label);

    input = gtk_text_new();
    gtk_widget_add_css_class(input, "srcFld");
    gtk_widget_set_halign(input, GTK_ALIGN_FILL);
    gtk_widget_set_valign(input, GTK_ALIGN_FILL);
    // gtk_widget_set_size_request(label, 150, 50);
    gtk_box_append(GTK_BOX(box), input);

    button = gtk_button_new_with_label("Click me!");
    gtk_widget_add_css_class(button, "srcBtn");
    gtk_widget_set_halign(button, GTK_ALIGN_CENTER);
    gtk_widget_set_valign(button, GTK_ALIGN_CENTER);
    gtk_box_append(GTK_BOX(box), button);

    g_signal_connect(button, "clicked", G_CALLBACK(PrintTest), input);
    gtk_window_set_child(GTK_WINDOW(window), box);

    gtk_window_present(GTK_WINDOW(window));
}

int main(int argc, char **argv) {
    GtkApplication *app;
    int             status;

    app = gtk_application_new("com.example.cweather", G_APPLICATION_DEFAULT_FLAGS);
    g_signal_connect(app, "activate", G_CALLBACK(activate), NULL);
    status = g_application_run(G_APPLICATION(app), argc, argv);
    g_object_unref(app);

    return status;
}
