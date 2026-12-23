Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E869E606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=jhIgZE8x
Received: from list by lists.xenproject.org with outflank-mailman.1546779.1721866 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgP9E-0004oc-6Y; Wed, 23 Dec 2026 16:25:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546779.1721866; Wed, 23 Dec 2026 16:25:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgP9E-0004oT-1w; Wed, 23 Dec 2026 16:25:04 +0000
Received: by outflank-mailman (input) for mailman id 1546779;
 Wed, 23 Dec 2026 16:25:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgP9C-0004oN-AP
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:25:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgP9B-009BOp-Dr
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:25:01 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bf5c4-bab6-0a2a0a5309dd-0a2a45079a7c-26
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:25:00 +0100
Received: from [74.6.131.41] (helo=sonic303-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bf5db-b4ea-0a2a45070019-4a068329b6b9-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:25:00 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 16:24:59 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID dd4d3bcaa18d23c135c6ca624c98accd; 
 Wed, 23 Dec 2026 16:24:56 +0000 (UTC)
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
 t=1798043099; bh=cFB1qeafpx8s0As+A6BAj9s/eTLQ9VOuZHva0UL0SrI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=jhIgZE8xRSnGGgJwbhD4/gvU9P7JuS6DoOsgKLSYDLeubZUGflQMu3zfThRdxw7nAPeaaTdzHGw
 a7PIryuR27j3l+jEW+WjUTeel3Lon1rFsvPy9nUzmj4HJcAQ+grG6uVJ8Jc5GBXfUHXto5exnY07y
 NfQC+CKXrIUWBjDC5e/eR1wqKM40vrnBOcICinpyM6aGzobzhJ8ppoQyQcz05elgpnM+pZRYh3rsS
 TNA85DCVG0iTAyR0dd4U8Umj+A7SGzdo+27aM5FQ2OmRz8V5GR+07/Vfx2MV5sZz5ThFpJU/rCc3I
 Nmrwls8Ae/LkcOLTA/tKhO8Djq/Jh/DELwAA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798043099; bh=fCBlkHxfBXmKYA9u9WTpX6qySFDoZq9nkZXmyo5gZBm=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=RhpldkNZmBF55YzvvzJxQhj6qRi
 0ufMfyHaJQiIZsVn3fYs3tWqQFFysDX36cL2EUSwjEgHEgN68Y+DQwGelUOnKghyJCwMIGOoif7t9
 SfKSkD7pM6sc/lvXkTwP0sBQXkh+KtHGKWEiO7nIdzU2HrvMZPIswIwEElfIQLzp52/HV+VYsA1KE
 2zvqtaRPi5p+dxdfGuBBATNOi9RQpwSEcCZrgT3qTbZb5PYjrPGIOESQc3MiY3RYq/SwzQYSEUcGX
 RK2Lw6iGiI0cl3773IT3jujCeae0W+0nfoUevv7US9slCt7t9qvdrJhML81t/BOplrwGr0fcPul5P
 n/auvaQ==
X-YMail-OSG: 5uciQ_QVM1mmSlTHGNaKGiudk9FCkqROJEi8NcZLQOaxE_7hWJmobWDI3FEPpgG
 2pDNUczlhi5GwSeMU_dmUE.fquAIuu2TINnw7dZQJtxq2RMHuT7mmg0Ch_Ll2qXGKzKiDbNv60FP
 Rrg7GMsduSHrCBqwcYlMXQb3LvuAcPWpyz8U5jnqzbMf_1yeM.lnhRaDIdAnqHHM5EDa9x.d1w64
 7lrLyBEHSBIs3JNZrpZVRK0a0hw9FdlteRKSH3Cw1d8tyRGnHoPCdnI9BNHsoLP82h.bOoshIz6I
 tLlp6DJitj03cyz0t84PH7U.3v45_wYBptzDFqaZfK9GFOe8u2xCZMBfQMfg5ivf79cLBvcBgM9k
 ZnQPF890nJBdrfJXzKO1GMX0vHt7BRfxqRhMeIDCI_NvE0pmKINsxaEPsYutp2pXRWVOc248WBgy
 lPXMAg.K5jEKBSNK4F4HF9b1zbH7hE7Ot4czsvsWgmtcbdcYkEIwXeGIhMsHZOto_gAgDMMFPTey
 YwJKZciN8ehSeUpUCYjs0sZG9LGMQiIisyqnfu1_3H1AWCMjUudK0xlDF2Y1czQHJZSdCeCSoSVT
 zbkYQx7cSYKI0IId34MsAJHRlSZPqhsBlhvelpY1P_0nfxvok8Ftkp8kTma6KH2CkgyYzN1Xl4MS
 .c2GUFOhLb57duC3NtNqDg4qegMt2ZmCEgy4k.rFQnCwsxCm2anC..kMQTkm0rst4OWIUnaA.frI
 K706iKkQept1ztcGBkVR8LtLo_O1Kl1fjQ2OH9TnxwhJ4xvO9nZ0w9GnvqBMnfMC3x61.ut8f2iy
 .PwLuqV_Pozha86ErrkdcUUJ.y6wqGcSjkMr6QI6SUhMsSdZcnVy.MkhHdAg6P0ud9zIldNn.mBh
 R4GdocOym8EeqY4RhAUL0.J_.0YXNH8eIRWQlT33qlVjQj2hVeWmyY0H.aOfHnEwulCSZZ3qHqjv
 kdRozGXRjSTCYemic3VV2aysoYlzs4KJYNIMom9jg99hxuUtfZ3H6tQBlctNgsoVM2UIOerKKMRW
 rwce5ZpgQfUHD9Y8KcDEdeIHOiCqcixavvzfA.szkKekAM3kobK1QFtQcKVgakJ5fIFaRj47Io6Q
 4oBopzV1rvDlnOh79mPpco.vIXhdRI8YLRR30gOL1H_CSXgzzi2TaAykjtnWPUVV_ZsbF9QTLjbP
 z4Aa6N.FWAY1bcY36Nf0AD6ySDraC08.Gjg5kB19ocpkke9xBiVuHoUct97GmnWYWmxypc2Ahkzj
 21KgG51_OtxnE5VcLtzIH51Icr6MuWQDHH1zCjGTuJvV7BQgW30QDHrTTndVyhtbt3gaFMFeZ6Xk
 7TioGRvtO5CRpwHBaLydavBie4J.IONfcWyR5ee48PQdpSg_VFniDciP2yp6G_Htb7be3adE3z.m
 3tZrD.i8MsA5IRHrlltqd4TnRFGAZqSu7xE_jwYz1Z5kjl2v663MToiZ2MAOJb8PUIS7cHpasMYs
 F7PsWtZl2YrkAwjTeW_lqzhRqp2vXoYn_9wEv1MHjxBkankrNRDvDe5AxN9az4YlH5Inldllke33
 peIzZwxoL._H7ryxPL3CgzIg8jvfAx9o6OxBESOedCBovpgjpsV1PjHWvkWHb4WjsXD6MELDJHz0
 _mhIxg6U4Ujx4j1iMMmy6SYaHj0YkZoyyqmBxFeI8Hipacp0kNTQvA3thDps35GpPxBOPWWdyi2k
 br1szzVHP4glUWaEuZ.26u0Bl6OWkwxLFPZp0yCrSMU5K8HidqkQx_FiirKpJ47OGEXLNBXuJXez
 fJxQwXYsA_JFIPHnzNTRUbPMKZnadsPRg6wst60FWNzyXPCgX0KWM1qQZTuP1.RsGPxN4Ba39A70
 fVexKnpLuQkDdZEmj7wWMGRWywfmUK2ioHLlY_.0vxh7b58X7bTv2XCXFSgtgRrUWNK_b5RZjEDM
 E_tziGcXS6YAinQODZyx1i0eHUnTA9q8.ioQAQ7zsHtDjp9rYsjMiOQi_MNyId6nGA_qH8xoCamP
 eDX9f0s7WPQNFvUkQOiyhixh2oQB4LVr3hWEugFZIJl8ymH4.kdTrihpqGHapiSCc9TWBaidO8_h
 uMsbbsO.Rrw.lovVtXyd_e4xe9W0lmGQt5NzSFYwCw00ptIFfzvNfahvHr2bl7Dl61_MUPeg8n2X
 T1e.SrncoIWTHzkXtJFuQ2_uODbx_TNHsmIWzy5bQIbd7Roo3SdNOIEQwxYx3BYHtGn2_2gCY9p1
 8HDNeSGM5VdHgrMzmiYlxk0VvAC8jwRwbbg7GtlYyFhWT5sdQyu5gF0JZuQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 612edf5d-a44c-4bc6-aff5-7e092b2be1c4
Message-ID: <155815b8-eb85-4f36-b990-69ccce3981f0@aol.com>
Date: Wed, 23 Dec 2026 17:24:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] x86/IO-APIC: Remove unsafe irqflags pattern in
 timer_irq_works()
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261223151840.155226-1-andrew.cooper3@citrix.com>
 <20261223151840.155226-2-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261223151840.155226-2-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ef75cf/1798043100-350CDAE4-8CD8C3F6/0/0
