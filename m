Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E417606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=qStDvEW/
Received: from list by lists.xenproject.org with outflank-mailman.1537144.1716825 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzD-0001As-1I; Thu, 17 Dec 2026 12:53:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537144.1716825; Thu, 17 Dec 2026 12:53:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzC-0001Af-Tq; Thu, 17 Dec 2026 12:53:30 +0000
Received: by outflank-mailman (input) for mailman id 1537144;
 Thu, 17 Dec 2026 12:53:30 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2841084f4000b29b@swg.vates.tech>)
 id 1xeAzC-00019R-2a
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:53:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAzB-008Ovd-7U
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:53:29 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2841084f4000b29b@swg.vates.tech>)
 id 6b23db33-8faa-0a2a0a5109dd-0a2a4506983e-42
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:29 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2841084f4000b29b@swg.vates.tech>)
 id 6b23db48-195a-0a2a45060019-b9ff1c23b67b-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:29 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2841084f4000b29b.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:53:24 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 47C959201DA;
 Thu, 17 Dec 2026 12:53:24 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=YQ59tNsTXSShTfE7Lxkdgea0FM11Hh7xek6rFUxKm2g=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=qStDvEW/B1wbJ+qXv93nHCTtg44kab8tGsfQ3GETRRGOCujerN77YM11oEn6LIZX0tjcZkUTR
 nAPiVFemP9kfxo+W6r+73mCThVqO3VXXKeOXODPL0JB0OOE2brRINon3GyqQGp7oxuIybqimoxG
 oWtFw1L8ef6HH/YbOAYmVgL+4yt2ikIW4HZNkNawbZMQq9OFsMnd/bo9s7LhgWZ4zSbsbsbN84D
 yFSJp0bI57/LFqVMj7SfTA9eDn2KsUIhSP1vD4i2DTjUWoz7xRBcBFuN2dQSqfqYMYMZQIDCoRa
 ALFpaaUazKyAahU4Q5tM7QHTiVhCScfyRuNbKtGzSYKw==
X-Zone-Loop: 3cdac577ea5ae9d3ec54b5c0fd7c015dbc14a27b7ce3
x-campaign-type: default
x-transaction-id: f83c99d9-365f-451c-b0f5-af27f66c6cc3
x-swg-uid: 01-1fbe64ac-944b-41a8-8c57-d95107527482
X-Mailer: Sweego
Message-ID:
 <1797512004.8631fc262581453bbf619ec5b2062170.1a2841084f4000b29b@vates.tech>
x-swg-bid: 1797512004.8631fc262581453bbf619ec5b2062170.1a2841084f4000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v2 06/12] x86: Don't update existing vCPUs when the CPU policy is set
Date: Thu, 17 Dec 2026 13:53:19 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.f0.5bb2b5274c8a086f.1a284108345.6e3963bb083f091b=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797512004422
X-purgate-ID: tlsNG-16d1c6/1797512009-F647377B-14ACA3C2/0/0
X-purgate-type: clean
X-purgate-size: 2451
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.f0.5bb2b5274c8a086f.1a284108345.6e3963bb083f091b=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

domain_cpu_policy_changed() reconfigured every existing vCPU, through
cpu_policy_updated(), and destroyed the vPMU of each when the new policy
has no PMU on Intel=2E  The policy can no longer be set once vCPUs exist,
so this loop never runs=2E

Drop it, and assert that the domain has no vCPUs instead=2E
cpu_policy_updated() is now only called when a vCPU is created, and
vpmu_initialise() already refuses to set up a vPMU for a policy with
pmu_version 0=2E

No functional change=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 xen/arch/x86/domain=2Ec | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/xen/arch/x86/domain=2Ec b/xen/arch/x86/domain=2Ec
index 1601604313=2E=2Ecdf573e341 100644
--- a/xen/arch/x86/domain=2Ec
+++ b/xen/arch/x86/domain=2Ec
@@ -287,8 +287,8 @@ void update_guest_memory_policy(struct vcpu *v,
 }
=20
 /*
- * Called during vcpu construction, and each time the toolstack changes t=
he
- * CPU policy configuration for the domain=2E
+ * Called during vcpu construction=2E  The domain's CPU policy can't chan=
ge
+ * afterwards=2E
  */
 static void cpu_policy_updated(struct vcpu *v)
 {
@@ -299,7 +299,6 @@ static void cpu_policy_updated(struct vcpu *v)
 void domain_cpu_policy_changed(struct domain *d)
 {
     const struct cpu_policy *p =3D d->arch=2Ecpu_policy;
-    struct vcpu *v;
=20
     if ( is_pv_domain(d) )
     {
@@ -452,15 +451,11 @@ void domain_cpu_policy_changed(struct domain *d)
         }
     }
=20
-    for_each_vcpu ( d, v )
-    {
-        cpu_policy_updated(v);
-
-        /* If PMU version is zero then the guest doesn't have VPMU */
-        if ( boot_cpu_data=2Evendor =3D=3D X86_VENDOR_INTEL &&
-             p->basic=2Epmu_version =3D=3D 0 )
-            vpmu_destroy(v);
-    }
+    /*
+     * The policy can't change once vCPUs exist: each one is configured f=
rom
+     * it, by cpu_policy_updated(), when it is created=2E
+     */
+    ASSERT(!domain_vcpu(d, 0));
 }
=20
 unsigned int arch_domain_struct_memflags(void)
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.f0.5bb2b5274c8a086f.1a284108345.6e3963bb083f091b=---

