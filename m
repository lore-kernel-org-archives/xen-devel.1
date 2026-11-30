Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD5D606A32C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=CjrqBdy2
Received: from list by lists.xenproject.org with outflank-mailman.1507897.1700966 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2VY-0001Hg-7p; Mon, 30 Nov 2026 14:37:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507897.1700966; Mon, 30 Nov 2026 14:37:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2VY-0001HU-2r; Mon, 30 Nov 2026 14:37:32 +0000
Received: by outflank-mailman (input) for mailman id 1507897;
 Mon, 30 Nov 2026 14:37:31 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3ae410009157@swg.vates.tech>)
 id 1xY2VX-0001GQ-BV
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:37:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2VW-004UHH-O5
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:37:30 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3ae410009157@swg.vates.tech>)
 id 6b0d8a28-2eae-0a2a0a5409dd-0a2a450ad1ee-6
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:30 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3ae410009157@swg.vates.tech>)
 id 6b0d8a2a-f2d2-0a2a450a0019-b9ff1c12ac79-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:30 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a22ce3ae410009157.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 30 Nov 2026 14:37:28 +0000
Received: from localhost.localdomain (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id E2E31820C3;
 Mon, 30 Nov 2026 15:37:27 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=Kexe5nbByUWKwzc8eMqMet5SCSXfMdrEpUXU9kaetCs=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=CjrqBdy2o3bldhrw1rshipjCKZ2Vk9GKSdPnM2wRghL5DnElIf0du+HLu5XGbMjHKiY2DvPxK
 zh1oOdivPjBl+kKj4OpZ/BbTmtpAlnW7mtENGjSmB53Gygge/Lv/m6tW0YjsQ09ZRhmTGbJS0Jr
 5BXxpfxIzaBm/gbIjMByDu0W3/HMOJgcZ8Bgq1x3g7sAjMqbm2o9vypOcr97sdrJWpnlXum6idb
 yKcjeyUICFzTo9OTl9kXypzkcU2PdCe2yoOHZG+a4eBwY3+z/LN5J/S7TJcxQ6Aw3qLh4quODOs
 gujVNI2uFl2ThuOWWbb8NKn3jAcw01pSIW4iInJtCV7A==
X-Zone-Loop: de481347bc91a7b3717a128f6b46007c5545939565c6
x-campaign-type: default
x-transaction-id: 33582958-b274-46f2-a654-8b6d2f0fa6f4
x-swg-uid: 01-29f78967-9de9-4e27-9c1e-1ad7b976fff2
X-Mailer: Sweego
Message-ID:
 <1796049448.8631fc262581453bbf619ec5b2062170.1a22ce3ae410009157@vates.tech>
x-swg-bid: 1796049448.8631fc262581453bbf619ec5b2062170.1a22ce3ae410009157
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org,
	x86@kernel.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Subject: [RFC PATCH 2/5] x86/mm/kaslr: Allow memory regions to be randomized before setup_arch()
Date: Mon, 30 Nov 2026 15:36:47 +0100
In-Reply-To: <20261130143650.113116-2-teddy.astie@vates.tech>
References: <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
 <20261130143650.113116-2-teddy.astie@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.272.361ce7b8f3c6419e.1a22ce3acc8.f8bc6ee407910fa7=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796049448136
X-purgate-ID: tlsNG-4011c0/1796049450-514C7CFC-87ED60D3/0/0
X-purgate-type: clean
X-purgate-size: 2763
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.272.361ce7b8f3c6419e.1a22ce3acc8.f8bc6ee407910fa7=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

kernel_randomize_memory() is called from setup_arch(), which works
because on bare metal, the direct map is only populated on demand by
the early page fault handler until init_mem_mapping()=2E

This isn't the case for Xen PV, where the direct map is built early
in xen_start_kernel() and used right away, so the regions need to be
randomized before that=2E

Make kernel_randomize_memory() a no-op once the regions have been
randomized, so that an early caller isn't overridden by setup_arch()=2E
Warn if the direct map region turns out to be too small for the final
max_pfn=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
Assisted-by: LLM
---
Perhaps the Xen PV specific comments can be stripped out ?

CC: Thomas Gleixner <tglx@kernel=2Eorg>
CC: Ingo Molnar <mingo@redhat=2Ecom>
CC: Borislav Petkov <bp@alien8=2Ede>
CC: Dave Hansen <dave=2Ehansen@linux=2Eintel=2Ecom>
CC: "H=2E Peter Anvin" <hpa@zytor=2Ecom>
CC: Juergen Gross <jgross@suse=2Ecom>
CC: Boris Ostrovsky <boris=2Eostrovsky@oracle=2Ecom>
---
 arch/x86/mm/kaslr=2Ec | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/x86/mm/kaslr=2Ec b/arch/x86/mm/kaslr=2Ec
index 834641c6049a=2E=2E1144bba63eef 100644
--- a/arch/x86/mm/kaslr=2Ec
+++ b/arch/x86/mm/kaslr=2Ec
@@ -69,6 +69,8 @@ static __initdata struct kaslr_memory_region {
  */
 unsigned long direct_map_physmem_end __ro_after_init;
=20
+static bool memory_randomized __initdata;
+
 /* Get size in bytes used by the memory region */
 static inline unsigned long get_padding(struct kaslr_memory_region *regio=
n)
 {
@@ -85,6 +87,16 @@ void __init kernel_randomize_memory(void)
 	unsigned long remain_entropy;
 	unsigned long vmemmap_size;
=20
+	/*
+	 * Xen PV has to randomize the layout before setup_arch(), as its
+	 * direct map is built (and used) right away, at the final location=2E
+	 * Don't move the regions behind its back=2E
+	 */
+	if (memory_randomized) {
+		WARN_ON(PFN_PHYS(max_pfn) - 1 > direct_map_physmem_end);
+		return;
+	}
+
 	vaddr_start =3D pgtable_l5_enabled() ? __PAGE_OFFSET_BASE_L5 : __PAGE_OF=
FSET_BASE_L4;
 	vaddr =3D vaddr_start;
=20
@@ -166,6 +178,8 @@ void __init kernel_randomize_memory(void)
 		vaddr =3D round_up(vaddr + 1, PUD_SIZE);
 		remain_entropy -=3D entropy;
 	}
+
+	memory_randomized =3D true;
 }
=20
 void __meminit init_trampoline_kaslr(void)
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.272.361ce7b8f3c6419e.1a22ce3acc8.f8bc6ee407910fa7=---

