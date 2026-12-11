Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0410C606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=n2t63+eF
Received: from list by lists.xenproject.org with outflank-mailman.1524918.1710997 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7X4-0008Aa-7x; Fri, 11 Dec 2026 20:47:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524918.1710997; Fri, 11 Dec 2026 20:47:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7X4-0008AT-4x; Fri, 11 Dec 2026 20:47:58 +0000
Received: by outflank-mailman (input) for mailman id 1524918;
 Fri, 11 Dec 2026 20:47:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xc7X3-00089C-AI
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 20:47:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc7X2-005iNm-Nb
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:47:56 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1c6123-2eae-0a2a0a5409dd-0a2a450580d2-26
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 21:47:56 +0100
Received: from [79.135.106.102] (helo=mail-106102.protonmail.ch)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1c617c-4cb1-0a2a45050019-4f876a66b121-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 21:47:56 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797022075; x=1797281275;
	bh=VPUogd32E0Pza/hQdbDMk509V0a+AM3qNENACJaQfD4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=n2t63+eFvjf+dUhVlLyq4o4+rCyxibfnwvod81Kw9C9cCxCyQOSMiP4/1oS3LWa55
	 sz+tYe+q3QLD+7nWaHOKCNg2btkH37m+sYzbwZbBYxxu/T1lnUo0zPml2GqV0WiY50
	 o1e25WJIGUV+Fk0R+FNb26yyWtHQ4nMgrCxRLBqBF85TfiCJHMWa+t/dGkzNzkpgSY
	 GWQj0yDvM6E1l/uKOLypjWM7rRIaV0xgIQc6N9IrMy4cydby83zAcpr+urp/bINp2/
	 7ajoJEIqeaPGEG7lHKttzIuUfSetcqM08WrkSQ6zWnQWTTAZ7bDgCChV0R5Oz1OlO8
	 trlB0WNn7S30g==
Date: Fri, 11 Dec 2026 20:47:50 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Anthony PERARD <anthony.perard@vates.tech>
Subject: [RFC PATCH] tools/xenconsoled: bound per-file console log growth
Message-ID: <179702206591.2146451.14048442832911466255@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 02f81d69b698142e87b473e928182a5c8a7fb971
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1797022076-247132A1-7DB3B35A/0/0
X-purgate-type: clean
X-purgate-size: 7719
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cap each console log file at 64 MiB by default (configurable with
-m/--log-max-size=3DBYTES, 0 disables) using fstat() on the open append
descriptor so both logrotate copytruncate and SIGHUP reopen resume
logging cleanly while keeping pty forwarding unaffected. Check the
remaining budget once per timestamped batch and reject negative CLI
values.
---
Sent as an anonymous RFC without a Signed-off-by line (this account
contributes anonymously; a maintainer is welcome to adopt and sign off
on the change under their own name). Prepared with AI assistance.
Tested against xen.git staging (f0afc445e945) under ASan/UBSan and
-Wall -Wextra -Werror (covering copytruncate, SIGHUP reopen, pty
forwarding, negative CLI values, and batch fstat rate).
 tools/console/daemon/io.c   | 103 +++++++++++++++++++++++++++++++++---
 tools/console/daemon/main.c |  35 +++++++++++-
 2 files changed, 129 insertions(+), 9 deletions(-)

diff --git a/tools/console/daemon/io.c b/tools/console/daemon/io.c
index b6c46d11de..b0b743f304 100644
--- a/tools/console/daemon/io.c
+++ b/tools/console/daemon/io.c
@@ -39,7 +39,10 @@
 #include <sys/mman.h>
 #include <time.h>
 #include <assert.h>
+#include <limits.h>
+#include <stdint.h>
 #include <sys/types.h>
+#include <sys/stat.h>
 #if defined(__NetBSD__) || defined(__OpenBSD__)
 #include <util.h>
 #elif defined(__linux__)
@@ -68,6 +71,7 @@ extern int log_time_guest;
 extern char *log_dir;
 extern int discard_overflowed_data;
 extern int replace_escape;
+extern uint64_t log_max_size;
=20
 static int log_time_hv_needts =3D 1;
 static int log_time_guest_needts =3D 1;
