Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42BB606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 06:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gOK8SF95
Received: from list by lists.xenproject.org with outflank-mailman.1535160.1716511 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe4km-0001P3-PR; Thu, 17 Dec 2026 06:14:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535160.1716511; Thu, 17 Dec 2026 06:14:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe4km-0001Os-JP; Thu, 17 Dec 2026 06:14:12 +0000
Received: by outflank-mailman (input) for mailman id 1535160;
 Wed, 16 Dec 2026 20:01:30 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jstultz@google.com>) id 1xdvBq-00055y-EJ
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 20:01:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdvBp-008VRp-RQ
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 21:01:29 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jstultz@google.com>)
 id 6b22ee06-2eae-0a2a0a5409dd-0a2a4507b82a-24
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:01:29 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jstultz@google.com>)
 id 6b22ee19-b4ea-0a2a45070019-d155dd2ae045-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:01:29 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so1874230f8f.2
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 12:01:29 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=google.com header.i="@google.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797451289; cv=none;
        d=google.com; s=arc-20260327;
        b=NBTNZM2xF11gErwDi4eF/DFXIiz2MHdvl/d0LeaRd1jOpP78dURzRgcLDv7nNuxfhM
         GkPE6LPw+v7DSXO5QdKiGeEVbZShkT+gIFGd2ooWWLlGAuG2PRxvkFcxpOq02nLEw0Eb
         cqbN0Yd7kbxVYVsmDYstg25lAh+AyyLsTmyirs4/vA7gn9WGDZRVaiuiyjFTOuUEk5Cl
         FKBIJ0o3g7ccBvyKiIY0AhOn7A47l4u2cmcf0c0Hei0UXUciSsWPZZ9fEFf6nR+6+m/l
         AY8LUBhExQkLhHhR2wTlVy+4iw9hfP/6ZnwgYq1RGqf0+e0mjtE+kv+NwutzQc57i5W7
         Ux+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        fh=KOWHazCM05GUycq0Q1XlsOqT3SOzHZu6HDQvh6GDt9Y=;
        b=E/yll+HDMuM2TZG5IF+e8QJkC9TX6VLGkX4a8V2en0wPHFEe4rlibR+Lq8w0xjmVYh
         NU1QgbrVMZ0l+jdbzlK0C2tmux9KOba2CoHrN9kr7DnMQEWsY3GBX7bhlPyUpLRc5fnQ
         oXxnjrLyVef/mk4kEwBM0MLNuLZJykdvAw37eqJnZuzrij1InODkAAxgOW5VQEUrTeW9
         iYWvpmghDwaWSZtoytBVfAj+jCpc97XiBX+3a7zmfHbf7TPUoQCV7sxIjATMv5NjcuUw
         AGdcM9PQg/XCagK7dGoI1a9P9JsRzqSzJbQaA6l/s70ozujHVf+Z1Mwa0+JrvHBiWn26
         +mIw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797451289; x=1798056089; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=gOK8SF95bkEUFZuYFREKX6gO0vYfZaIIKb99AFc4/tX7BWedi4UD9iR+8oD8hHgWf8
         tG8C8k3+FyDTFp9g7i/aHySVnxLnMvt0jT7qTaofKYu+mJ1EEbVGZD0OTnpybbdtvPEe
         sTab/JkGLc+nYiNPkdVfC/tEfxHEzujA/NWZuJY0RivxsCF8N9N1k3jecx5bCSxCYmB0
         nciwczdis8K8xJOBvoJq2FB6bJDOJ74i38kG/pO8R8jvN9WJZczvoPETiyh4md/4LV8w
         Ak8x5yGE0eML5SK4+cVOC7o/bTyJhN6iHFN9UXrvAjdWBMqCGNgn9iOy+b7IWtmK+uFU
         Xodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451289; x=1798056089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=to+CzrFKQUhJMICKDa5ZlmF9x9BUhznd37ya4yDJDU6GRY+aUu5ljdDFRRB2ddlaJW
         ougBDzDsnfFhtrof67YZ4EjK8Umj9IN+xPL/JX74ERweVYpo8wEGLcS5ILU50GPs2obN
         IA+qLjKisnHwVM2zYNsT1oE2OvcA4JzSeXe4VeOSf6BqLNimWBUDS5aPpGvrS4Z1Em3e
         yIKYXibQUwWM3CjFdwzDYXxYZPCkjgs2+YIahsV11VhnvIpSn2YU9d3KQFI2OX4kAjv9
         n/tKzduH4izK3nO7CM3SI018Dhvx0TJRjXAScb3NMrqFlVR4tI7LYfgKVOcMTfjlT14/
         g3TQ==
X-Forwarded-Encrypted: i=1; AL+hErFciw4pj2UH/fGMJmw8p0ata8aE8NHTXKDMXaNYDAF2BswXDNvyUwXwl+dhOub20qy2GqDw1/4ZMnc=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGGqUa1mO05ZPoQMxWcC3TJInnxEUTrXXE4RcTr1DRW1lP3gMgk
	9aENjzMNROmbwoRFff9Hgr/+jmK8/kai0tVbPEwgVrKEO0ojEr4P970grwxDdjk7Z7upEZWbM4c
	RgII/xed0Sp4Nw4d/rSlqSx4V0ZHC0tSihwhysSc=
