Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14D6606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=T+3O69w0
Received: from list by lists.xenproject.org with outflank-mailman.1525852.1711590 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFAi-0005fl-Tv; Sat, 12 Dec 2026 04:57:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525852.1711590; Sat, 12 Dec 2026 04:57:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFAi-0005fd-Qd; Sat, 12 Dec 2026 04:57:24 +0000
Received: by outflank-mailman (input) for mailman id 1525852;
 Sat, 12 Dec 2026 04:57:23 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcFAh-0005fB-3V
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 04:57:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcFAg-00AyBa-Gn
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 05:57:22 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd41b-8faa-0a2a0a5109dd-0a2a4509cf18-38
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:57:22 +0100
Received: from [109.224.244.28] (helo=mail-24428.protonmail.ch)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd432-be1a-0a2a45090019-6de0f41c3eb7-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:57:22 +0100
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
	s=protonmail2; t=1797051441; x=1797310641;
	bh=FOjMdCwKgdi1AQszdjqDAsrk2M6Z7klAR+PM1KsZjqI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=T+3O69w0sCg8tgxe1ENuOiqFVI6rJYH6tYMtN2VMpVP71r7qwS0XYfnex85Facpk/
	 pN929eRjHpeGlyi9LCMIwQKHAgaH4qIKsNUlLM1VO0eZPzjscFFtLSpy+ZOVa6Xcu1
	 1kf8SBX99HWxvq0ky62LWYwGkIjRXWJcCpBhyPhgEg9AMUqg1XqBZMAl1C6evMkeSk
	 x1h0ppht2qczhteO4KD+e5pi6xbiDcOLjxvtAttf+YppV1kasnvYX5ffoXypTzD/du
	 Ed22ZFnOPF+8TW+nYgTDa07ABSUVQCwvJsLcPYVZxhjMnajtfv4Rqg+o+abvdSPWJF
	 IfsSILCDi7Ikw==
Date: Fri, 11 Dec 2026 20:46:55 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>
Subject: [RFC PATCH] tools/xenstored: charge queued watch events before scanning for duplicates
Message-ID: <179702201014.2145917.10148309666026579964@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: c49ddb2545c7bbd0c5e6747081376c714ab28d62
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-bad1c0/1797051442-BECDF034-8E384DD3/0/0
X-purgate-type: clean
X-purgate-size: 6256
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

send_event() walks the whole out_list of the connection to drop an
identical pending event before it checks the memory quota, and each
queued event is charged only its payload plus the 16 byte header.
Watch events are not limited by the outstanding request quota. A guest
that stops reading its ring and commits a transaction touching 600
nodes below 127 of its own watches gets about 76,000 events queued by a
single XS_TRANSACTION_END. The quadratic scan then blocks the single
threaded daemon for about 30 seconds (measured with -O2), and the queue
uses about 20 MiB of heap at less than 2 MiB of ACC_MEM.

Charge the size of struct buffered_data plus a fixed allocation
overhead for each queued event, do so before the duplicate scan, and
use the default buffer for short events. With the default quota this
limits the number of events a guest can have queued, and so the length
of the scan, to a few thousand. Also set watch_event for watch events
restored after live update, so they take part in the duplicate check.

Fixes: b5c0bdb96d ("tools/xenstore: don't buffer multiple identical watch e=
vents")
---
Note: anonymous RFC without a Signed-off-by: line, so it cannot be
applied as is. A maintainer is welcome to take it over under their own
sign-off.
 tools/xenstored/core.c | 64 ++++++++++++++++++++++++++++++------------
 1 file changed, 46 insertions(+), 18 deletions(-)

diff --git a/tools/xenstored/core.c b/tools/xenstored/core.c
index 49a94b5..370918b 100644
--- a/tools/xenstored/core.c
+++ b/tools/xenstored/core.c
@@ -178,6 +178,29 @@ uint64_t get_now_msec(void)
 =09return now_ts.tv_sec * 1000 + now_ts.tv_nsec / 1000000;
 }
