Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDC5606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6meDRdH
Received: from list by lists.xenproject.org with outflank-mailman.1509124.1701874 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYVkW-0002td-Ew; Tue, 01 Dec 2026 21:50:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509124.1701874; Tue, 01 Dec 2026 21:50:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYVkW-0002tW-C1; Tue, 01 Dec 2026 21:50:56 +0000
Received: by outflank-mailman (input) for mailman id 1509124;
 Tue, 01 Dec 2026 21:50:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xYVkU-0002tK-2n
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 21:50:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYVkS-00DujZ-Oa
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 22:50:52 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0f4110-2eae-0a2a0a5409dd-0a2a4505da9a-26
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 22:50:52 +0100
Received: from [209.85.208.170] (helo=mail-lj1-f170.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0f413c-4cb1-0a2a45050019-d155d0aaad1b-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 22:50:52 +0100
Received: by mail-lj1-f170.google.com with SMTP id
 38308e7fff4ca-3ab4354db11so120402971fa.1
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 13:50:52 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796161852; cv=none;
        d=google.com; s=arc-20260327;
        b=pDH2jKv631cqWl2GrxZf+PT9WWuou1pPLRnzHYFPd3OqSqklJXtUS2Z5Rmpz8Beq9N
         UPc3O52YO9x+aHQ75ZA5bITBH+dlrbe3Sb7sZFL9SdVCeASKpOUqaUwCNv506pjOrUWi
         9iP2CZPICAlaq9VkhtwjTI0iC0X4+YAY2J5Pq1MuwwNJ/L0FRMsGFTmJyxQ1MRwSVMDJ
         74aziQ6fucfUhv3iay+1yQMMBmCpb+I5cL1qcYBGsu9YesRkNH5PQ83Kzt5QaxoP8hzx
         hF63ysWjvYVukoxLBgWgi8yrSG+hRYuCjowX1ZlFq7/ek5PRZjAosAwICEUsYEcpOpfw
         9oeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o8CeMvvI9MySjiWZRTBp69DmBlHVCsTzbOPilx5/Qf0=;
        fh=NF592IdqE4/KKY6mLHrjnxDP5rSh0BSXn/Arec+Id+o=;
        b=EkJfLnc9W3gU4Hi/deqj6QXJsFU8CwkngdiNy0LHBpOngbieJ5wmoPaV4bBIxnBsmh
         KLGoeJxb4kzrViuaG7InMBgM4Cshn1YwT+MqgLSMN06WdRq7r3tGSLzUhJxMq8yDvlYq
         PCFJpDWZfO/jqcEhp6kwPEZDWPPYSQ+C/8xZP2Lmu5GUrBgEJj/k0O8kbcqXg9FOFqfT
         omojvTo88xMjsx/KWO7tDCREx/VrFM75wX6eh4+oZ1gIj4ikLEBULFBlFoniF3DYfb9P
         h6Q8RWENQyCOBxR0jcrZ0HsZv7hK7EAxCzu2iQX+XtYOJUsa/fEN2cZ11ohGT3VhflyP
         +13Q==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796161852; x=1796766652; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o8CeMvvI9MySjiWZRTBp69DmBlHVCsTzbOPilx5/Qf0=;
        b=D6meDRdHra00brszQROC0GplcDPTkYb5/t2R2i5GE//Eqk6E9ZdlSTbBldBwz7q81E
         ujGLaahzj6hatw/jfzAWvEc+LaZRfk5h87Ga3AS6VxOhRfzRTmN4utevcWLhrq+c6JgK
         2nevjSA33B9LlxZR4eh6FDShwaQxxOtOHEOhPHMQKItUgBbu20LrwePeTVKoWe0zhgx6
         hVGSZWITDY6bgK1PXsHyvnFbAAYdJAHKW7VSk1UlcZbk+eSuLiFc5OxAKAtm2Ua80MhW
         zP9iumQ6PtWVrJOy7JuyTXTr53xj3oTxHef2Avw8g7Y9DIVLowgwzX4cLaQsJdaFmO4A
         YF9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161852; x=1796766652;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o8CeMvvI9MySjiWZRTBp69DmBlHVCsTzbOPilx5/Qf0=;
        b=mSecsrcF1uDN4wYptlIjIb6HIua6ylV/N/RdMMg9YLgXoOyZ6TnEIp6qK4DsImDSl4
         lb+UxVNpblT0KGZBhfKKxXUHHEE+n+AjklmnyyFtxffBWftc/WUr3OjbPoSem5Okn0qY
         aBXzx4od1v09VPXYwNRXWG36rBQBIvF++/aaUz74J7Ri7eot36nlzFoVrf1RxlAIJwVe
         lOoOP5vTEUTPlqdh2rVJ89ELuAPcK9HMLL3Xq0s6FsqtZ8q1dcMsFsByNJXBxJGlyS03
         ZznluSMCWyUWblucNb3XWMYC+/3UzQ2am7aZoH/P+SQaBpUcJanHfJ3XSM253206my9w
         38XQ==
X-Forwarded-Encrypted: i=1; AL+hErEx4FcFwymSWXOtho5Pvlxt95gs8+UmRtueUhe0EDIYp98UMv+I9MjvTk4zivpwiTaIQTbZYgYMmKA=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+H5z6KAGxDf3b6zn8FBnrcYD+oj89yEty680JUyb4O2E+mG1ul
	rpcqBy6LY0uj+faXgX8KCKf767FdgZuk16FMk+6foTzSPR/mmS3UxBpSimkPxhIr53tigfnkRKJ
	FowT73ExsRyVbAlky7hkvPvFs2MMGfks=
X-Gm-Gg: AZFdTZc14oOlVqKLFpSWCfDPSyOucOGoR6zrqvOjF/eZgVp47jZ6KVdgXn0D99q3R4R
	iIA3f86iqWnk1Ga6f65+nPL97KwUF9dnsKJ3juqWfSosL4v9vTe88KJ9ZQcGqPvfeEIVmGrAjZv
	IG5vBVkP8hb+SlNotbOvr3PNmpLBHqVOLvoBpMJu4s/WgqAbJl9xz1uR+O0M1avRN2E3Nhdbdov
	C5xCAGc6tlbByceIDqSeY00oE2t3LBVEl8ErBxTaB/+Lp9FxPfZy5UOizj/Li24fxEe7duwkeIZ
	s5xJESADsYKE4dhOBYxPs/cIOcl0srh53RJWud5eJoimuDN+lHwDbhI+bAJTpj1ZuLuSjpzHiwp
	7RWyPVDtMuxowph5yNkvq3ARLZhI9rjhL5Q==
X-Received: by 2002:a05:651c:a344:b0:3ac:436e:4084 with SMTP id
 38308e7fff4ca-3ae7f9b2126mr118969581fa.4.1796161851783; Tue, 01 Dec 2026
 13:50:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120130933.102952-1-mykola_kvach@epam.com> <DN99TEJ4AV8K.2FXS5PE1KAVYK@epam.com>
In-Reply-To: <DN99TEJ4AV8K.2FXS5PE1KAVYK@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 1 Dec 2026 23:50:40 +0200
X-Gm-Features: Aa3M54px6ZoKibRntTMATGdturizUu4qMQ2j3Yp44ymSrl2UFicO6HNH3ymJodA
Message-ID: <CAGeoDV9x3xaxEHCY7D2W-qZ475WvYEP0e1t3OXts-3h2oym0Tw@mail.gmail.com>
Subject: Re: [RFC PATCH v2] xen/arm: select GIC interrupt priorities at boot
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
	"ayan.kumar.halder | Guest" <ayan.kumar.halder@amd.com>, 
	Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>, 
	Xen-devel <xen-devel-bounces@lists.xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1796161852-F4CA02A1-0410AADB/0/0
X-purgate-type: clean
X-purgate-size: 8984
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykyta,

Thank you for the review.

On Tue, Dec 1, 2026 at 11:02=E2=80=AFAM Mykyta Poturai <Mykyta_Poturai@epam=
.com> wrote:
>
> On Fri Nov 20, 2026 at 3:10 PM EET, Mykola Kvach wrote:
> > Add boot parameters for ordinary IRQs, dynamic SGIs and Xen IPIs so
> > platforms can give an FF-A notification SGI higher priority than device
> > IRQs. Keep the defaults of 0xa0 for IRQs and dynamic SGIs and 0x90 for
> > IPIs.
> >
> > An IRQ handler can wait for an IPI in on_selected_cpus(), so internal
> > IPIs must be able to preempt ordinary IRQs. Warn when a dynamic SGI is
> > registered at IPI priority or higher.
> >
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > ---
> > Changes in v2:
> > - Keep dynamic SGIs at 0xa0 by default. v1 used 0x90.
> > - Add boot parameters for all three classes, as Bertrand suggested.
> > - Warn once for a dynamic SGI at IPI priority or higher.
> >
> > Original patch and review:
> > https://lore.kernel.org/xen-devel/f7475c0083bf4995f2ec4afa3aaf44b9676fd=
1ab.1756867760.git.mykola_kvach@epam.com/
> >
> > Would these three priority classes cover the real-time use case, or doe=
s
> > an individual interrupt need its own priority?
> >
> > Level 0 programs 0xf0. With four effective priority bits, this can mask
> > the whole class, including timer PPIs for gic-pri-irq=3D0. Should Xen
> > expose level 0 on these systems?
> >
> > If EL3 selects a common binary point, different IRQ and IPI levels can
> > share a preemption group. Should Xen check the effective groups?
> > ---
> >  docs/misc/xen-command-line.pandoc | 16 +++++++++++++
> >  xen/arch/arm/gic.c                | 38 +++++++++++++++++++++++++++++++
> >  xen/arch/arm/include/asm/gic.h    | 23 +++++++++++++------
> >  xen/arch/arm/irq.c                | 14 +++++++++++-
> >  4 files changed, 83 insertions(+), 8 deletions(-)
> >
> > diff --git a/docs/misc/xen-command-line.pandoc b/docs/misc/xen-command-=
line.pandoc
> > index a6f08463d177686cddd718437b29013273bf0468..0d2fb5ef6379a3d5d6f7814=
c7c3b72863e2c4803 100644
> > --- a/docs/misc/xen-command-line.pandoc
> > +++ b/docs/misc/xen-command-line.pandoc
> > @@ -1283,6 +1283,22 @@ available on Intel Panther Lake and Diamond Rapi=
ds CPUs, and AMD Zen6 CPUs.
> >  FRED is fully supported on AMD hardware.  On Intel hardware it is stil=
l tech
> >  preview, and in particular not security supported.
> >
> > +### gic-pri-irq, gic-pri-sgi, gic-pri-ipi (arm)
> > +> `=3D <integer>`
> > +
> > +> Default: `gic-pri-irq=3D5 gic-pri-sgi=3D5 gic-pri-ipi=3D6`
> > +
> > +Set the physical GIC priority for ordinary IRQs, dynamically requested=
 SGIs
> > +and Xen's internal IPIs, respectively. Ordinary IRQs include Xen's tim=
er
> > +PPIs, physical SPIs routed to guests and physical LPIs. Choose levels
> > +that let internal IPIs preempt ordinary IRQs.
> > +
> > +Levels 0 (lowest) through 7 (highest) program GIC priorities from `0xf=
0`
> > +to `0x80`, in steps of `0x10`. The GIC delivers an interrupt only
> > +if its priority is higher than the effective priority mask. Depending =
on
> > +the implemented priority bits, the mask can block level 0. This can st=
op
> > +Xen's timer interrupts when `gic-pri-irq=3D0`.
> > +
> >  ### gic-test (arm)
> >  > `=3D <boolean>`
> >
> > diff --git a/xen/arch/arm/gic.c b/xen/arch/arm/gic.c
> > index c4bda435bd61f696ff3170ed1d9e5ec3b4a0f5de..99dc5eb8254d13452a4aca7=
17cf787e0c078bfa4 100644
> > --- a/xen/arch/arm/gic.c
> > +++ b/xen/arch/arm/gic.c
> > @@ -14,6 +14,7 @@
> >  #include <xen/irq.h>
> >  #include <xen/sched.h>
> >  #include <xen/errno.h>
> > +#include <xen/param.h>
> >  #include <xen/softirq.h>
> >  #include <xen/list.h>
> >  #include <xen/device_tree.h>
> > @@ -35,6 +36,43 @@ DEFINE_PER_CPU(uint64_t, lr_mask);
> >
> >  const struct gic_hw_operations *gic_hw_ops;
> >
> > +#define GIC_PRI_LEVEL(level) (GIC_PRI_LOWEST - ((level) * 0x10U))
> > +
> > +unsigned int __ro_after_init gic_pri_irq =3D GIC_PRI_LEVEL(5U);
> > +unsigned int __ro_after_init gic_pri_sgi =3D GIC_PRI_LEVEL(5U);
> > +unsigned int __ro_after_init gic_pri_ipi =3D GIC_PRI_LEVEL(6U);
> > +
> > +static int __init parse_gic_pri(const char *s, unsigned int *priority)
> > +{
> > +    const char *end;
> > +    unsigned long level =3D simple_strtoul(s, &end, 0);
> > +
> > +    if ( end =3D=3D s || *end || level > 7 )
> > +        return -EINVAL;
> > +
> > +    *priority =3D GIC_PRI_LEVEL((unsigned int)level);
> > +
> > +    return 0;
> > +}
> > +
> > +static int __init cf_check parse_gic_pri_irq(const char *s)
> > +{
> > +    return parse_gic_pri(s, &gic_pri_irq);
> > +}
> > +custom_param("gic-pri-irq", parse_gic_pri_irq);
> > +
> > +static int __init cf_check parse_gic_pri_sgi(const char *s)
> > +{
> > +    return parse_gic_pri(s, &gic_pri_sgi);
> > +}
> > +custom_param("gic-pri-sgi", parse_gic_pri_sgi);
> > +
> > +static int __init cf_check parse_gic_pri_ipi(const char *s)
> > +{
> > +    return parse_gic_pri(s, &gic_pri_ipi);
> > +}
> > +custom_param("gic-pri-ipi", parse_gic_pri_ipi);
> > +
> >  static void __init __maybe_unused build_assertions(void)
> >  {
> >      /* Check our enum gic_sgi only covers SGIs */
> > diff --git a/xen/arch/arm/include/asm/gic.h b/xen/arch/arm/include/asm/=
gic.h
> > index 7ceae49774bf29e1dedc6c223c30a16265b53275..0883d5c66133cd198f6281d=
c6bb4968698f642ff 100644
> > --- a/xen/arch/arm/include/asm/gic.h
> > +++ b/xen/arch/arm/include/asm/gic.h
> > @@ -153,7 +153,8 @@
> >   * GICC_BPR to 0 but we must expect that it might be 3. This means we
> >   * can rely on preemption between the following ranges:
> >   * 0xf0..0xff
> > - * 0xe0..0xdf
> > + * 0xe0..0xef
> > + * 0xd0..0xdf
> >   * 0xc0..0xcf
> >   * 0xb0..0xbf
> >   * 0xa0..0xaf
> > @@ -165,13 +166,7 @@
> >   * A GIC must support a minimum of 16 priority levels.
> >   */
> >  #define GIC_PRI_LOWEST     0xf0U
> > -#define GIC_PRI_IRQ        0xa0U
> > -#define GIC_PRI_IPI        0x90U /* IPIs must preempt normal interrupt=
s */
>
> according to this...
>
> >  #define GIC_PRI_HIGHEST    0x80U /* Higher priorities belong to Secure=
-World */
> > -#define GIC_PRI_IRQ_ALL    ((GIC_PRI_IRQ << 24) | (GIC_PRI_IRQ << 16) =
|\
> > -                            (GIC_PRI_IRQ << 8) | GIC_PRI_IRQ)
> > -#define GIC_PRI_IPI_ALL    ((GIC_PRI_IPI << 24) | (GIC_PRI_IPI << 16) =
|\
> > -                            (GIC_PRI_IPI << 8) | GIC_PRI_IPI)
> >
> >  #define GIC_PRI_TO_GUEST(pri) ((pri) >> 3) /* GICH_LR and GICH_VMCR on=
ly support
> >                                                5 bits for guest irq pri=
ority */
> > @@ -180,6 +175,20 @@
> >  #define GICH_LR_ACTIVE          2
> >
> >  #ifndef __ASSEMBLER__
> > +
> > +extern unsigned int gic_pri_irq;
> > +extern unsigned int gic_pri_sgi;
> > +extern unsigned int gic_pri_ipi;
> > +
> > +#define GIC_PRI_IRQ        gic_pri_irq
> > +#define GIC_PRI_SGI        gic_pri_sgi
> > +#define GIC_PRI_IPI        gic_pri_ipi
> > +
> > +#define GIC_PRI_IRQ_ALL    ((GIC_PRI_IRQ << 24) | (GIC_PRI_IRQ << 16) =
|\
> > +                            (GIC_PRI_IRQ << 8) | GIC_PRI_IRQ)
> > +#define GIC_PRI_IPI_ALL    ((GIC_PRI_IPI << 24) | (GIC_PRI_IPI << 16) =
|\
> > +                            (GIC_PRI_IPI << 8) | GIC_PRI_IPI)
> > +
> >  #include <xen/device_tree.h>
> >  #include <xen/irq.h>
> >
> > diff --git a/xen/arch/arm/irq.c b/xen/arch/arm/irq.c
> > index 8d3517e761621c4930c9440ebd060762b8369e4e..29f21224ffdde620307e4f5=
8fd7dd247d975ba82 100644
> > --- a/xen/arch/arm/irq.c
> > +++ b/xen/arch/arm/irq.c
> > @@ -453,7 +453,19 @@ int setup_irq(unsigned int irq, unsigned int irqfl=
ags, struct irqaction *new)
> >      /* First time the IRQ is setup */
> >      if ( disabled )
> >      {
> > -        gic_route_irq_to_xen(desc, GIC_PRI_IRQ);
> > +        unsigned int prio =3D GIC_PRI_IRQ;
> > +
> > +        if ( desc->irq >=3D GIC_SGI_STATIC_MAX && desc->irq < NR_GIC_S=
GI )
> > +        {
> > +            prio =3D GIC_PRI_SGI;
> > +
> > +            if ( prio <=3D GIC_PRI_IPI )
> > +                printk_once(XENLOG_WARNING
> > +                            "SGI %u priority %#x at or above IPI %#x\n=
",
> > +                            desc->irq, prio, GIC_PRI_IPI);
> > +        }
>
> ... should we also check ordinary IRQs in the same way? Why only SGIs?
> Maybe remove this warning from here and do all checks once somewhere
> during init?

The original patch only changed dynamic SGIs. In the earlier review,
Bertrand asked for a warning naming the SGI when it was requested.
That is why I put the warning in setup_irq().

I agree that the ordinary IRQ level should be checked too. Since all
three levels are set at boot, I can check both the IRQ and SGI levels
against the IPI level once in gic_init(). I would warn and keep the
configured values.

Best regards,
Mykola

