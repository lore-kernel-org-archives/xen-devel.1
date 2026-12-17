Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78BA606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=i9wnRF/Q
Received: from list by lists.xenproject.org with outflank-mailman.1537125.1716779 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAyS-0007pt-Qu; Thu, 17 Dec 2026 12:52:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537125.1716779; Thu, 17 Dec 2026 12:52:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAyS-0007pm-OL; Thu, 17 Dec 2026 12:52:44 +0000
Received: by outflank-mailman (input) for mailman id 1537125;
 Thu, 17 Dec 2026 12:52:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@swg.vates.tech>)
 id 1xeAyS-0007pd-4i
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:52:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAyR-008kxD-A5
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:52:43 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@swg.vates.tech>)
 id 6b23db06-8faa-0a2a0a5109dd-0a2a4501e00c-42
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:52:43 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@swg.vates.tech>)
 id 6b23db1a-5bcc-0a2a45010019-b9ff1c23a2b3-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:52:42 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2840fd317000b29b.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:52:39 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 8FC739201DA;
 Thu, 17 Dec 2026 12:52:38 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=W0xAKdBxJunQBMQpkDtLoNOs231zGqD3NDJEETyVkJ8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=i9wnRF/Qq30ohtX0BszzZcdw7Zykkz6o9on1S0LAk7E9HD7lm/0Pg0P/Ctg7GRY8WqC2xzhwV
 xvSchLwC6UbbXcFbZLQ00iRo8ZQzQLHvG/p/Bu26I6IZJ2rnH1YUHqc+XmE66BFTI5m4K8AwjM1
 lEq1eOSGTreJEB+tVlMHTHls1RKKTIv3yXcH9/jQJTgwKCG45gnnidIC92dNkvieT4IlWUD9xVy
 nY8XzyXqpzlXpbHMA60nI20KLPKyMThmgVu+WIUBWBAKHmSJAk7w2svILJFLuprwNTF9BrCeSSZ
 2K9iA1Tmk8hBlGFscghx72pkkBOCRw3pnL3s9Q7aj9QA==
X-Zone-Loop: e570929f0bc5cb04bf66ee2994df38528531597c0f5d
x-campaign-type: default
x-transaction-id: 78d8d625-ed05-4d0c-a1f5-0c1186b854b7
x-swg-uid: 01-f2ba472e-221d-46c2-b4ea-a84d56d3fb75
X-Mailer: Sweego
Message-ID:
 <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
x-swg-bid: 1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v2 01/12] x86/fpu: Correct FTW initial state
Date: Thu, 17 Dec 2026 13:52:32 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.eb.d6ed52f79f61d325.1a2840fd0c8.1d84c9c5f9b3f718=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797511958729
X-purgate-ID: tlsNG-d62444/1797511963-4E5455FD-D0DB2156/0/0
X-purgate-type: clean
X-purgate-size: 2833
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.eb.d6ed52f79f61d325.1a2840fd0c8.1d84c9c5f9b3f718=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

(F)XSAVE doesn't use the same FTW format as the "full" one=2E It
uses a "abridged" form which is shorter and has a different format=2E
In particular, "full" FTW initial state is 0xFFFF, but

The intent of 639de2aafa43 is to prefer using the initial state
rather than the #RESET one=2E However, the currently used FTW value
(0xFF) isn't the intended initial state one (which is 0x00)=2E

Introduce FXSAVE_FTW_INIT as the (F)XSAVE initial state value for
FTW to be used in xstate_alloc_save_area() as initial state=2E

Clarify the ftw field of xsave_struct::fpu_sse that the format
is actually different from the "full" FTW=2E

Amends: 639de2aafa43 ("x86/fpu: Initialise FTW in xstate_alloc_save_area()=
")
Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 xen/arch/x86/include/asm/xstate=2Eh | 6 ++++++
 xen/arch/x86/xstate=2Ec             | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/include/asm/xstate=2Eh b/xen/arch/x86/include/as=
m/xstate=2Eh
index dc0cd46f92=2E=2Ee980d522a2 100644
--- a/xen/arch/x86/include/asm/xstate=2Eh
+++ b/xen/arch/x86/include/asm/xstate=2Eh
@@ -14,6 +14,7 @@
=20
 #define FCW_DEFAULT               0x037f
 #define FCW_RESET                 0x0040
+#define FXSAVE_FTW_INIT           0x00 /* Abridged Tag Word: all register=
s empty */
 #define FXSAVE_FTW_RESET          0xFF /* Abridged Tag Word format */
 #define MXCSR_DEFAULT             0x1f80
=20
@@ -55,6 +56,11 @@ struct __attribute__((aligned (64))) xsave_struct
         struct {
             uint16_t fcw;
             uint16_t fsw;
+            /*
+             * (F)XSAVE idea of FTW (also named "Abridged FTW" or "fempty=
")
+             * which uses a different format to "full" FTW=2E
+             * Each bit indicate whether a FPU register is "empty" (1) or=
 not=2E
+             */
             uint8_t ftw;
             uint8_t rsvd1;
             uint16_t fop;
diff --git a/xen/arch/x86/xstate=2Ec b/xen/arch/x86/xstate=2Ec
index 2a34fbd2e8=2E=2E7c57d9dc24 100644
--- a/xen/arch/x86/xstate=2Ec
+++ b/xen/arch/x86/xstate=2Ec
@@ -552,7 +552,7 @@ int xstate_alloc_save_area(struct vcpu *v)
      * applicable=2E
      */
     save_area->fpu_sse=2Efcw =3D FCW_DEFAULT;
-    save_area->fpu_sse=2Eftw =3D FXSAVE_FTW_RESET;
+    save_area->fpu_sse=2Eftw =3D FXSAVE_FTW_INIT;
     save_area->fpu_sse=2Emxcsr =3D MXCSR_DEFAULT;
=20
     v->arch=2Exsave_area =3D save_area;
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.eb.d6ed52f79f61d325.1a2840fd0c8.1d84c9c5f9b3f718=---

