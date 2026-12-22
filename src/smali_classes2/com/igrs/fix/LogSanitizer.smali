.class public final Lcom/igrs/fix/LogSanitizer;
.super Ljava/lang/Object;
.source "LogSanitizer.java"


# static fields
.field private static final JSON_BARE:Ljava/util/regex/Pattern;

.field private static final JSON_SECRET:Ljava/util/regex/Pattern;

.field private static final KEYS:Ljava/lang/String; = "(?:password|passwd|passphrase|pwd)"

.field private static final KV_SECRET:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    const-string v0, "(\\\\?\"(?:password|passwd|passphrase|pwd)\\\\?\"\\s*:\\s*\\\\?\").*?(\\\\?\"(?=\\s*(?:[,}\\]]|$))|$)"

    const/16 v1, 0xa

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->JSON_SECRET:Ljava/util/regex/Pattern;

    .line 19
    const-string v0, "(\\\\?\"(?:password|passwd|passphrase|pwd)\\\\?\"\\s*:\\s*)[^\\s\\\\\",}\\]]+"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->JSON_BARE:Ljava/util/regex/Pattern;

    .line 22
    nop

    .line 23
    const-string v0, "((?:pwdKey|(?:password|passwd|passphrase|pwd))\\s*[=:]\\s*)[^\\s,\"}]+"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogSanitizer;->KV_SECRET:Ljava/util/regex/Pattern;

    .line 22
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method public static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 29
    const-string v0, "$1***"

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 34
    const-string v2, "pw"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_1

    const-string v2, "pass"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_1

    .line 35
    return-object p0

    .line 38
    :cond_1
    :try_start_0
    sget-object v1, Lcom/igrs/fix/LogSanitizer;->JSON_SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    const-string v2, "$1***$2"

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 39
    sget-object v2, Lcom/igrs/fix/LogSanitizer;->JSON_BARE:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 40
    sget-object v2, Lcom/igrs/fix/LogSanitizer;->KV_SECRET:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 41
    :catchall_0
    move-exception v0

    .line 42
    return-object p0

    .line 30
    :cond_2
    :goto_0
    return-object p0
.end method
