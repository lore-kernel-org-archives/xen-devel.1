Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0BB606A33A
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1Y3xB2O
Received: from list by lists.xenproject.org with outflank-mailman.1531397.1713860 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdMFa-0003oX-K5; Tue, 15 Dec 2026 06:43:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531397.1713860; Tue, 15 Dec 2026 06:43:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdMFa-0003oQ-HN; Tue, 15 Dec 2026 06:43:02 +0000
Received: by outflank-mailman (input) for mailman id 1531397;
 Tue, 15 Dec 2026 06:43:01 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdMFZ-0003o1-C2
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 06:43:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdMFY-00HQ2k-7O
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 07:43:00 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20e16a-e002-0a2a0a5209dd-0a2a45098136-24
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 07:43:00 +0100
Received: from [209.85.167.52] (helo=mail-lf1-f52.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20e173-be1a-0a2a45090019-d155a734e12d-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 07:43:00 +0100
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-5c50f64df7fso277915e87.3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:43:00 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797316979; cv=none;
        d=google.com; s=arc-20260327;
        b=ULppJnGcCCdn0Q9TtiDM1lKE99/e2QJTL5tTRnFqB95UBr5Utt+m1usJ12AtGe4xTR
         dwxQold0LrdrIZqgdhiiyxrD9DShZQGbtYjwOxxDMht+WFM9nS2wklDY+2RKlkXjrwTA
         BKG6AWq6u+I91JEMiPf0QqX1Krgxl5sHB0t5jqyRblF49WQ/8sStdX+nWARhPssI9V7m
         CexCpOxhKV6SHBRpgd30R5ya4x0166fu9ufMvF97j3j/5wnY9/N49UnTH4jxmilWi/8X
         Yc/Uocj9E14FoeOojImbJWlXnC9x+kZ8MetNKiJ6Q2x+VBdHziKWTGY0SvLE6nULxetB
         IGmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l0KpVwHDkIjPxBG4a+9wzrfoUdM/yVgG6E9+JJOmtno=;
        fh=GmZHiBUdup9/3BqIwP5STa1MOVDzRR5WKRVlosa1J3U=;
        b=ScB/UkQvDYy1Dxc97YT2LykhySMw45W8n/yRefTDq9UZqh12gaEPw0vBH6hlylpp3r
         JinzOrAyw4mc02FMCMu6/N6pm5bRFKhewAOj72mA2p1snqcJKMXy3JuUH5sWJl57pQ33
         kuPsbC340tyejWcqpSsWkpukZNGrzRu0klc9zs9tEDOV/z3rDVnH+U3NTBvvGJ+Lcbcd
         ceui/HQfWqoawCfTWVMgeofapYyaH5eynvdUESAzjRahRiRGzJ88V0RW1Jd5VWdvF/va
         PPYr1mAFxXS0sckt2Kik2SyFFRZUqrMRTbKubmgUPe0TkjObpytllmC91j+OmBWpILCT
         Odag==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316979; x=1797921779; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l0KpVwHDkIjPxBG4a+9wzrfoUdM/yVgG6E9+JJOmtno=;
        b=t1Y3xB2Od1CpDfxONUPZFsR/2k5VRDgxHRgixi6/vJH8V8TBLBUdITTWJ9R1MtfQTZ
         4tWKH3yCA2uzv1+NhycG8pDZ6OkjduosZUJ87u/f02c/xXH+lu8Qz5AwB/5FWDR5f7Dj
         qJkszGmVfcKzWtPdD102q2vsrZemDMbB+n57zlB3BEXxGMmPBy9hnnFShauCE21yrMXo
         yynoEFgz8KRGTOMvf0p6lJj9YA4e87+3cCcd1p1og5pdtgR7a39NJg0GST8zwlmb3hel
         BDIU+c9Y2ukCEaCC3mj1QtwbOBRepbSxkbapTk1B0p5wYOH7a/i4Nzcwbrcp9NNTf6X6
         PeAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316979; x=1797921779;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l0KpVwHDkIjPxBG4a+9wzrfoUdM/yVgG6E9+JJOmtno=;
        b=Iw7BkEkmpE0H7zMXuqlAqFNnD50iwtwHCiqx5Z09BKdg7LccEz2oU1Xq6Lyx4Og28t
         y5P83cTq/z+lExPXmpPcyATAi86Bvze8BmzXjn1G6qzH91xtf4EFhzyoqEv49Fla4oUA
         TA1QODqyZmAW2YPP49BaEbGfJ/HxzFzjHfvosQcDqcQxQvmMKxgJGjvGck/Dv1nhppTx
         QHIWntg6roWZ1mPo47AP0ZNXk+Fb1EMZoGR6gidiaiOkMWf64pgeyFE5G9ir02B2UcKQ
         1gsCeTFX6SHSV2CqRAlDzlwMQEv/v1UUm27MTXEEU/JD91bgM3kgDp9yuAaP7n1k6g7V
         qWsw==
X-Forwarded-Encrypted: i=1; AL+hErGViZsjs9QSpxvvPkHJ6rb4pWlVOBB77RbpFQ1JiAIAukibH5ZR0OQ7H/GHIKfIDxRfmpEiUZdL3zY=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHHx12tSFDmSTKOYA6SNZfXOQtBMKVH2wxBo5PFwOOns9hul6P5
	VA807/9MZ0IAOCBXUZzcz6EMYFBnDNpDhryRkGlmc2VGzf6Neooc4Xvw39wZkYASoXQ1Bcepor1
	Muhd5vIn50CWFVrEgZ6+Ff/DCf7iUEqc=
X-Gm-Gg: AZFdTZfZugHn3qLMcIaWCq7qMWTqaqkfUaKhDhImovHlwq6HLj8n4YjAyMh5QRlflLd
	aCD+HgJMAftKVSrP7CBgWZzRySKU51RSPncthQ4TRl8arRGyMdCLJgjylWhGy6BiFmHEQc9nlwO
	J8ES7+x/eX+XA/cuxV5Xgj8PZyH+rw3RRAECDmkFL5dEOFz/Twd9miQVILN/Ud2Pv+UAcYjkuo6
	uaPpXcxBqzCjoyY1hu8cdPVKcbQwpYrXxCBDpdV0IXSudIAwD+5zJ2E88so60okH4lDfJ8cNHW+
	d3XoRnLP1vP05SOOpo7dY/ftcWn0DkBKHb62e/uwxHekcZM5M9GFhEbCYiIA29kalVXuygNUKAP
	QsMLdocvnojNReD+d2IPPPakU3PXDxtc7BdfiHpJjvYLe8ekr8g4jGLPmQSru9BlKOsNZIniOPK
	I=
X-Received: by 2002:a05:6512:12c6:b0:5c0:a4e:5ceb with SMTP id
 2adb3069b0e04-5c518979017mr2283650e87.42.1797316979229; Mon, 14 Dec 2026
 22:42:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214223916.167293-1-mykola_kvach@epam.com> <9cdc85b4-8bc5-5dc1-217f-b8d02348f5f3@kernel.org>
In-Reply-To: <9cdc85b4-8bc5-5dc1-217f-b8d02348f5f3@kernel.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 15 Dec 2026 08:42:47 +0200
X-Gm-Features: Aa3M54rf0JrE_ZqP2A-7rv_ekrV4bZZv-idc9yr-EgVZRgQvaCr4GkLVoDtyNT4
Message-ID: <CAGeoDV99_g4iKo7kx+0siVA5feS-Edio1Q6YahfQDfiab+aUAA@mail.gmail.com>
Subject: Re: [PATCH v2] xen/arm: vITS: ignore CLEAR for an unbound event
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-bad1c0/1797316980-3BAD0034-2DE0F2FE/0/0
X-purgate-type: clean
X-purgate-size: 2855
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

Thank you for the review.

On Tue, Dec 15, 2026 at 3:47=E2=80=AFAM Stefano Stabellini
<sstabellini@kernel.org> wrote:
>
> On Mon, 14 Dec 2026, Mykola Kvach wrote:
> > MAPD allocates zeroed pending_irq storage for every event of a device,
> > leaving the inflight and lr_queue list heads as NULL pointers until
> > MAPTI or MAPI initializes the slot and assigns an LPI. If collection 0
> > is mapped, a CLEAR for an unbound event passes read_itte() with
> > INVALID_LPI (0) and dereferences NULL in vgic_remove_irq_from_queues()
> > (via list_del_init()), crashing the hypervisor.
> >
> > Check that the table entry contains an LPI and that the slot belongs to
> > that same LPI before accessing its queue state. This also covers a slot
> > that has been reset by DISCARD. Arm IHI 0069H.b section 5.3.3 specifies
> > a command error for an unmapped event.
> >
> > Fixes: 70a7fe3a55da ("ARM: vITS: handle CLEAR command")
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > ---
> > Changes in v2:
> > - Split the !is_lpi(vlpi) check from read_itte() into a separate
> >   statement with goto out_unlock (Volodymyr Babchuk).
> > - Reword the comment above the pending_irq binding check
> >   (Volodymyr Babchuk).
> > - Drop the Assisted-by trailer and rebase onto staging.
> > ---
> >  xen/arch/arm/vgic-v3-its.c | 7 +++++--
> >  1 file changed, 5 insertions(+), 2 deletions(-)
> >
> > diff --git a/xen/arch/arm/vgic-v3-its.c b/xen/arch/arm/vgic-v3-its.c
> > index b2103d820d..dfc039516e 100644
> > --- a/xen/arch/arm/vgic-v3-its.c
> > +++ b/xen/arch/arm/vgic-v3-its.c
> > @@ -349,10 +349,13 @@ static int its_handle_clear(struct virt_its *its,=
 uint64_t *cmdptr)
> >      if ( !read_itte(its, devid, eventid, &vcpu, &vlpi) )
> >          goto out_unlock;
> >
> > +    if ( !is_lpi(vlpi) )
> > +        goto out_unlock;
> > +
> >      p =3D gicv3_its_get_event_pending_irq(its->d, its->doorbell_addres=
s,
> >                                          devid, eventid);
> > -    /* Protect against an invalid LPI number. */
> > -    if ( unlikely(!p) )
> > +    /* The event slot must be bound to this LPI. */
> > +    if ( !p || p->irq !=3D vlpi )
> >          goto out_unlock;
>
>
> its_handle_inv() has the same issue, we should add the same check there:
>
>     /* The event slot must be bound to this LPI. */
>     if ( unlikely(!p || p->irq !=3D vlpi) )
>         goto out_unlock_its;
>

Good catch, thanks. I had this check queued as part of a larger vITS
LPI INTID validation patch, so I hadn't included it here. Since the
unbound-slot fix for INV is independent and has its own Fixes commit
(e115e7c3e0), I'll add it as patch 2/2 in v3 (keeping CLEAR as 1/2
with Volodymyr's Reviewed-by) so it doesn't have to wait on the larger
series.

Best regards,
Mykola

