Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB68C606A684
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=BE9PTD3w
Received: from list by lists.xenproject.org with outflank-mailman.1507901.1700975 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Vc-0001Ze-G9; Mon, 30 Nov 2026 14:37:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507901.1700975; Mon, 30 Nov 2026 14:37:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Vc-0001ZS-A8; Mon, 30 Nov 2026 14:37:36 +0000
Received: by outflank-mailman (input) for mailman id 1507901;
 Mon, 30 Nov 2026 14:37:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3ba680009157@swg.vates.tech>)
 id 1xY2Vb-0001Xv-Bd
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:37:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2Va-001Hyb-No
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:37:34 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3ba680009157@swg.vates.tech>)
 id 6b0d8a25-e002-0a2a0a5209dd-0a2a4507b7a6-42
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:34 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3ba680009157@swg.vates.tech>)
 id 6b0d8a2e-b4ea-0a2a45070019-b9ff1c22ab99-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:34 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a22ce3ba680009157.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 30 Nov 2026 14:37:31 +0000
Received: from localhost.localdomain (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 1E08281EAA;
 Mon, 30 Nov 2026 15:37:31 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=OZF1uzGVXcpzRtS4/+LJLuanJ+SVvfIn3x8gJcl9NVo=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=BE9PTD3wvPuX+k+WtFWQntXw+k+xxXb99Nys1SBmc9M9oR53sSPfjhPtzmauY+ED5bz3LAoG3
 +TCWcCoKibOZyqpDXmpe0P94ymqu+OVl0WioA9sUsQVGHO4ZcBhrq2tJAq7NSTw5wyZ7WaKURqJ
 uyR0c3bExMkzcvuTQjTVRBlnxhTFoJGdLnqEodRlL6zU+VNAix0P8z8t9lfyeqI7uJXiwhcBQlS
 F1PIT0gjb4nfmeNfDewRo0lM8YFdX6L0W06zeVdvAMwobFvpN8Bf4u+ShbOHdHPQmJjwFxmoPqF
 8MuqwqqtqdqiLUb6tTJXwRtb+xVZllNThcNlcvlmInLg==
X-Zone-Loop: 2ee79e16fee984eb6bb820480f2ddedb8b150bd27186
x-campaign-type: default
x-transaction-id: f3619b52-e582-46ae-afb1-58ec00864ae1
x-swg-uid: 01-b1101edb-bbe7-4cee-a989-9fbe557d17a9
X-Mailer: Sweego
Message-ID:
 <1796049451.8631fc262581453bbf619ec5b2062170.1a22ce3ba680009157@vates.tech>
x-swg-bid: 1796049451.8631fc262581453bbf619ec5b2062170.1a22ce3ba680009157
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org,
	x86@kernel.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Subject: [RFC PATCH 3/5] x86/xen: Build the initial PV direct map at PAGE_OFFSET
Date: Mon, 30 Nov 2026 15:36:48 +0100
In-Reply-To: <20261130143650.113116-2-teddy.astie@vates.tech>
References: <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
 <20261130143650.113116-2-teddy.astie@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.273.33e298cd4975b449.1a22ce3b8ee.766d930f7d500df6=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796049451247
X-purgate-ID: tlsNG-ef75cf/1796049454-34ECEAE4-C51742C2/0/0
X-purgate-type: clean
X-purgate-size: 3168
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.273.33e298cd4975b449.1a22ce3b8ee.766d930f7d500df6=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

xen_setup_kernel_pagetable() unconditionally grafts the initial
physical mapping at __PAGE_OFFSET_BASE_L4 (L4[273][0]), which only
matches PAGE_OFFSET as long as it isn't randomized=2E

Use PAGE_OFFSET instead=2E As it is only PUD aligned when randomized,
also use pud_index(PAGE_OFFSET) rather than 0 for the L3 entry=2E

No functional change without memory randomization=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
Assisted-by: LLM
---
CC: Juergen Gross <jgross@suse=2Ecom>
CC: Boris Ostrovsky <boris=2Eostrovsky@oracle=2Ecom>

 arch/x86/xen/mmu_pv=2Ec | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/arch/x86/xen/mmu_pv=2Ec b/arch/x86/xen/mmu_pv=2Ec
index 377c3c0d9f20=2E=2Ecae5d1cf02fd 100644
--- a/arch/x86/xen/mmu_pv=2Ec
+++ b/arch/x86/xen/mmu_pv=2Ec
@@ -1788,18 +1788,23 @@ void __init xen_setup_kernel_pagetable(pgd_t *pgd,=
 unsigned long max_pfn)
 	/* Zap identity mapping */
 	init_top_pgt[0] =3D __pgd(0);
=20
-	init_top_pgt[pgd_index(__PAGE_OFFSET_BASE_L4)]=2Epgd =3D
+	/*
+	 * PAGE_OFFSET may have been randomized (CONFIG_RANDOMIZE_MEMORY), it
+	 * is PUD aligned but not necessarily PGD aligned=2E
+	 */
+	init_top_pgt[pgd_index(PAGE_OFFSET)]=2Epgd =3D
 		__pa_symbol(level3_ident_pgt) + _KERNPG_TABLE_NOENC;
 	init_top_pgt[pgd_index(__START_KERNEL_map)]=2Epgd =3D
 		__pa_symbol(level3_kernel_pgt) + _PAGE_TABLE_NOENC;
-	level3_ident_pgt[0]=2Epud =3D __pa_symbol(level2_ident_pgt) + _KERNPG_TA=
BLE_NOENC;
+	level3_ident_pgt[pud_index(PAGE_OFFSET)]=2Epud =3D
+		__pa_symbol(level2_ident_pgt) + _KERNPG_TABLE_NOENC;
=20
 	/* Pre-constructed entries are in pfn, so convert to mfn */
-	/* L4[273] -> level3_ident_pgt  */
+	/* L4[pgd_index(PAGE_OFFSET)] -> level3_ident_pgt  */
 	/* L4[511] -> level3_kernel_pgt */
 	convert_pfn_mfn(init_top_pgt);
=20
-	/* L3_i[0] -> level2_ident_pgt */
+	/* L3_i[pud_index(PAGE_OFFSET)] -> level2_ident_pgt */
 	convert_pfn_mfn(level3_ident_pgt);
 	/* L3_k[510] -> level2_kernel_pgt */
 	/* L3_k[511] -> level2_fixmap_pgt */
@@ -1815,8 +1820,8 @@ void __init xen_setup_kernel_pagetable(pgd_t *pgd, u=
nsigned long max_pfn)
 	addr[0] =3D (unsigned long)pgd;
 	addr[1] =3D (unsigned long)l3;
 	addr[2] =3D (unsigned long)l2;
-	/* Graft it onto L4[273][0]=2E Note that we creating an aliasing problem=
:
-	 * Both L4[273][0] and L4[511][510] have entries that point to the same
+	/* Graft it onto L4[PAGE_OFFSET]=2E Note that we creating an aliasing pr=
oblem:
+	 * Both L4[PAGE_OFFSET] and L4[511][510] have entries that point to the =
same
 	 * L2 (PMD) tables=2E Meaning that if you modify it in __va space
 	 * it will be also modified in the __ka space! (But if you just
 	 * modify the PMD table to point to other PTE's or none, then you
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.273.33e298cd4975b449.1a22ce3b8ee.766d930f7d500df6=---

