Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A833606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 16:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mUfBj2TD
Received: from list by lists.xenproject.org with outflank-mailman.1526835.1711843 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPxW-0007yc-Ej; Sat, 12 Dec 2026 16:28:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526835.1711843; Sat, 12 Dec 2026 16:28:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcPxW-0007yS-AW; Sat, 12 Dec 2026 16:28:30 +0000
Received: by outflank-mailman (input) for mailman id 1526835;
 Sat, 12 Dec 2026 16:28:28 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcPxU-0007xo-MS
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:28:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPxU-009x2A-3Q
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:28:28 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d7617-8faa-0a2a0a5109dd-0a2a450383f6-12
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:28:28 +0100
Received: from [109.224.244.30] (helo=mail-24430.protonmail.ch)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1d762b-fae8-0a2a45030019-6de0f41e42f3-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:28:28 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797092907; x=1797352107;
	bh=5NMUk9yAMHxC8X5EwfSgDIDLqN+i/lJP4LV70x1rx1o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mUfBj2TDlzItScs6sZRig2fLfTB0ECDFwDWYBBDftIKDT6X+8MHBqcNfYEADiSP2V
	 Lzn+0Sfisa6+K8SLDQXZgX+9+4cnwkx8s9SwgUMWyBblS0RtxqTwQzNe5kK4iqecQY
	 FgukvESdElh2iZrPsGVwy7rqFR7CptpejuGXeIM/7Sh74jbc36+XsDPpVPjKFqFzlD
	 gxVGJ+RPuwTCHOOdohHALtyZqezCfEKH1r7xIGVuuhQ6cETQZSXBHXo99Bm3d2/C2E
	 uc9sCIGBfD5SgUPBBAT9wb2fQBC4Ih0qS/2HXpnFIqm2VdM4a/3EPwMhEMzW/VAHeB
	 MnaVxt6Q7+2nA==
Date: Sat, 12 Dec 2026 08:18:01 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, Anthony PERARD <anthony.perard@vates.tech>, security@xenproject.org
Subject: [RFC PATCH 1/2] tools/xenstored: drop device model references in do_release()
Message-ID: <179706346248.2832069.6606039264233549289@proton.me>
In-Reply-To: <179706346248.2832069.3370258683460011985@proton.me>
References: <179706346248.2832069.3370258683460011985@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: b29eb5ece7007f7fbbef934699665f7171488359
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-33051d/1797092908-76AF94E9-2768E630/0/0
X-purgate-type: clean
X-purgate-size: 3443
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a device model stubdomain is attached to a guest, do_set_target()
gives the stubdomain's connection a talloc reference to the guest's
connection. do_release() then calls talloc_free() on the guest's
connection. With a reference present, talloc_free() only removes that
reference and returns -1, so the guest's connection and its struct
domain stay alive, and the stubdomain's conn->target is left pointing at
a connection it no longer holds a reference on.

Commit 562a1c0f7ef3 ("tools/xenstore: dont unlink connection object
twice") (XSA-233) fixed the same pattern in the domain cleanup path,
which uses talloc_unlink() for this reason. do_release() was not changed.

libxl sends XS_RELEASE when it soft-resets an HVM guest, which the guest
can request with SCHEDOP_shutdown(SHUTDOWN_soft_reset). With a stubdomain
attached, the guest stays introduced across the soft reset. The
following XS_INTRODUCE for the guest then goes through
domain_conn_reset(), which frees a partially read request without
clearing conn->in (fixed in the next patch), and the guest's next write
to its ring is copied into the freed buffer. If instead the guest dies
while the stubdomain is still running, the stubdomain's next request
reads the freed connection through conn->target in perm_allows_conn().

Drop the reference of every connection targeting the released domain
before freeing the connection, so XS_RELEASE behaves the same with and
without a stubdomain.

Fixes: f9f932931386 ("New XS_SET_TARGET Stubdomains (and probably other dom=
ain disagregation elements too) need to be able to tinker with another doma=
in.  This adds XS_SET_TARGET so that XenStore allows domains to have permis=
sions on files on which the "target" has permissions.  This also adds xs_se=
t_target, called by the domain builder when the 'target' option is used in =
the configuration.")
---
This is an RFC without a Signed-off-by: line. It comes from a
pseudonymous contributor who can't certify the DCO, so it can't be
applied as is. If the fix looks right, could a maintainer please take it
over under their own name? An AI coding assistant prepared the patch and
the harness. The details are in the cover letter.

 tools/xenstored/domain.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/xenstored/domain.c b/tools/xenstored/domain.c
index 429868928e..055d82140b 100644
--- a/tools/xenstored/domain.c
+++ b/tools/xenstored/domain.c
@@ -1264,6 +1264,7 @@ int do_release(const void *ctx, struct connection *co=
nn,
 =09       struct buffered_data *in)
 {
 =09struct domain *domain;
+=09struct connection *c;
=20
 =09domain =3D onearg_domain(conn, in);
 =09if (IS_ERR(domain))
@@ -1272,6 +1273,18 @@ int do_release(const void *ctx, struct connection *c=
onn,
 =09/* Avoid triggering watch events when the domain's nodes are deleted. *=
/
 =09conn_delete_all_watches(domain->conn);
=20
+=09/*
+=09 * A device model connection targeting this domain holds a talloc
+=09 * reference to its connection. Drop it, as talloc_free() would only
+=09 * remove that reference and leave the connection alive.
+=09 */
+=09list_for_each_entry(c, &connections, list) {
+=09=09if (c->target =3D=3D domain->conn) {
+=09=09=09talloc_unlink(c, c->target);
+=09=09=09c->target =3D NULL;
+=09=09}
+=09}
+
 =09talloc_free(domain->conn);
=20
 =09send_ack(conn, XS_RELEASE);
--=20
2.43.0



