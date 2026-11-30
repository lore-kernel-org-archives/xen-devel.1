Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14925606A338
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=bKLNhuli
Received: from list by lists.xenproject.org with outflank-mailman.1507902.1700983 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Vd-0001oP-Q3; Mon, 30 Nov 2026 14:37:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507902.1700983; Mon, 30 Nov 2026 14:37:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Vd-0001oI-NA; Mon, 30 Nov 2026 14:37:37 +0000
Received: by outflank-mailman (input) for mailman id 1507902;
 Mon, 30 Nov 2026 14:37:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3c68a0009157@swg.vates.tech>)
 id 1xY2Vc-0001Yq-7e
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:37:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2Vb-001Hyb-KJ
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:37:35 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3c68a0009157@swg.vates.tech>)
 id 6b0d8a25-e002-0a2a0a5209dd-0a2a4507b7a6-44
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:35 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3c68a0009157@swg.vates.tech>)
 id 6b0d8a2e-b4ea-0a2a45070019-b9ff1c22ab99-4
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:35 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a22ce3c68a0009157.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 30 Nov 2026 14:37:34 +0000
Received: from localhost.localdomain (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 28F9B81EAA;
 Mon, 30 Nov 2026 15:37:34 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=vri47u7x1t0kg/pDZPpPnKxbpDZZmzzH8hlocK7kOs4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=bKLNhuli7pGYjBrAc5oKPOKgD79tPkjVxHFUL5lajvcX1YfK9Khs0L+MZ0nHbuUW8w37Jhan1
 Yqb9S6gjq7S0lkCSX0LppSPXza4yy+yOpjdcuLsI01NlO7Zke6gd1PWa5i5TgZCLrFqa2tt/zRG
 Hneq1rXpab0TI8MEWZSitAQskFmJKUG6onyzt9pzAT/yIQhgxFYdgNKLDX4ZECfeMUVHp0NoqD/
 sES3l5RCP3YL5y+G5e9dElCX4MKqdgZ8B0jZO03DjPaV4kaNngeIrjoQMplH3N4PkXcsWHSoIsZ
 +J44ROhE9JALh9yfnnKSQ0m+IpfPP8JaTkMP2mAkJv3w==
X-Zone-Loop: 2b4b9b102d5e85fc4ecc0f2ceb472897ed1fccc1f310
x-campaign-type: default
x-transaction-id: 43fb340d-49a7-4cc3-a495-eaedc92be632
x-swg-uid: 01-c537834b-dd9b-4093-8600-957675f862df
X-Mailer: Sweego
Message-ID:
 <1796049454.8631fc262581453bbf619ec5b2062170.1a22ce3c68a0009157@vates.tech>
x-swg-bid: 1796049454.8631fc262581453bbf619ec5b2062170.1a22ce3c68a0009157
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org,
	x86@kernel.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Subject: [RFC PATCH 4/5] x86/xen: Support memory KASLR for PV guests
Date: Mon, 30 Nov 2026 15:36:49 +0100
In-Reply-To: <20261130143650.113116-2-teddy.astie@vates.tech>
References: <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
 <20261130143650.113116-2-teddy.astie@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.274.4a858e396fa1723c.1a22ce3c4d8.fbf102348c67b45e=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796049454296
X-purgate-ID: tlsNG-ef75cf/1796049455-34CCFAE4-7E1F86E9/0/0
X-purgate-type: clean
X-purgate-size: 3447
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.274.4a858e396fa1723c.1a22ce3c4d8.fbf102348c67b45e=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Memory KASLR (CONFIG_RANDOMIZE_MEMORY) is never enabled for Xen PV
guests as KASLR_FLAG is normally set by the decompressor, which isn't
used for PV=2E Just setting it isn't enough though: kernel_randomize_memor=
y()
then moves PAGE_OFFSET in setup_arch(), while the direct map already
built by xen_setup_kernel_pagetable() is at the default location, and
the guest crashes on the next __va() access=2E

Randomize the memory regions in xen_start_kernel() instead, right before
the initial page tables are built=2E Handle "nokaslr" there, as nothing
else does it for PV=2E

As the final memory map is only known later (xen_memory_setup()), size
the direct map region for the largest possible one (MAXMEM)=2E This costs
some entropy, similarly to what CONFIG_ZONE_DEVICE does=2E

Tested as PV domU (1G and 16G, SMP) and PV dom0 with upstream Xen, with
and without "nokaslr": direct map, vmalloc and vmemmap bases change
across boots=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
Assisted-by: LLM
---
CC: Juergen Gross <jgross@suse=2Ecom>
CC: Boris Ostrovsky <boris=2Eostrovsky@oracle=2Ecom>

 arch/x86/xen/enlighten_pv=2Ec | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/x86/xen/enlighten_pv=2Ec b/arch/x86/xen/enlighten_pv=2Ec
index 4a37d493f57c=2E=2E4231eb7d4ad7 100644
--- a/arch/x86/xen/enlighten_pv=2Ec
+++ b/arch/x86/xen/enlighten_pv=2Ec
@@ -64,6 +64,8 @@
 #include <asm/msr=2Eh>
 #include <asm/traps=2Eh>
 #include <asm/setup=2Eh>
+#include <asm/cmdline=2Eh>
+#include <asm/kaslr=2Eh>
 #include <asm/desc=2Eh>
 #include <asm/pgalloc=2Eh>
 #include <asm/tlbflush=2Eh>
@@ -1324,6 +1326,31 @@ static void __init xen_domu_set_legacy_features(voi=
d)
=20
 extern void early_xen_iret_patch(void);
=20
+/*
+ * Unlike on bare metal, where the direct map is populated on demand unti=
l
+ * init_mem_mapping(), Xen PV builds it in xen_setup_kernel_pagetable() a=
nd
+ * uses it right away=2E So the memory regions have to be randomized befo=
re
+ * that, rather than in setup_arch()=2E
+ */
+static void __init xen_randomize_memory(void)
+{
+	unsigned long saved_max_pfn =3D max_pfn;
+
+	if (!IS_ENABLED(CONFIG_RANDOMIZE_MEMORY) ||
+	    cmdline_find_option_bool(xen_start_info->cmd_line, "nokaslr"))
+		return;
+
+	boot_params=2Ehdr=2Eloadflags |=3D KASLR_FLAG;
+
+	/*
+	 * The final memory map isn't known yet (see xen_memory_setup()), so
+	 * size the direct map region for the largest one possible=2E
+	 */
+	max_pfn =3D PFN_DOWN(MAXMEM);
+	kernel_randomize_memory();
+	max_pfn =3D saved_max_pfn;
+}
+
 /* First C function to be called on Xen boot */
 asmlinkage __visible void __init xen_start_kernel(struct start_info *si)
 {
@@ -1472,6 +1499,8 @@ asmlinkage __visible void __init xen_start_kernel(st=
ruct start_info *si)
=20
 	local_irq_disable();
=20
+	xen_randomize_memory();
+
 	xen_raw_console_write("mapping kernel into physical memory\n");
 	xen_setup_kernel_pagetable((pgd_t *)xen_start_info->pt_base,
 				   xen_start_info->nr_pages);
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.274.4a858e396fa1723c.1a22ce3c4d8.fbf102348c67b45e=---

