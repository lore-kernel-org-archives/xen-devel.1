Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3DD606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=eKT902Dk
Received: from list by lists.xenproject.org with outflank-mailman.1537161.1716852 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzY-0002Wi-Tb; Thu, 17 Dec 2026 12:53:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537161.1716852; Thu, 17 Dec 2026 12:53:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAzY-0002W2-Pz; Thu, 17 Dec 2026 12:53:52 +0000
Received: by outflank-mailman (input) for mailman id 1537161;
 Thu, 17 Dec 2026 12:53:51 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28410e07e000b29b@swg.vates.tech>)
 id 1xeAzX-0002RC-A4
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:53:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAzW-0053Gg-Ms
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:53:50 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28410e07e000b29b@swg.vates.tech>)
 id 6b23db59-bab6-0a2a0a5309dd-0a2a450be57a-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:50 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a28410e07e000b29b@swg.vates.tech>)
 id 6b23db5e-b7e8-0a2a450b0019-b9ff1c23930b-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:50 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a28410e07e000b29b.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:53:48 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id B98699201DA;
 Thu, 17 Dec 2026 12:53:47 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=apbGuuJRTUzcQp6kiqPupBM4Lu8wzAN8j40aBqKnxDQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=eKT902DkhBeYnxpSb9jTEb/4OA2jAdJvtHLA1jLywIu7b/+WnzXAxRP3n95uWdYxS+zBQmhiW
 SaOutJ1GqLGyBN/WJFncJ5gN/IePNxgF/Sya61GIpxIDEY7VqFXxUUtU43LXo6VRla7c0bupf6R
 q7eMZ5HlYYSjKiiaKcXTx2zyFOfKBECdARR2klNDCy3qjw+h62bE55RqJxphvOZpi5fpPsNQ8BH
 KvU7Wtagi36yUMSAhVmIqKfRIKNUYlLBJ6mw4YtaFhtW3kg4Yqw7r3Y6onGOjb+lLLQQtHQjKQA
 86l0ha87juBGdL9kqoWQ9+3fEvxXk6oyCffVKzXBvBRg==
X-Zone-Loop: 116064cc898f6a2908938df5e1f42b81e53357fe82a6
x-campaign-type: default
x-transaction-id: f845d91f-067b-4e94-a138-6ceecdc60819
x-swg-uid: 01-1f081410-e540-4aba-b4c6-b8a20e1599cd
X-Mailer: Sweego
Message-ID:
 <1797512028.8631fc262581453bbf619ec5b2062170.1a28410e07e000b29b@vates.tech>
x-swg-bid: 1797512028.8631fc262581453bbf619ec5b2062170.1a28410e07e000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v2 09/12] x86/xstate: Save and reload the FPU state when XSETBV enables components
Date: Thu, 17 Dec 2026 13:53:43 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.f3.2204253b71f093cb.1a28410def2.914995877010f87e=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797512027891
X-purgate-ID: tlsNG-42698a/1797512030-AA2C49EA-505287BB/0/0
X-purgate-type: clean
X-purgate-size: 3780
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.f3.2204253b71f093cb.1a28410def2.914995877010f87e=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

handle_xsetbv() switches XCR0 to the guest's new value before it loads
the components enabled for the first time, as commit 63a75ba0de81
("x86/xsave: initialize extended register state when guests enable it")
requires, from the vCPU's save area=2E  That area is in the standard
format, and XRSTOR raises #GP when XSTATE_BV has a bit set which isn't
set in XCR0=2E XSTATE_BV can hold any component of xcr0_accum, so the
restore faults when the new value drops a component which was used
before, e=2Eg=2E when a guest goes from X87|SSE to X87|PKRU=2E  xrstor()
recovers by clearing the offending bits and retrying, which a debug
build reports as "fault#1"=2E

Instead of a partial XRSTOR of its own, with the MXCSR and CR0=2ETS
handling that goes with it, save the vCPU's state with vcpu_save_fpu()
while xcr0_accum still has its old value, update xcr0 and xcr0_accum,
and reload everything with vcpu_restore_fpu(), as a context switch
does=2E  The components enabled for the first time weren't included in
any XSAVE, so their bits are clear in XSTATE_BV and the reload puts
them in their init state, which keeps the guarantee of the commit
above=2E  The save has to come before xcr0_accum is updated: an XSAVE
with the new value would store what the registers of the new
components hold and the reload would hand it to the guest=2E

This costs a full XSAVE and XRSTOR instead of a partial XRSTOR, on an
XSETBV which enables a component for the first time only=2E

Fixes: 63a75ba0de81 ("x86/xsave: initialize extended register state when g=
uests enable it")
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 xen/arch/x86/xstate=2Ec | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/xen/arch/x86/xstate=2Ec b/xen/arch/x86/xstate=2Ec
index 55834a22b9=2E=2Ef2d542c67a 100644
--- a/xen/arch/x86/xstate=2Ec
+++ b/xen/arch/x86/xstate=2Ec
@@ -985,25 +985,25 @@ int handle_xsetbv(u32 index, u64 new_bv)
         return -EFAULT;
     }
=20
-    mask =3D new_bv & ~curr->arch=2Excr0_accum;
-    curr->arch=2Excr0 =3D new_bv;
-    curr->arch=2Excr0_accum |=3D new_bv;
+    /*
+     * Components enabled for the first time may still hold a previous
+     * user's register state, which the guest mustn't see=2E  Their bits =
are
+     * clear in the save area's XSTATE_BV, as no XSAVE so far included th=
em:
+     * save the vCPU's state with the current xcr0_accum, and reload all =
of
+     * it with the new one, which loads the new components' init state=2E
+     *
+     * x87 and SSE are always switched, so enabling only them needs nothi=
ng=2E
+     */
+    mask =3D new_bv & ~curr->arch=2Excr0_accum & ~XSTATE_FP_SSE;
=20
-    mask &=3D ~XSTATE_FP_SSE;
     if ( mask )
-    {
-        unsigned long cr0 =3D read_cr0();
-        /* Has a fastpath for `current`, so there's no actual map */
-        struct xsave_struct *xsave_area =3D VCPU_MAP_XSAVE_AREA(curr);
+        vcpu_save_fpu(curr);
=20
-        clts();
+    curr->arch=2Excr0 =3D new_bv;
+    curr->arch=2Excr0_accum |=3D new_bv;
=20
-        asm ( "stmxcsr %0" : "=3Dm" (xsave_area->fpu_sse=2Emxcsr) );
-        VCPU_UNMAP_XSAVE_AREA(curr, xsave_area);
-        xrstor(curr, mask);
-        if ( cr0 & X86_CR0_TS )
-            write_cr0(cr0);
-    }
+    if ( mask )
+        vcpu_restore_fpu(curr);
=20
     return 0;
 }
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.f3.2204253b71f093cb.1a28410def2.914995877010f87e=---

