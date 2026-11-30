Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2DC606A32D
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=S/IZA0T4
Received: from list by lists.xenproject.org with outflank-mailman.1507903.1700992 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Vg-00026h-1t; Mon, 30 Nov 2026 14:37:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507903.1700992; Mon, 30 Nov 2026 14:37:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Vf-00026S-UQ; Mon, 30 Nov 2026 14:37:39 +0000
Received: by outflank-mailman (input) for mailman id 1507903;
 Mon, 30 Nov 2026 14:37:38 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3d16d0009157@swg.vates.tech>)
 id 1xY2Ve-000206-N7
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:37:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2Ve-001Hyb-3M
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:37:38 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3d16d0009157@swg.vates.tech>)
 id 6b0d8a31-e002-0a2a0a5209dd-0a2a4507ea1e-2
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:38 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce3d16d0009157@swg.vates.tech>)
 id 6b0d8a2e-b4ea-0a2a45070019-b9ff1c22ab99-5
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:37 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a22ce3d16d0009157.002 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 30 Nov 2026 14:37:37 +0000
Received: from localhost.localdomain (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id 046F081C5E;
 Mon, 30 Nov 2026 15:37:37 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=jUqXZOmp/kc6wcV57qyz4g0TuMYBdHKmZq8p4o/Vaj4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=S/IZA0T4T0LGIJd7CL3GpjEC1ixIwaV2dwj1EreWd6zFsIXqSTL5Gf1OIArRM0xuzTdYre19F
 GMf1PfEa6v/F6QQbRB4GxVD15OfdKoz/Xy1iZxhnDccy4lT8U628b0JQ+93jnnhLZCzue5NbCUt
 xM9YzmC2AowsWoHnJCcLm9GbgkoFTovEmbfsE2Dqq3/AcNxJ/XijXpy7nzZV6MD5dOg/Mu2ntqs
 82JICHaCD4cg1/TlkZL2hStrCzJRreLEo4RVrbIkxNv/QyIHx09w48Fbeq7In/vBxMGc20CzHQh
 yZqjmkf2MbmwNClAO5T/KM4eqfHrOvhpljL0qCqzLGpA==
X-Zone-Loop: 70d441e30914d04906a7041311afcd113de6d917d58d
x-campaign-type: default
x-transaction-id: 505635e9-ab16-4a10-abc5-55c7858d45e1
x-swg-uid: 01-37d623d1-98bc-42aa-aca8-cf04908088e0
X-Mailer: Sweego
Message-ID:
 <1796049457.8631fc262581453bbf619ec5b2062170.1a22ce3d16d0009157@vates.tech>
x-swg-bid: 1796049457.8631fc262581453bbf619ec5b2062170.1a22ce3d16d0009157
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org,
	x86@kernel.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>
Subject: [RFC PATCH 5/5] x86/pvh: Enable memory KASLR
Date: Mon, 30 Nov 2026 15:36:50 +0100
In-Reply-To: <20261130143650.113116-2-teddy.astie@vates.tech>
References: <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
 <20261130143650.113116-2-teddy.astie@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.275.a18ca9ca931ccaf9.1a22ce3cff9.f5f0e4af9f763400=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796049457145
X-purgate-ID: tlsNG-ef75cf/1796049458-35CC7AE4-F51689AA/0/0
X-purgate-type: clean
X-purgate-size: 2104
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.275.a18ca9ca931ccaf9.1a22ce3cff9.f5f0e4af9f763400=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

PVH guests boot the uncompressed kernel directly, so nothing sets
KASLR_FLAG and memory randomization is never enabled, although the
regular setup_arch() path is used and works fine with it=2E

Set KASLR_FLAG in init_pvh_bootparams() unless "nokaslr" is passed on
the command line=2E

Tested as PVH domU (1G and 16G) with upstream Xen, with and without
"nokaslr"=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
Assisted-by: LLM
---
CC: Juergen Gross <jgross@suse=2Ecom>
CC: Boris Ostrovsky <boris=2Eostrovsky@oracle=2Ecom>

 arch/x86/platform/pvh/enlighten=2Ec | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/x86/platform/pvh/enlighten=2Ec b/arch/x86/platform/pvh/e=
nlighten=2Ec
index 88632c661430=2E=2E41057d42c92a 100644
--- a/arch/x86/platform/pvh/enlighten=2Ec
+++ b/arch/x86/platform/pvh/enlighten=2Ec
@@ -4,6 +4,7 @@
 #include <xen/hvc-console=2Eh>
=20
 #include <asm/bootparam=2Eh>
+#include <asm/cmdline=2Eh>
 #include <asm/io_apic=2Eh>
 #include <asm/hypervisor=2Eh>
 #include <asm/e820/api=2Eh>
@@ -74,6 +75,16 @@ static void __init init_pvh_bootparams(bool xen_guest)
 	pvh_bootparams=2Ehdr=2Ecmd_line_ptr =3D
 		pvh_start_info=2Ecmdline_paddr;
=20
+	/*
+	 * There is no decompressor to handle "nokaslr" and set KASLR_FLAG,
+	 * do it here so that memory randomization is enabled=2E
+	 */
+	if (IS_ENABLED(CONFIG_RANDOMIZE_MEMORY) &&
+	    !(pvh_start_info=2Ecmdline_paddr &&
+	      cmdline_find_option_bool(__va(pvh_start_info=2Ecmdline_paddr),
+				       "nokaslr")))
+		pvh_bootparams=2Ehdr=2Eloadflags |=3D KASLR_FLAG;
+
 	/* The first module is always ramdisk=2E */
 	if (pvh_start_info=2Enr_modules) {
 		struct hvm_modlist_entry *modaddr =3D
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.275.a18ca9ca931ccaf9.1a22ce3cff9.f5f0e4af9f763400=---

