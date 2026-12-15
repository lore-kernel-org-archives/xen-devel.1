Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506A8606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=c0QB0wfD
Received: from list by lists.xenproject.org with outflank-mailman.1532646.1714863 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdSu6-0008B0-3n; Tue, 15 Dec 2026 13:49:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532646.1714863; Tue, 15 Dec 2026 13:49:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdSu6-0008At-17; Tue, 15 Dec 2026 13:49:18 +0000
Received: by outflank-mailman (input) for mailman id 1532646;
 Tue, 15 Dec 2026 13:49:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <hfranco@baylibre.com>) id 1xdSu4-0008Aj-En
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 13:49:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdSu3-00HQRz-KK
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 14:49:15 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b214551-bab6-0a2a0a5309dd-0a2a4501bbe8-36
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 14:49:15 +0100
Received: from [74.125.82.174] (helo=mail-dy1-f174.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b214559-5bcc-0a2a45010019-4a7d52aedde0-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 14:49:15 +0100
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38699cf08dfso1102818eec.1
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 05:49:14 -0800 (PST)
Received: from localhost ([2804:14c:4c5:8bf0:809a:52e9:4ac:812c])
 by smtp.gmail.com with UTF8SMTPSA id
 5a478bee46e88-38a41a003basm4532997eec.14.2026.12.15.05.49.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:49:12 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="In-Reply-To:Content-Disposition:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797342553; x=1797947353; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u2rgIzq93kBMFqCEjstcR1nsqFD848AyQYv/Y9CxLQ4=;
        b=c0QB0wfDdebmRUWeZINJiQUmyrCih9JxXXid47XsnTpgrGbIEiY/9rMMdcgE8RSpSF
         ZnCj1XJTmwtTKYWZ0KFndWqkMme2xNBb1BnPO3svovX381rxUeHqMIhr85MAOiPRnNKa
         BQutr9nIjjP5iD5nB0zI40a9QAxpZyKBAJPcCkC0XedEV2W3USF17+tEYkhzEyiMzYrh
         hIHyxiQP/OC0k9AoJIktVnGRTkQZx1zlJZWgjBu9HWVvMMi0JAv2Lkt3WeU9LA7FVlCy
         i+BWm7HarQjKRR9NKFmnO2M11lSF3JcnANzhUHyGJAy8MqdQuZyl6HN8FY9s/qDLE9sC
         FLbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342553; x=1797947353;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2rgIzq93kBMFqCEjstcR1nsqFD848AyQYv/Y9CxLQ4=;
        b=fctWT1gJCeWYpO3/Uv3RJ/BlrPnbtv94goWOshVPuWRKdiEjAp2R2qIJIZ5XloI8NY
         kNzLfKus0GUFPfaMXmUNmE8X+/DVeOQ+VrIkSUTrrtRDoHrXIxPGY/32fz2/p1tne7MJ
         0z0nTOGjctrQEj+tkth4NemM/Of/E1DYfs56ofYdWEELWAvvS/o29xuxDM06e/R027Tz
         5dzjHxhBcXHW2BKQGliWdEaAu3/5BeXATzRZxCPAnKJNcjEM4NOXL0yv//u/up/YVF8i
         JPPqyRS4TLRfwFtocGMeaDxAduAPeRVEMuF/m/PaMFvxkFr7lo1Vrbdl8XSdxXfZ25YV
         5PjA==
X-Forwarded-Encrypted: i=1; AL+hErHikf2uLu0M42YyQ1rWPCtGPSu8cTWNRun5QOxlLHK5zSySt3PNzgtUIiYL2NQ2Nilhhg2aBiL5/fM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFk0KYZ/n4pRqvzU2blhM+u5DzoJynsz7T9C46QOV4xG4GCtXRZ
	WQSrUReumUNgajuYub/MwX0P6GaZx6uGQb/YgMMZXqyzvE0s2tvgs+xp0XESvTJPGJg=
X-Gm-Gg: AZFdTZeo5jOzQ9f9lZxWTd2nGfjPBUQIP1CAQfJgAvw+4S+Wz24LZW29IEgtX5f2O2u
	ggWehltI7/DDZmMrYwRSQ1/S9Ca3lYL58LkiGwO3Mm2+LjAHMVRbsY/Exb/Plo8dAPE8jEP6RnX
	SgXS8NfoSVU7BbwIdsRkLr08IZEBW7oXUs6UaqUD4ni7dVRSAs+jfDMzhv9fQRwrkSj6uAUoUNI
	dWuzB/+CcZZnX+Ktg3Chunx72VF+5cf81of2/jpqY1Uxz6Z8tyPsbGz1SVOMZRRBPnZ4vvmLmgo
	CR6/ZQqKceY6vBs/zhLMZuqpw2mdxjCtLsgA1UoOQ1NI1C6sHkID6srLiUdl3FJMAZWFGwl28Xt
	cvtwZ88WXeOKdJQURHi2a/1v16rurx3IsK782gXxwVAe9BTdKK035K8jQaYk/Lrs2OhwfO23o22
	aBXKZXWeHcPYxtCHEovNpGzhIANJH3YFg+JX0gex6T4+BLtr0DYJRbMUb2EcWnORw3XTdwWoWWb
	oQ3d1WoJUJz+x7KqeXiOs8Upeot+kv9YGazDlJUqCnq5KbHJmUvwwK5xCm83HhjvjJ4xJW/DGjK
	UOLsNzTwi13+zLdvsd2UR+lklY3MNV1bzf3za4+cA3JvInHy0Ccf6MDcToZxVZZULTkR3TYKdAc
	f0iAclngiu1N/brwclcIODWk6Qcg1
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr11888873eec.9.1797342553168;
        Tue, 15 Dec 2026 05:49:13 -0800 (PST)
Date: Tue, 15 Dec 2026 10:49:09 -0300
From: Hiago De Franco <hfranco@baylibre.com>
To: Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
	Baptiste Le Duc <baptiste.le-duc@vates.tech>, Connor Davis <connojdavis@gmail.com>, 
	Oleksii Kurochko <oleksii.kurochko@gmail.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Julien Grall <julien@xen.org>, Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Ronaldo Nunez <rnunez@baylibre.com>
Subject: Re: [PATCH] xen/riscv: vtimer: handle expires above STIME_MAX
Message-ID: <hn55p6xp77zqp6mhoyozueczlgm27kxahdiljlla7hmyeavhpg@pt4zbxnk3euy>
References: <20261207-vtimer-fix-v1-1-1a0c0ba860e7@baylibre.com>
 <1e24f0c5-53b4-4228-876a-ca225a018c15@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1e24f0c5-53b4-4228-876a-ca225a018c15@suse.com>
X-purgate-ID: tlsNG-d62444/1797342555-BD4EF5FD-248AC16E/0/0
X-purgate-type: clean
X-purgate-size: 1871
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jan,

On Tue, Dec 08, 2026 at 08:38:56AM +0100, Jan Beulich wrote:
> On 07.12.2026 18:14, Hiago De Franco wrote:
> > --- a/xen/arch/riscv/vtimer.c
> > +++ b/xen/arch/riscv/vtimer.c
> > @@ -37,7 +37,7 @@ void vcpu_timer_destroy(struct vcpu *v)
> >  void vtimer_set_timer(struct vtimer *t, const uint64_t ticks)
> >  {
> >      struct vcpu *v = container_of(t, struct vcpu, arch.vtimer);
> > -    s_time_t expires = ticks_to_ns(ticks - boot_clock_cycles);
> > +    s_time_t expires;
> >  
> >      vcpu_unset_interrupt(v, IRQ_VS_TIMER);
> >  
> > @@ -56,6 +56,31 @@ void vtimer_set_timer(struct vtimer *t, const uint64_t ticks)
> >          return;
> >      }
> >  
> > +    if ( ticks < boot_clock_cycles )
> 
> Isn't there another problem here: How can we have guests specify time in
> terms of Xen ticks? If a VM is migrated to another host, its
> boot_clock_cycles is almost certainly going to be different. The "start-
> of-time" for a guest should be a per-domain property, and it likely would
> want to start from 0 (i.e. latching an offset relative to Xen's ticks at
> domain creation time).

Thanks for looking into this. From what I understood, you are right,
however I think this patch is still valid as the the fix for the
interrupt storm and I could send the per-domain offset as a separate
patch on top, which would also remove the boot_clock_cycles.

Would that work or would you rather have both fixes? Any comments?

> 
> Along these lines: Is the rate at which Xen's ticks count uniform across
> all hardware? If not, scaling would also be necessary. (Yet that is
> [supposed to be] transparent to the guest, i.e. could be added later,
> when migration is actually to become a thing.)

From what I understood, it is not. I agree that can wait until migration
is supported.

> 
> Jan
> 

Regards,
Hiago