X-purgate-type: clean
X-purgate-size: 1529
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 16:18, Andrew Cooper wrote:
> timer_irq_works() uses the pattern:
> 
>     local_irq_save(flags);
>     local_irq_enable();
>     local_irq_restore(flags);
> 
> where generally local_irq_restore() re-disables interrupts.

As you say "generally", I conclude you don't mean the special case here. Yet
then why "re-disables", which is the special case?

> It is explicitly unsafe to enable interrupts behind the back of the caller
> like this.  It is only safe to enable interrupts when you know for certain
> that all outer contexts are not in a critical region.
> 
> This code functions because timer_irq_works()'s single caller check_timer() is
> called with interrupts enabled, and only has them disabled in order to
> configure interrupt routing.
> 
> Drop all saving/restoring, and switch to local_irq_{enable,disable}().
> check_timer() asserts that it enters with interrupts enabled, and
> timer_irq_works() asserts that it enters with interrupts disabled.  The one
> case where this wasn't true was the final call to timer_irq_works() after
> falling back to ExtINT.  Rearrange the caller so the interrupt state is
> consistent.
> 
> This mirrors the Linux commit 058df195c234 ("x86/ioapic: Cleanup the
> timer_works() irqflags mess") with which this code shares its history, but we
> have diverged substantially in the intervening time.
> 
> No practical change.
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
Reviewed-by: Jan Beulich <jan@xenproject.org>


