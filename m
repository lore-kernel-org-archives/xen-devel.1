Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E07606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=lEnGww9I
Received: from list by lists.xenproject.org with outflank-mailman.1537131.1716797 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAyn-0008Rv-7T; Thu, 17 Dec 2026 12:53:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537131.1716797; Thu, 17 Dec 2026 12:53:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAyn-0008Ro-4C; Thu, 17 Dec 2026 12:53:05 +0000
Received: by outflank-mailman (input) for mailman id 1537131;
 Thu, 17 Dec 2026 12:53:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2841024e7000b29b@swg.vates.tech>)
 id 1xeAyl-0008Qj-QB
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:53:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAyl-006IoV-6k
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:53:03 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2841024e7000b29b@swg.vates.tech>)
 id 6b23db2b-bab6-0a2a0a5309dd-0a2a4505d744-28
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:03 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2841024e7000b29b@swg.vates.tech>)
 id 6b23db2e-4cb1-0a2a45050019-b9ff1c22a1eb-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:03 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2841024e7000b29b.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:53:00 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id B9D3B9201DA;
 Thu, 17 Dec 2026 12:52:59 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=nGlQ9ZX8eHDEhcgwSTfrb50T6IkEL134Pm/eizkEHso=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=lEnGww9IG5Ck849eaxf/kOKEIgJQcwptln2p8g9JPDoJv9HTSRFWwS0tNsGHMk3dSKHGi6pC4
 2d4ElazKnT659MibUnor6Lh9UEhTXBqXMjK7JzeF3EiVPd3hxTB+6skX9NttxQYb3APj8sWeBwP
 kybQNf9BQu7E9nWF7ykAE+e3JdK6oA+Z8LfCsN4JDQ3KlG4kFwqLnV4Nk7Lgg2FHUAlTSzc8L8r
 u/EV/w5/2qS62IMKwHea7XOz58riTmpt4ga0bEd2f4plXNu20QRAr2NlUV7djWRIGHKz8dC1bRY
 H584M9Dx3hoYYLxv9QIwCKrMX1e93A8VJeHozlZc8lFQ==
X-Zone-Loop: dd864a473fc5f79046e4c764dcc0cf86473fb8d3f6c2
x-campaign-type: default
x-transaction-id: 5e0d3aa3-b100-414a-97dc-d64c9bcf63c5
x-swg-uid: 01-67a08aab-5f3f-493d-b1e7-2198f7f96ac6
X-Mailer: Sweego
Message-ID:
 <1797511980.8631fc262581453bbf619ec5b2062170.1a2841024e7000b29b@vates.tech>
x-swg-bid: 1797511980.8631fc262581453bbf619ec5b2062170.1a2841024e7000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH v2 03/12] libs/guest: Size the PV restore vCPU state once the vCPUs exist
Date: Thu, 17 Dec 2026 13:52:51 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.ed.36a8a1abcd197078.1a284102360.2490073c4f02cdf3=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797511979872
X-purgate-ID: tlsNG-c201ff/1797511983-F64B42A1-B244A327/0/0
X-purgate-type: clean
X-purgate-size: 3888
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.ed.36a8a1abcd197078.1a284102360.2490073c4f02cdf3=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

x86_pv_setup() sizes the array holding the stashed vCPU records from the
domain's max_vcpu_id, read before the stream is processed=2E  This
requires the toolstack to have created the domain's vCPUs before
starting the restore=2E

The vCPUs ought to be created after the domain's CPU policy is set, as
Xen configures each vCPU from it, and the policy of a domain being
restored is only known once the stream's static data has been processed=2E
A domain without vCPUs at setup would get a zero-sized array, and every
vCPU record would be rejected as out of range=2E

Allocate the array when the first vCPU record arrives instead, by which
point the static data has been processed=2E  Fail with a clear error if
the domain has no vCPUs by then=2E  There is no change for a toolstack
that creates the vCPUs before the restore=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 tools/libs/guest/xg_sr_restore_x86_pv=2Ec | 48 ++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 9 deletions(-)

diff --git a/tools/libs/guest/xg_sr_restore_x86_pv=2Ec b/tools/libs/guest/=
xg_sr_restore_x86_pv=2Ec
index 876748c11e=2E=2Ea20f0689f4 100644
--- a/tools/libs/guest/xg_sr_restore_x86_pv=2Ec
+++ b/tools/libs/guest/xg_sr_restore_x86_pv=2Ec
@@ -742,6 +742,42 @@ static int handle_x86_pv_p2m_frames(struct xc_sr_cont=
ext *ctx,
     return 0;
 }
=20
+/*
+ * Allocate the space for the stashed vcpu state, one entry per vcpu of t=
he
+ * domain=2E  This can't be done at setup: the toolstack may only create =
the
+ * vcpus once the static data, which contains the CPU policy, has been
+ * processed=2E
+ */
+static int x86_pv_alloc_vcpus(struct xc_sr_context *ctx)
+{
+    xc_interface *xch =3D ctx->xch;
+    xc_domaininfo_t di;
+
+    if ( xc_domain_getinfo_single(xch, ctx->domid, &di) < 0 )
+    {
+        PERROR("Failed to get dominfo for dom%u", ctx->domid);
+        return -1;
+    }
+
+    if ( di=2Emax_vcpu_id =3D=3D XEN_INVALID_MAX_VCPU_ID )
+    {
+        ERROR("Domain has no vcpus");
+        return -1;
+    }
+
+    ctx->x86=2Epv=2Erestore=2Evcpus =3D calloc(sizeof(struct xc_sr_x86_pv=
_restore_vcpu),
+                                       di=2Emax_vcpu_id + 1);
+    if ( !ctx->x86=2Epv=2Erestore=2Evcpus )
+    {
+        errno =3D ENOMEM;
+        return -1;
+    }
+
+    ctx->x86=2Epv=2Erestore=2Enr_vcpus =3D di=2Emax_vcpu_id + 1;
+
+    return 0;
+}
+
 /*
  * Processes X86_PV_VCPU_{BASIC,EXTENDED,XSAVE,MSRS} records from the str=
eam=2E
  * The blobs are all stashed to one side as they need to be deferred unti=
l the
@@ -805,6 +841,9 @@ static int handle_x86_pv_vcpu_blob(struct xc_sr_contex=
t *ctx,
         goto out;
     }
=20
+    if ( !ctx->x86=2Epv=2Erestore=2Evcpus && x86_pv_alloc_vcpus(ctx) )
+        goto out;
+
     /* Check that the vcpu id is within range=2E */
     if ( vhdr->vcpu_id >=3D ctx->x86=2Epv=2Erestore=2Enr_vcpus )
     {
@@ -1061,15 +1100,6 @@ static int x86_pv_setup(struct xc_sr_context *ctx)
     if ( rc )
         return rc;
=20
-    ctx->x86=2Epv=2Erestore=2Enr_vcpus =3D ctx->dominfo=2Emax_vcpu_id + 1=
;
-    ctx->x86=2Epv=2Erestore=2Evcpus =3D calloc(sizeof(struct xc_sr_x86_pv=
_restore_vcpu),
-                                       ctx->x86=2Epv=2Erestore=2Enr_vcpus=
);
-    if ( !ctx->x86=2Epv=2Erestore=2Evcpus )
-    {
-        errno =3D ENOMEM;
-        return -1;
-    }
-
     rc =3D x86_pv_map_m2p(ctx);
     if ( rc )
         return rc;
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.ed.36a8a1abcd197078.1a284102360.2490073c4f02cdf3=---

