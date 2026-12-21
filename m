Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EA8606A338
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=f6SUGup/
Received: from list by lists.xenproject.org with outflank-mailman.1544310.1719586 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgPg-00020i-DD; Mon, 21 Dec 2026 16:39:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544310.1719586; Mon, 21 Dec 2026 16:39:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgPg-00020b-9v; Mon, 21 Dec 2026 16:39:04 +0000
Received: by outflank-mailman (input) for mailman id 1544310;
 Mon, 21 Dec 2026 16:39:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfgPf-00020V-9Y
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:39:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfgPe-00DRBr-An
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:39:02 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b295619-8faa-0a2a0a5109dd-0a2a450185ce-32
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:39:01 +0100
Received: from [74.6.130.41] (helo=sonic308-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b295624-5bcc-0a2a45010019-4a0682298327-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:39:01 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic308.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 16:39:00 +0000
Received: by hermes--production-ir2-7c4859dc89-lmzdv (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 41a9254e7175e86b0bc47fe65b8277a9; 
 Mon, 21 Dec 2026 16:38:55 +0000 (UTC)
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
 t=1797871140; bh=YVvMcZxf3DnJlvDO8Osnl7kOJK61020aWSQh3Pgx6Gg=;
 h=Date:To:Cc:From:Subject:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=f6SUGup/lSV/znqn8SEwITvmVnO+C8JL3xi36zXdTfdFgBNdI33+8jZX+9t+pUfDTPA/6u+Zboz
 uFDISvel7BQmIYxj6mllkhkUVOS2w4+ww6bCkWqkHpRqXtP3RPD7AKUjTxtthu4ug7BLdW7C6um+8
 +81Gz0X6SIA7e2UrKmUVqjJx7t40xhz8IvcqIWb3t1ZPulhubBTjl2iVHREq0DteH1ypylQzcZ7yH
 qyOzUyJ2VApST9KReHWLfkzhqwdWkR8xKhw0uXqIxYCbxtC+9hyaBy78BEDw5HhaZdudAGZRxvr1N
 QpZxGsNgzvOHCTbIIUz2Ytxca3jr62W2EyBw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797871140; bh=DvO9ivnpAhiyztCrzPBGrUJmHUhazKVj89ikDtio6j6=;
 h=X-Sonic-MF:Date:To:From:Subject:From:Subject; b=O3d6NWV1DQhI2Sc0CYPhP+1rcRe
 wKEwAa835GQ3d/XuBsXP4E0O+DyNWpZXiM3pbJuMmbPjnBuZ6hN/vzHnMM8i+3ZAHhUmrZ0YosaMy
 WwXDwS/uoEOlJfmgLyu9+Kuo7hY55ih6Gm2YkZhZn7u4jYhr8FXlt47D75pIPmZl74cfi6tV+EOIP
 3/Slmu1oRlcG4GQXJnRYbfq6rrpg2/w3vMakBY0bZJBH4RslkyuftN0PZcUqeS9ksLfQ7571OJm64
 Wp+PsUYz3ZGAVIuMZN96+BwHP3TOMSTuSus/ta7dI98fSTmvdd9kABXJdBy27yb0/miGHR3khD2xo
 I+lta/A==
X-YMail-OSG: QhM0g1wVM1nnQYCe6Wmn7x3Vb4uH3LkM3IDSt8CIc_3Md5Fm8nnkXWPdBQxOPHj
 nGBeX.ZqjEOnZ82yPSTE3WraNS8ELCMjlliIPdiX3zqDazhzrKIb7SDOEe1Q0.YZC4VBZXFPWefG
 _j85KQaPO7kIpBxmzZUotLBXky.vqApuhfwVnPV.sECnN2MX5CM6.BTGSs_dRMfRc1mTwFJmMTOz
 uACUStdoeNW6b1fwwWvqqbNwu.BWZ.3OCnPv7PKltrny5lrCwvYRRx39jeNEDUw0_tHo6FXi34m7
 KAmqzchZw9neOJEDQaHr6QhF3ZQeP_gB9JIjl.kB8fp59ElJuinN2.FiYVFo9iFyX646FcCtZsy_
 LSn19rwVqoImoZCswk5FVXcuTN45qMsBznqkCmd.rkvgWkEbmvWByUZ4C8wskGBssBAfew1hth88
 3lRgYtLtYpCjBXy6EVoFNfq1oT7yzvZqKWxd01jktco0MPRUOoUYv47_B8Sn3NTsnvWJ58QLdZa8
 ATgXEYDurIPzUdNzM9JC.HjveBPiSSBmVFNLCGQbbw1pAPyHnQMN9onoDzorasY3xAsdu2BKwj6f
 htQsHiMKwxsJzUTPcTWJqBwDw6bPO1sys_zWtrKwnqw8k4vhY.6a9O4uFq06LIAN6wPQi5xhphha
 _qB7YeiWH.fVwxRhTxZn2pD9NQB.AD3cl4MHF6OM8_mV9g6EzEnwQSisY2SdrUXtwcRxysoG0Z2K
 hXuaaiTT6WmkxJ1omtCMZfJGYGOZ8RQR_GPL8GfzKdpN.U37bj.7E96zwearDrpSa5iTdqzQPQK2
 YPTME9SMSySxcVa.DMOslX9U440VDqKFUpWpfIwuD3zZlK3vq0YJ35BxAknpyxL5NdC3Ed8MWZf4
 ZEXzzY.y56ccwXVW7Un3cb69V6RT5PXr4kwXovOgSWUv26Ee5XxXhN8kliUgMgsNcY._J9FcxFzl
 NvauIpIzfsMlUo0hoQdtPGOr8n.ihuRaVHVcGUr.hVvLlZK4xfRTFAmhXOLDz_mby9l0LhY6Nh.t
 j6LL1scfDOdvkPFc0Rft4oO2_b_jQ.6f6QOIETpA.WBNdZgJwgaXdgMj.BK8MDFtocHU7nRtC.s2
 j19_GHMv9FeMZ2M82sUIeN0N3Rk7MQXUgTo6S4LJB.8Z2ugsJYCtwLilbGrdGn5KabIyLX3H4GCM
 gO8334fl5ksjnIFt3InJ_xq8rEPKDEpzzd9zHNXIHfaJOwlXK2Mhnu.9BSYm3w_2nebTqlTHs1VJ
 kO4NRsBSxuWhICVM3tFgOaIUyXyO139ItIacSc2Gl8S2FwxOjZEJ13QWURSw_f2B5kSXGMfx8gwy
 4DQK_Tzq1wKeBa5I7MJqSkQEOFPJ1p_15vvhgDgIor_J_UJxW436C4y2eafh.A6Kcmi7.DTtoKs.
 P9dexGGfSdsJ0TRrc.14gnvsC6dJBhfpX_CoP8HsTXbcjk2jyfMS6EUMJ9qMONU0rRqVmT2_M23X
 091LTMDTvtWiV_XTZ9tLCklVjHEUtePs8DgDscpBAI.UE.foSWdRUsI6iOxOhsKhN5gHhf4NrAUF
 ypkBZAqsSnLSmXYV8EkksDS1j25PdDyVqTrdYIJp5Nd6rbbqaZma4LjWADI8l6.VJNelXcT12F4o
 .zb.DerHRxNraOxW3Fd7VDgJJyVC33Vav.V7LoIPQgC5l69UIKWz_pkAsf3DaJ2MPVuA6KMrx1bl
 e20XWlO2X0HUaArorJYQlTSDnpFrH7odKgjwojxsoKSfPpW7ydlnrUZR.v4xLGBixAD5x4y.ouyX
 GPv._NPz3Vy9WyaI7jsp2uEW4x36ZFoyQryd2I84hw2ZcFhC9X.58XQ_N0o8cIq_dHja2_VEete4
 .muqJjdv11VK5DeCJR7H5RQgG8YETJqhKZnl2tsq5gTE4G9Pa_gS1HAOmsdGoaJ7cLPtrhh2geJz
 kIuN4PqxOpGfmgPu1AlU2InA1zNNwT6EVnPXYqSexl1nEhxim4FChgdarSOvBOYoN5kknMStCXcO
 MGGSyrx8tKBbBGhiRKHkrx7OuAzbIr0Hd1_EKb6NwRpKBeYu6Nj70DQmyZ8Ajs9C5AuwtdJZ9aBT
 0eRUEfYL9inZ8BcPJf9tR1XdXjx4Tpo4xA1Q0_EsQTHJ7MkO4daxb2FIi8ggbSO.s5HR7hnIO8CE
 muHJLco4n9TacqDvnWGhsh8iU4fQYPCgzwGA_FK1UIktErQa0k5TS4Twudp.7oGyGtJGkUB3Fpgy
 vDvVc8tana8MyDNaIa9mX.hool5OKfHMPxt5FJ4H2HIfxJzY_Ja.MXutjbmLraVr0ag--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 63a43dd1-6c21-4423-9afc-e34f37375490
Message-ID: <bf69cbf8-6847-49d7-961c-1745a56dfe40@aol.com>
Date: Mon, 21 Dec 2026 17:38:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
From: Jan Beulich <jbeulich@aol.com>
Subject: [PATCH] x86emul: restrict 0FAE decoding special case to
 {,V}{LD,ST}MSCSR
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
References: <bf69cbf8-6847-49d7-961c-1745a56dfe40.ref@aol.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1797871141-4EF405FD-63C8D651/0/0
X-purgate-type: clean
X-purgate-size: 819
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While code comments suggest this, not taking embedded (VEX) or
explicit 66/F3/F2 (legacy) prefixes into account corrupts state for
WR{F,G}SBASE: REX.W ends up being ignored, when it controls whether a 32-
or full 64-bit base is written.

Fixes: 9a4496a35b20 ("x86emul: support {,V}{LD,ST}MXCSR")
Reported-by: Roger Pau Monné <roger.pau@amd.com>
Signed-off-by: Jan Beulich <jan@xenproject.org>

--- a/xen/arch/x86/x86_emulate/decode.c
+++ b/xen/arch/x86/x86_emulate/decode.c
@@ -843,6 +843,8 @@ decode_twobyte(struct x86_emulate_state
         ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
         /* fall through */
     case X86EMUL_OPC_VEX(0, 0xae):
+        if ( s->vex.pfx )
+            break;
         switch ( s->modrm_reg & 7 )
         {
         case 2: /* {,v}ldmxcsr */

