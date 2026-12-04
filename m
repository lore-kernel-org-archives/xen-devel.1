Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE69606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wi/B6Vt7
Received: from list by lists.xenproject.org with outflank-mailman.1513902.1705316 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZPDv-0007li-Ay; Fri, 04 Dec 2026 09:04:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513902.1705316; Fri, 04 Dec 2026 09:04:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZPDv-0007lb-7V; Fri, 04 Dec 2026 09:04:59 +0000
Received: by outflank-mailman (input) for mailman id 1513902;
 Fri, 04 Dec 2026 09:04:57 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xZPDt-0007lM-Bn
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 09:04:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZPDs-0017C0-H6
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 10:04:56 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b128233-bab6-0a2a0a5309dd-0a2a4505ab3c-10
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 10:04:56 +0100
Received: from [209.85.208.170] (helo=mail-lj1-f170.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b128238-4cb1-0a2a45050019-d155d0aab97c-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 10:04:56 +0100
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3ae854fd0f5so5226571fa.3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 01:04:56 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796375096; cv=none;
        d=google.com; s=arc-20260327;
        b=d1Ds9bajgWBN1+GWo6CgV3IIxCoAU1vyIK14GBWJ5L2PXYc/VVP3chYSEwLAZ6LLD0
         LoVL/5Vv9LcxA94O3DymUXrQURQ0n6amzZxDasjtvCqClJtRgOdlZsO/vLRFikhV6D/x
         khgPsWAxcDKlUbBbumIlU3eLm8WzqXEVG7v/Ou0Ezs0kaFpTI4CSQaGt/Hyex07MuTKz
         u01+UG/gd9MuSL+xChcRM0QJTptyzziV58b7SdebP7ml5u5j+zRAjBqPIEJerMId5XFB
         ccT4ksUe50/6PL/DH7XwkMPEXU+3fZegy3xAjw3JBT2+c/PYJj+UNggX/DgNP088E6ty
         1U2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZG0EUgIkin7YkeHfc5+Bl4Yvgs3CmIbUj396QQsLduw=;
        fh=GldZTi0KZp1II6NZj18WzQVesZ+tJW4FCIWi3p8dyT8=;
        b=gf/wbsqZ3Ms4jen5S92yALJl/gF+khzV6Wltaxw7qOokZjbDwrB7sXoMWdDE325GI0
         My40KnF8WWXmKjYNTplod2zqAEog8XY9pp+5BWBw0UqDF6HWsgKisXvUzNcBHY6nuBPK
         7Ir0blIgJ3BkNpkg4NQ25l5LZKKkwhV+jZIkqb+SFsFJpUo0sA2J3g5Y0ZTF2lXQ6ItN
         Rko0OV439N7KCZZw3jaopkBGTU22FB6ARj7676sBzKsCXHhK24w/X0sofRMw7+6cTu1f
         re0d9/Cv8ZyzAhLkBlBNERVtyVTmMLUkQxIqLzK4GRklS0bY47UsXPuFaTCetNmmyqJN
         3N0g==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375096; x=1796979896; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZG0EUgIkin7YkeHfc5+Bl4Yvgs3CmIbUj396QQsLduw=;
        b=wi/B6Vt7Lr4oHo/QjehkWy3NGNwMx5bP3nOlNxkAqbYJDZkvkGavCiA8mg25dOW94H
         znCDF7oZr7AW1XdRntvoI2/kr//1atHhR5TLMjoUQkKzz9OhplTvTDjPg4QUKHDcRRAn
         LBfz+er0TFNVqYX57Ap9Eoj4pwiw87HVKxIp9DFFMs7/Oec7lqipt7qvUBjB7Jr/JXBS
         M2JZ1ffmkphC4LzLNTP8+JHj9rf0oafwcVCAo6mh/vJeKm9zEplQMLIh25M5l4/hukq7
         oGLeKq3vrZlmpb/6NCHgntcdYHnKS0ZnHdMwMbinSMmIOuiw88qukGLkIyVd7LFQHxqt
         pz5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375096; x=1796979896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZG0EUgIkin7YkeHfc5+Bl4Yvgs3CmIbUj396QQsLduw=;
        b=CSjxm83r/AhJFJza/npv5qml6GlPMAwvJZN/LsqwhBBOLM4tV4m8cRPKCaLUXJTEi+
         uGUFtoq7uTFqvXDY5wALViVzSIirLcnOi848ZtePQ9/rTwY5NBZNrFPlm+EgMl0Eo2I2
         kI6mnUpAAoHH2AHi3mZ+MlNvVHoKN1PxIlHRJM/CJBxqamBz2CSHZZQKEuhiSeved9Hi
         cTtb8eULKrBYICqS5Abc6nJ/iU75inKC6+SU+1iZdylTNYvm+MK4YjxkPaahj6g/K75R
         iDFYBCh0e+6dgJZ0+P7dWQiuoRc8W8Uc3snDbWMcfo9A494kbFyag5RUREkycKFXT8VD
         H/CQ==
X-Forwarded-Encrypted: i=1; AL+hErGz24tv9s/dh7dRgrxmXdpWt2NWEMZ2Axs4P3viXX+qj1+JfI1I8Ok6Cqgjl1fbnD/YeQg9rp5Hl+o=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8wLcxlwo0yLirBFLpS49eHVfV5MR+Gje3nqB8cQlgqCI/z/rio
	3R3Bc7pRwU+JaHfcuuah6KTNlrn/289kvVBK8doMnVdK9ZQ4T5DUq28/6BliBBQAVXdkur1xth0
	O25RhdBYGMGbuKNQ/bEbdZvOdLebXXVg=
X-Gm-Gg: AZFdTZfVniMcs4JlNpVXEVTeNWpyqmFOTNi1oKOvaLag6WVRLpPUXbcUW/uQwfr39Xl
	HdpJeP2GHd1j47fD0MEf6kyNgjws6h0C1GEX/G8gzVvQ9SrNUuYZHnvt+NP85YY21cF3PkAeoCb
	0NlEf8qT3CYrdFzSu70/+d9mFKEi/oC5C6PRGqqR6OohEiY8ZYQFZMLendHWFCOqOdVH3VfIBI0
	67nlVrNWpOR1zURdY0GDlYER0RQGTggZpxFQhC1YIcALHoMHXTE8i/A/HbrgSFVeI20C1X37fGo
	kzKbTK9VEgmlW5vQAu7W5xIOiUaXKr3V+Ls6swdtd84BJlp6f2EsTuBRzEGCi0Z/+FGYeap4pam
	5436nqQoAHxPDny+Tm0gy6IznJhXUjuqfUxzp
X-Received: by 2002:a05:651c:1507:b0:3af:af3d:51c3 with SMTP id
 38308e7fff4ca-3b0040f0e16mr4031781fa.2.1796375095429; Fri, 04 Dec 2026
 01:04:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204005128.236457-1-mykola_kvach@epam.com> <DNBSZG69CHQK.YKVGXSZJV2TR@epam.com>
In-Reply-To: <DNBSZG69CHQK.YKVGXSZJV2TR@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Fri, 4 Dec 2026 11:04:44 +0200
X-Gm-Features: Aa3M54qgGrWG11ddtywNu1sjkp_niOBhUhTmxm0YlCvK8ByGfAC1NE7OVnqW7oc
Message-ID: <CAGeoDV-C51miOLrahudovHhnAf2NqERn2igpqbTWuGPMkGXHRg@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: vgic: fix INTID calculation in GICv2 SGIPENDR handlers
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	Xen-devel <xen-devel-bounces@lists.xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1796375096-F56AD2A1-15ACF882/0/0
X-purgate-type: clean
X-purgate-size: 3379
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykyta,

Thank you for the reviiew.

On Fri, Dec 4, 2026 at 10:57=E2=80=AFAM Mykyta Poturai <Mykyta_Poturai@epam=
.com> wrote:
>
> On Fri Dec 4, 2026 at 2:51 AM EET, Mykola Kvach wrote:
> > GICD_CPENDSGIR (0xf10) and GICD_SPENDSGIR (0xf20) are 16-byte aligned
> > regions for SGIs 0..15. However, vgic_mmio_read_sgipend(),
> > vgic_mmio_write_sgipendc(), and vgic_mmio_write_sgipends() use
> > VGIC_ADDR_TO_INTID(addr, 8), which masks addr with 0x3ff. Because addr
> > is a full guest physical address, this gives INTIDs 784..815 instead
> > of 0..15.
> >
> > As a result, any guest access hits ASSERT(intid < VGIC_NR_SGIS) in
> > debug builds, or accesses wrong or out-of-bounds entries in
> > d->arch.vgic.spis[] in release builds.
> >
> > Mask addr with 0x0fU instead (as in Linux KVM) and check
> > intid + len <=3D VGIC_NR_SGIS in the assertions.
> >
> > Fixes: a11452f2d330 ("ARM: new VGIC: Add SGIPENDR register handlers")
> > Assisted-by: Antigravity:gemini-4-neon
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > ---
> >  xen/arch/arm/vgic/vgic-mmio-v2.c | 12 ++++++------
> >  1 file changed, 6 insertions(+), 6 deletions(-)
> >
> > diff --git a/xen/arch/arm/vgic/vgic-mmio-v2.c b/xen/arch/arm/vgic/vgic-=
mmio-v2.c
> > index fc04741ca1..c1bf7da04d 100644
> > --- a/xen/arch/arm/vgic/vgic-mmio-v2.c
> > +++ b/xen/arch/arm/vgic/vgic-mmio-v2.c
> > @@ -183,11 +183,11 @@ static void vgic_mmio_write_target(struct vcpu *v=
cpu,
> >  static unsigned long vgic_mmio_read_sgipend(struct vcpu *vcpu,
> >                                              paddr_t addr, unsigned int=
 len)
> >  {
> > -    uint32_t intid =3D VGIC_ADDR_TO_INTID(addr, 8);
> > +    uint32_t intid =3D addr & 0x0fU;
>
> Maybe it would be better to add a new macro for this instead of
> open-coding a constant 3 times?

I see no reason for a new macro here: this matches Linux KVM, which
makes comparing the two implementations easier, and the same file
already open-codes addr & 0x0c in vgic_mmio_{read,write}_v2_misc().

Best regards,
Mykola

>
> >      uint32_t val =3D 0;
> >      unsigned int i;
> >
> > -    ASSERT(intid < VGIC_NR_SGIS);
> > +    ASSERT(intid + len <=3D VGIC_NR_SGIS);
> >
> >      for ( i =3D 0; i < len; i++ )
> >      {
> > @@ -205,11 +205,11 @@ static void vgic_mmio_write_sgipendc(struct vcpu =
*vcpu,
> >                                       paddr_t addr, unsigned int len,
> >                                       unsigned long val)
> >  {
> > -    uint32_t intid =3D VGIC_ADDR_TO_INTID(addr, 8);
> > +    uint32_t intid =3D addr & 0x0fU;
> >      unsigned int i;
> >      unsigned long flags;
> >
> > -    ASSERT(intid < VGIC_NR_SGIS);
> > +    ASSERT(intid + len <=3D VGIC_NR_SGIS);
> >
> >      for ( i =3D 0; i < len; i++ )
> >      {
> > @@ -230,11 +230,11 @@ static void vgic_mmio_write_sgipends(struct vcpu =
*vcpu,
> >                                       paddr_t addr, unsigned int len,
> >                                       unsigned long val)
> >  {
> > -    uint32_t intid =3D VGIC_ADDR_TO_INTID(addr, 8);
> > +    uint32_t intid =3D addr & 0x0fU;
> >      unsigned int i;
> >      unsigned long flags;
> >
> > -    ASSERT(intid < VGIC_NR_SGIS);
> > +    ASSERT(intid + len <=3D VGIC_NR_SGIS);
> >
> >      for ( i =3D 0; i < len; i++ )
> >      {
>

