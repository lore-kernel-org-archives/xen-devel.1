Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E21606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=fp4q7ouasnespct4mngqs2i3hu.protonmail2 header.b=th2LpdJ4
Received: from list by lists.xenproject.org with outflank-mailman.1525848.1711580 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFAX-0005Hs-Mw; Sat, 12 Dec 2026 04:57:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525848.1711580; Sat, 12 Dec 2026 04:57:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFAX-0005Hh-KK; Sat, 12 Dec 2026 04:57:13 +0000
Received: by outflank-mailman (input) for mailman id 1525848;
 Sat, 12 Dec 2026 04:57:12 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcFAW-0005G6-1e
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 04:57:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcFAV-005Dww-Ev
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 05:57:11 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd420-2eae-0a2a0a5409dd-0a2a45018244-14
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:57:11 +0100
Received: from [109.224.244.24] (helo=mail-24424.protonmail.ch)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd427-5bcc-0a2a45010019-6de0f4184ea7-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:57:11 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=fp4q7ouasnespct4mngqs2i3hu.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=fp4q7ouasnespct4mngqs2i3hu.protonmail2; t=1797051429;
	x=1797310629; bh=kFNV17X6hzJaFWLrQyvOUVWNYYFERoRYEcrLfUfO88M=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=th2LpdJ4/E0q7vU4ubSczeBUTVd4GfKeGyqlXOm84oNr3s2A9EDUB/qPwyr1G1X/U
	 sKG8y0gFp+pH6kl4j2MKg9AyBl5rfzhhaAJ7Js61DdG2hSfMFK8iYcwA8am3iU7mQm
	 oRDfPhSJKh+Mi6QluBg0pOx8GXcFDIKP2LsmvboQymlE2QIMJjhtkIDXIHoy7BqjLf
	 wVw51vR67g2fuxXdnicRFiBnmc8WrTcBaVWIvJGQdXIxWa7UAT/420tudrukBJZUnF
	 zHaqRzPdfNyNDi1Jw0u2bAJuLUf8AQicOsHKFFUUn6VsF0PJ2dNif90CTLHvgCepOZ
	 17sHLZc1jIa1A==
Date: Fri, 11 Dec 2026 20:46:41 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>
Subject: [RFC PATCH] tools/xenstored: account transaction accessed_node records to ACC_MEM
Message-ID: <179702199546.2145845.9867698282935870140@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 4cbc124fb0f214ef5b91206e46b7f796cb2c3fb6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d62444/1797051431-4D1535FD-7EEDB546/0/0
X-purgate-type: clean
X-purgate-size: 3593
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reading a path inside a transaction allocates a struct accessed_node and
the transaction specific node name. For a path that does not exist no
transaction node is written, so nothing is charged to the memory quota.
Ten transactions with 1024 such reads of long paths pin about 20 MiB of
xenstored heap while ACC_MEM stays at a few hundred bytes.

Charge each accessed_node allocation to the memory quota of the
connection and release it again when the record is freed.
---
Note: anonymous RFC without a Signed-off-by: line, so it cannot be
applied as is. A maintainer is welcome to take it over under their own
sign-off.
 tools/xenstored/transaction.c | 34 ++++++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/tools/xenstored/transaction.c b/tools/xenstored/transaction.c
index c651916..dfce91b 100644
--- a/tools/xenstored/transaction.c
+++ b/tools/xenstored/transaction.c
@@ -132,6 +132,9 @@ struct accessed_node
 =09/* Transaction node in data base? */
 =09bool ta_node;
=20
+=09/* Accounted memory for this accessed_node. */
+=09unsigned int acc_mem;
+
 =09/* Watch event flags. */
 =09bool fire_watch;
 =09enum watch_match watch_match;
@@ -174,6 +177,15 @@ void ta_node_created(struct transaction *trans)
 =09trans->node_created =3D true;
 }
=20
+static void free_accessed_node(struct connection *conn,
+=09=09=09       struct accessed_node *i)
+{
+=09list_del(&i->list);
+=09if (i->acc_mem && conn)
+=09=09domain_memory_add_nochk(conn, conn->id, -(int)i->acc_mem);
+=09talloc_free(i);
+}
+
 static struct accessed_node *find_accessed_node(struct transaction *trans,
 =09=09=09=09=09=09const char *name)
 {
@@ -270,6 +282,17 @@ int access_node(struct connection *conn, struct node *=
node,
 =09=09=09       i->perms.num * sizeof(*i->perms.p));
 =09=09}
=20
+=09=09{
+=09=09=09unsigned int mem =3D sizeof(*i) + 192 +
+=09=09=09=09strlen(i->trans_name) + 1 +
+=09=09=09=09(i->perms.num
+=09=09=09=09 ? 96 + i->perms.num * sizeof(*i->perms.p) : 0);
+
+=09=09=09if (domain_memory_add_chk(conn, conn->id, mem))
+=09=09=09=09goto nomem;
+=09=09=09i->acc_mem =3D mem;
+=09=09}
+
 =09=09introduce =3D true;
 =09=09i->ta_node =3D false;
 =09=09/* acc.memory < 0 means "unknown, get size from TDB". */
@@ -317,6 +340,8 @@ int access_node(struct connection *conn, struct node *n=
ode,
 nomem:
 =09ret =3D ENOMEM;
 err:
+=09if (i && i->acc_mem)
+=09=09domain_memory_add_nochk(conn, conn->id, -(int)i->acc_mem);
 =09talloc_free(i);
 =09trans->fail =3D true;
 =09errno =3D ret;
@@ -379,8 +404,7 @@ static int finalize_transaction(struct connection *conn=
,
 =09=09if (!i->modified) {
 =09=09=09if (i->ta_node)
 =09=09=09=09db_delete(conn, i->trans_name, NULL);
-=09=09=09list_del(&i->list);
-=09=09=09talloc_free(i);
+=09=09=09free_accessed_node(conn, i);
 =09=09}
 =09}
=20
@@ -424,8 +448,7 @@ static int finalize_transaction(struct connection *conn=
,
 =09=09=09fire_watches(conn, trans, i->node, NULL, i->watch_match,
 =09=09=09=09     i->perms.p ? &i->perms : NULL);
=20
-=09=09list_del(&i->list);
-=09=09talloc_free(i);
+=09=09free_accessed_node(conn, i);
 =09}
=20
 =09return 0;
@@ -442,8 +465,7 @@ static int destroy_transaction(void *_transaction)
 =09while ((i =3D list_top(&trans->accessed, struct accessed_node, list))) =
{
 =09=09if (i->ta_node)
 =09=09=09db_delete(conn, i->trans_name, NULL);
-=09=09list_del(&i->list);
-=09=09talloc_free(i);
+=09=09free_accessed_node(conn, i);
 =09}
=20
 =09list_del(&trans->list);
--=20
2.43.0



