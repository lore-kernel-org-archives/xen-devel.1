Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39381606A32D
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ha09dheV
Received: from list by lists.xenproject.org with outflank-mailman.1507895.1700955 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2VW-00013M-0B; Mon, 30 Nov 2026 14:37:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507895.1700955; Mon, 30 Nov 2026 14:37:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2VV-00013F-Ss; Mon, 30 Nov 2026 14:37:29 +0000
Received: by outflank-mailman (input) for mailman id 1507895;
 Mon, 30 Nov 2026 14:37:29 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce39f250009157@swg.vates.tech>)
 id 1xY2VV-00012c-8J
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:37:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2VU-004UHH-Kq
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:37:28 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce39f250009157@swg.vates.tech>)
 id 6b0d8a28-2eae-0a2a0a5409dd-0a2a450ad1ee-0
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:28 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a22ce39f250009157@swg.vates.tech>)
 id 6b0d8a28-f2d2-0a2a450a0019-b9ff1c228c31-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:37:28 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a22ce39f250009157.005 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 30 Nov 2026 14:37:24 +0000
Received: from localhost.localdomain (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie)
 by mail2.vates.fr (Postfix) with ESMTPSA id D105981EAA;
 Mon, 30 Nov 2026 15:37:23 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=S++MiBsOV5C73GqXNWYNAD5AAS17rclPh4Ck531TUe4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=ha09dheVAeC3LD9rKNajGiyDsq0rmtMe8KbG51vAGec/3/Si3k1B0AJiEX0vBdWGMjGD4TXHC
 HQaICNeOpt7yUol7S0Ui8mc1/uuZsokfWxaxbWlcwvuiMsDPU5Ds/QxUdkT65zTAEbqPHSSix8R
 ipK2SX+nju1W8NAYIgRqRE4cZi1/ftF7s0Y2YbAroDoEEkqyWx5PDiKdonOUfe5VGYSPeeE2Myi
 2KMRqK7swWpqucaWQ6ajum0nBCZq7BcMmgo1+4WUiaCgsdlQJFQBHook/uo5cBlXgwdK0GZDCay
 0h4NOdM1q3HLOsYTlF+oAoxdfkMYAFdLWiZj9Btn46jQ==
X-Zone-Loop: 645658de37514d44b54c32e74671deee795d1897c4e7
x-campaign-type: default
x-transaction-id: cb77761a-ae23-4ee6-ac98-2138be59ef74
x-swg-uid: 01-4fac8d51-13d4-447a-948a-cc06f4704cd7
X-Mailer: Sweego
Message-ID:
 <1796049444.8631fc262581453bbf619ec5b2062170.1a22ce39f250009157@vates.tech>
x-swg-bid: 1796049444.8631fc262581453bbf619ec5b2062170.1a22ce39f250009157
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
Subject: [RFC PATCH 1/5] x86/xen: Fill basic CPUID information early on PV boot
Date: Mon, 30 Nov 2026 15:36:46 +0100
In-Reply-To: <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
References: <1796049266.8631fc262581453bbf619ec5b2062170.1a22ce0e79a0009157@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.271.96427684530085f2.1a22ce39ce9.153f9439d1e18f48=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796049444074
X-purgate-ID: tlsNG-4011c0/1796049448-5ABD8CFC-D9283B72/0/0
X-purgate-type: clean
X-purgate-size: 2167
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.271.96427684530085f2.1a22ce39ce9.153f9439d1e18f48=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

xen_start_kernel() scans the CPUID leaves and calls get_cpu_cap() to
know whether NX is supported, but cpu_detect() is never called before,
so boot_cpu_data=2Ecpuid_level is still 0 at that point=2E As a result,
get_cpu_cap() skips all the standard leaves (0x1, 0x7, =2E=2E=2E) and only
the extended ones are filled (which happens to be enough for NX)=2E

Anything checking a standard leaf feature before early_cpu_init() thus
sees it as missing=2E E=2Eg=2E kaslr_get_random_long() concludes that neit=
her
RDRAND nor the TSC is available and falls back to reading the i8254 by
port I/O, which faults in a PV guest that early (no I/O privilege yet)=2E

Call cpu_detect() before get_cpu_cap(), like early_identify_cpu() does,
so that boot_cpu_data reflects the actual CPU features=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
Assisted-by: LLM
---
CC: Thomas Gleixner <tglx@kernel=2Eorg>
CC: Ingo Molnar <mingo@redhat=2Ecom>
CC: Borislav Petkov <bp@alien8=2Ede>
CC: Dave Hansen <dave=2Ehansen@linux=2Eintel=2Ecom>
CC: "H=2E Peter Anvin" <hpa@zytor=2Ecom>
CC: Juergen Gross <jgross@suse=2Ecom>
CC: Boris Ostrovsky <boris=2Eostrovsky@oracle=2Ecom>

I'm a bit surprised that we still check for TSC in KASLR despite 111cbb459=
6e3=2E
---
 arch/x86/xen/enlighten_pv=2Ec | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/xen/enlighten_pv=2Ec b/arch/x86/xen/enlighten_pv=2Ec
index c5117a7730d6=2E=2E4a37d493f57c 100644
--- a/arch/x86/xen/enlighten_pv=2Ec
+++ b/arch/x86/xen/enlighten_pv=2Ec
@@ -1424,6 +1424,7 @@ asmlinkage __visible void __init xen_start_kernel(st=
ruct start_info *si)
=20
 	/* Work out if we support NX */
 	cpuid_scan_cpu(&boot_cpu_data);
+	cpu_detect(&boot_cpu_data);
 	get_cpu_cap(&boot_cpu_data);
 	x86_configure_nx();
=20
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.271.96427684530085f2.1a22ce39ce9.153f9439d1e18f48=---

