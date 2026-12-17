Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8114A606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hhgXwzsW
Received: from list by lists.xenproject.org with outflank-mailman.1537481.1717028 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCvJ-0002AI-VT; Thu, 17 Dec 2026 14:57:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537481.1717028; Thu, 17 Dec 2026 14:57:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCvJ-0002AB-Rt; Thu, 17 Dec 2026 14:57:37 +0000
Received: by outflank-mailman (input) for mailman id 1537481;
 Thu, 17 Dec 2026 14:57:37 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <3XfgjawYKCT4xjfsohlttlqj.htr2js-ij0jqqnxyx.2jsuwtojhy.twl@flex--seanjc.bounces.google.com>)
 id 1xeCvI-0002A5-Tb
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:57:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeCvI-005Twy-09
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:57:36 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <3XfgjawYKCT4xjfsohlttlqj.htr2js-ij0jqqnxyx.2jsuwtojhy.twl@flex--seanjc.bounces.google.com>)
 id 6b23f84d-8faa-0a2a0a5109dd-0a2a45049b04-16
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:57:35 +0100
Received: from [209.85.214.200] (helo=mail-pl1-f200.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <3XfgjawYKCT4xjfsohlttlqj.htr2js-ij0jqqnxyx.2jsuwtojhy.twl@flex--seanjc.bounces.google.com>)
 id 6b23f85e-b57f-0a2a45040019-d155d6c8c878-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:57:35 +0100
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2edd25534afso9725505ad.2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 06:57:35 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=google.com header.i="@google.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:In-Reply-To:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797519454; x=1798124254; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jacYF+NNgVjcBLT3BhG7MUKMVERD1yZ8LswJRQCLjdc=;
        b=hhgXwzsWkttVAN5G4ENCLMFIbLBIcgSVDDMuIYYsFH/fWIC90Sd6filAlKvr0NC1V4
         GRRdTBfEq3Wf2aIhSLFELMSye2yPFCqg51TX4S06CCPVlnok3gH4nwFmI5WqB5xDrBFO
         z8RIkd2FUWw02S1UFVQJj7VUS+Y04L751jodz6HB+x9X5zOlk8zO6gFZ4NTmS593yyM1
         Te2zHRaJwsoTLaXVtkl/v6LNBkOoDwOPBDmUYv5oo73LXmAwo+squlZ6A3SnidkIFpAC
         lOJTC1dFAzo4s6tPjyZjt72aX4oNnO9zC0QuPvEyZ9Ji6KQNAZBxguVNvrLARZXr257T
         EurQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519454; x=1798124254;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jacYF+NNgVjcBLT3BhG7MUKMVERD1yZ8LswJRQCLjdc=;
        b=0Szmt19NMCrMvAwNWcfuDXjSyssOZsmuJbVKEUvvR2bl58XKW/JrlkVi/xvNR4WCGI
         A5409fAQPDQzz/E7Qid0H5swZL2m1NptU+meE9sB4PG/oLw4SPRihulU00s00gjkBcn6
         4KoBo3v8DhFXObhXVG3Wbzf9bSgFtp3aWJ5cwZMTGCmjMtT5j7QAo6lMq70ThzviZv+S
         Pg7DOP27JksfrPFuelDK/6upnejTAKsVgZK6trWRKzvnAWLsELXfzq+WaeOqgufgW1w5
         jIrMyYkY7/d1TqpH3cEh0l6s0zMeGKMqkNjxejjoDCNAvUr3xAbOKm/w3j9MwwxldHf4
         Uw1A==
X-Forwarded-Encrypted: i=1; AL+hErHOvDpnVo86R9G95/7SMAIHEXsg9F9npC5RhgK/UYO8MsTjJOVr1pa6ymMCN1HYVZlHb2xe8gTUR1c=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGVrMCdC5F6doQ/uYfZgQR0w8qzGomEIqWha5PPNkKCVFU2hwZO
	iEvtU3u1jm4x8Nt3Jw170O2VvWF6lnf2/LCA37/uZ1DHddIhxQ2oI/AczSTOO+XqsSV1bQors1F
	dvORUmQ==
