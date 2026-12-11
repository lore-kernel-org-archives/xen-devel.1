Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42BF606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=V2kFDyvs
Received: from list by lists.xenproject.org with outflank-mailman.1525872.1711618 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFBJ-0007Mf-NU; Sat, 12 Dec 2026 04:58:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525872.1711618; Sat, 12 Dec 2026 04:58:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFBJ-0007Lm-Jl; Sat, 12 Dec 2026 04:58:01 +0000
Received: by outflank-mailman (input) for mailman id 1525872;
 Sat, 12 Dec 2026 04:58:00 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcFBI-0007Ie-LR
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 04:58:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcFBI-00AyBa-2S
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 05:58:00 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd430-8faa-0a2a0a5109dd-0a2a4505c8d2-24
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:58:00 +0100
Received: from [109.224.244.30] (helo=mail-24430.protonmail.ch)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd457-4cb1-0a2a45050019-6de0f41ea1ab-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:58:00 +0100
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
	s=protonmail2; t=1797051479; x=1797310679;
	bh=0M6xKaaJpEJ/sFSLQWJZSo/VqciIuQK/EqGyrRZp+hU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=V2kFDyvsG2FgaxNp1y3Poznsavomy0sK6WVN9Tnh7y8otGbkG7h+tRrYTmn1qdgTb
	 1LvJg1fMKtjCkYJdNR83Ob+9gHRP1vUHq2ZdaAICs8J6DIEXqcYfJEy7fdiCqIJvAS
	 ix1/VVSQ6atSTjX34aSkiwabXnWu314DQSJt8sx4gEgxMMyZFZRgWKQeSKYQFE6LT0
	 nOivAs7EcpoO/ZONEWTS76RvUcxZBRKRnxUZUDqaBfO+ClyFQg+zQTuF8jlb1xxGlW
	 p+Kr9UPtvtHazc58IhxYeCCZutBMcjR6/tmwEZBS5NF/nRZ09LhZt9x1ZLWQQmrW3f
	 trxXwH0jpgdMQ==
Date: Fri, 11 Dec 2026 20:47:36 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>
Subject: [RFC PATCH] tools/xenstored: add missing pad field to struct xs_state_watch_ext
Message-ID: <179702205200.2146249.12105238401246341791@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: fcb04e6106020478fddc9d26398bdb5cb79bdb1f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1797051480-F54AC2A1-60BD57B3/0/0
X-purgate-type: clean
X-purgate-size: 3069
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

docs/designs/xenstore-migration.md specifies a 2 byte pad field between
depth and the watch path in the WATCH_DATA_EXTENDED record, but struct
xs_state_watch_ext doesn't have it. sizeof() of the structure is 12,
while offsetof(data) is 10. Since commit 6b30eca0e388 the writer emits
12 bytes (including 2 uninitialized bytes) before the path, while the
reader still takes the path from offset 10. So every watch with a depth
is restored with a corrupted path and token after live update, and
xenstored aborts if the corrupted path can't be parsed.

Add the pad field and zero it when writing. Records written by an
unfixed xenstored already have the path at offset 12, so they are read
correctly by the fixed one.

While at it, saturate depth at 0xffff when writing, which the migration
document defines as "unlimited", and map it back on restore. A depth
larger than 65535 would otherwise be truncated to a small value.

Fixes: db98de120cb8 ("tools/xenstored: add depth information to watches")
Fixes: 6b30eca0e388 ("tools/xenstored: fix live update with watches specify=
ing depth")
---
Note: anonymous RFC without a Signed-off-by: line, so it cannot be
applied as is. A maintainer is welcome to take it over under their own
sign-off.
 tools/xenstored/watch.c          | 7 +++++--
 tools/xenstored/xenstore_state.h | 1 +
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/tools/xenstored/watch.c b/tools/xenstored/watch.c
index 7097ab0..bc1f215 100644
--- a/tools/xenstored/watch.c
+++ b/tools/xenstored/watch.c
@@ -339,7 +339,9 @@ const char *dump_state_watches(FILE *fp, struct connect=
ion *conn,
 =09=09=09swe.conn_id =3D conn_id;
 =09=09=09swe.path_length =3D path_len;
 =09=09=09swe.token_length =3D token_len;
-=09=09=09swe.depth =3D watch->depth;
+=09=09=09swe.depth =3D (watch->depth < UINT16_MAX)
+=09=09=09=09    ? watch->depth : UINT16_MAX;
+=09=09=09swe.pad =3D 0;
 =09=09} else {
 =09=09=09head.type =3D XS_STATE_TYPE_WATCH;
 =09=09=09head.length =3D sizeof(sw);
@@ -408,7 +410,8 @@ void read_state_watch_ext(const void *ctx, const void *=
state)
 =09const struct xs_state_watch_ext *swe =3D state;
=20
 =09process_state_watch(ctx, swe->conn_id, (char *)swe->data,
-=09=09=09    (char *)swe->data + swe->path_length, swe->depth);
+=09=09=09    (char *)swe->data + swe->path_length,
+=09=09=09    (swe->depth =3D=3D UINT16_MAX) ? -1 : swe->depth);
 }
=20
 /*
diff --git a/tools/xenstored/xenstore_state.h b/tools/xenstored/xenstore_st=
ate.h
index 3fd97d6..17a6920 100644
--- a/tools/xenstored/xenstore_state.h
+++ b/tools/xenstored/xenstore_state.h
@@ -109,6 +109,7 @@ struct xs_state_watch_ext {
     uint16_t token_length;  /* Number of bytes of watch token (incl. 0). *=
/
     uint16_t depth;         /* Number of directory levels below watched pa=
th */
                             /* to consider for a match. */
+    uint16_t pad;           /* Must be zero. */
     uint8_t data[];         /* Path bytes, token bytes, 0-7 pad bytes. */
 };
=20
--=20
2.43.0



