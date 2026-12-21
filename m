Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B4F606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SxIMS4E7
Received: from list by lists.xenproject.org with outflank-mailman.1544468.1719740 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfjHj-0005Xn-Hh; Mon, 21 Dec 2026 19:43:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544468.1719740; Mon, 21 Dec 2026 19:43:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfjHj-0005Xb-ED; Mon, 21 Dec 2026 19:43:03 +0000
Received: by outflank-mailman (input) for mailman id 1544468;
 Mon, 21 Dec 2026 19:43:02 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <3Q4EpawYKCUw6so1xqu22uzs.q20Bs1-rs9szzw676.Bs1352xsq7.25u@flex--seanjc.bounces.google.com>)
 id 1xfjHi-0005XV-Mu
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 19:43:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfjHh-006YEX-MN
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 20:43:01 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <3Q4EpawYKCUw6so1xqu22uzs.q20Bs1-rs9szzw676.Bs1352xsq7.25u@flex--seanjc.bounces.google.com>)
 id 6b298125-8faa-0a2a0a5109dd-0a2a4506902a-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 20:43:01 +0100
Received: from [209.85.215.197] (helo=mail-pg1-f197.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <3Q4EpawYKCUw6so1xqu22uzs.q20Bs1-rs9szzw676.Bs1352xsq7.25u@flex--seanjc.bounces.google.com>)
 id 6b298144-195a-0a2a45060019-d155d7c5b5e8-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 20:43:01 +0100
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-ce4300c33eeso12905a12.1
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:43:01 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=google.com header.i="@google.com" header.h="Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:In-Reply-To:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882179; x=1798486979; darn=lists.xenproject.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
        b=SxIMS4E7qddSDVrfBuRvtby103dLqCjTJmBY7J8+ErU34FheenemL6YXOdWz479dya
         fHLd6fWxeYaEm7efri0oFkxKZb6CArlroh7+sMF+UpQtj0fzHlU9HLATYJ7reZQUBSA3
         +Fh0DsJOr8qwMJi8cpIZoIWRf2UmU8uYYqfmfebIi8wRkpAnVF4lgS84+Z96cHlWyVvc
         Vye3fnPQ6mIGtZI1mFTeNgL5DVqbjo65CFE/zLuCiYmtTtF2gZJTprFBsmdVXTaJYnd3
         gh1n9dPT9ZHv6K6Equ/WkZadumiARU1Rn8vymbqywUtR66EwvTxO6LBSC2gSv+wxMsjT
         XJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882179; x=1798486979;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
        b=WyVkx6uFd4FwMQGSfbqkuvC3kkGlzBZJm3EbszOJYi99X7KtFNZkDz/pqFFGMGNMME
         G3mTGjBzbLB7MsBaCgZxEXo5ciVakd4X7wzLZPNkAO+KnyvS/fef/Gq8tBuPdfZxK0pe
         6dFecz85gika42DqceZRV+AmIexJ0LBmCru5hvYrhV9Q5KFpQ+6SIoRRFy3Z7zLKzhH/
         Q424NK/j5LkjrW9wTyJNNbXHBhw8tRJD8YapFKafQqEBdrawpIMSvbpR8aUIZj8BXlad
         CNjliwPtIdlh0ghBsOd683JPCLoFoMjHu+LV3AyhkasEYDlKyqCBp6cxXI4UfvvLP8IA
         BK0g==
X-Forwarded-Encrypted: i=1; AL+hErEBlAZKHJVg1/EN0uQvCVobpXUTc5ZFPdWxWW5BzTYDOY6/2hI0oNHAHtfc89VO1i8q6FOlv6mrxwk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uH5lvFo7Y6lRRY7HwJ0vMPJb0okCA5mFjlgfmzXrMbVzq10ElR1
	dPORVQlyuVWuFws4SZezkKosqc220STMUK1swLuRuGTMaLsAbdd9ZcKkxvL0R18drtti46aWsph
	nUUR7Sw==
