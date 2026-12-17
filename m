Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A948606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=l70xfxOR
Received: from list by lists.xenproject.org with outflank-mailman.1537127.1716788 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAyd-00085m-0y; Thu, 17 Dec 2026 12:52:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537127.1716788; Thu, 17 Dec 2026 12:52:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAyc-00085d-UW; Thu, 17 Dec 2026 12:52:54 +0000
Received: by outflank-mailman (input) for mailman id 1537127;
 Thu, 17 Dec 2026 12:52:53 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2840ff9e0000b29b@swg.vates.tech>)
 id 1xeAyb-000851-MT
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:52:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAyb-00E33U-38
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:52:53 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2840ff9e0000b29b@swg.vates.tech>)
 id 6b23db1f-8faa-0a2a0a5109dd-0a2a45059fd0-26
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:52:53 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2840ff9e0000b29b@swg.vates.tech>)
 id 6b23db24-4cb1-0a2a45050019-b9ff1c239b6f-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:52:53 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2840ff9e0000b29b.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:52:49 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 6B2FB9201DA;
 Thu, 17 Dec 2026 12:52:48 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=4QV8T/pu/mfSIVuQTTOVIX5Yk3nO4mp1EDagRpNPEF0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=l70xfxOR3vGqg5fajo1BtxzaLJRJ1AOtvg+E5YjJ4csgzchg4lfroNH4kk6tvm7cTDgni8VCK
 tjsQ2Edw8RXyU1H5MicC2TkAe48t0Ch7kvisJwAGtiYned1NanSwmSfivuKVKGG2zO3O8nu0a+H
 /1FXJ9uuysNIAomyAi5B/3QqrJlWjywuwYlBRCFcX1g7dQk96MOaa3kFq52tomjWodaJBWTKRi0
 CtJC7T2vGVxq7KlcFb2fnyodlW4w775rrhY8qMPaNcsV/MYxkWjfSkYwE3PP2s8PqtVlVX+tdTM
 BLad4ipAWZngM7OznA7CVRz6ZHb4QpeoIIEdSvX5++yg==
X-Zone-Loop: 45b284b1b72de7ab505cb65f9cdd44b695f0bb615793
x-campaign-type: default
x-transaction-id: 8ae3cf41-8f79-4e3a-92bb-dde9fc539957
x-swg-uid: 01-552e6d2e-937f-4b05-ac93-72c83f7007e6
X-Mailer: Sweego
Message-ID:
 <1797511969.8631fc262581453bbf619ec5b2062170.1a2840ff9e0000b29b@vates.tech>
x-swg-bid: 1797511969.8631fc262581453bbf619ec5b2062170.1a2840ff9e0000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>
Subject: [PATCH v2 02/12] tools/libxl: Set a new domain's CPU policy before creating its vCPUs
Date: Thu, 17 Dec 2026 13:52:43 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.ec.7b170be177188e7d.1a2840ff739.4e1aaa0e11f7b10c=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797511968569
X-purgate-ID: tlsNG-c201ff/1797511973-F50A22A1-D3BDB63A/0/0
X-purgate-type: clean
X-purgate-size: 3125
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.ec.7b170be177188e7d.1a2840ff739.4e1aaa0e11f7b10c=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

libxl__build_pre() creates the vCPUs with xc_domain_max_vcpus() first,
and only applies the CPU policy at its end=2E  Each vCPU is therefore
constructed against the domain's default policy, and Xen has to revisit
every vCPU when the real policy is set, through
domain_cpu_policy_changed()=2E  Anything decided once, when a vCPU is
constructed, can't depend on the policy the guest will actually see=2E

libxl__cpuid_legacy() needs nothing that libxl__build_pre() sets up
after creating the vCPUs: it only uses the domain's type and the build
information=2E  Move it ahead of xc_domain_max_vcpus()=2E

Domains being restored or migrated in still get their policy from the
stream, after their vCPUs were created; this is dealt with separately=2E

Suggested-by: Andrew Cooper <andrew=2Ecooper3@citrix=2Ecom>
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 tools/libs/light/libxl_dom=2Ec | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/tools/libs/light/libxl_dom=2Ec b/tools/libs/light/libxl_dom=
=2Ec
index 4ff5f65f6f=2E=2E9fc1b80740 100644
--- a/tools/libs/light/libxl_dom=2Ec
+++ b/tools/libs/light/libxl_dom=2Ec
@@ -244,6 +244,18 @@ int libxl__build_pre(libxl__gc *gc, uint32_t domid,
     int rc;
     uint64_t size;
=20
+    /*
+     * Xen configures each vCPU from the domain's CPU policy, so set the
+     * policy before creating the vCPUs=2E  This is only done for brand n=
ew
+     * domains: domains being migrated-in/restored have CPUID handled dur=
ing
+     * the static_data_done() callback=2E
+     */
+    if (!state->restore && !state->soft_reset) {
+        rc =3D libxl__cpuid_legacy(ctx, domid, false, info);
+        if (rc)
+            return rc;
+    }
+
     if (xc_domain_max_vcpus(ctx->xch, domid, info->max_vcpus) !=3D 0) {
         LOG(ERROR, "Couldn't set max vcpu count");
         return ERROR_FAIL;
@@ -371,17 +383,7 @@ int libxl__build_pre(libxl__gc *gc, uint32_t domid,
     state->store_port =3D xc_evtchn_alloc_unbound(ctx->xch, domid, state-=
>store_domid);
     state->console_port =3D xc_evtchn_alloc_unbound(ctx->xch, domid, stat=
e->console_domid);
=20
-    rc =3D libxl__arch_domain_create(gc, d_config, state, domid);
-    if (rc) goto out;
-
-    /* Construct a CPUID policy, but only for brand new domains=2E  Domai=
ns
-     * being migrated-in/restored have CPUID handled during the
-     * static_data_done() callback=2E */
-    if (!state->restore && !state->soft_reset)
-        rc =3D libxl__cpuid_legacy(ctx, domid, false, info);
-
-out:
-    return rc;
+    return libxl__arch_domain_create(gc, d_config, state, domid);
 }
=20
 static int set_vnuma_affinity(libxl__gc *gc, uint32_t domid,
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.ec.7b170be177188e7d.1a2840ff739.4e1aaa0e11f7b10c=---

