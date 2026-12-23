.class public final Lcom/igrs/fix/LogSanitizer;
.super Ljava/lang/Object;
.source "LogSanitizer.java"


# static fields
.field private static final BYTE_LIST:Ljava/util/regex/Pattern;

.field private static final HEX_DUMP:Ljava/util/regex/Pattern;

.field private static final JSON_BARE:Ljava/util/regex/Pattern;

.field private static final JSON_SECRET:Ljava/util/regex/Pattern;

.field private static final KEYS:Ljava/lang/String; = "(?:password|passwd|passphrase|pwd|psd|psk|preSharedKey)"

.field private static final KV_SECRET:Ljava/util/regex/Pattern;

.field private static final MAC:Ljava/util/regex/Pattern;

.field private static final UUID_TAIL:Ljava/util/regex/Pattern;

.field private static final WIFI_SECRET:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    const-string v0, "(\\\\?\"(?:password|passwd|passphrase|pwd|psd|psk|preSharedKey)\\\\?\"\\s*:\\s*\\\\?\").*?(\\\\?\"(?=\\s*(?:[,}\\]]|$))|$)"

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->JSON_SECRET:Ljava/util/regex/Pattern;

    .line 20
    const-string v0, "(\\\\?\"(?:password|passwd|passphrase|pwd|psd|psk|preSharedKey)\\\\?\"\\s*:\\s*)[^\\s\\\\\",}\\]]+"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->JSON_BARE:Ljava/util/regex/Pattern;

    .line 23
    nop

    .line 24
    const-string v0, "((?:pwdKey|(?:password|passwd|passphrase|pwd|psd|psk|preSharedKey))\\s*[=:]\\s*)[^\\s,\"}]+"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->KV_SECRET:Ljava/util/regex/Pattern;

    .line 27
    const-string v0, "(targetPsd:).*"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->WIFI_SECRET:Ljava/util/regex/Pattern;

    .line 32
    const-string v0, "(?<![0-9A-Za-z])(?:(?:[0-9A-Fa-f]{2}|\\*\\*|XX):){3,}([0-9A-Fa-f]{2})(?![0-9A-Za-z])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->MAC:Ljava/util/regex/Pattern;

    .line 35
    const-string v0, "(?<![0-9A-Za-z])[0-9A-Fa-f]{22,}(?![0-9A-Za-z])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->HEX_DUMP:Ljava/util/regex/Pattern;

    .line 36
    const-string v0, "\\[-?\\d{1,3}(?:, ?-?\\d{1,3}){3,}\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->BYTE_LIST:Ljava/util/regex/Pattern;

    .line 37
    const-string v0, "(-[0-9A-Fa-f]{4}-)[0-9A-Fa-f]{12}(?![0-9A-Za-z])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->UUID_TAIL:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    return-void
.end method

.method public static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 43
    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 47
    :cond_0
    nop

    .line 49
    :try_start_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 50
    const-string v1, "pw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "$1***"

    if-nez v1, :cond_2

    :try_start_1
    const-string v1, "pass"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "psd"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "psk"

    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "presharedkey"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, p0

    goto :goto_1

    .line 52
    :cond_2
    :goto_0
    sget-object v0, Lcom/igrs/fix/LogSanitizer;->JSON_SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v1, "$1***$2"

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 53
    sget-object v1, Lcom/igrs/fix/LogSanitizer;->JSON_BARE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 54
    sget-object v1, Lcom/igrs/fix/LogSanitizer;->WIFI_SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 55
    sget-object v1, Lcom/igrs/fix/LogSanitizer;->KV_SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 57
    :goto_1
    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_3

    sget-object v1, Lcom/igrs/fix/LogSanitizer;->MAC:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v1, "**:**:**:**:**:$1"

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 58
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x16

    if-lt v1, v3, :cond_4

    sget-object v1, Lcom/igrs/fix/LogSanitizer;->HEX_DUMP:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v1, "<hex>"

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 59
    :cond_4
    const-string v1, "ScanRecord"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 60
    sget-object v1, Lcom/igrs/fix/LogSanitizer;->BYTE_LIST:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v1, "[***]"

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 61
    sget-object v1, Lcom/igrs/fix/LogSanitizer;->UUID_TAIL:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    :cond_5
    return-object v0

    .line 64
    :catchall_0
    move-exception v0

    .line 65
    return-object p0

    .line 44
    :cond_6
    :goto_2
    return-object p0
.end method