X-Received: from pjbpd14.prod.google.com ([2002:a17:90b:1dce:b0:3b3:e9f1:8371])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3b4b:b0:3b0:e2a9:3466
 with SMTP id 98e67ed59e1d1-3b9b3f24f72mr5979214a91.16.1797882179331; Mon, 21
 Dec 2026 11:42:59 -0800 (PST)
Date: Mon, 21 Dec 2026 11:42:58 -0800
In-Reply-To: <d85fa5be-0361-4e67-a3d3-5bde26e15a9c@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <20260806233609.212337-12-seanjc@google.com>
 <d85fa5be-0361-4e67-a3d3-5bde26e15a9c@intel.com>
Message-ID: <aymBQnzso8z2STkc@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 11/51] x86/tsc: Add dedicated hypervisor hooks for
 getting known TSC/CPU frequencies
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	David Woodhouse <dwmw@amazon.co.uk>, David Woodhouse <dwmw2@infradead.org>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"
X-purgate-ID: tlsNG-16d1c6/1797882181-FDC0F77B-95D853BD/0/0
X-purgate-type: clean
X-purgate-size: 2836
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 8/6/26 16:35, Sean Christopherson wrote:
> >  .../admin-guide/kernel-parameters.txt         |  3 +-
> >  arch/x86/include/asm/acrn.h                   |  5 ----
> >  arch/x86/include/asm/x86_init.h               |  4 +++
> >  arch/x86/kernel/cpu/acrn.c                    | 10 +++++--
> >  arch/x86/kernel/cpu/mshyperv.c                |  6 ++--
> >  arch/x86/kernel/cpu/vmware.c                  |  8 ++---
> >  arch/x86/kernel/jailhouse.c                   |  6 ++--
> >  arch/x86/kernel/kvmclock.c                    |  6 ++--
> >  arch/x86/kernel/tsc.c                         | 29 ++++++++++++++-----
> >  arch/x86/xen/time.c                           |  4 +--
> >  10 files changed, 50 insertions(+), 31 deletions(-)
> 
> I think this needs to be refactored. This is both adding the new
> hypervisor hooks and the code that interacts with the platform hooks.
> Simultaneously, it moves several guests over.
>
> I was also surprised that the TDX/SEV hacks here:
> 
> >  	if (cc_platform_has(CC_ATTR_GUEST_SNP_SECURE_TSC))
> >  		known_tsc_khz = snp_secure_tsc_init();
> >  	else if (boot_cpu_has(X86_FEATURE_TDX_GUEST))
> >  		known_tsc_khz = tdx_tsc_init();
> >  
> > +	/*
> > +	 * If the TSC frequency wasn't provided by trusted firmware, try to get
> > +	 * it from the hypervisor (which is untrusted when running as a CoCo guest).
> > +	 */
> > +	if (!known_tsc_khz && x86_init.hyper.get_tsc_khz)
> > +		known_tsc_khz = x86_init.hyper.get_tsc_khz();
> 
> never ended up getting replaced by a "x86_init.hyper.get_tsc_khz" even
> later in the series (unless my grepping is failing me).

Because they aren't hypervisor specific hooks, they're vendor specific "arch"
hooks.  Critically, the information from snp_secure_tsc_init() and tdx_tsc_init()
comes from trusted firmware, not from the untrusted hypervisor.

> Some of this:
> 
> >  	if (early) {
> > -		cpu_khz = x86_platform.calibrate_cpu();
> > +		if (known_cpu_khz)
> > +			cpu_khz = known_cpu_khz;
> > +		else
> > +			cpu_khz = x86_platform.calibrate_cpu();
> 
> looks, to my untrained eye, like it is simply adding functionality for
> (known_)cpu_khz that's already present for tsc_early_khz/tsc_khz.

No?  tsc_early_khz is a user-provided param, and this code *sets* tsc_khz. 

> It _seems_ like something that deserves its own, separate patch and
> discussion.

This is that patch.  I can elaborate on:

  explicitly prioritize hypervisor-provided frequencies over native methods

if that would help.  The TL;DR is that hypervisors have been hacking in overrides
of native methods for years, this just formalizes that with dedicated APIs to
clean up the hackery.

> I _think_ I like where this is all going, though. This does start to pay
> off in ~17/51.

