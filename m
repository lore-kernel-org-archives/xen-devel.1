Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80125606A33B
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 14:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=rolEojOs
Received: from list by lists.xenproject.org with outflank-mailman.1546659.1721729 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgNRS-0001SO-R1; Wed, 23 Dec 2026 14:35:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546659.1721729; Wed, 23 Dec 2026 14:35:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgNRS-0001SH-OQ; Wed, 23 Dec 2026 14:35:46 +0000
Received: by outflank-mailman (input) for mailman id 1546659;
 Wed, 23 Dec 2026 14:35:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgNRS-0001S1-22
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 14:35:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgNRR-00B0SG-EX
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 15:35:45 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bdc20-e002-0a2a0a5209dd-0a2a4501df2c-28
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 15:35:44 +0100
Received: from [74.6.133.41] (helo=sonic305-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bdc3f-5bcc-0a2a45010019-4a068529a225-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 15:35:44 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic305.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 14:35:43 +0000
Received: by hermes--production-ir2-7c4859dc89-v5pln (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 6850c42494329c7432b01bd1c01d8c94; 
 Wed, 23 Dec 2026 14:35:37 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:To:Cc:From:Subject:Content-Type:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798036543; bh=xN76MIuqhYgp2k8tw9NPdb3GbJ8KSR9Pwwbfum7ShM0=;
 h=Date:To:Cc:From:Subject:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=rolEojOsAYwjtW47NkG2ethEHe2tBrcsY8xeGAaBaLOUpojEghyI7TqZ2wjfUfM0TaDMw0TiMSQ
 l6yKs2xjFdxEOGmxtGoT5EgGI8tt9Y9vtW1xJz82Ey1hJd6MUJ+Pm0ptvZG0mqDMr9TmNuxXUYFjR
 1XyGIcveywzT8jkBmg+KynNK/Q3lHW2y+4EI2crmRVjNCHY7gl7FEtNFGHWTEdUyjwpDMtOQbIPv9
 WLh+fEONaL2MUOT3geCKOJS2HLuUapPk8S1PdYXKR3AhaGrUFcMKrNrZAUZgP6UnxPnm1GyZ7+85W
 4r2QSJXBcequ+hLftfZKSDNMJ/WIJD6dJ/ew==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798036543; bh=C2bB8qq0sjMMvkhiL/gNR2Mkq5AuS0fRf/3TgB1LujJ=;
 h=X-Sonic-MF:Date:To:From:Subject:From:Subject; b=faHiI0yU3EDjXjJsIHw5ZHbCxbb
 uxC2sDm8IkT4aVyAAHQkRMRu453/6mv7TeuYcQcr6DMVvOU6v6QA6GUW53XJtYQbRBtAYHGLo/pnl
 Ymh/5UcTXHuShNth/d2rzRw/zFwELazAe70GfHOF707oOVYDvf0PTWmIw/OZWa/mtYzGmIFXAzBJD
 N891d6Z4Wtv0Nqn8e0bEDz4pqXwaUAxFaA5CR3KG1hKnfzcwvqckAGye2nn/9CaLhIuDplokrsnF7
 S/hi75Nx4yBcq53yuGmB3G9LrJNQg9t83EKGEU3xDr6rLhrvxgeaM866imUoNgsgjLLT9ZcRFUKRk
 vbVm8hg==
X-YMail-OSG: 35hUWzQVM1l0RXTrNETESiDu5K9ELm74duGd0JYc8lDcK6boXywaqdarU21Mkny
 nyaDctjvxrz.NZm2sSrClKwdwU44mv7mvnx8pviDMGh3HTpYSUpO1q8FLK_wivnHkBeyN_5UiZ4g
 bb_c3XiEA7uHQ_f_EEVudTJX52nNv85M8PMnOfooXeYlmKl3cjq8onB6XTc6O.EDHOS20LnZASuG
 EN6ivKTYtYHCBeCDN8K5lbIoqpITJIjeuyzBSgmsNCfVJc.6QbdgpuwC4sRwPOkZg1ivpsJNAtNw
 7FQX29Hhu1bX_O4Flh03Z7mhYlcT0lzwfZqkrJEyWd5cj5Y7wtJNQI.5Y1QAYAjxuewFa66DFzDG
 .jWwvs_RoxTAnwSH51qbKmHUTQQ1QpWMQ31IDOjRxK1EgJhet8QJED4q0Gvciw33Go7BHF.gHq.b
 HSkI_rSdK6cw34Mtb433Ckwb4bC3FNkQQ__FU30HPL2L8hi6yAzxl52cN_eonAFVHH.86pryObFj
 bjgDaRSUcFpKNlA7pFf9WkdJHcd0hfcl8MDivYdi.ZFkYhHJD5pMg8DroC_jp3VNeGY7l73PScDN
 aNMro1IStX2NqjajoQAPnNM4NPtXkYWI7txBXLl8QpsHXxfM1h9bvnugn1Q4R2ZmfjutoxBeoBG2
 ly9EBWW5A5TzxjJ4Xyntt4.3JSHhXBuCynyq1AU9LEL7VjMekle0UF1WXbC425MZOKkxiFsm88QK
 tMQkFU1qerAVpi4kijcWj4AeP.JoR0nTp.Kv76P0sUGoeBZKbeX.mA4CEX6kH9xUiinFtklRo8OI
 CVxwTAoC3h8P7dnBF09XPbir6V3CKHjf8tVackqMChiZJhkUReTFwicu8iuvwz3tu8Sm2KOM7SDa
 AxR9v4jiBSyFtXhl1I7IWxr0UYR.QCxYzZgCdNA3aYyObx5tF907RfOH8tOQBsuJjpIqz1D0upgh
 Bv.vx8oKdxgMB42s4eDu824TlsdfEacjWohLpCBz9KxzaoIVxNAUOYgUSv6vo5p.IjenIZ1QQhAn
 A5kP2lEplROm4VBA653q.6pD76wvotNmPMs2wjJ707cwMJ5Ee28JOGoGQeK6ngiaAuEBB0lG6K4M
 1jgdsqOK8RZdfjvqWf_Mbn7aTdSuImJb_XM_8TvQeGf51xP9cX7mPMmwbEwcXGBwXUkS.yE3igD7
 SK9wnpCxvckB1dAdUA.hSYh33KGAyRfA2k7C9oLfb8FvFkV18OlW.av76OaWTZK..yvUTiMCMi9a
 kTF8coqFcJRA.DzyQig17WrJQoG4qamao6SxXPGJMbScxMx0mInUt5IyiMoGSC6du1L7SBg4G7QQ
 4pqSPbI.xrZn2ehxhiRSYSDchmzjHaeBrpFI1HJpy5u5QffIiLm6ac0FWRTA9oEDSGOgR1Mfxulz
 k602S5AIP3Sm_GA4KyUG_TgBgd25FT8oPY9UPAAU3I7Pb3gtQyVhr.KYn9x8H_Selx.DM2EP6JS6
 eu.fpoXI4LhYeb6OzLB_bmL1nL1P7wrr2lncoci8eFWaZrmG2sWf1ia5oRmkuV9iivvgbwxg12__
 kWDgdkgM9SDcPhlxUlws2FOCoHO1ybz.cI80XbpSsp8_HZTIikMIyr7cDRoCeZ0lTj.lkp_2ll3e
 QvGtg9eHDiibzdmqUytvYy4pFMcEFxXQrHyc.jBUigAAxIysvS5WxED8.F58RJOayImrbB3zyHFL
 IjotFsLKQe4MmgSBDnsfeDtFqirb05y5kcYfARAYk1pDjNSsFH6AmLa4gVJBHMyTisX9SENlTGLV
 56GBNNkCjdsIvCUfbSPNbjZgTn11l3P6Mpv5y_Z_KEeyLL3w.Skq8TIsMSI6Pjhaz30Gjnwfs3x7
 kGZ5xwXNxLli1tn6LNS2rXRHwMMUoAAApXIcVjPgi5j07XClj3bWu0gzf7WmPSepBLO6VIgNm0z8
 hns5FOS5ZABSpKJpwqS0EMDZP0hkt6Apumenc7mprrDZ_iBTPbLcgKGZFmupzKFBr2KhmaB2S4KF
 2oQqV71NsXXobuAmUMPhkIcJKvRxY6Ofh1LtuPy_qWevMRT68KrIU6unBoZgE4Cwdx60MsQIUqPP
 qgfYx.LCRCM.86ThaTNU4wHvyD7yetJbFhRjU1uDPf9iChtdfl8_KmDCMYQcsl0fxPtlmbZd838v
 8TAkbfrT205JJKNHb9_lYThl2kJ.AnXvtADy3AZQmCRAQFp5Ulj9hxZEiG7XUFAetEuPLXmbYKFm
 t63nh9WvBFIvDVO1g20d86li8uz2JzEnFqtm5cFsbagJQeFQQY.4LtDxQDFL3xs_zow--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 8ed4d8b3-1e62-407e-9c46-f8c6bc98c227
Message-ID: <31d9e539-c82b-4f3a-8fea-3b7bfa83fd96@aol.com>
Date: Wed, 23 Dec 2026 15:35:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
From: Jan Beulich <jbeulich@aol.com>
Subject: [PATCH] x86emul: IRET reads memory
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
References: <31d9e539-c82b-4f3a-8fea-3b7bfa83fd96.ref@aol.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1798036544-BCAE05FD-3A62ED13/0/0
X-purgate-type: clean
X-purgate-size: 1382
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

..., just like RET and LRET do.

Fixes: e28d13eeb65c ("x86emul: address x86_insn_is_mem_{access,write}() omissions")
Fixes: 3351acaee706 ("x86emul: also test decoding and mem access / write logic")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jan@xenproject.org>

--- a/tools/tests/x86_emulator/predicates.c
+++ b/tools/tests/x86_emulator/predicates.c
@@ -230,7 +230,7 @@ static const struct {
     { { 0xcc }, { 1, 1 }, F, N }, /* int3 */
     { { 0xcd }, { 2, 2 }, F, N }, /* int */
     { { 0xce }, { 1, 0 }, F, N }, /* into */
-    { { 0xcf }, { 1, 1 }, F, N }, /* iret */
+    { { 0xcf }, { 1, 1 }, F, R }, /* iret */
     { { 0xd0, 0x00 }, { 2, 2 }, T, W }, /* rol */
     { { 0xd0, 0x08 }, { 2, 2 }, T, W }, /* ror */
     { { 0xd0, 0x10 }, { 2, 2 }, T, W }, /* rcl */
--- a/xen/arch/x86/x86_emulate/util.c
+++ b/xen/arch/x86/x86_emulate/util.c
@@ -79,6 +79,7 @@ bool cf_check x86_insn_is_mem_access(con
     case 0xc2 ... 0xc3:                  /* RET (near) */
     case 0xc8 ... 0xc9:                  /* ENTER / LEAVE */
     case 0xca ... 0xcb:                  /* RET (far) */
+    case 0xcf:                           /* IRET */
     case 0xd7:                           /* XLAT */
     case 0xe8:                           /* CALL (near, direct) */
     case X86EMUL_OPC(0x0f, 0xa0):        /* PUSH %fs */

