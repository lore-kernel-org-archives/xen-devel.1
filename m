Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27C9606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q97JdKpf
Received: from list by lists.xenproject.org with outflank-mailman.1530846.1713433 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdDQB-00011u-JC; Mon, 14 Dec 2026 21:17:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530846.1713433; Mon, 14 Dec 2026 21:17:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdDQB-00011n-GZ; Mon, 14 Dec 2026 21:17:23 +0000
Received: by outflank-mailman (input) for mailman id 1530846;
 Mon, 14 Dec 2026 21:17:22 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdDQA-00011h-Ac
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:17:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdDQ9-003vXW-NV
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 22:17:21 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b205cbd-2eae-0a2a0a5409dd-0a2a4503ce48-40
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:17:21 +0100
Received: from [209.85.167.52] (helo=mail-lf1-f52.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b205ce1-fae8-0a2a45030019-d155a734dd37-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:17:21 +0100
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-5c3a343c47bso2537900e87.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:17:21 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797283041; cv=none;
        d=google.com; s=arc-20260327;
        b=bIhQUAn4MmuU2N77hO+pD6k96ijRUFLAZBONUXZVp09DzmuK+Kgf8e8OUJg4MdAx2z
         Ry+SvRT9LBE7oJ5PL6vzNli8E8o37JcRT4vO/B77tH/nklrJRF23Zo1TinerJ1j3CP0h
         XfzoNZEnzGfWRd4T1jvX6zHg8ixqRabJTbSIWkqoMBI9RXkZ7Y26gLf5w1t4NgjlcXXk
         9pNb9g2oE2Aaj/VNCiyoJvxTkIifBMUqXk+584TDjvVAWdA4yL0t9lsnvT0vAJNZV9ki
         6fw/OYyDtsrPs2BqpgxR9Z83VVnn5iIzbzF9InY7MVEoqy8CDUXMYSU0vbxteTtMpW9D
         MitQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LtM0hx46MKGxhfaWV4rrXUwXAbw/2kj2JFEMseNrU9Y=;
        fh=UxCZ6uCGfNqfflZyr9hwkSQ3SfWOIPdMJDDZNTdE9qE=;
        b=ZVY/VRF9d7j+9b4ez1H0zXYzIdySb0La0zqa9XLJusof4hJeLahnzepZK2qDOt8moX
         oGvXXV8u5JH9FO5VuGjVKDpp7EMNkYY3RYg3ZUBpdPN0g9U9XG4pF3gNgZZWKCM0lnKr
         dSV+EBYResUvvySfHVEm6jg2AIsCng6JawOcWGhlTfs4R8MZFU4FqdLd/74IdIR1JAdm
         Vixw/rNg82wLKR9HsSkosORjLpuqfGF6sunj54mJdNU5ueywa9amZyOtSrutXKReN6Lk
         TJn9LvLayyE0TKWT38b7jQUfyv79Z2wrM6EoAoacZWdBa9zZxOfKtq8cFPIn+LExsHTe
         /TBQ==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283041; x=1797887841; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LtM0hx46MKGxhfaWV4rrXUwXAbw/2kj2JFEMseNrU9Y=;
        b=Q97JdKpfZ/stihnkuIVLiclwJOqaykL6QQPEDobfSVWmlxrrr/m5+BgVgaiGSxl3jE
         fqAdQBcp/kKdvqmUlfjmnMSTHPXyt5VFOY/vPJoopJb5hhM1BMtCZvDXw3nmTFZgcZ2n
         GnbHzz2fV7Y78x0Vrl2BeAQJUbLQpfxbsjhbpu4z2c9+Ut7b+e3yDknqbT3J9hj81qjn
         LtpHJV8RuErrvEPjJ2W3CeLp96BoJtwpAp/1qrfuiubJ0ex3O+0iiPeiZbYmcconmY7v
         UskDsRJKbAFmpkVWNVbPQUxDxe67IhUm7llyo4B5TH12niBk6AKgtB+QV76BJwyNgh/U
         ninA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283041; x=1797887841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LtM0hx46MKGxhfaWV4rrXUwXAbw/2kj2JFEMseNrU9Y=;
        b=R1+3S/5Sy+bradrMvsCACgfiIXZBI7AI93zaxLpxz0GpUxrk9+VsHQsTetSNH6sbE5
         0T2SfQ90AZirFCtdtft/m/QFitNb7ioi7CxBAUqP3C1fRmG32kcxfoVx4vO1pXj6nbZ4
         gk8IGEpQgdzTcgueCo24Zp98oKG1D21TOBx7EvFqdpt9ELwDbjBMuY4GXpodtWVFRPnz
         toUcNtWbbNxF1pIJQQX9B2/MNSlectdg9G9B9RJ+kZvTvOkaQlH8c8kjQTo2T9rOawpJ
         +TkuZi0eExBR4qwUnHjrztS0nNlThXIDtt2aaxX4nxZ+RhcWJwR3ZquTfdTzGBRIJpdG
         /vMw==
X-Forwarded-Encrypted: i=1; AL+hErFZLI2CS0u9qayTqq0UWXCYB0BL9ucBFtYkF1yQ5AMBDVAiXXBex8bTaeKTGblU9OrJXbl/q+tZJRg=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG2Gwvm2KUtuTEXe3kn17bDqOAojjVSuoIaS5fQgaxOuCDJ3Kex
	Eno79ni29Z6xEcPxup/KPrq6c6QHcb7AzdWVRr5j96LzOQvMZ1O04WFh8C086s0yx0jukIQKs+b
	D5NIr89EKp+t1zAAwW6WFo0nw/p80ttg=
X-Gm-Gg: AZFdTZfdJJPBeNTC/T9tZ83TaRr1l493KIRl8TEv3qMxHE6RiLVQXF1K2hxr5gftcI1
	ZbrNW7GAi8FQunvkl+oPf7dIyOXczmTvVajwOa++cQwu3eZ4EqALWlRnBDzz4YLQmx4ozY5iKPH
	GAjgIU/qtGV+NnvdPdWSmy6RzHoTIhzM7nlNX8bv89OsfvSaPghHw3C7iVRjbErg4/WUr8+5iqW
	aVvXEhiZBXerA9tlreTnEyFl4tdy4gdUZQJaRxZdGEPvHZP+U/V3Kx4H+ot6K1Fp8Elg+qssSlj
	IZepapx2UAPUsGnczhZNNwtT/EXmWaz6Gbj9fWfHrIIhfHMljI5BXWt5kJ1MwmqLyLb99WPKLI+
	JxRp7SBijUzP9wD73DsaRCd49khS83r8XwEKABH8=
X-Received: by 2002:a05:6512:10d2:b0:5c3:a253:222e with SMTP id
 2adb3069b0e04-5c518950812mr1992038e87.33.1797283040730; Mon, 14 Dec 2026
 13:17:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210211712.552861-1-mykola_kvach@epam.com>
 <20261210211712.552861-2-mykola_kvach@epam.com> <b33cd04b-07cb-48a4-89b7-5f1efb1c77a1@xen.org>
In-Reply-To: <b33cd04b-07cb-48a4-89b7-5f1efb1c77a1@xen.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 23:17:09 +0200
X-Gm-Features: Aa3M54rGxBETPpDc3tMeq-xf8h4ta_NeCx3RuHMYn3DqSDsEffybNrtTTh4-mbY
Message-ID: <CAGeoDV-DBtemL64uRfJ1QcD3=Qt1EEhR4HEHfDJ=kxLzO2VLsw@mail.gmail.com>
Subject: Re: [PATCH 1/2] xen/arm: gic-v3: bound redistributor discovery by the
 mapped region
To: Julien Grall <julien@xen.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	"michal.orzel | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-33051d/1797283041-6C2E04E9-E9826DC6/0/0
X-purgate-type: clean
X-purgate-size: 5685
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

Thank you for the review.

On Fri, Dec 11, 2026 at 4:27=E2=80=AFAM Julien Grall <julien@xen.org> wrote=
:
>
> Hi Mykola,
>
> On 10/12/2026 13:17, Mykola Kvach wrote:
> > Redistributor discovery stops at GICR_TYPER.Last. If firmware describes
> > a shorter region, the next TYPER read can fall outside the mapping. A
> > matching redistributor also needs its adjacent SGI frame for local IRQ
> > setup.
>
> Did you see an issue on real HW? I have checked Linux and they don't
> seem to have such logic (see gic_iteratate_rdists()). So it makes me
> wonder whether it is actually sane to continue to boot on such hardware.

No, I found this by inspecting the redistributor discovery code. I
also checked Linux and couldn't find an equivalent bounds check in
gic_iterate_rdists().

I reproduced the problem on Arm FVP by describing two CPUs in the DT
but limiting the redistributor region to 128 KiB, just enough for
CPU0. GICR_TYPER.Last was clear on CPU0. No explicit stride was set.
When Xen brought up CPU1, the next GICR_TYPER read caused a Data Abort
at EL2.

The aim is to keep discovery within the region described by firmware.
Xen can still look for a matching redistributor in another region. If
none is found, the existing CPU bring-up policy applies. Xen panics
if it cannot initialise the GIC on the boot CPU. A secondary CPU stays
offline. On FVP, CPU1 reported -ENODEV from GIC initialisation and Xen
continued with CPU0.

>
> > Furthermore, an explicit DT stride smaller than the current
> > redistributor's architectural frame size (128 KiB, or 256 KiB when
> > GICR_TYPER.VLPIS is set) would step into the SGI or VLPI frame of the
> > current redistributor rather than the next one.
>
> Similar question here. Overall, the logic is self-contained so I am not
> against hardening the code. But it would be good to clarify in the
> commit message the aim of this work.

