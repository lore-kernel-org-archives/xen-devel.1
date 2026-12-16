Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9999606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JiGcUtd2
Received: from list by lists.xenproject.org with outflank-mailman.1535118.1716184 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdurz-00008B-Hw; Wed, 16 Dec 2026 19:40:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535118.1716184; Wed, 16 Dec 2026 19:40:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdurz-00007z-Es; Wed, 16 Dec 2026 19:40:59 +0000
Received: by outflank-mailman (input) for mailman id 1535118;
 Wed, 16 Dec 2026 19:40:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <3R-kiawYKCQYykgtpimuumrk.ius3kt-jk1krroyzy.3ktvxupkiz.uxm@flex--seanjc.bounces.google.com>)
 id 1xdury-00006l-Hi
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 19:40:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdurx-004fp8-Qy
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 20:40:57 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <3R-kiawYKCQYykgtpimuumrk.ius3kt-jk1krroyzy.3ktvxupkiz.uxm@flex--seanjc.bounces.google.com>)
 id 6b22e917-2eae-0a2a0a5409dd-0a2a4509b71e-24
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 20:40:57 +0100
Received: from [209.85.214.198] (helo=mail-pl1-f198.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <3R-kiawYKCQYykgtpimuumrk.ius3kt-jk1krroyzy.3ktvxupkiz.uxm@flex--seanjc.bounces.google.com>)
 id 6b22e948-be1a-0a2a45090019-d155d6c6d1af-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 20:40:57 +0100
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f0ac2d8225so23493585ad.3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:40:57 -0800 (PST)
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
        d=google.com; s=20260707; t=1797450056; x=1798054856; darn=lists.xenproject.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=JiGcUtd22Kk77um2grbCanIRPPXg+5D1vWML5+gwfQzeNdDpYtSrtUauL2K9pZZJAE
         eeR/o7TpbABIRkE5GMfLRQ5gIMFrv+xikCJ5LUjal10VuHHO68kA/dFNv477/zdYXQhO
         HCSYhQznIkslgVaFTXTGqid0iV9+Rejwnn5HWHKWGul9mhaTSClE/ArKiX7DQBhweark
         /LrR6IsnXP+Jbj6e4o4i7Rvj9ciQtYhDFsPrzhkHcnPz2fQF1uW7yASHE71dpSvj+Ra4
         wI+5W85hVcgnhcbbxLoODtLomJ48oxB0ieOqlWvVFE7gidomMA/lVo/e1W3gA7u0ipsD
         DkwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450056; x=1798054856;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=kvQqgCgYr8uk7xk+fGnVjdQJF6VM4yqd8LgdnUZCGG62S5K+JgfpUXNol5IHHMVbv/
         7Z49GLYO2yqBQDQiOpNQS/b5wG3VSy+PRlt0Eef9ZRQv0lF0qQ619m0e0fUtfCF8VUol
         TnxeayXXausiy+aFaJvDETecyeVR5Y+izF/hDEx+gNgYvvgC8E1qf2mmj1OjJOZL+Wb7
         lynA3KkLeIWuBuPUKM8IYFBemki3GiXNCrjXVexLPp3GN+TpHnKc9EfSffbZ6Em1BD7N
         niYCAGfB/itoe67BfD5Tlq+x1Fl35LGrCDuP+9bQTJX95FASatX9UCOnAulMMwRXvVYB
         P5Cw==
X-Forwarded-Encrypted: i=1; AL+hErG5NQew0K7C7YLq58hHPAJBoS2yQPJlx7HMznmL26ZgxCTiLMBd2rThY31iysTAmljZasXnTbUfktI=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFKREoydwn8a0uQvQ0gzHPKYiDe/FXzrdumnx0siESfxulsa3QL
	gz+i6qkbOIgpF6lNkdfYnERCWyGk8Oz5eBidpYN0ShzzGtlIGcJ1yAZkJf8wkzHo+dwEnlZP24+
	abLE7Mw==
X-Received: from plbmp11.prod.google.com ([2002:a17:902:fd0b:b0:2f0:5e19:1ae9])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e846:b0:2f0:2250:7abd
 with SMTP id d9443c01a7336-2f52121d701mr33277415ad.10.1797450055401; Wed, 16
 Dec 2026 11:40:55 -0800 (PST)
Date: Wed, 16 Dec 2026 11:40:54 -0800
In-Reply-To: <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal> <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
Message-ID: <ayLpRveuH2VcVJJj@seanjc-mac.roam.internal>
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
X-purgate-ID: tlsNG-bad1c0/1797450057-FD26A034-EDAB2DE9/0/0
X-purgate-type: clean
X-purgate-size: 1106
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 12/16/26 11:11, Sean Christopherson wrote:
> >> So, how about this: As long as somebody who knows their stuff in this
> >> area, like:
> >>
> >> 	TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >> 	M:      John Stultz <jstultz@google.com>
> >> 	M:      Thomas Gleixner <tglx@kernel.org>
> >>
> >> gives a broad thumbs up on this (not a detailed review), we can start
> >> peeling off the cleanups or other independent, reviewed pieces of this.
> > I think that's going to fail miserably.  This series is bisection-friendly and so
> > can be taken in chunks, but in my experience, decomposing this into multiple
> > independent series is a fool's errand.
> 
> What I had in mind was, for example, trying to take the first 10 patches
> of this and applying them so that you have 41 to deal with instead of 51.
> 
> Are you thinking that would be a fool's errand?

No, I think I just misunderstood what you were suggesting.  I was saying that
trying to take this series and split it into 3-5 _independent_ series would be
a fool's errand.

