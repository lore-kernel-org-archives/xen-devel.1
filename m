Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044A1606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=G7zZw4h3
Received: from list by lists.xenproject.org with outflank-mailman.1551631.1723341 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi7TC-0000Gc-VO; Mon, 28 Dec 2026 09:56:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551631.1723341; Mon, 28 Dec 2026 09:56:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi7TC-0000GV-Rs; Mon, 28 Dec 2026 09:56:46 +0000
Received: by outflank-mailman (input) for mailman id 1551631;
 Mon, 28 Dec 2026 09:56:45 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xi7TB-0000GP-OG
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 09:56:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi7TB-005jM9-4k
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:56:45 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b323252-e002-0a2a0a5209dd-0a2a4508c17a-16
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 10:56:44 +0100
Received: from [74.6.135.123] (helo=sonic310-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b32325b-f659-0a2a45080019-4a06877b8e09-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 10:56:44 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic310.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 09:56:43 +0000
Received: by hermes--production-ir2-7c4859dc89-2h64k (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID ca34e602bb3e4acef43d122cb80024e0; 
 Mon, 28 Dec 2026 09:56:41 +0000 (UTC)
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
 t=1798451803; bh=m2Koo+Be2UKs3LR6iLwKqc43i7gdZX1Y7XC4jyR5mB4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=G7zZw4h3JDNLeoc/N+jxhpUJn+mA27Dw7h1/uQXwkL8t9w1OpuFyq4t2qtApdAWmRucMslg++If
 BZyQuFjXcFBlhVibLfN1J/EHfhSfBWAOgw2o5MziOvgYzfyQGemWQPcutV1T3brDIACey1Ili0t6I
 irP2n9iLf01RFpK1wgp4+BAh2MDsmwuVqu71RaDagneL9Q/Xzu4pbdYj6mKBB0PyY1lUuUZAkS7sk
 xqSg7nG9GX6VX35Uu0hNo9MJqR27g6me0BDTSw9lyDpviQI+OypI+znrVY4+88wA02A/9TacspeCl
 HrLs4uMRaEx5SWqSDUrM0aBLFgKwB3kSk88Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798451803; bh=Y1hCPuq0z2aPbkllPS3Oc4u4WA8jX+esHT8BG6midu8=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=AqJn9L17eyPvKtAsLFBORNchcDz
 +daWJh9tNAQ1e/ytC8yEhPDiuQB4K4rkB6danMwk1dGdQlpatUWhuiM1MUpyk2Rbs/8J7RnxtqUbk
 gKy7dZ1M9grggNu68Tb4I6x/bP0QLfUDSS1iwA0ZVr0h/vh53yMTW+eQvLkUwxgJyg5flMcqc6ntr
 ZrnIbLi5+K4kBdXNdRpNYgdBzEZ/MJ8orb9vjme2bv1LeFTQYvJymPLD5xkgeFonNSJBzsyImzOjV
 zsfIHvIC/vTBOcXmYsXvPWr7HyyKgGvfNTGrUmVvxojxlJCprSz4HqE9FYwVECPk7dWgdkOoM06pI
 vrMP1Tw==
X-YMail-OSG: kUPeFR8VM1m65RLz_g5QNVjyDHw9_z54b8a7qIIHBfLhTSwB_ES8gsFAaIYUyvG
 1.m44NafAYoebHoxas.MsjBNjHFnVhIOLse8ue1K9DYhp2n6NRz_5KCeKfHGY94drYojCK1KswCd
 Gyaq3nYm3mJ6HZyNhRVzSHeXpKFl6RY0lismoknjHqBQQfETlZmQt9I21t5C_WMYoIwC_F2RXMI.
 Zc0Gf.znARNHGELjeDnNr4Rk.m4RwbCQx_B3IrzUIRQG9MXDbM0TfdUBVbxqTnUz.ymgUzm_RLWr
 OF2APqfjKUOf1fr_EfRQ0kXN.vfiE3GDRgLeaOiNwnzZnm0o0qV9bVGulerlLZ1ihc_THDoZ7fps
 UUIKhLkoIOW0_Fmr..y2qEmkdGChJ_4KX4EGq5hLZ95w6F69aRnBXNX4fGGNdQdq50fbDvbiX8lZ
 6LNt_UotLaWj.aUp.7_oQeavarLBDSfAgj2N0JCIfpsymZEus.XT7zaXQSbRjTwoxQHGLxg9OVgu
 aavirK7eX5HT1d2jNzcp1GnMSl58yTJqR3HvLNGIR9Oe6wdCdYOrc6s34EpsM0UkUskwYVMvZCUY
 uABw1C8.5djDp89LyJ8wENil7_QIN4BNycw_Z4QEkrVgcHNrNiks.ue.St1ffukfqEpZr3IkIzhy
 .4Xie64ffPeoT9Hs7wC82gRzLB0K_yMcVBGczv_T6pxt7b0F3onq45stEtU2PwBlhF_Xjp0aS_m0
 5rzJY1Ux9R_SXFNE2l4d1jxIelpvHz3FroNY26ZOQLib1LY0OLmCF4CBl2LBTASA7NIBqQwbJlTt
 1TfXqkvatNuJd1hz0iSSCCbGSoie4uzBDyEh_kpv8poNmEeltZY7BG8x.LnWelsIBmb.TCa6IfVX
 vPBWNA4c.t3yDoW26IFvgiYa09a2vuR0f.CJ8vg.mevIxmKn8qxt6h2JrHZ5qo.aWQEo92viu8yd
 OtB2mn2Hcu6LLaTdwpvHPqw_e_Wy7taTdHZIw6KqvGui_9tHKcfJAOIetZr1.OwgbRvwDJT5DZjj
 LIhyrY1VxIEq264N4IcRhnuGylTIiWckUdDVdL7TTxMjVBz9GmiPyU2FLOfBI8Jw_96EtfCO.rGO
 ygBsimhXG.cLxTdp7_tkzKFQVlh9oA42vWZF6ZyVA58yNkzx4DUGbPN2Sx9r7SmnrzpcRt0OujfB
 a18r7Hz..vwdzD_whYnQaW1hFrANBsd1ZodjenVaHV7YO8cXtn4A8ty5s4YeaX1SSZVAXUgWFWhX
 h2pB_tgUERTgWYWJBH5ingHjWHe3yBfYS3qyYDU0T_W68c5Bqdv.WzOsbtU.0nzyw488R37kqhf8
 D22gpIDLUXsm0eiBB7zYu.IvLQqkp7V94p2QOPrwxI3rT30Paiuxexd6ssFm4MczbDQrYCgy1NnZ
 _J_6MPETUfnBO5OE5PO.O1468q2Kb0uwyR9Aw7BSYIR0IFSJQnQNzVcxCw2BDryg.fRvcaD7YOYt
 IHjyBWKYodpKDErlpgKFD1LrNLdRyH5HUHi5alfgXyUd17nHcAehfCnWQq2T2NW8H0I6YGQIeUUX
 BelWaZbMHrAFet2lKKnBWlk_hRYyk2ylaHHYVyTW7zFyBK6bkddFul.EGKxroLLqXfPY2dDF.d5N
 KoONeBVD1L1qdfZFpfKDojSpJNYSDAvThF9kyCtmgfB2zCltYjM6eAWX8cT4jZ4C4xZjXH9ZGEze
 A4..R7aIeCDl6GWJuwd5mqey.sFYImjU4TykG3YIxvpNBz6hOCx9qcnwRaCC9SuGRflYFfvyo4Dc
 F5Usr5nSIMaFtYpswUIogY8nBKi9noE09xv0PoVzjbP5kiX4yLpHEnGXemWuAnqwLl_XpCeI4Cts
 jZQWYx7mAZKRkMFI_vee.KmvMCzPuf6QAjxAC37_2TOfJarqbRtdwJFa6UL3WvKu4cZUH1uQ6Hfh
 1pmB_3qlWC8y07p30yTR168mmArgWsPCUfnrO0WcWcEJjOnQFE_CndB6_rshUfCQf25pZPYOH1YX
 MvOE5_p6Stg4N72I7nU.p0r2DHO2VMMmoXftKN5AXwLsPGxBtZN9nIj4rOk3enWeSJdzNIAn8Pff
 zrE0_UmAQuMbbiWqYZ6ElHbZUrO4ZMsQqg.egFIXZxzsgOu8DLcThwgkXTViJpYjBTQvMYyPqDed
 qpXDn653ZVK2NmNLyTYC905_5OmB1oApgbdnYm1_TvLcypNPjal9HfPy4Yt9bsuABbZMtXwVs0PD
 HvieQ.NNjsINjC7hK2aalgYq1Ygsn1aTE0P41GrDGtZncvLaidBM-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 55ad2416-e565-4014-b96f-8ba682847e96
Message-ID: <be24851f-185b-4b8c-b159-b5c63a3208da@aol.com>
Date: Mon, 28 Dec 2026 10:56:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/12] x86/xstate: Save and reload the FPU state when
 XSETBV enables components
To: Teddy Astie <teddy.astie@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <1797512028.8631fc262581453bbf619ec5b2062170.1a28410e07e000b29b@vates.tech>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <1797512028.8631fc262581453bbf619ec5b2062170.1a28410e07e000b29b@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c1860d/1798451804-D5F4787B-9DF2ECAE/0/0
X-purgate-type: clean
X-purgate-size: 2089
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17.12.2026 13:53, Teddy Astie wrote:
> handle_xsetbv() switches XCR0 to the guest's new value before it loads
> the components enabled for the first time, as commit 63a75ba0de81
> ("x86/xsave: initialize extended register state when guests enable it")
> requires, from the vCPU's save area.  That area is in the standard
> format, and XRSTOR raises #GP when XSTATE_BV has a bit set which isn't
> set in XCR0. XSTATE_BV can hold any component of xcr0_accum, so the
> restore faults when the new value drops a component which was used
> before, e.g. when a guest goes from X87|SSE to X87|PKRU.  xrstor()
> recovers by clearing the offending bits and retrying, which a debug
> build reports as "fault#1".
> 
> Instead of a partial XRSTOR of its own, with the MXCSR and CR0.TS
> handling that goes with it, save the vCPU's state with vcpu_save_fpu()
> while xcr0_accum still has its old value, update xcr0 and xcr0_accum,
> and reload everything with vcpu_restore_fpu(), as a context switch
> does.  The components enabled for the first time weren't included in
> any XSAVE, so their bits are clear in XSTATE_BV and the reload puts
> them in their init state, which keeps the guarantee of the commit
> above.  The save has to come before xcr0_accum is updated: an XSAVE
> with the new value would store what the registers of the new
> components hold and the reload would hand it to the guest.
> 
> This costs a full XSAVE and XRSTOR instead of a partial XRSTOR, on an
> XSETBV which enables a component for the first time only.

But the sole problem is with XSTATE_BV. Why would we need to take this
overhead? Can't we transiently clear XSTATE_BV and then continue to
invoke xrstor() directly? Afaict that'll work with both the standard
and compacted forms of XRSTOR, i.e. irrespective of what XCOMP_BV is
presently set to.

> Fixes: 63a75ba0de81 ("x86/xsave: initialize extended register state when guests enable it")

What, if anything, prevents this from being patch 01? IOW as a bugfix
we'd like this to go in first, to simplify backporting.

Jan

