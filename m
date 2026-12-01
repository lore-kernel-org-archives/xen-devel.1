Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A89606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGLU5JbE
Received: from list by lists.xenproject.org with outflank-mailman.1509163.1701892 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYWvR-0004fV-VX; Tue, 01 Dec 2026 23:06:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509163.1701892; Tue, 01 Dec 2026 23:06:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYWvR-0004fO-Sj; Tue, 01 Dec 2026 23:06:17 +0000
Received: by outflank-mailman (input) for mailman id 1509163;
 Tue, 01 Dec 2026 23:06:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xYWvQ-0004fC-0B
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 23:06:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYWvP-00AcHZ-9Q
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 00:06:15 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0f52b8-bab6-0a2a0a5309dd-0a2a45018448-46
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 00:06:15 +0100
Received: from [209.85.208.181] (helo=mail-lj1-f181.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0f52e6-5bcc-0a2a45010019-d155d0b5a849-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 00:06:15 +0100
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3adf9b1f5aeso113725381fa.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 15:06:15 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796166374; cv=none;
        d=google.com; s=arc-20260327;
        b=bItxgZUAoPoOa1AWgtKYKFrgEvZlB9M/YHUJ/RPlfrG+Jmk/AST57l3piGOhAEuStl
         kQgsfpAvYwTq6hk2LnVmZdLwGUzZRP9ju2XWwqciOFKZYF5ol8oE9k70+naEKygNByn2
         UTkCXQVACNetcEdR9JyKD6wAh8DNEAnVYmV1nTkqYnSL5kPN1/xInYf5N17sycPm1eg5
         cktuxaw+mRzvuvuFy9CxDY0yBzfnWF7jvejJZ9NUTmOFGtp8Td8vpgeicv/OaTqtEZIy
         XEvvSeIRnzlqE8GkR+jOXYb0M/iuipW4mzf8n1G4G8Tnxz2MksihFRQ2JTbJXWS3I/UQ
         KSkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QBDPdJCcMKdVDE++jahmGIxW2bs2kGtpB42KU15j5tM=;
        fh=zL8KVAj6rSaYbk/102rEWeOa69wm5cw+i9nXMzeM8z8=;
        b=dSMsbn8AkhFRkFOh1fqq8QsI8xQerAlMZXNHJPUndWpJFQj7rZ8uUp09W33kVezraU
         KNX+12gzLN8Q/NBO6KAm1aJem+wXfP+qqzYXB8jywRvg04zZUNoQNiFAFNTn5Sljj6wO
         XR8bLvhH17ZocRHjOKIkpcXfu8sHnLBha+UZXNmK+vXC4w29mjT0uqQESyhx2MZU0sHj
         s44Cd7QO9kalNvKgRLi6FSxjvrg00nZLrJpLvw4ufwtPsZy1ZlhXzYIXZDDsWMUwjrMb
         p2xsRulCrgryf+O0PyP00lOHsjAcx1aFoG+rEikjlnqxyb0UzuRkZIqEGbIeIaLMEr1z
         zKLg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796166374; x=1796771174; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QBDPdJCcMKdVDE++jahmGIxW2bs2kGtpB42KU15j5tM=;
        b=jGLU5JbErdgxsLDzulvQfKobtSP1MHFJ8Stq5kJ2c1ILzari22yzEs9OfNMXGN9PDK
         hOT8D3DTCBWLojwqEoC3g/vJYgDmL2pf4sbyGLsKI/qtNGvaoVIjd5lv4W8KpaS+YaLs
         AlVTwd7382Y7pZX/raYJsBPCKpOVTx4TKAeUcvee1oz/FSfgvwslEzXKMzK9RZBzMpw2
         ErwwzVx5JUlM/YlsHywfW5vfS7dsLk5uKnnIrRpxVAxUPJ4y0ORqkUVaxyh83o+P8VLj
         jSlNIZ/iosZOKmDdONnBvXmQDL0LtljraQ50Om/+BSJdJp0YpOtMs4yDHvGpYhsVxONa
         +YXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796166374; x=1796771174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBDPdJCcMKdVDE++jahmGIxW2bs2kGtpB42KU15j5tM=;
        b=GnbrDrhP0XCziMi9nL7/NKTAUyCy9gVY8pk9laDMDVgufw25PHdAXssa4ySctHbZtl
         ZAkkYNa3F+GFKMX+6qfiHw2ANRo1zxS3BgoJhvEV9dmlj1Y0n66pjd1AdT0QMQG3GI84
         BsH7+ZGUNkw2XBqcFsIdbZDCDmNuHN/6/KdvXR2UQQO/Yn15YJsYVapnqTrycKZoagTh
         gX5rpPvx+HQVzuhu9u75PZD4sH+SIp+V8d7gakx0d4zdzHTOh/J0K0fqmr0bezp0ebh5
         t+3IJI1QYl6W2MJbsksKGPDDpK9Gx1Y8UXVnZOzrfunUn3y45G2HrkxhC6rmo2txQg1z
         FswQ==
X-Gm-Message-State: APuU4Z9McljGUlP0+/yg8ieYOgqkl1i4O9lWLgQcXpXUtxuyOHFHWPGg
	0VAebwSt1IiBue4ckRd4nR7MNjL1skpoiM2wrQHLa357AIHN3uHsjjxyhN2oMq2IFwk0v8wSrht
	Yk46J10H0qFqq3m12dvimjfHvnqDNb7M=
X-Gm-Gg: AZFdTZcjDXc4q0vUMU5FBxi9uc0jBDwpBF1OUfu3iR8Hkzj9MZmszw4N0HdiEEr+Y6S
	rhWPpZ7Ndc3KVE6fgYWzHGd3CZoQIklfESxMsz/9cRNjhwyZr+sFn+0jlqIAh61atmGs8uDClIm
	hs32DkuJSakgsaQS9g2SxfYjEkblwh4I20OI+LFYrXBTNGAntSz0RXmOY4CWhejLw3i0hGmFKrE
	esDHL+SUY5sQka+AKIlIPCc6O1AERiev5IGbCK0ni3EKokV7zUA4TOnh/TFaJ9N1fPs5BHB0HFG
	czOaQflV1HxhLKKNg+j3ei4GthDknqf5I2wp8wfEE8zkMDvBIWbpVcq775iUlzVksMZn5owMcGJ
	JmCWVXvirrkcr4E2YGWyWCCnW2fQ8W7ECaHOhFcotyfmxGsiI+BD1F98=
X-Received: by 2002:a05:6512:1313:b0:5c3:6228:46a0 with SMTP id
 2adb3069b0e04-5c36228483dmr1244521e87.1.1796166374346; Tue, 01 Dec 2026
 15:06:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <436a0405a9482dadce7f7cdb1e9721ee461f26a7.1768219676.git.mykola_kvach@epam.com>
 <bfa88c72-67ad-435f-8cf2-5cd19d8874dd@amd.com>
In-Reply-To: <bfa88c72-67ad-435f-8cf2-5cd19d8874dd@amd.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Wed, 2 Dec 2026 01:06:02 +0200
X-Gm-Features: Aa3M54p_nfZLL8Rwqt0_3znt7y4uQXu5xROHNtTor7s7ZMJBHDrhSSGxb6RkoCQ
Message-ID: <CAGeoDV8G8nDAt84gJF+0hkgqDxY3Ck3LP7xZjbomE5XbSpT8kw@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: ignore spurious interrupts from virtual timer
To: "Orzel, Michal" <michal.orzel@amd.com>
Cc: xen-devel@lists.xenproject.org, Mykola Kvach <mykola_kvach@epam.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d62444/1796166375-4FF485FD-13AD42FD/0/0
X-purgate-type: clean
X-purgate-size: 3805
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michal,

On Tue, Dec 1, 2026 at 12:08=E2=80=AFPM Orzel, Michal <michal.orzel@amd.com=
> wrote:
>
>
>
> On 12-Jan-26 13:50, Mykola Kvach wrote:
> > From: Mykola Kvach <mykola_kvach@epam.com>
> >
> > If a spurious virtual timer interrupt occurs (i.e. the interrupt fires
> > but CNTV_CTL_EL0 does not report it as pending), Xen masks the virtual
> How does this spurious vtimer IRQ comes about?

I don't know what caused the IRQ. I saw it under heavy load on the
R-Car X5H. Xen read CNTV_CTL_EL0 as 0x1 in vtimer_interrupt(). The
timer was enabled and ISTATUS was clear, so there was no timer event
to deliver to the guest. If Xen masks the timer here and the guest
ignores the IRQ, the guest can miss its next timer interrupt.

> As Julien suggested, please say `... pending i.e. ISTATUS bit clear`

Will do in v2.

>
> > timer and injects the vtimer IRQ into the guest. For Linux guests, the
> > timer interrupt is unmasked only after programming a new CVAL value fro=
m
> > the timer interrupt handler. When the interrupt is not reported as
> > pending, the handler can skip that programming step, leaving the timer
> > masked and stalling the affected CPU.
> >
> > This patch mirrors the Linux arm generic timer handler: if the interrup=
t
> > fires but the pending bit is not set, treat it as spurious and ignore i=
t.
> >
> > This issue is reproducible under heavy load on the R-Car X5H board
> > (Cortex-A720AE r0p0).
> >
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> This needs a Fixes tag:
> Fixes: b765caf5101a ("xen/arm: support the ARM generic virtual timer")

Ack, will add in v2.

>
> > ---
> >  xen/arch/arm/include/asm/perfc_defn.h |  7 ++++---
> >  xen/arch/arm/time.c                   | 11 ++++++++++-
> >  2 files changed, 14 insertions(+), 4 deletions(-)
> >
> > diff --git a/xen/arch/arm/include/asm/perfc_defn.h b/xen/arch/arm/inclu=
de/asm/perfc_defn.h
> > index effd25b69e..f83989d95a 100644
> > --- a/xen/arch/arm/include/asm/perfc_defn.h
> > +++ b/xen/arch/arm/include/asm/perfc_defn.h
> > @@ -69,9 +69,10 @@ PERFCOUNTER(ppis,                 "#PPIs")
> >  PERFCOUNTER(spis,                 "#SPIs")
> >  PERFCOUNTER(guest_irqs,           "#GUEST-IRQS")
> >
> > -PERFCOUNTER(hyp_timer_irqs,   "Hypervisor timer interrupts")
> > -PERFCOUNTER(virt_timer_irqs,  "Virtual timer interrupts")
> > -PERFCOUNTER(maintenance_irqs, "Maintenance interrupts")
> > +PERFCOUNTER(hyp_timer_irqs,             "Hypervisor timer interrupts")
> > +PERFCOUNTER(virt_timer_irqs,            "Virtual timer interrupts")
> > +PERFCOUNTER(virt_timer_spurious_irqs,   "Virtual timer spurious interr=
upts")
> > +PERFCOUNTER(maintenance_irqs,           "Maintenance interrupts")
> >
> >  PERFCOUNTER(atomics_guest,    "atomics: guest access")
> >  PERFCOUNTER(atomics_guest_paused,   "atomics: guest paused")
> > diff --git a/xen/arch/arm/time.c b/xen/arch/arm/time.c
> > index cc3fcf47b6..d18d6568bb 100644
> > --- a/xen/arch/arm/time.c
> > +++ b/xen/arch/arm/time.c
> > @@ -258,6 +258,8 @@ static void htimer_interrupt(int irq, void *dev_id)
> >
> >  static void vtimer_interrupt(int irq, void *dev_id)
> >  {
> > +    register_t ctl;
> > +
> >      /*
> >       * Edge-triggered interrupts can be used for the virtual timer. Ev=
en
> >       * if the timer output signal is masked in the context switch, the
> > @@ -271,9 +273,16 @@ static void vtimer_interrupt(int irq, void *dev_id=
)
> >      if ( unlikely(is_idle_vcpu(current)) )
> >          return;
> >
> > +    ctl =3D READ_SYSREG(CNTV_CTL_EL0);
> > +    if ( unlikely(!(ctl & CNTx_CTL_PENDING)) )
> I think this deserves a comment saying that we must not inject virq maske=
d when
> not pending.

Will add.

Best regards,
Mykola

