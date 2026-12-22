Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28A5606A339
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=F227gO1H
Received: from list by lists.xenproject.org with outflank-mailman.1545192.1720294 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0xx-0000KB-Te; Tue, 22 Dec 2026 14:35:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545192.1720294; Tue, 22 Dec 2026 14:35:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0xx-0000K4-Qu; Tue, 22 Dec 2026 14:35:49 +0000
Received: by outflank-mailman (input) for mailman id 1545192;
 Tue, 22 Dec 2026 14:35:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg0xw-0000Jy-Fs
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:35:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg0xv-004AM8-Sc
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:35:47 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a8aaa-2eae-0a2a0a5409dd-0a2a4502cdf6-42
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:35:47 +0100
Received: from [74.6.131.123] (helo=sonic311-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a8ac2-4900-0a2a45020019-4a06837bb401-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:35:47 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic311.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 14:35:45 +0000
Received: by hermes--production-ir2-7c4859dc89-526xz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID af54e85e6955ee3224551bef3ba1a434; 
 Tue, 22 Dec 2026 14:35:40 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:From:Subject:To:Cc:Content-Type:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797950145; bh=60PUKs4XWBI43FAFa0y4RXjYNapOEzWrD5mZW5MDw2Y=;
 h=Date:From:Subject:To:Cc:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=F227gO1H+BvWLqEJnQmgzv8F0HyE+FQuRRhsjNEFdm7ZPh87hVheaDzya9yh0Kafvi5J0TP3G5K
 yYxKcINC4Z5owX4fumqxFkB55QXYl/+KqliViByCWgtjaxydK2q+OJ+9KnA0+C/HyMpIiTMPS3iMr
 +p6uKVjGUkaF8fYrFs2c/u7vS2lOETOTPwtuKxUOmI/qO69vg6uksICNU72yRREooFPavI88FIov/
 6zbgRzKkLhsy69+Xv4fpz9//JB/nTwejj2ni4jlrguI6ugPJtcocDR+UQXCrQIYttLV8foC7i6RWb
 Nux27h36G6lcujhUlhRwyuiHNKfIknMhlWIw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797950145; bh=BBI5du1/tJZEqorpy30ytPCCA+pVYm0o+DbzTRb3oU3=;
 h=X-Sonic-MF:Date:From:Subject:To:From:Subject; b=IxXJ0jtaIkimMvrwqegnAFD3fTe
 E2qW0UGMrtttc6sgZGkJ3f43il9cZ8/OAUVmZ5dvxTNjG9cEvkjLkP1E9LGi/CxDRX5hmBh6ZJAGH
 tSbGdd8xLTOjib8/YDHqLdTnWw964PxuSYgJZY200irwQppdv9qJPWng8a30CvNbj+UF1yn2yiPgE
 KVi3HjiOdhA10gCIjcPjAOOlv4o3aHB8ilD8l8nl6SeQMLOqno12g4TQ0cCg7D8Bx9WjqI11GwLCF
 s6VLcFhnt30xpHdmv/28h3yzZLtegNeaSkKmxE19ej7mo6HmcBGrJoukaE7XJC199cZD+M/iEMRxc
 L7QLf5g==
X-YMail-OSG: GcdyiAsVM1krl8tei0i1cKmFcP_.aLJlYkmpyeK6bKYKrBdTIZ23OJm9yy6EVv0
 DA68_WDp.O72nPAquoTAH0urF.E9cONiLXrkVdx_rQW2WfL8Fg5YOry7AVtzsBIiqipmNxLquIzE
 rAESY5_ZosSYjwb4LuwhxadLIGI6l5cNsUatGCKwvBuVtVxnrwjxZ7ZRxPZdYGy7yX5yE524zGHh
 SRKAm78xKwsWOOapFi2SWMz6_WzkUiLjh4SDhR.7T80omN0G2P_xwsGM4bWvs0FiccDfkGk.WIti
 GuUDEES.1HBh.MoW84BePGJbCCSWlOTL3KgBZSZ1ck9vwaegyb.In25YdZsYMQO44jk0QcxDJ42e
 lABbtcqx9CtAxiQd_uhDGz.FtM5EubY2o92Q5_HPr6Dz.CtUP.Dr58mswkVTqqEsujIjzPKYT6PU
 f0ilJmnF3xZZwr08zPvK3fv9vz2nkoklg5LaVQkh9pOMBqTKH3J7YtbD9G3RRl87oS5470qvgzKw
 qTE.DBATm6gPWUqmImBtEHPg8i8UB_M7iQ_r1L6RR0vNXtvCFjaQQtUWmN4xXWJR_JBxw36ExzZI
 mcdTYBotuwTE4tP5WN1tzGwvjWc.rM03tSgMqvKU4jmDZjHRkMx075a9_ytwh0WF.NE4TJeajKFd
 sgaq3zpPdRfOG_deGWPpqICIrSs.aFrYsb.KxI6d98J0cUfHF.HDHXdDSFh.d5Mb2cWhOogb7Sa9
 5hfVisym1fVQ3hAcUHar5mXV3yrgSpOV2dmKEUFkTcQ6JKibIO.EAykEszoWeAoZQwElbLtU1JF3
 9ddC6I2Cn4EdZkxQ2.qErKltduXBUM4MR3DcRrysseiZ9gQvX09X5fgYaf4byIKcwywYwoQIT9LQ
 aWrBI3vhrieYKlNhXZgMbYVKvmXkoCNi53nLAZYGXqtdz2Ad6JSdNEU31DNI0bExL8wI4cjDfArQ
 d.z.BoiQ1Axmnh.OAf0jT_SWDxaOQMLWHkGXYs5p8Cntm11u38lyotOihsJhLV_Huv.JOHxbe55L
 xfbT0WPt1v5H_Xx.7cbWpplRxlMnLG4gV3YMtBXms7pegTtgldJoqvFi8RdFWBu8sVJtyF4s6JGt
 siU7YRquG0FL0dZgoFvJ1XeK6R_VVrwNi6BAUFe9Psy2zLWjxKL8VzdpgyunMWjnp2q.AUYak4ju
 mgKyYZC6lPb0_W51OhEmJkelNJHI_IY1.vvT9P5HMQjF5h7gXrC8Vw7nbLk87btHzNxO4T0D6OUP
 l7qMAWMPtVopUiwSj25BO6bu0Co.y72xzZUPU5ETNk2KFzX2xAtvocCcAqnImevzr2kSxJvtx_li
 Fb8fEevpkyiX8HhK2CYohmkql_6a5eFtxQGfq1n7lbB65WBpFdHr9qpGaugUZYN34DZLsoxAbOMy
 YVh01PRkUkFS.JUkQ2ICw3GcT8Z6goPvXqCPmCyDNeHzFXIcvhhpTx1jW6HhcAdz0YugqGkICvob
 SFmsFT2_KRUZ4E8_0wA90_Tg2jme3uKZCh09nPttaNijn3ZuVQ.DbL9xan7bMZLCwam1k1YG0RAZ
 cmKj5ZpOSx1YlfX6CYvDr7VcsDiVIT4.nNlhwueBxWunICJiuMgFkqGLczTTcOCRDh7uacIZMUjO
 u3smvdjAnucsA9ok9axxxSgQ7UDnL6uchdADcLYLiTCIC5nPgA58.u3cexazpQwv4LYn06rFqQjt
 ExbD25O8TGoX19DxrWJL4.X7.wOCih5qt3cKTljbGZQUTwzKGZaL4H_RWUkV9lQTUcNlGJoriGjM
 6svffAkD04YG5Xp2DaHQiYh1orjAZ.GBBh1FtDxnNkPp3MeNh.RfAjJ_hAce5CLDPCdrMHA2I9e.
 qfH2U_rJE64eEWtyORsBA.q3NxcVNkWQfLB3SlCUITmaIdwZmmAgLGiRkiJ3aav8yhuZ9dxZrWM9
 5yVZfkFKJbG0bF810YLvLbPuF3k50KBMBLJgg9RpB.0jFP2d.K1ZSYtnhoV0K_mXwXQHEFEWjaE2
 usv7MViEGdJncSFhaOGTceGoE27xCCGrxepT7yymchgaj21LLGoS8H5kGoCtLrYQQ3dSykdIeI69
 7zFxdQbPEyjMhr.FBFpTw1EcAHJ2ojZOQQfKJJlCDD5vtosQP.JcifW.Ob7vWnpqOX6WncrLx2bh
 2n6ouGlwxyTkf.AjfwXAPvyHz2Vzw78CZxt3ioqcb7yT3Ec2Bg17paAYkDrHrfQxgc213kVBBJEv
 bjdPByqRay7orZgGmv8ia4jvUTRFy7jFgVYb7xJwEcbVpjBaZW4zpHjM8jLbvtlgZ
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 312a47bc-6c73-405f-9670-a195404f158f
Message-ID: <82a04962-4844-401a-932b-4d17050fdf68@aol.com>
Date: Tue, 22 Dec 2026 15:35:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@aol.com>
Subject: [PATCH v2] x86emul: add feature check to 3DNow! PREFETCH
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
References: <82a04962-4844-401a-932b-4d17050fdf68.ref@aol.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1797950147-F972E6C6-29EC42EE/0/0
X-purgate-type: clean
X-purgate-size: 1892
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While we "emulate" them as NOPs, check availability nevertheless.

Fixes: 4c5eeec98349 ("Begin integrating new instruction decoder and emulator")
Signed-off-by: Jan Beulich <jbeulich@suse.com>
Signed-off-by: Jan Beulich <jan@xenproject.org>
---
v2: Use _amd_like().

--- a/xen/arch/x86/x86_emulate/private.h
+++ b/xen/arch/x86/x86_emulate/private.h
@@ -554,6 +554,7 @@ amd_like(const struct x86_emulate_ctxt *
 
 #define vcpu_has_mmxext()      (ctxt->cpuid->extd.mmxext || vcpu_has_sse())
 #define vcpu_has_rdtscp()      (ctxt->cpuid->extd.rdtscp)
+#define vcpu_has_lm()          (ctxt->cpuid->extd.lm)
 #define vcpu_has_3dnow_ext()   (ctxt->cpuid->extd._3dnowext)
 #define vcpu_has_3dnow()       (ctxt->cpuid->extd._3dnow)
 #define vcpu_has_lahf_lm()     (ctxt->cpuid->extd.lahf_lm)
@@ -561,6 +562,7 @@ amd_like(const struct x86_emulate_ctxt *
 #define vcpu_has_lzcnt()       (ctxt->cpuid->extd.abm)
 #define vcpu_has_sse4a()       (ctxt->cpuid->extd.sse4a)
 #define vcpu_has_misalignsse() (ctxt->cpuid->extd.misalignsse)
+#define vcpu_has_3dnow_prefetch() (ctxt->cpuid->extd._3dnowprefetch)
 #define vcpu_has_xop()         (ctxt->cpuid->extd.xop)
 #define vcpu_has_fma4()        (ctxt->cpuid->extd.fma4)
 #define vcpu_has_tbm()         (ctxt->cpuid->extd.tbm)
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -3212,6 +3212,9 @@ x86_emulate(
 
     case X86EMUL_OPC(0x0f, 0x0d): /* GrpP (prefetch) */
         generate_exception_if(ea.type != OP_MEM && _amd_like(cp), X86_EXC_UD);
+        if ( !_amd_like(cp) ||
+             (!mode_64bit() && !vcpu_has_lm() && !vcpu_has_3dnow()) )
+            vcpu_must_have(3dnow_prefetch); /* Intel: prefetchw */
         fallthrough;
     case X86EMUL_OPC(0x0f, 0x18): /* Grp16 (prefetch/nop) */
     case X86EMUL_OPC(0x0f, 0x19) ... X86EMUL_OPC(0x0f, 0x1f): /* nop */

