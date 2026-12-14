Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5C9606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=JY34Qbrc
Received: from list by lists.xenproject.org with outflank-mailman.1530216.1712912 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8Kn-0006NG-MH; Mon, 14 Dec 2026 15:51:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530216.1712912; Mon, 14 Dec 2026 15:51:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8Kn-0006N9-JA; Mon, 14 Dec 2026 15:51:29 +0000
Received: by outflank-mailman (input) for mailman id 1530216;
 Mon, 14 Dec 2026 15:51:29 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a275406fcd000a182@swg.vates.tech>)
 id 1xd8Kn-0006My-6h
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:51:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd8Km-00Fwo2-Jm
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:51:28 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a275406fcd000a182@swg.vates.tech>)
 id 6b20105b-bab6-0a2a0a5309dd-0a2a450a8bf0-48
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:51:28 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a275406fcd000a182@swg.vates.tech>)
 id 6b201080-f2d2-0a2a450a0019-b9ff1c238afd-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:51:28 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a275406fcd000a182.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 15:51:26 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 5D284835F3;
 Mon, 14 Dec 2026 16:51:26 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=fg0FHKTrH5MMNKCIKAjzjqh6m9geMnVZ7BwvmBzxVNI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=JY34QbrcONmHnmKE6EQFuRQfXw8dIEN54+k1sI/ybN60aZyj40ALQL2A93Vv+nYCHEa6puu7b
 JXdmRjZW98p6W8jIeKVgUxAjH6TqEchyFXRRl0HpUoON8evWDiuglcPRbt4Uo6kv/yIMMn2n29K
 z7xPTD8I/PXKBjyKUJEHcKDmaw26gO6JzfesvuDnvtZE8pAR43rfkcJZQOx1MRYxEKMjRzp6j3G
 +BCXFfJuoofX9vQORnUT9Sr85yGGPS7aA+8bEoO7912mQ3BHlwsneJad4/O7SjB/DdldrAAfonu
 l56qqRHzI/Trute9AHyNIPaeDmrA2tzFgu+dfZJp2Ncw==
X-Zone-Loop: db3cb05e6fefcb6c2679f20f3774ad470d029ec60442
x-campaign-type: default
x-transaction-id: 7ab5a1ed-5724-41e8-840b-293f60f4ef92
x-swg-uid: 01-ccfebe66-2491-49a9-a951-7a78401a7dec
X-Mailer: Sweego
Message-ID:
 <1797263486.8631fc262581453bbf619ec5b2062170.1a275406fcd000a182@vates.tech>
x-swg-bid: 1797263486.8631fc262581453bbf619ec5b2062170.1a275406fcd000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH 2/2] x86emul: Fix x86emul_read_xcr0 potentially reporting xcr0=0
Date: Mon, 14 Dec 2026 16:51:18 +0100
In-Reply-To: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.621.1440afffab44e935.1a275406e29.42be84214faaccbb=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797263486505
X-purgate-ID: tlsNG-4011c0/1797263488-595C3CFC-F4FE78D7/0/0
X-purgate-type: clean
X-purgate-size: 1321
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.621.1440afffab44e935.1a275406e29.42be84214faaccbb=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

xcr0 can't be 0, yet, it can through this function can if xcr0 never
previously got set by the guest through xsetbv=2E This could show up in
a emulated xgetbv that returns 0 in this case=2E

Fix it by using the newly introduced vcpu_xcr0() helper=2E

Fixes: 8ea908be6135 ("x86emul: abstract out XCRn accesses")
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 xen/arch/x86/x86_emulate/util-xen=2Ec | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/x86/x86_emulate/util-xen=2Ec b/xen/arch/x86/x86_emul=
ate/util-xen=2Ec
index 7bdb647e6a=2E=2Ed81a8a48a9 100644
--- a/xen/arch/x86/x86_emulate/util-xen=2Ec
+++ b/xen/arch/x86/x86_emulate/util-xen=2Ec
@@ -118,7 +118,7 @@ int cf_check x86emul_read_xcr(unsigned int reg, uint64=
_t *val,
     switch ( reg )
     {
     case 0:
-        *val =3D current->arch=2Excr0;
+        *val =3D vcpu_xcr0(current);
         return X86EMUL_OKAY;
=20
     case 1:
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.621.1440afffab44e935.1a275406e29.42be84214faaccbb=---