=20
+/*
+ * Memory charged to ACC_MEM for a queued struct buffered_data.
+ * Watch events are not counted as outstanding requests, so ACC_MEM is the
+ * only limit for them. Charge the structure and the allocator overhead, t=
oo,
+ * as they are much larger than a typical event payload. This also bounds =
the
+ * cost of the duplicate check in send_event().
+ */
+#define WATCH_EVENT_OVERHEAD=09256
+
+static unsigned int watch_event_acc(unsigned int len)
+{
+=09return sizeof(struct buffered_data) + WATCH_EVENT_OVERHEAD +
+=09       ((len > DEFAULT_BUFFER_SIZE) ? len : 0);
+}
+
+static int buffered_data_acc(const struct buffered_data *bd)
+{
+=09if (bd->hdr.msg.type =3D=3D XS_WATCH_EVENT)
+=09=09return watch_event_acc(bd->hdr.msg.len);
+
+=09return bd->hdr.msg.len + sizeof(bd->hdr);
+}
+
 /*
  * Remove a struct buffered_data from the list of outgoing data.
  * A struct buffered_data related to a request having caused watch events =
to be
@@ -211,8 +234,7 @@ static void free_buffered_data(struct buffered_data *ou=
t,
 =09=09}
 =09}
=20
-=09domain_memory_add_nochk(conn, conn->id,
-=09=09=09=09-out->hdr.msg.len - sizeof(out->hdr));
+=09domain_memory_add_nochk(conn, conn->id, -buffered_data_acc(out));
=20
 =09if (out->hdr.msg.type =3D=3D XS_WATCH_EVENT) {
 =09=09req =3D out->pend.req;
@@ -1162,22 +1184,28 @@ void send_event(struct buffered_data *req, struct c=
onnection *conn,
 =09=09const char *path, const char *token)
 {
 =09struct buffered_data *bdata, *bd;
-=09unsigned int len;
+=09unsigned int len, acc;
=20
 =09len =3D strlen(path) + 1 + strlen(token) + 1;
 =09/* Don't try to send over-long events. */
 =09if (len > XENSTORE_PAYLOAD_MAX)
 =09=09return;
=20
+=09/* Check quota first, it limits the length of the scan below. */
+=09acc =3D watch_event_acc(len);
+=09if (domain_memory_add_chk(conn, conn->id, acc))
+=09=09return;
+
 =09bdata =3D new_buffer(conn);
 =09if (!bdata)
-=09=09return;
+=09=09goto drop;
=20
-=09bdata->buffer =3D talloc_array(bdata, char, len);
-=09if (!bdata->buffer) {
-=09=09talloc_free(bdata);
-=09=09return;
-=09}
+=09if (len <=3D DEFAULT_BUFFER_SIZE)
+=09=09bdata->buffer =3D bdata->default_buffer;
+=09else
+=09=09bdata->buffer =3D talloc_array(bdata, char, len);
+=09if (!bdata->buffer)
+=09=09goto drop;
 =09strcpy(bdata->buffer, path);
 =09strcpy(bdata->buffer + strlen(path) + 1, token);
 =09bdata->hdr.msg.type =3D XS_WATCH_EVENT;
@@ -1193,17 +1221,11 @@ void send_event(struct buffered_data *req, struct c=
onnection *conn,
 =09=09=09    !memcmp(bdata->buffer, bd->buffer, len)) {
 =09=09=09=09trace("dropping duplicate watch %s %s for domain %u\n",
 =09=09=09=09      path, token, conn->id);
-=09=09=09=09talloc_free(bdata);
-=09=09=09=09return;
+=09=09=09=09goto drop;
 =09=09=09}
 =09=09}
 =09}
=20
-=09if (domain_memory_add_chk(conn, conn->id, len + sizeof(bdata->hdr))) {
-=09=09talloc_free(bdata);
-=09=09return;
-=09}
-
 =09if (timeout_watch_event_msec && domain_is_unprivileged(conn)) {
 =09=09bdata->timeout_msec =3D get_now_msec() + timeout_watch_event_msec;
 =09=09if (!conn->timeout_msec)
@@ -1218,6 +1240,11 @@ void send_event(struct buffered_data *req, struct co=
nnection *conn,
 =09/* Queue for later transmission. */
 =09list_add_tail(&bdata->list, &conn->out_list);
 =09bdata->on_out_list =3D true;
+=09return;
+
+ drop:
+=09domain_memory_add_nochk(conn, conn->id, -(int)acc);
+=09talloc_free(bdata);
 }
=20
 /* Some routines (write, mkdir, etc) just need a non-error return */
@@ -3188,7 +3215,8 @@ static void add_buffered_data(struct buffered_data *b=
data,
 =09=09barf("error restoring buffered data");
=20
 =09memcpy(bdata->buffer, data, len);
-=09if (bdata->hdr.msg.type =3D=3D XS_WATCH_EVENT && timeout_watch_event_ms=
ec &&
+=09bdata->watch_event =3D (bdata->hdr.msg.type =3D=3D XS_WATCH_EVENT);
+=09if (bdata->watch_event && timeout_watch_event_msec &&
 =09    domain_is_unprivileged(conn)) {
 =09=09bdata->timeout_msec =3D get_now_msec() + timeout_watch_event_msec;
 =09=09if (!conn->timeout_msec)
@@ -3210,7 +3238,7 @@ static void add_buffered_data(struct buffered_data *b=
data,
 =09 * be smaller. So ignore it. The limit will be applied for any resource
 =09 * after the state has been fully restored.
 =09 */
-=09domain_memory_add_nochk(conn, conn->id, len + sizeof(bdata->hdr));
+=09domain_memory_add_nochk(conn, conn->id, buffered_data_acc(bdata));
 }
=20
 void read_state_buffered_data(const void *ctx, struct connection *conn,
--=20
2.43.0



