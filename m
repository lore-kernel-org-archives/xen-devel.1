Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E2360A2600
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=BY6BRfeC
Received: from list by lists.xenproject.org with outflank-mailman.1545215.1720331 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg162-0003VC-C4; Tue, 22 Dec 2026 14:44:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545215.1720331; Tue, 22 Dec 2026 14:44:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg162-0003V5-99; Tue, 22 Dec 2026 14:44:10 +0000
Received: by outflank-mailman (input) for mailman id 1545215;
 Tue, 22 Dec 2026 14:44:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg160-0003Ub-IP
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:44:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg15z-004C38-Vd
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:44:07 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a8cac-e002-0a2a0a5209dd-0a2a4502a850-26
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:44:07 +0100
Received: from [74.6.129.123] (helo=sonic309-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a8cb6-4900-0a2a45020019-4a06817bb25d-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:44:07 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic309.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 14:44:06 +0000
Received: by hermes--production-ir2-7c4859dc89-4wlgf (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 3feb980ca880746899f9caf79cc6a5e5; 
 Tue, 22 Dec 2026 14:44:04 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:From:To:Cc:References:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797950646; bh=ovIpJXYXrwUuk2n01b2mfP1CAG9emgGgh6jEZsLbrk0=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=BY6BRfeCZZgHUHOCsW4RtQEXgQMjKeg0haBsa3fj0pIRhtO0b+e0pq4kYtOp8WFx47tOgpT26UC
 csukMMJ0/Ayun5jaPYrC2CeexTUw6RWulQ3lDAB0gEXOXGPXyaRq3Mat1mTlNPGaJpFZNxRAiC+yn
 PHOKHTl7SrSB+TzhyfGcxvWyAZd5QgWAq8fczPVe8TOsdl3cmbKg/N8bov0Gi4UQDP6hce/19FHrf
 QKdqOQ0JRfezXbm16SHSeKJl4EeX3q7ucEXXy2c4JWY0tdsEIxl+TC81tHE4PYTlWBaEnwmxFAGSy
 yjNCA0/Q190gBmCPHcx7YAAZkxjA3G0hYV/Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797950646; bh=Dig86T39256oR0z2xelj1P7t16ZDhijrNkBzXe4L5sf=;
 h=X-Sonic-MF:Date:Subject:From:To:From:Subject; b=TskeXbIE7x/XVhMpSeRUW9zjG8n
 c/tlbt9UYxHKYbIhDvQW1/UgfSuKlPPzzhw2khnKr8FI+5nwlu2ifLe+x1X8AjSZPT0BjDQpoLsJC
 6besyKHVE11076V9ImMEk4Ogq+6pD6Cc0GP+lccjn7zLSszR0/2ApGU+fIylDB6NGczlCLySyUDHq
 l/jUlnIfYMwfNQ/5ftHodt+ethM/StMEW9tE0IkDWbhX+56K6EFuobSNnjOGsnHWZv8+AWvYBN62N
 ZSoyGdv1U5t9rkau4RWjD/49284fqDlscbUVZ5DKfh4W8bbbtYdByGQUQ1sVswOv1tfcH8cufo/ZD
 e8chG8Q==
X-YMail-OSG: TFq1cDAVM1l_6GzgTBERsfWcVq1QMi8qjetIuC7HXkKncO5iTNW8FaITZL6Fy7V
 H22XmGEDW_9UfGp1PvOv2aYtoyPU4Nryyl_KO6hN0jXxWzN3uS.6OqWJBttfusfdNUSXin1RrDTu
 ynWNmw0dabvm9bpPHaq6tftNQf1vyjC7_HLqq6MSTTWczz0QChjbMPgfu.RA5jBS2YY8HMn9ISov
 UyOybcRMXfvordPZZLV.hJH5c0PLPsnMAU0G3kBZEwoDMZsRxunu6U1V6FK6imKBVh9WhYygmWqK
 GMwD0I9PmxT7OXXeI3IdnaWqsoXiISshuUWKb7RdJt2tr4irmGgXSel9KJnRdqCIGPnvRy8tLHxt
 VI6mx2ApfqQm7uici_msg_ZfRGVnech9NXroBJozq7tXfWvUjkYZPxJxwOjCJ7zOGzHX7xcHmjCr
 uqZEfpEvtzmJ__v.w668GHUaOhz8N5gh1QLES62nkSYLmPBBV841KLlRtbJQWouUoAwLVGQ.cLYG
 vXSLSQyXEUCAvCjn7ISftJF3gjrg9fQPnq.lcooUhSYRYA1HbDIc_MG1HyflODvco7Ww_69xsX.U
 EmQCyDpN4UH9DCtWZwiDH8arFMBQNWjWrZOFK_RvJ6Q.u761W8yhhdpCQVCiNFKfUB9fT3fAWkem
 3C188xxZVjrUU60IxhypjgPyPyV3w5xSnp_0bfFPnYr9YMyG3rlxbIZ2iehKLZckIrWg4Zcc6mnQ
 hmU1hxbQ4mizXhCf2nsiilCEh5es_ExXOwEmQNEMR7mjDzBw6Wxbaycj4bkonrMwVQlx1W9CPw6Y
 RTcUkwYlZPLqNXEVMRNfcGRvuxcSCwykLgYL10RGimzJDB9sgIoJbKF1MLN8HBbQL3dublwdN9S8
 HuE24W1gS7rgODV6Mu0fxID0SQpCD2Me.dtWuNpeqq0rVoF6M3y1JQ51MZqx6lPKX77ExAguiFZb
 QlrV4rl__Lw3jxCQK.rmxfJu4mPOwWfuXENLoxyGOiTvrwVf24W.YJNnpnE_oXWGXRJKs0284bJi
 gLboGnp1tKzl1UnzmG5HeG.tAhuhys60ZV5.U1h9ji.mLh3c83F0ORn0Er1mb.j9hIEDIFpjEqeK
 TJfYF_HMpKEhxK9KMu_vtuILe.cxcKk74BzHn9TvbOlGYCLWLvO3dWsFr41spFDEVQeqTjBgAYe6
 .RrA27L9Qf0lLmg.YXEAwTQCMdQYObwnwIvbGYsEoYtpuK1X_jPfPj7.phvi5fWfYJ2CqHhDN45S
 xTUtGjUmf7.NMTOgolXv7DZErLtS4_qZmsiMTVyatFsnNR4Jt_7ybHBWi8aoyJanBmTfIpWZdhgr
 VQ4puFMgMg_IwoNP818r5ySTHPyOAGN1jJFWcHvHhZ7gLZnnPLs72u4fYEJY05t60xCtPbQotytv
 a68HRnE2lu7nQI..sNOO07jFC5e3UuQ0gOvJ45OzTY92xQnmEfZUdbCKPb6VDO9U3otodABukgdJ
 uuW6rWPp02YWl4fMkaw7Lwsz5J8nZfFMsKZz0mxsSTXPvKVbXfoEhskKaqE6BToa0SBJFRRHtAuK
 Q.C9epdFLncu0xwUAkWuvKwkGWJddQ6amuXqmIOuDwT8OElpS_TlAUIF_PUDlwp7PoUVOXI647mc
 rN3t39ovkUJvZ7BYptNtFHaXGEzMGmIQ0unSBd6XDqd1fww5Yu3E_ZX1shqJ4x1fVNYAb7UohJzR
 hCX.FKe_j6QVnvduUQk18FzrEovNgrl19IesXkdi5lZOhIq.tlA9ZILZhU5L10bVMgyuLNFguspg
 02izANaYNZrm3P8mPDBTM8Qx8ZL4ZzwpVAtvH6ts0tdTRxE0F4rJbm.ZzWObf0aDHBPEO2cTWSkc
 QdEgZRO91PIgUEcYXSR8hhIK1sezDEUe1Up1svNejn5QKEryw44FxTsoWmbVODlVRkkvDQnzc6gi
 DeUQPhwGK1xPnfqlfpq5TYsiK4i_OB3sqdNM71uv7QHis3Kxdsr.h..5O_CqeBRW8Gts85hr0Og1
 p29yUL0M6gaEJAKOddA.RnVjJGPhEk7J80ie_RvfPw0.x8akEk9rbLghxNS4IYxtAkA16I.1BbwH
 HUrd_IKm6pAGJHYMvNixIWD3DOu3nLq4JHyf4tx0UjuTdPMpGPOHacMUO5o7_HNI4qbBZPQiV45.
 .W7vW5HYabsXOeUpdnBtsgmO5rhhN.zbF_P6yMBP.itdSovQF7Tt7dYz58ndSYRM_IbJV9o_klir
 HaHPmr28LdPZsfFRIIOkFwEYiEW6Nh6No4EnKqix4WF7Ei7iL73a2r3P98e4rsBpi5hA-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 1dd5fa4e-4da1-4c0e-b796-c5473408cab3
Message-ID: <f238ed0b-6399-4c9a-8217-ef264def7a1a@aol.com>
Date: Tue, 22 Dec 2026 15:44:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH 2/2] x86emul: correct handling of MMX insns faulting on memory
 write
From: Jan Beulich <jbeulich@aol.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
References: <5e89411e-8f37-4fd6-b7c6-e1195e39c587@aol.com>
Content-Language: en-US
In-Reply-To: <5e89411e-8f37-4fd6-b7c6-e1195e39c587@aol.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-720697/1797950647-F932C6C6-07718A8A/0/0
X-purgate-type: clean
X-purgate-size: 2620
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an MMX instruction with a memory destination fails during the
memory write, and when it is the one to transition from FPU to MMX mode,
it should not affect FPU register state. Due to the way we emulate MMX
(and other SIMD) instructions, we can only guarantee this by
- backing out changes to the FPU register state in such a case or
- doing a descriptor read and/or page walk up front, perhaps with the
  stubs accessing the actual memory location then.
Like for the similar FPU handling, the latter would require a significant
change in how the emulator does its guest memory accessing, so for now the
former variant is being chosen.

Unlike at least (most/all?) Intel hardware this was we back out not only
the tag word change, but also the top-of-stack one in the status word. In
fact for MASKMOVQ (most/all?) Intel hardware leaves both tag and status
words altered, which this logic does not follow.

Fixes: 74a02d224498 ("x86_emulate: Emulate MMX movq instructions")
Fixes: 11c35f84b536 ("x86/emulator: generalize movq emulation (SSE2 and AVX variants)")
Fixes: 6ce8724d4da3 ("x86emul: support MMX/SSE{,2,3} moves")
Fixes: a8fcd80c8f02 ("x86emul: correct handling of FPU insns faulting on memory write")
Reported-by: Teddy Astie <teddy.astie@vates.tech>
Signed-off-by: Jan Beulich <jan@xenproject.org>

--- a/xen/arch/x86/hvm/emulate.c
+++ b/xen/arch/x86/hvm/emulate.c
@@ -2518,7 +2518,7 @@ static int cf_check hvmemul_get_fpu(
 {
     struct vcpu *curr = current;
 
-    if ( type == X86EMUL_FPU_fpu )
+    if ( type == X86EMUL_FPU_fpu || type == X86EMUL_FPU_mmx )
     {
         /* Has a fastpath for `current`, so there's no actual map */
         const struct xsave_struct *xsave_area = VCPU_MAP_XSAVE_AREA(curr);
@@ -2625,7 +2625,7 @@ static void cf_check hvmemul_put_fpu(
         backout = X86EMUL_FPU_fpu;
     }
 
-    if ( backout == X86EMUL_FPU_fpu )
+    if ( backout == X86EMUL_FPU_fpu || backout == X86EMUL_FPU_mmx )
         vcpu_restore_fpu(curr);
 }
 
--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -476,8 +476,9 @@ static void put_fpu(
     struct x86_emulate_ctxt *ctxt,
     const struct x86_emulate_ops *ops)
 {
-    if ( unlikely(failed_late) && type == X86EMUL_FPU_fpu )
-        ops->put_fpu(ctxt, X86EMUL_FPU_fpu, NULL);
+    if ( unlikely(failed_late) &&
+         (type == X86EMUL_FPU_fpu || type == X86EMUL_FPU_mmx) )
+        ops->put_fpu(ctxt, type, NULL);
     else if ( unlikely(type == X86EMUL_FPU_fpu) && !state->fpu_ctrl )
     {
         struct x86_emul_fpu_aux aux = {

