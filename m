Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0A5606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=OCBcpquv
Received: from list by lists.xenproject.org with outflank-mailman.1537156.1716842 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzT-00027h-MK; Thu, 17 Dec 2026 12:53:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537156.1716842; Thu, 17 Dec 2026 12:53:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzT-00027H-H8; Thu, 17 Dec 2026 12:53:47 +0000
Received: by outflank-mailman (input) for mailman id 1537156;
 Thu, 17 Dec 2026 12:53:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28410c3e6000b29b@swg.vates.tech>)
 id 1xeAzR-00023b-SF
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:53:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAzR-006J25-8w
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:53:45 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28410c3e6000b29b@swg.vates.tech>)
 id 6b23db54-bab6-0a2a0a5309dd-0a2a4503b22e-14
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:45 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28410c3e6000b29b@swg.vates.tech>)
 id 6b23db58-fae8-0a2a45030019-b9ff1c229a07-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:45 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a28410c3e6000b29b.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:53:40 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 24D359201DA;
 Thu, 17 Dec 2026 12:53:40 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=6IymJLndayXFRHsWBJQHafq5s8ZTDkdhoyV6hZ1y6Gs=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=OCBcpquvT2T3elGVZuIbeCGxxg2SKCu/ndF5R7Dnxxfv8qTgkAUY/JgwoekuaFmIsv1Hg80Xz
 4A+4fbhuOuIttCOlBfPtAoQufiAQJUXwUwZaRvpdQGAVvOdzysfZw/o3Q/W6xfnSf2yH8fPnUNX
 YpJTz3Be+ZovWJiOAk8q3e4dlZKW+eB+TtgCyG05bs0HNepb6xxOdimjHd3TJOEZIuQMxlLpwIM
 ketPaa89EJxBBI5JCiUlDAWFG/eLmO8piUQ+lcfgfpFN3M63riGVi7H/QgqnUvznDKHP9foT9Gs
 s1cSx9chGKIuTCCPSUQ/TnU5cnD7Cirisk6UD5PNlSaw==
X-Zone-Loop: 9b635904a70ac054914c90922ee018e443e0512fcef0
x-campaign-type: default
x-transaction-id: 1e52ea5f-2a3d-47b1-8233-1c78a183a24c
x-swg-uid: 01-8a8f6a19-a746-4185-b329-39878e84fc54
X-Mailer: Sweego
Message-ID:
 <1797512021.8631fc262581453bbf619ec5b2062170.1a28410c3e6000b29b@vates.tech>
x-swg-bid: 1797512021.8631fc262581453bbf619ec5b2062170.1a28410c3e6000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v2 08/12] x86/xstate: Size a vCPU's XSAVE area from its domain's CPU policy
Date: Thu, 17 Dec 2026 13:53:35 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.f2.78f62fd4bd3d9bdc.1a28410c138.34b6e04be2b27e4d=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797512020281
X-purgate-ID: tlsNG-33051d/1797512025-6D8D54E9-E6EC317F/0/0
X-purgate-type: clean
X-purgate-size: 3261
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.f2.78f62fd4bd3d9bdc.1a28410c138.34b6e04be2b27e4d=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Every vCPU gets an XSAVE area of xsave_cntxt_size, large enough for every
component Xen enables in hardware=2E The domain's CPU policy may allow far
fewer: a domain levelled for migration, one with AVX-512 or AMX hidden,
or one without XSAVE at all=2E AMX tile data alone is 8 KiB per vCPU,
allocated even when the guest can never enable it=2E

A domain's CPU policy can no longer change once it has vCPUs, so it is
known when the area is allocated=2E The guest can't enable more than the
policy's maximum XCR0, as handle_xsetbv() checks, and validate_xstate()
applies the same limit to the state loaded by the toolstack=2E  Xen saves
at most xcr0_accum, setting XCR0 to it around XSAVE, always in the
uncompressed format=2E Size the area as the uncompressed size of the
policy's maximum XCR0=2E

Keep XSTATE_AREA_MIN_SIZE as the minimum, which also covers a policy
without XSAVE: such a vCPU only uses FXSAVE/FXRSTOR, on the start of the
area=2E

Suggested-by: Andrew Cooper <andrew=2Ecooper3@citrix=2Ecom>
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 xen/arch/x86/xstate=2Ec | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/xen/arch/x86/xstate=2Ec b/xen/arch/x86/xstate=2Ec
index 7c57d9dc24=2E=2E55834a22b9 100644
--- a/xen/arch/x86/xstate=2Ec
+++ b/xen/arch/x86/xstate=2Ec
@@ -513,22 +513,22 @@ bool xsave_enabled(const struct vcpu *v)
 int xstate_alloc_save_area(struct vcpu *v)
 {
     struct xsave_struct *save_area;
-    unsigned int size;
+    uint64_t xcr0_max =3D cpu_policy_xcr0_max(v->domain->arch=2Ecpu_polic=
y);
+    unsigned int size =3D XSTATE_AREA_MIN_SIZE;
=20
-    if ( !cpu_has_xsave )
-    {
-        /*
-         * On non-XSAVE systems, we allocate an XSTATE buffer for simplic=
ity=2E
-         * XSTATE is backwards compatible to FXSAVE, and only one cacheli=
ne
-         * larger=2E
-         */
-        size =3D XSTATE_AREA_MIN_SIZE;
-    }
-    else
-    {
-        size =3D xsave_cntxt_size;
-        BUG_ON(size < XSTATE_AREA_MIN_SIZE);
-    }
+    /*
+     * The domain's CPU policy can't change once it has vCPUs, and its
+     * xcr0_accum never exceeds the policy's maximum XCR0 (see
+     * handle_xsetbv() and validate_xstate())=2E  Guest state is always s=
aved
+     * in the uncompressed format, so cover the components up to the last
+     * one the policy allows=2E
+     *
+     * On non-XSAVE systems, or for a policy without XSAVE, still allocat=
e an
+     * XSTATE buffer for simplicity=2E  XSTATE is backwards compatible to
+     * FXSAVE, and only one cacheline larger=2E
+     */
+    if ( cpu_has_xsave && xcr0_max )
+        size =3D max(size, xstate_uncompressed_size(xcr0_max));
=20
     /* XSAVE/XRSTOR requires the save area be 64-byte-boundary aligned=2E=
 */
     BUILD_BUG_ON(__alignof(*save_area) < 64);
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.f2.78f62fd4bd3d9bdc.1a28410c138.34b6e04be2b27e4d=---

