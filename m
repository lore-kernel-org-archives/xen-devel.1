Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FF0606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o28dic7L
Received: from list by lists.xenproject.org with outflank-mailman.1535061.1716156 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xduPT-0001A9-Uz; Wed, 16 Dec 2026 19:11:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535061.1716156; Wed, 16 Dec 2026 19:11:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xduPT-0001A2-S2; Wed, 16 Dec 2026 19:11:31 +0000
Received: by outflank-mailman (input) for mailman id 1535061;
 Wed, 16 Dec 2026 19:11:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <3XuIiawYKCQ87tp2yrv33v0t.r31Ct2-stAt00x787.Ct2463ytr8.36v@flex--seanjc.bounces.google.com>)
 id 1xduPR-00019v-Od
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 19:11:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xduPR-002Lpf-1V
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 20:11:29 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <3XuIiawYKCQ87tp2yrv33v0t.r31Ct2-stAt00x787.Ct2463ytr8.36v@flex--seanjc.bounces.google.com>)
 id 6b22e25a-bab6-0a2a0a5309dd-0a2a4504c866-12
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 20:11:29 +0100
Received: from [209.85.216.70] (helo=mail-pj1-f70.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <3XuIiawYKCQ87tp2yrv33v0t.r31Ct2-stAt00x787.Ct2463ytr8.36v@flex--seanjc.bounces.google.com>)
 id 6b22e25f-b57f-0a2a45040019-d155d846cc91-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 20:11:28 +0100
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b960b7c547so192178a91.0
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:11:28 -0800 (PST)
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
        d=google.com; s=20260707; t=1797448287; x=1798053087; darn=lists.xenproject.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwiGrftU1nEEUshb4GTCGaQQKvYYEpX0hhH+2nj+lTE=;
        b=o28dic7LlS357MDqftLyfhGnLuzBcFXvlhCuw+wTQd7Bac4ENBM9Rvxi2T2YxmoA5X
         qomU8OEMBr30ZZ5BhEFviqNPsQtQZiPoZpBxWsfMR3uYanOzMA1m/UTrj2PlqcopEYgg
         Zh+MgSMKPfb7MFURb8UYu1cyYBzpAK7y4S/lYoJ/Gcdyrj4T9X0rnnjZFbu8DvJqe1gM
         tIgbSCdZt9OR4S89JbpSi2Q8LZUdiaWWev2xkK8juwN0Rwa052JWd0ixMRt5ADVjt4Gq
         p2WhvSCbopRpl+9+BLula3xrgrcrPUg4pgdrUnwnuDohsbQdM1gR49SoGRSOlkm9pu37
         1Hnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448287; x=1798053087;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iwiGrftU1nEEUshb4GTCGaQQKvYYEpX0hhH+2nj+lTE=;
        b=ZXf+sqZZvK10IYIU+YodrSTCn17Q8DKbKt7bB2z8bS1JwCWBNkB3pl6Uu/p3mAG5ls
         loLG7ldXYgg0uWGjOLSerZetEVbchKsHt5OsU3xDMztpT+KBl4tLArP/H/DNV1gAW1K3
         xRNGkRakcv1Pdyvl01paNyjZzPIRoEa/NLhOXFTy7zdRi0Kf/S2o1zdMgcWGejnflReF
         fofnYp80iDbx4rERZaja6LeClPK5T9aapeFBZUox4VT+3i+f3VMFnRAQSY9RmGDyFQJp
         lNtgeEYkF/BnvRWYqd11qs/BKVznR3uYGuqNwo5sTJ+dt6PQCVvE6SzkL0DG12IGbLqU
         rMdg==
X-Forwarded-Encrypted: i=1; AL+hErH2UDctpai/2mZ6KSGbbHm/UGhVxUqTS4eNEfDDM2wp0TcPsPx7b0A5RuSPhD5taFDMVCvJrJSAVE0=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGfAd6pEnDWfpPm6PLzdepU8gv1jOVnoAwhjdiDvfRN1Y8Lt6WU
	T01Fz+Slyo1xyGcRfg2R6bzoNLUAK/x3LFxwop61d6YHRv2BMZZ+26MifZ2PTe0o21knsMEgWpX
	Cnpo/NQ==
X-Received: from pgam7.prod.google.com ([2002:a05:6a02:2b47:b0:ce1:65c3:4e06])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:530b:b0:3b3:ba43:54bf
 with SMTP id 98e67ed59e1d1-3b94c9a2c09mr2983126a91.27.1797448286721; Wed, 16
 Dec 2026 11:11:26 -0800 (PST)
Date: Wed, 16 Dec 2026 11:11:25 -0800
In-Reply-To: <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
Message-ID: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: David Woodhouse <dwmw2@infradead.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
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
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"
X-purgate-ID: tlsNG-ebf023/1797448288-502E4B50-AEED1A3A/0/0
X-purgate-type: clean
X-purgate-size: 2792
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 11/4/26 11:37, Sean Christopherson wrote:
> > Note, this also provides meaningful hardening for SNP and TDX.  /me stares intently
> > in the direction of Dave and Boris.
> 
> We've got to find a way to do this that doesn't involve applying 51
> patches to tip in one go. Keep me honest here, but I _suspect_ you've
> never pulled 51 of someone else's patches into your tree at once,
> either. I'm a bit surprised you'd expect tip to do that.

I don't care if it takes multiple rounds, but I've been working on this for nearly
two years, and have heard little more than crickets.  And I put a *lot* of effort
into ordering the patches such that the more urgent stuff is earlier in the series
and can be grabbed in stages.

> That said, there does appear to be some good material here, including
> some no-brainers, like 02/51 and 05/51.
> 
> I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> potentially bogus host PV clock. Timekeeping also isn't my strong suit.

There are multiple affected clocks in the kernel: sched_clock, wall time, and
the clocksources used for core timekeeping.

Each of those clocks has interactions with PV behavior, multiplied by each supported
hypervisor having different capabilities, behaviors, and bugs.

The crux of the problem is that no one has actively maintained the resulting mess
for the 10+ years that we've been piling PV hacks on top, probably precisely because
trying to properly fix anything requires touching three different types of clocks,
gory TSC quirks, and code for half a dozen hypervisors.

E.g. the whole thing that kicked off my interest in this was a hack to force the
kernel to use SNP's secure TSC for sched_clock[*].  We've collectively been piling
on those types of hacks for *years*, all over the place.  So yeah, disentangling
that in a way that is remotely reviewable and doesn't break existing setups for
one hypervisor or another takes a ton of patches.

[*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com

> So, how about this: As long as somebody who knows their stuff in this
> area, like:
> 
> 	TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> 	M:      John Stultz <jstultz@google.com>
> 	M:      Thomas Gleixner <tglx@kernel.org>
> 
> gives a broad thumbs up on this (not a detailed review), we can start
> peeling off the cleanups or other independent, reviewed pieces of this.

I think that's going to fail miserably.  This series is bisection-friendly and so
can be taken in chunks, but in my experience, decomposing this into multiple
independent series is a fool's errand.

E.g. patch 1 came about based on Sashiko feedback to patch 36/38 of v2 (which is
now patch 51).

