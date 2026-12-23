Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F3B606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=LWOT9wEw
Received: from list by lists.xenproject.org with outflank-mailman.1546786.1721875 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPBR-0005MI-Kz; Wed, 23 Dec 2026 16:27:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546786.1721875; Wed, 23 Dec 2026 16:27:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPBR-0005MB-HL; Wed, 23 Dec 2026 16:27:21 +0000
Received: by outflank-mailman (input) for mailman id 1546786;
 Wed, 23 Dec 2026 16:27:21 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgPBR-0005M5-0u
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:27:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgPBQ-00AlX8-Dt
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:27:20 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bf660-e002-0a2a0a5209dd-0a2a4504e980-6
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:27:19 +0100
Received: from [74.6.132.123] (helo=sonic314-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bf666-b57f-0a2a45040019-4a06847b8a79-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:27:19 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic314.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 16:27:18 +0000
Received: by hermes--production-ir2-7c4859dc89-2g7rg (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID aba776e31c19683f0c813104e373025e; 
 Wed, 23 Dec 2026 16:27:12 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798043238; bh=bq40WJjQgY6zRefnNa6xVllOxnDuLMKTDRP0ROOeMOc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=LWOT9wEw81aAHwwyzzcNd4dfdc/TCf1Oeuyd2sqb8CaH+JZFpiBfCM8cucLeX6Ez36BdfcWx1bw
 D02FeOMTobm0w8e+wGAyfNTdaC8y1rqK2XSwnC70z4hlqrKxqy22Trp7zyTMg6hLEYJu/EgQ9YzPm
 1E46xNtKV4nK/1GXocFqeGyIJwiS2UgwcxGgP4BuL0oMHTqWwrPLGeEJscqf0pZkwYySTjhhNK3/t
 /dH/C0SzbPijsPncsS71jdrueKOe2L0huzJ2yeVHVQ22Pf+0dB7q6CaEseZMCtNevOvhap9BfG/GT
 VdMx6NP9xfo4eVYlJy5LtoW97Vz3rceiUASw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798043238; bh=fWi+ei5K173Ie/UoGNqn4ZaNZzEZXeaOLvzh63GTw7T=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=dX5o1Ze4LaDeoz7mhzNBkP/+2Jw
 Hlmy7sxpNl1Bkk8GdDhg9Dj/Iz5lTcLJukeBsEN3SemTpbEDuNUrcRyTFJfsNNy5HhUODJmsLTS4+
 /RYyrYtChnPhxshbEUaYgUmx7u+JDttLxlfOobaPJ2AT+i1e0dHcgQaNpq/7n3Fy4n3StQJorofYK
 Wpf1ERHuJURhkRzPkFNYfGd+ajWZ519n7V4MJPtERK3afs6xUI7X7iE+Wf90ftD8m9xI9Aweg+1F5
 G5zbOtHjLZX1UhdAe5axAUuu9sC6z1p5leIubcHdetzLVOra+mRjCzXZYRBOm3wBWrTligVMi6+oI
 U2KYjRA==
X-YMail-OSG: hzSoX2cVM1k9jyUkOOXZk6f3Ne9e2UZJKWOd0QjiPKPyqdtt0jmYewTNyfdqiA2
 7O_u28Y_OnmG4MrFTHBJTYXRHzVIKadbfmUcKgBl8tm.EHQ.8qiNOQPb6QTW5secuzgwJ9Kx7coY
 qvMQQdDHX3lrYDYcVbSgcH0L9pDpBWn6oUTWpVY2DIZuxUXuXxQvuHXbygachEhCCGObdVlxNh.j
 W7ONxeePgb2B7a0TCqhkZ9J98b2HDxwFiqjP_VmYGJWSURpe04znU4u3ocH6.HqRG5C2tq6FgUbq
 gwtE.PfTCfFGrriu9_6dAxKvBitGuEVyI6mhdry98M1jOEd5bbJC2zvnVHqMTz1aSHcGqBOpCQW5
 Lqd4b30Qy1pk_E_nsb._eQSVK1mEID9Z5Xg_ml2UHsgBvi5ZE0G_yg9ADuWNJqIfw8bOBiMxdeT4
 43zGneOUShJ3MFblRzf4E440cmQq7DV8ctrjVpvXtE_9lGyC_TXcrdLqFFaKA2f0HjuXmYTnRcXE
 sqd2AI6ixg7xtVXHpXfuugJ2frNYxYBhpR204TUXRq5O.UHE5ujU5WJBytcWwVkYNgbbRHb6WE7S
 UQScTj03v3ioMAl5JIOzibiZa8m_bKML_jjrLOjp2Ry2hTmq6RE8jy35QG_Oj6cOJ_Nuf1_jrBXr
 ftuFKozYokM7GvvIf52Up9f3eYu0IBoAWd3CUPrYZzH_pyn0qa0ptHaO.vMEXFffDmvIiMlVdPEo
 DeYXSdDPdVXv_fwp4AlK8SsW8nQYvIZ2r5CceJTa1hgcNo3ATCnmsJx33c5RdzP8vPYUrO67kSS3
 0gmOyodFnrfTVEeO7eN_hAzJlOHcgsapftO0a7h7Q8DLslCIGr2_g2H7kpPP9CDJg2wPlGOMOrYF
 MBIdgVlKLfUISProV79cQ9EZXfE5yEtOcDJIvmxOgaRibjqWvMFKH8.XW3LG6jBKwY6BKCuNZc4.
 AsbGqEE34j26FNo9w10bBCUoxdMMV0mvDygWl13enGghMPg_d5To.aOWJvfFmNq0AaqWQIVs8H12
 1pKtXbeekocSKp.whH8ND7zE4XXvqrY.bU_5967hMynhaX.kUrBK67gPPDYG_jYUZ8y7761V1Psq
 .Wmx_ksWhrY5C4k50fhMbHinUxtHGPtJhgsQpTFJT_qRlSh.cEdrkqyuRK.uP9OyoPGqNvCa8LhK
 TejCIGoy6PPtTxSYGcYb5KbQ08dUY2dNB8v8IkjOHJLOzmAvX.sEMmFWicAyTx5_Rqd9L1UFVgm8
 FLfiYmChm6L5oooqzSexvx9cPh5BM5AnWVh3C0e9vozbTQWP8eKw6npX1XT2NS.BguwHCch2CXJH
 DgG_0zg94vYtz2ZCiDkI4LCu4DOdsP3DhO6ijlaoDNLfsBdIE.nEyPXzz.l4sfNNG3dxOGxMXZ9o
 S9ahAbJwg6UcBzwZGpdsMYyl6Wyd8ZNjXZ2Ub_3yzgJnxgKQtvK87NDtharIclCwZ.g2ET7tq.ZF
 .Sud23mRqCcnruSgPvBBao8V0SD2vOr_csFvillMcRPsiSaKM1zYq3NpTGxgR2s0jP2rwlifB.CF
 vABEPKo2dY6jtjIrsWrUpKHI86_9sT6X9ieJU7pmWdrjtEJ_eP7Me8_JGN0EcXzZIxfanFlU2dhv
 ES.rnZCm8eXjFVAZLRw_woDKIktWgA51Hl_vDvaWOWBkkfn4RK90iggPFNxrOQUmL6.TbDLBO6.9
 8ausPYiG0PZUTld1WREG8vs.Wc9weF2UZC56CpOvzkU5vWj02hw1QD8MKdSbi6pAiM1.5S2X728S
 _h3okLvdnCoSs4VnPAF2ar5frt4BWCX1qnoANBbBDa4vmvPdsMZu5se0UQ6MC.m7E0lFQRZY127f
 LilI3c0IZjlCFD.brr9lTL.Wz3Hmt7fndXzCVIuKUUGDHq.csfIN9W2uxpP9mTSUseYxLLiL47Qg
 9PYufYbyT5xTjm5XfAPHVhd3r8caMXk3D_FJiCUET0LSS9S.rJCUD7l19lk3fcPKRcq5nMxtSSis
 KIIlJ887WK0PVC7yCn3YyJ0KEtWYLnKVShMbvE8QUuHneiBv2ALQLuV4QFiehonN8TW0516dYfWy
 5G6C74c8hP12ymvY_gM5Y0wjdWGWoAa7L79cQ4nKq8BDOrnUsDiAVi9dGAPsTDIqEjLn_agYvfVq
 Cq2nh_Uradq2w4soqgSUPp1rQ5Cbv0kwT4V25QFjayV8ng1vCdyrXLJGHwhDtA0FYErAyHB6ZDTm
 Dvv3Cvnz7PgKYN6kxeGgRNS99s2jz3iHWFkkIc8G3PMxrveu8Kpb47p0ukQk-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: b9fe3241-13bb-4b4d-9200-2f0fdb6df198
Message-ID: <721e0d2e-332a-4bb0-b4b5-28a9ed127222@aol.com>
Date: Wed, 23 Dec 2026 17:27:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] x86/irq: Improve local_irq_restore() code generation
 and performance
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: wangyang <wangyang25@otcaix.iscas.ac.cn>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261223151840.155226-1-andrew.cooper3@citrix.com>
 <20261223151840.155226-3-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261223151840.155226-3-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ebf023/1798043239-C2AC8B50-C1F31B61/0/0
X-purgate-type: clean
X-purgate-size: 1237
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 16:18, Andrew Cooper wrote:
> POPF is a horribly expensive instruction, while STI is an optimised fastpath.
> 
> Switching POPF for a conditional branch and STI caused an 8% perf improvement
> in various linux measurements.  While I don't expect the change to be that
> dramatic in Xen, there will be an improvement.
> 
> This also fixes a reported bug that local_irq_restore() had no memory clobber.
> The memory clobber was lost accidentally in commit e5fc6434d710 ("x86/irq:
> local_irq_restore() should not blindly popf"), and replacing the asm()
> statement with local_irq_enable() has the side effect of reintroducing it.
> 
> This does change the behaviour insofar as local_irq_restore() will now not
> disable interrupts.  However, doing so was always a bogus and unsafe, which is
> why it is strictly prohibited in Linux now.
> 
> Fixes: e5fc6434d710 ("x86/irq: local_irq_restore() should not blindly popf")
> Reported-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
Reviewed-by: Jan Beulich <jan@xenproject.org>

Will need to remember that patch 1 needs including in the backport, as
build-wise nothing would break without it.

Jan