X-Received: from pjua17.prod.google.com ([2002:a17:90a:cb91:b0:3b9:5ddf:638f])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3c4d:b0:3b9:5cdf:685c
 with SMTP id 98e67ed59e1d1-3b970216292mr1630618a91.66.1797519453657; Thu, 17
 Dec 2026 06:57:33 -0800 (PST)
Date: Thu, 17 Dec 2026 06:57:32 -0800
In-Reply-To: <672767b22275e8af5c61a689edf9551611f79ef4.camel@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <20260806233609.212337-11-seanjc@google.com>
 <17e4a8d3-a25e-4939-b3cc-9ac82bce9aa1@intel.com> <672767b22275e8af5c61a689edf9551611f79ef4.camel@intel.com>
Message-ID: <ayP4XF2qiXDj3C1d@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 10/51] x86/tdx: Force TSC frequency with CPUID-based
 info provided by the TDX-Module
From: Sean Christopherson <seanjc@google.com>
To: Rick P Edgecombe <rick.p.edgecombe@intel.com>
Cc: "tglx@kernel.org" <tglx@kernel.org>, "longli@microsoft.com" <longli@microsoft.com>, 
	"luto@kernel.org" <luto@kernel.org>, 
	"alexey.makhalov@broadcom.com" <alexey.makhalov@broadcom.com>, Dave Hansen <dave.hansen@intel.com>, 
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, 
	"ajay.kaher@broadcom.com" <ajay.kaher@broadcom.com>, "jstultz@google.com" <jstultz@google.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, "haiyangz@microsoft.com" <haiyangz@microsoft.com>, 
	"kas@kernel.org" <kas@kernel.org>, "pbonzini@redhat.com" <pbonzini@redhat.com>, 
	"kys@microsoft.com" <kys@microsoft.com>, Dexuan Cui <decui@microsoft.com>, 
	"peterz@infradead.org" <peterz@infradead.org>, "wei.liu@kernel.org" <wei.liu@kernel.org>, 
	"daniel.lezcano@kernel.org" <daniel.lezcano@kernel.org>, "jgross@suse.com" <jgross@suse.com>, 
	"mlichvar@redhat.com" <mlichvar@redhat.com>, 
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, Boris Ostrovsky <boris.ostrovsky@oracle.com>, 
	"mhklinux@outlook.com" <mhklinux@outlook.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"thomas.lendacky@amd.com" <thomas.lendacky@amd.com>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"bcm-kernel-feedback-list@broadcom.com" <bcm-kernel-feedback-list@broadcom.com>, 
	"dwmw@amazon.co.uk" <dwmw@amazon.co.uk>, "tglx@linutronix.de" <tglx@linutronix.de>, 
	"dwmw2@infradead.org" <dwmw2@infradead.org>, "nikunj@amd.com" <nikunj@amd.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>, "vkuznets@redhat.com" <vkuznets@redhat.com>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, "sboyd@kernel.org" <sboyd@kernel.org>, 
	"x86@kernel.org" <x86@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ebf023/1797519455-C36C2B50-EE44ABCB/0/0
X-purgate-type: clean
X-purgate-size: 5144
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026, Rick P Edgecombe wrote:
> On Wed, 2026-12-16 at 11:08 -0800, Dave Hansen wrote:
> > I'll also freely admit I'm resorting to bikeshedding because I don't
> > deeply understand the claims in the changelog here. I need to spend som=
e
> > more quality time with it.
>=20
> Limiting to the first 10 patches, it seems the gap being addressed for TD=
X is
> that when no-kvmclock is *not* set, the host can make the guest's clock=
=C2=A0run at a
> constant wrong rate. If the guest is relying on kvmclock, then there are =
of
> course lots of ways to mess with the clock. But if the guest has kvmclock
> configured, they should usually still be using a different clock. In whic=
h case,
> the host could theoretically lengthen timeouts on a constant basis for th=
e whole
> boot, etc for this other clock.

Or make time go backwards or jump forwards.  I'm guessing AI can come up wi=
th a
way to exploit that to compromise the guest.