@@ -238,7 +242,39 @@ static void do_replace_escape(const char *src, char *d=
est, int len)
 =09}
 }
=20
-static int write_all(int fd, const char* buf, size_t len)
+static int clamp_log_write(int fd, size_t *budget)
+{
+=09struct stat st;
+=09uint64_t used, avail;
+
+=09if (!log_max_size) {
+=09=09*budget =3D SIZE_MAX;
+=09=09return 0;
+=09}
+
+=09if (fstat(fd, &st) < 0)
+=09=09return -1;
+=09if (st.st_size < 0) {
+=09=09errno =3D EIO;
+=09=09return -1;
+=09}
+
+=09used =3D (uint64_t)st.st_size;
+=09if (used >=3D log_max_size) {
+=09=09*budget =3D 0;
+=09=09return 0;
+=09}
+
+=09avail =3D log_max_size - used;
+#if UINT64_MAX > SIZE_MAX
+=09if (avail > SIZE_MAX)
+=09=09avail =3D SIZE_MAX;
+#endif
+=09*budget =3D (size_t)avail;
+=09return 0;
+}
+
+static int write_all_raw(int fd, const char *buf, size_t len)
 {
 =09while (len) {
 =09=09ssize_t ret;
@@ -265,26 +301,79 @@ static int write_all(int fd, const char* buf, size_t =
len)
 =09return 0;
 }
=20
+static int write_all(int fd, const char* buf, size_t len)
+{
+=09size_t budget;
+
+=09if (!len)
+=09=09return 0;
+=09if (clamp_log_write(fd, &budget) < 0)
+=09=09return -1;
+=09if (!budget)
+=09=09return 0;
+=09if (len > budget)
+=09=09len =3D budget;
+
+=09return write_all_raw(fd, buf, len);
+}
+
 static int write_with_timestamp(int fd, const char *data, size_t sz,
 =09=09=09=09int *needts)
 {
 =09char ts[32];
-=09time_t now =3D time(NULL);
-=09const struct tm *tmnow =3D localtime(&now);
-=09size_t tslen =3D strftime(ts, sizeof(ts), "[%Y-%m-%d %H:%M:%S] ", tmnow=
);
-=09const char *last_byte =3D data + sz - 1;
+=09time_t now;
+=09const struct tm *tmnow;
+=09size_t tslen, budget;
+=09const char *last_byte;
+
+=09if (!sz)
+=09=09return 0;
+=09if (clamp_log_write(fd, &budget) < 0)
+=09=09return -1;
+=09if (!budget)
+=09=09return 0;
+
+=09now =3D time(NULL);
+=09tmnow =3D localtime(&now);
+=09tslen =3D strftime(ts, sizeof(ts), "[%Y-%m-%d %H:%M:%S] ", tmnow);
+=09last_byte =3D data + sz - 1;
=20
 =09while (data <=3D last_byte) {
 =09=09const char *nl =3D memchr(data, '\n', last_byte + 1 - data);
 =09=09int found_nl =3D (nl !=3D NULL);
+=09=09size_t chunk;
+
 =09=09if (!found_nl)
 =09=09=09nl =3D last_byte;
=20
-=09=09if ((*needts && write_all(fd, ts, tslen))
-=09=09    || write_all(fd, data, nl + 1 - data))
+=09=09if (*needts && tslen) {
+=09=09=09size_t to_write =3D tslen > budget ? budget : tslen;
+
+=09=09=09if (write_all_raw(fd, ts, to_write))
+=09=09=09=09return -1;
+=09=09=09budget -=3D to_write;
+=09=09=09if (!budget) {
+=09=09=09=09*needts =3D 1;
+=09=09=09=09return 0;
+=09=09=09}
+=09=09}
+
+=09=09chunk =3D (size_t)(nl + 1 - data);
+=09=09if (chunk > budget) {
+=09=09=09if (write_all_raw(fd, data, budget))
+=09=09=09=09return -1;
+=09=09=09*needts =3D 1;
+=09=09=09return 0;
+=09=09}
+=09=09if (write_all_raw(fd, data, chunk))
 =09=09=09return -1;
+=09=09budget -=3D chunk;
=20
 =09=09*needts =3D found_nl;
+=09=09if (!budget) {
+=09=09=09*needts =3D 1;
+=09=09=09return 0;
+=09=09}
 =09=09data =3D nl + 1;
 =09=09if (found_nl) {
 =09=09=09// If we printed a newline, strip all \r following it
diff --git a/tools/console/daemon/main.c b/tools/console/daemon/main.c
index 798077ac2f..9aad6ec11e 100644
--- a/tools/console/daemon/main.c
+++ b/tools/console/daemon/main.c
@@ -23,6 +23,8 @@
 #include <errno.h>
 #include <unistd.h>
 #include <string.h>
+#include <limits.h>
+#include <stdint.h>
 #include <signal.h>
 #include <sys/types.h>
 #include <sys/resource.h>
@@ -40,6 +42,27 @@ int log_time_guest =3D 0;
 char *log_dir =3D NULL;
 int discard_overflowed_data =3D 1;
 int replace_escape =3D 0;
+uint64_t log_max_size =3D 64ULL * 1024 * 1024;
+
+static int parse_log_max_size(const char *arg, uint64_t *out)
+{
+=09char *end;
+=09unsigned long long size;
+
+=09if (!arg || arg[0] < '0' || arg[0] > '9')
+=09=09return -1;
+
+=09errno =3D 0;
+=09size =3D strtoull(arg, &end, 10);
+=09if (errno || end =3D=3D arg || *end)
+=09=09return -1;
+#if ULLONG_MAX > UINT64_MAX
+=09if (size > UINT64_MAX)
+=09=09return -1;
+#endif
+=09*out =3D (uint64_t)size;
+=09return 0;
+}
=20
 static void handle_hup(int sig)
 {
@@ -48,8 +71,9 @@ static void handle_hup(int sig)
=20
 static void usage(char *name)
 {
-=09printf("Usage: %s [-h] [-V] [-v] [-i] [--log=3Dnone|guest|hv|all] [--lo=
g-dir=3DDIR] [--pid-file=3DPATH] [-t, --timestamp=3Dnone|guest|hv|all] [-o,=
 --overflow-data=3Ddiscard|keep] [--replace-escape]\n", name);
+=09printf("Usage: %s [-h] [-V] [-v] [-i] [--log=3Dnone|guest|hv|all] [--lo=
g-dir=3DDIR] [--pid-file=3DPATH] [-t, --timestamp=3Dnone|guest|hv|all] [-o,=
 --overflow-data=3Ddiscard|keep] [--replace-escape] [-m, --log-max-size=3DB=
YTES]\n", name);
 =09printf("  --replace-escape  - replace ESC character with dot when writi=
ng console log\n");
+=09printf("  -m, --log-max-size=3DBYTES - cap each log file at BYTES (defa=
ult 67108864, 0 disables)\n");
 }
=20
 static void version(char *name)
@@ -94,7 +118,7 @@ static void increase_fd_limit(void)
=20
 int main(int argc, char **argv)
 {
-=09const char *sopts =3D "hVvit:o:";
+=09const char *sopts =3D "hVvit:o:m:";
 =09struct option lopts[] =3D {
 =09=09{ "help", 0, 0, 'h' },
 =09=09{ "version", 0, 0, 'V' },
@@ -106,6 +130,7 @@ int main(int argc, char **argv)
 =09=09{ "timestamp", 1, 0, 't' },
 =09=09{ "overflow-data", 1, 0, 'o'},
 =09=09{ "replace-escape", 0, 0, 'e'},
+=09=09{ "log-max-size", 1, 0, 'm'},
 =09=09{ 0 },
 =09};
 =09bool is_interactive =3D false;
@@ -173,6 +198,12 @@ int main(int argc, char **argv)
 =09=09case 'e':
 =09=09=09replace_escape =3D 1;
 =09=09=09break;
+=09=09case 'm':
+=09=09=09if (parse_log_max_size(optarg, &log_max_size) < 0) {
+=09=09=09=09fprintf(stderr, "Invalid log-max-size argument\n");
+=09=09=09=09exit(EINVAL);
+=09=09=09}
+=09=09=09break;
 =09=09case '?':
 =09=09=09fprintf(stderr,
 =09=09=09=09"Try `%s --help' for more information\n",
--=20
2.43.0