X-Gm-Gg: AZFdTZdmoMMLU05taSTLdn8B9JW0eS25E7nBmJUDEY2E2mTBTO+yfFKEvfyNQ9FKnX+
	zzoRygHch3Pd1uu0EF/dWrJ8o3dpbRltUNN2leA3+hfDWwH/inCFmkJyVLqBXxkUYQlO1DXtoJ8
	0h7uns4ekXHiQZzafqcvZYNKG0X8g5PgxN3P/ZwZvwMAZsdX1cksSJ6ahyfaHUFxaFgvqjaG2LM
	LM7rXQZTeNfSU5yR6cgHBijSCSwF1f/3jXtj6GXLfs8yJ8dHgK2OLhb8HC20fslZfIG99+uKhk5
	hPg+rqsDd5E9EQCI1EPMCNWJjgrkZK+TJfGsqITwVoAdPF6AO4E3AKMRhDM3F4JbH/E5xtXxJTB
	5ejWwra2I7m9EydgYqf654C7ocGsyxL7VFjDrt3z3WDWqPbpeNn58ixlQOMiC3e37aWSMCB+o/L
	VQorSP3liQHmGz0ZCmVvY1ukHLaaohfoFFb/NGrYYuIX4BV4ts7aaF2cRUa2L6oRgnfniXb9uxZ
	qXdjVeUKuLM5WacMXm8nUEP2xPYi2nBzYUeZjlSseON8kn2wTe4Cb9GAL/ptnL1acyvFtGTPAQ=
X-Received: by 2002:a05:6000:2510:b0:4ea:2128:dd59 with SMTP id
 ffacd0b85a97d-4ea7a886b5fmr6985570f8f.6.1797451287882; Wed, 16 Dec 2026
 12:01:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
In-Reply-To: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
From: John Stultz <jstultz@google.com>
Date: Wed, 16 Dec 2026 12:01:15 -0800
X-Gm-Features: Aa3M54rkIHlfUMKV0wLwWaVIYOf88X2CP99RDEjAhuRZf58VFItFavR331KPmUc
Message-ID: <CANDhNCpyzQW_EC-ozoDRXnXuuyQLLqJ6CMXrB8aET1GMnwbhSg@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ef75cf/1797451289-A60C5AE4-E54BCCAC/0/0
X-purgate-type: clean
X-purgate-size: 4075
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:11=E2=80=AFAM Sean Christopherson <seanjc@google=
.com> wrote:
> On Wed, Dec 16, 2026, Dave Hansen wrote:
> > On 11/4/26 11:37, Sean Christopherson wrote:
> > > Note, this also provides meaningful hardening for SNP and TDX.  /me s=
tares intently
> > > in the direction of Dave and Boris.
> >
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.
>
> I don't care if it takes multiple rounds, but I've been working on this f=
or nearly
> two years, and have heard little more than crickets.  And I put a *lot* o=
f effort
> into ordering the patches such that the more urgent stuff is earlier in t=
he series
> and can be grabbed in stages.
>
> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time,=
 and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by eac=
h supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the result=
ing mess
> for the 10+ years that we've been piling PV hacks on top, probably precis=
ely because
> trying to properly fix anything requires touching three different types o=
f clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to fo=
rce the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively be=
en piling
> on those types of hacks for *years*, all over the place.  So yeah, disent=
angling
> that in a way that is remotely reviewable and doesn't break existing setu=
ps for
> one hypervisor or another takes a ton of patches.
>
> [*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com
>
> > So, how about this: As long as somebody who knows their stuff in this
> > area, like:
> >
> >       TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >       M:      John Stultz <jstultz@google.com>
> >       M:      Thomas Gleixner <tglx@kernel.org>
> >
> > gives a broad thumbs up on this (not a detailed review), we can start
> > peeling off the cleanups or other independent, reviewed pieces of this.
>
> I think that's going to fail miserably.  This series is bisection-friendl=
y and so
> can be taken in chunks, but in my experience, decomposing this into multi=
ple
> independent series is a fool's errand.

Hey Sean!

So first, my apologies! As someone who's been maintaining an 80+ patch
patch-series and trying to trickle changes in upstream over multiple
years (and somehow the larger series never seems to shrink!), I can
understand how difficult and tedious that can be.

But since I'm already unfortunately overwhelmed with my own work, when
a 0/50 coverletter shows up, it instantly overflows my review ability.
I can't even pretend to put it on a todo queue. :(
(And that's before I glaze over at SNP and TDX, which I have no
familiarity with - can we maybe point to the LPC discussions - I see
there have been some - on this to help ramp folks up)

Now, I'll admit to my capacity running too thin to properly justify
having my name there in the maintainers list these days (Thomas has
really been carrying all the weight for a long while, and I'd be eager
to promote others, maybe DavidW to help).

But for reviewers' sake, I'd recommend trying to go with much smaller
patch sets (a quick patch or two can often be a really nice break from
whatever of my own troubles I'm currently stumped on).

thanks
-john