> There are a few hardening guides that suggest setting no-kvmclock for TDX
> guests. So, this patch wouldn't change anything under that scenario.=20

Expecting users to rely on hardening guidelines to workaround a blatant ker=
nel
flaw is all kinds of ridiculous.

Disabling kvmclock also forces the guest to fall back to an emulated RTC fo=
r wall
time, which is fine since kvmclock's wall time is obviously coming from the=
 same
source, but it's still gross.

> Sean, can you share anything more about what problems you have seen in pr=
actice
> with TDX guests? I'm imagining you would have encountered an issue from t=
he KVM side.

I haven't seen problems in practice with TDX, because we don't run a malici=
ous
hypervisor that mucks with kvmclock.
=20
The problems I *have* seen in practice, and others have seen and reported[1=
][2][3],
are that it's impossible to get Linux-as-a-guest to use TSC for all its clo=
cks,
with the right frequency, when running under KVM.

The biggest issue is that even if the TSC is enumerated as constant and non=
stop,
the kernel still treats it as potentially unreliable, and so sets up a watc=
hdog
on the TSC.  That backfires spectacularly because the watchdog is orders of
magnitude *less* reliable than the TSC, and so the kernel ends up marking t=
he
TSC as unreliable and uses a less reliable clocksource.

That causes problems to various degrees, and can even be fatal for all inte=
nts
and purposes.  E.g. falling back to a poor clocksource can break TrueTime[4=
] and
render the VM useless.

That's addressed by:

  x86/kvm: Mark TSC as reliable when it's constant and nonstop
 =20
  Mark the TSC as reliable if the hypervisor (KVM) has enumerated the TSC
  as constant and nonstop.  Like most (all?) virtualization setups, any
  secondary clocksource that's used as a watchdog is guaranteed to be less
  reliable than a constant, nonstop TSC, as all clocksources the kernel use=
s
  as a watchdog are all but guaranteed to be emulated when running as a KVM
  guest.  I.e. any observed discrepancies between the TSC and watchdog will
  be due to jitter in the watchdog.
 =20
  This is especially true for KVM, as the watchdog clocksource is usually
  emulated in host userspace, i.e. reading the clock incurs a roundtrip
  cost of thousands of cycles.
 =20
  Marking the TSC reliable addresses a flaw where the TSC will occasionally
  be marked unstable if the host is under moderate/heavy load.

As for explicit problems with kvmclock, if kvmclock is enabled, the guest u=
ses
it for sched_clock with no way to force a switch to TSC.

Running with no-kvmclock to try to force using TSC for sched_clock ends up =
being
a net *negative* because then the kernel stops using kvm_get_tsc_khz() to g=
et
the TSC frequency, which runs smack dab into the same problem as the watchd=
og.
The kernel ends up using a timekeeping source that is significantly less ac=
curate
than the TSC to try and guess the frequency of the TSC.

Even worse, if the VM is a PV/micro VM (or maybe even just a modern VM?), a=
nd
the VMM advertised HW_REDUCED_ACPI, then the VM won't have an HPET or PIT, =
and
so has to fall back to the ACPI PM timer to guesstimate the TSC frequency.

But wait, there's more.  If calibration fails (because the ACPI PM timer is=
 a
terrible source of "truth"),

  [    0.000000] tsc: Unable to calibrate against PIT
  [    0.000000] tsc: HPET/PMTIMER calibration failed
  [    0.000000] tsc: Marking TSC unstable due to could not calculate TSC k=
hz

then the guest won't even boot because calibrate_delay_converge() ends up
spinning forever on jiffies with no legacy timer tick.

And even when the stars align and the kernel manages to calibrate the TSC
from the PM timer, the calibration is often poor and again breaks TrueTime.

[1] https://lore.kernel.org/all/al_J8wAVEpZlns2X@google.com
[2] https://lore.kernel.org/all/asTzx4qJ0QbPfbdy@google.com
[3] https://lore.kernel.org/all/axrJ1cqPON3l743y@seanjc-mac.roam.internal
[4] https://docs.cloud.google.com/spanner/docs/true-time-external-consisten=
cy

