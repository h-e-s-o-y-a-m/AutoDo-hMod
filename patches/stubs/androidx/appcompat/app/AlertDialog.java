package androidx.appcompat.app;
public class AlertDialog extends android.app.Dialog {
    public AlertDialog(android.content.Context c) { super(c); }
    public static class Builder {
        public Builder(android.content.Context c) {}
        public Builder setTitle(CharSequence t) { return this; }
        public Builder setSingleChoiceItems(CharSequence[] items, int checked, android.content.DialogInterface.OnClickListener l) { return this; }
        public AlertDialog show() { return null; }
    }
}
