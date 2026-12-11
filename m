Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621CA606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rOyb/Qir
Received: from list by lists.xenproject.org with outflank-mailman.1525859.1711599 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFAx-0006AH-8V; Sat, 12 Dec 2026 04:57:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525859.1711599; Sat, 12 Dec 2026 04:57:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFAx-0006A7-5d; Sat, 12 Dec 2026 04:57:39 +0000
Received: by outflank-mailman (input) for mailman id 1525859;
 Sat, 12 Dec 2026 04:57:37 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcFAv-00068f-O1
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 04:57:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcFAv-008k6m-3f
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 05:57:37 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd410-e002-0a2a0a5209dd-0a2a4502c746-28
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:57:37 +0100
Received: from [109.224.244.26] (helo=mail-24426.protonmail.ch)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd440-4900-0a2a45020019-6de0f41afacd-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:57:37 +0100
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
	s=protonmail2; t=1797051456; x=1797310656;
	bh=48dQGVscjcv3LB98oDAQ5YTVwY9mBQpUitsknNo4DYo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=rOyb/Qir1LabTe4e3qCg+aUw+anObQf2aEKuq9JZRchj8iGO52lc2enUZ+kXsGA6+
	 w9gDTkUDbtDPJJk95KMKCOfqFCIadoPomgvmAqWIVu23iyeckAoNOmzUOx3TGqk+Fo
	 JNY9pZY7qXvES2WWt10dsJmybf+CdKAW/D6wRm0RMOBgkOwcYmbVnrQW8iWqurIln4
	 jrmyTTvF5QZCIyN5d5CU8+KoLO5STM1DYY8odeU+k+yOM/a40vtJ0cKy2fGxLR79BJ
	 kh2ijiYgnSWR8Jh5vD9Mg3Fsg5vxxuw+lIsqHs9WYigHtpktRvFSJjRUQx312kvkaJ
	 uaTbPKfq5+PPA==
Date: Fri, 11 Dec 2026 20:47:08 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>
Subject: [RFC PATCH] tools/xenstored: prune stale domain permissions before bumping generation on commit
Message-ID: <179702202398.2145993.3535202037793104587@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 2334cb0a5de1e27c96cde06fc4d54783971e1cf2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1797051457-F09866C6-D0A500E6/0/0
X-purgate-type: clean
X-purgate-size: 3071
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a domain dies, domain_tree_remove_sub() strips its permission entries =
from
live nodes without incrementing hdr->generation and does not visit in-fligh=
t
transaction copies. If a new domain reuses the dead domid before an open
transaction commits a modified copy of such a node, finalize_transaction()
overwrites own->generation =3D ++generation before writing the node to the =
store.
Because the new node generation is now higher than the recycled domain's
creation generation, chk_domain_generation() treats the stale ACL entry as
belonging to the new domain.

Mark stale non-owner permission entries with XS_PERM_IGNORE against the
transaction node's pre-commit generation before updating own->generation.
---
Note: anonymous RFC without a Signed-off-by: line, so it cannot be
applied as is. A maintainer is welcome to take it over under their own
sign-off.
 tools/xenstored/domain.c      | 14 ++++++++++++++
 tools/xenstored/domain.h      |  1 +
 tools/xenstored/transaction.c |  1 +
 3 files changed, 16 insertions(+)

diff --git a/tools/xenstored/domain.c b/tools/xenstored/domain.c
index 0423b1d..372523a 100644
--- a/tools/xenstored/domain.c
+++ b/tools/xenstored/domain.c
@@ -1833,6 +1833,20 @@ int domain_alloc_permrefs(const struct connection *c=
onn,
  * Remove permissions for no longer existing domains in order to avoid a n=
ew
  * domain with the same domid inheriting the permissions.
  */
+void domain_sanitize_node_hdr_perms(struct node_hdr *hdr)
+{
+=09struct xs_permissions *perms =3D (struct xs_permissions *)(hdr + 1);
+=09unsigned int i;
+
+=09for (i =3D 1; i < hdr->num_perms; i++) {
+=09=09if ((perms[i].perms & XS_PERM_IGNORE) ||
+=09=09    perms[i].id =3D=3D DOMID_ANY ||
+=09=09    chk_domain_generation(perms[i].id, hdr->generation))
+=09=09=09continue;
+=09=09perms[i].perms |=3D XS_PERM_IGNORE;
+=09}
+}
+
 int domain_adjust_node_perms(struct node *node)
 {
 =09unsigned int i;
diff --git a/tools/xenstored/domain.h b/tools/xenstored/domain.h
index 7dad484..75c322c 100644
--- a/tools/xenstored/domain.h
+++ b/tools/xenstored/domain.h
@@ -115,6 +115,7 @@ const char *get_implicit_path(const struct connection *=
conn);
  * referencing the data base contents.
  */
 int domain_adjust_node_perms(struct node *node);
+void domain_sanitize_node_hdr_perms(struct node_hdr *hdr);
=20
 int domain_alloc_permrefs(const struct connection *conn,
 =09=09=09  struct node_perms *perms);
diff --git a/tools/xenstored/transaction.c b/tools/xenstored/transaction.c
index dfce91b..7d410a7 100644
--- a/tools/xenstored/transaction.c
+++ b/tools/xenstored/transaction.c
@@ -427,6 +427,7 @@ static int finalize_transaction(struct connection *conn=
,
 =09=09=09=09db_delete(conn, i->trans_name, NULL);
=20
 =09=09=09=09own =3D (struct node_hdr *)hdr;
+=09=09=09=09domain_sanitize_node_hdr_perms(own);
 =09=09=09=09own->generation =3D ++generation;
 =09=09=09=09mode =3D (i->generation =3D=3D NO_GENERATION)
 =09=09=09=09       ? NODE_CREATE : NODE_MODIFY;
--=20
2.43.0



