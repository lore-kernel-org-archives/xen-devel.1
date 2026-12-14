Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A1E606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9qQZ3Bv
Received: from list by lists.xenproject.org with outflank-mailman.1530893.1713477 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdE0y-0000wT-2g; Mon, 14 Dec 2026 21:55:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530893.1713477; Mon, 14 Dec 2026 21:55:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdE0y-0000wM-07; Mon, 14 Dec 2026 21:55:24 +0000
Received: by outflank-mailman (input) for mailman id 1530893;
 Mon, 14 Dec 2026 21:55:22 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdE0w-0000wF-KW
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:55:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdE0v-00GlpR-Ru
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 22:55:21 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2065a7-bab6-0a2a0a5309dd-0a2a450b8c66-24
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:55:21 +0100
Received: from [209.85.167.41] (helo=mail-lf1-f41.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2065c9-b7e8-0a2a450b0019-d155a729d456-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:55:21 +0100
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-5c3a86bdcc4so2907934e87.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:55:21 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797285321; cv=none;
        d=google.com; s=arc-20260327;
        b=PWldl7QD+tbpugK9neoypePJ1cz4fCUb97nopVaYSK56jzCForTx+ULw4c0O3Sq3+0
         huoF5Urkx/HJAMV6LEkz85EDNfOydqOgnZlWjK/zOuNQm4Yv9rIzXu1NWOT0JgmFRg0a
         pqdEZrLj+qWtrmZ1pjO045+gWP32GILfKFG7elaUXjZPasnwT2EudSFAQJROqWzsMITb
         NM3fysJrgmR4UkjoVYqpngQ99XDCsoABP4pbA5Vvc52aa2VnAhc6vIS6Q7Z7y2tAmRvk
         3+MCjE7Bi6ymTIb7taXgDx9X13rKJyx3kZYTlF/9erJhk1WrAP9auDeJa1MWYMZiQ2vk
         xFyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qpkj2hLT48mvJlM0txa9EFgV4xzZUG2dlXPUUfboE4c=;
        fh=7lSAHYDBOhE7eJiO38QXu3RTRdyMl2Z92+H2j2O2+qc=;
        b=fCqHQI3CnZCeqad221UdGbUROfJ4RO7wwPcXN2FAkSARLEnZk9yoUqE0Gv4X9ouYuV
         0J8oC6bZyyO2Kh9HK99PMYQ3orm2xBgA/1j58ZmmDejtKyc5xTaLdp3FebzDYo4mQsLY
         FkHLlKajObNoIxKYSHGIQ2yKhdsQ2Br5a+zCkGRpbQ/NRpoE3mmpujlz9LvYVDHx1ymJ
         LV95bE9wZpL0yWFNVEfuw/KOhFVxAWE4v6LjE+cy0lgBELFm9CNgeGTz5CeoxYQHnYtQ
         oMUXB9ljARwXoc087UUVuKFzv1PJqAQXxM7zWwnJ2AGtMIMUMZ8O28G08gdwDlo4+GiJ
         3pFg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285321; x=1797890121; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qpkj2hLT48mvJlM0txa9EFgV4xzZUG2dlXPUUfboE4c=;
        b=Y9qQZ3Bvk021C9msiEjfQIolIF0M095DmBhI6HErx+JL0jYEOafINBEbjGCkewf3dD
         toVGJSbfaX0o4PIMAy2iyPzEnlH0y7Nl/Hg894mULSA4+eSqAhLJs0FVcHVX12EWD05K
         wS+ELZCqMV+W9TONuQNDoayvmtns70pmqV7eY/Z2Iu0btg5+V/8gvLgKTvMwOJxv4mZD
         fG4olStsVc4DTaBZ2yhXQC8js0KUr6e/wZxWWGm8Aca/wkHqiC7CcZtKa0YHZb9qBUVw
         QkLDo/rU9JkZWOigmf5fYYlcTxafm2+LKQrFLw8CsMYikBQdZzT3c2TtkptH7Ajba22C
         vvog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285321; x=1797890121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qpkj2hLT48mvJlM0txa9EFgV4xzZUG2dlXPUUfboE4c=;
        b=KhTZnLuSNvfqbDDTuzGDRlVxBnAOe0j34wUGqCFoA+i8b+/k1BoDmCfJV3kcLfkJtF
         VYH3hKAOEW13VO4iUHlnmCA0TUMYPRyrGfwsMQY7E4uAb3p4zkd7rNGkP8j3hftynEZ9
         8iTGd/iB1LzTeTs3sHQtyd1JjnFmeKyguaRvJ/Xs3hKzXpUKpwAU76CrcBvQ3DiMIcKy
         u8E4zA2eMJLsdQDMD3O6N7qiZOPZE2idbkCcBpON2NlKkdUHEScV2qvHP3OwgfHqPsfe
         tGgNTxBquZD652PMCQiTq48eGKwISSkQZZ5IGMVy1XnxjQVDLaDD8/kbJdI6EQ+Sj/5d
         6gJQ==
X-Forwarded-Encrypted: i=1; AL+hErGK7K6mFid88HT+s66ISD/NQsLqXQECKwe9eEGPcRHLZkJM4LC6M195LtLJ+gUNRSF97FTl21O1Fxo=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHpaEqvoIqOAz6wk4StsHt85/zCLrJ+6nWs3RMoc9eU9dsqEjxe
	Dlqro5bbxRLR/YILljtf7Ps9kSVpHnRHNPx/8jvki0sLYUPjtwP4RVLYvvR923RPRq+lzqbEYAB
	NeUxJpB5Qiv6kM55zLzVLJdQ2+109E5s=
X-Gm-Gg: AZFdTZcnSoAFi56V9s65eEyKFsQ9Ta7SyOpDcHrOxQzRgEETiXg60yJfEfClDly879m
	alKKRLGkRfM8jQoGG/4DF/DWfsgiqg88Vv4dD+mFk8R1bejmE2n+T4Qvzlhnf5BcRnSsO/UQxZQ
	h5M3B+hOoSOaSzdg22jUPe8RAKmAisF7a9wyEe9S4KCt+FZzZODaUtb4vvGBmpGjO2docYxXfFL
	UDmTrFxvB45RTzDBUX2XKDVDnyLtIa693rUr/BEuuR5zfDd2QVwpP5o/9/l5Qt4WCEJJkQ8QyYa
	N+nx/wkjCh0BX9HVQ8SHFw6hBSbCR0cKCdaRk838o4inuBpCAGtYaibyHtxFFocpNhr0TdIREsL
	ovlWRn6BxWVrFYRNh2IWhNC3dsOIZAe9wD/Nvl3Q=
X-Received: by 2002:a05:6512:6c3:b0:5bf:d2c5:a585 with SMTP id
 2adb3069b0e04-5c5189e7a06mr2111049e87.66.1797285320914; Mon, 14 Dec 2026
 13:55:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210184733.329038-1-mykola_kvach@epam.com> <255dfc0e-fd1b-48f0-9545-9af46a1cfa95@xen.org>
In-Reply-To: <255dfc0e-fd1b-48f0-9545-9af46a1cfa95@xen.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 23:55:09 +0200
X-Gm-Features: Aa3M54oJMogpzc7OabUAKnRYW-xANuculBs9mBloAAPQSZrrk7EHOooQoGpg0gc
Message-ID: <CAGeoDV-RYW==FkWoCX3HiPKHMrxYNNA0_7ecQue8YezWJk6fFg@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: vgic-v3: report sufficient INTID bits for
 extended SPIs
To: Julien Grall <julien@xen.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	"michal.orzel | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1797285321-AAAD89EA-C559F1DE/0/0
X-purgate-type: clean
X-purgate-size: 2498
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

Thank you for the review.

On Fri, Dec 11, 2026 at 5:07=E2=80=AFAM Julien Grall <julien@xen.org> wrote=
:
>
> Hi Mykola,
>
> On 10/12/2026 10:47, Mykola Kvach wrote:
> > A virtual-layout domain with extended SPIs advertises the ESPI range
> > in GICD_TYPER but still reports a 10-bit interrupt identifier.
> > Extended SPIs require at least 13 bits (Arm IHI 0069H.b section 2.2).
> >
> > Select the width according to whether the first extended SPI exists
> > in the domain. Ordinary SPI domains continue to advertise 10 bits and
> > domains using the host layout retain the hardware value.
> >
> > Fixes: 93eecb2c4b88 ("xen/arm: vgic-v3: add emulation of GICv3.1 eSPI r=
egisters")
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > ---
> >   xen/arch/arm/vgic-v3.c | 11 +++++------
> >   1 file changed, 5 insertions(+), 6 deletions(-)
> >
> > diff --git a/xen/arch/arm/vgic-v3.c b/xen/arch/arm/vgic-v3.c
> > index 16e9d0cbad..eed6d43505 100644
> > --- a/xen/arch/arm/vgic-v3.c
> > +++ b/xen/arch/arm/vgic-v3.c
> > @@ -1851,13 +1851,12 @@ static int vgic_v3_domain_init(struct domain *d=
)
> >           d->arch.vgic.rdist_regions[0].first_cpu =3D 0;
> >
> >           /*
> > -         * TODO: only SPIs for now, adjust this when guests need LPIs.
> > -         * Please note that this value just describes the bits require=
d
> > -         * in the stream interface, which is of no real concern for ou=
r
> > -         * emulation. So we just go with "10" here to cover all eventu=
al
> > -         * SPIs (even if the guest implements less).
> > +         * Normal SPIs need 10 INTID bits, extended SPIs need 13.
> > +         * If domains using the virtual layout gain LPI support, adver=
tise
> > +         * at least 14 INTID bits here.
>
> I am fine with the new wording. However, we will eventually want to
> expose an ITS to guest with PCI passthrough. So I would prefer if we
> keep "TODO" in front. This is easier to grep.

Sure, I will restore the TODO.

>
> >            */
> > -        d->arch.vgic.intid_bits =3D 10;
> > +        d->arch.vgic.intid_bits =3D
> > +            vgic_is_valid_line(d, ESPI_BASE_INTID) ? 13 : 10;
>
> I think the check would be a bit more obvious if we directly check
> d->arch.vgic.nr_espis.

I used vgic_is_valid_line() to avoid an extra #ifdef, as nr_espis
is only available with CONFIG_GICV3_ESPI. Would you still prefer
the direct check?

Best regards,
Mykola