The same applies here. This is a defensive check in preparation
for patch 2/2, which makes Xen honour the full 64-bit DT stride.

I'll make this motivation clearer in the commit message in v2.

> >
> > Require an RD and SGI frame before the first access. Track the bytes
> > remaining in each region, reject an explicit stride smaller than the
> > current redistributor frame size, and advance only when the next frame
> > pair fits inside the mapping. This covers both DT and ACPI redistributo=
r
> > regions.
> >
> > Fixes: bc183a0235e0 ("xen/arm: Add support for GIC v3")
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > ---
> >   xen/arch/arm/gic-v3.c | 28 ++++++++++++++++++++++------
> >   1 file changed, 22 insertions(+), 6 deletions(-)
> >
> > diff --git a/xen/arch/arm/gic-v3.c b/xen/arch/arm/gic-v3.c
> > index 184209826d..322b9298dc 100644
> > --- a/xen/arch/arm/gic-v3.c
> > +++ b/xen/arch/arm/gic-v3.c
> > @@ -917,6 +917,11 @@ static int gicv3_populate_rdist(void)
> >       for ( i =3D 0; i < gicv3.rdist_count; i++ )
> >       {
> >           void __iomem *ptr =3D gicv3.rdist_regions[i].map_base;
> > +        paddr_t remaining =3D gicv3.rdist_regions[i].size;
> > +
> > +        /* The RD and SGI frames must both fit in the mapping. */
> > +        if ( remaining < SZ_128K )
>
> I think it would be worth printing an error message.

I'll log the region base and size if the RD and SGI frames don't fit.

>
> > +            continue;
> >
> >           reg =3D readl_relaxed(ptr + GICR_PIDR2) & GIC_PIDR2_ARCH_MASK=
;
> >           if ( reg !=3D GIC_PIDR2_ARCH_GICv3 && reg !=3D GIC_PIDR2_ARCH=
_GICv4 )
> > @@ -928,6 +933,9 @@ static int gicv3_populate_rdist(void)
> >           }
> >
> >           do {
> > +            paddr_t min_stride;
> > +            paddr_t stride =3D gicv3.rdist_stride;
> > +
> >               typer =3D readq_relaxed_non_atomic(ptr + GICR_TYPER);
> >
> >               if ( (typer >> 32) =3D=3D aff )
> > @@ -972,15 +980,23 @@ static int gicv3_populate_rdist(void)
> >               if ( gicv3.rdist_regions[i].single_rdist )
> >                   break;
> >
> > -            if ( gicv3.rdist_stride )
> > -                ptr +=3D gicv3.rdist_stride;
> > -            else
> > +            min_stride =3D (typer & GICR_TYPER_VLPIS) ? SZ_256K : SZ_1=
28K;
>
> I would prefer if we keep the existing logic to compute the default
> stride. It makes easier to match the size with the specification. The
> code would look like:
>
> min_stride =3D SZ_64K * 2 /* RD_base + SGI_base */
> if ( type & GICR_TYPER_VLPIS )
>    min_stride +=3D ... /* VLPI_base + reserved page */

Sure, I will switch to that form in v2.

>
>  > +            if ( !stride )> +                stride =3D min_stride;
> > +            else if ( stride < min_stride )
> >               {
> > -                ptr +=3D SZ_64K * 2; /* Skip RD_base + SGI_base */
> > -                if ( typer & GICR_TYPER_VLPIS )
> > -                    ptr +=3D SZ_64K * 2; /* Skip VLPI_base + reserved =
page */
> > +                dprintk(XENLOG_ERR,
> > +                        "GICv3: Redistributor stride %#"PRIpaddr" smal=
ler than frame size %#"PRIpaddr"\n",
> > +                        stride, min_stride);
> > +                break;
> >               }
> >
> > +            if ( stride > remaining - SZ_128K )
>
> A correctly defined redistributor range should finish with
> GICR_TYPER.LAST. At minimum we should print an error if this is not the
> case.

Agreed. I'll check GICR_TYPER.Last before advancing and log an
error if Last is clear and the next RD/SGI pair doesn't fit
within the region.

Best regards,
Mykola

