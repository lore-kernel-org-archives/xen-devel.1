Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6B2606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 04:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQcIodYG
Received: from list by lists.xenproject.org with outflank-mailman.1529354.1712240 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcxha-00048c-0O; Mon, 14 Dec 2026 04:30:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529354.1712240; Mon, 14 Dec 2026 04:30:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcxhZ-00048V-U5; Mon, 14 Dec 2026 04:30:17 +0000
Received: by outflank-mailman (input) for mailman id 1529354;
 Mon, 14 Dec 2026 04:30:16 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xcxhY-00048O-RA
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 04:30:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcxhX-00CsSR-Vt
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 05:30:15 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f70b9-2eae-0a2a0a5409dd-0a2a4503887c-34
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:30:15 +0100
Received: from [209.85.167.44] (helo=mail-lf1-f44.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f70d7-fae8-0a2a45030019-d155a72cb1c3-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:30:15 +0100
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-5c3a79f3793so2187345e87.3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 20:30:15 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797222615; cv=none;
        d=google.com; s=arc-20260327;
        b=aIc2a67r7b+M+nX/Ft26cM9ibXg2tyXxEx6aJGlXA3iUGk5uVBcgoMc+ydAgfqqTS4
         1E5hCouosRFdCOLYuA+YoPhHJdcVCptOjjnYZPTEBE1ulYSFZLivGzBzPlnZUeb6HkaA
         tqQQuqsZkYRDqBGaSkjadwjOkZ4i7euyDXWAtSnoTjzSAvq+h4vNl+4sdT2d5uu6OV+i
         WYPkuytTHHi7KFgqPm2wx5GCCyDcf7ImNlcnAKcFrqB0zF0SjkZ/sDUqwjVOW9R0XA3a
         04uI4PHapkeZplwuUcdY1A9dfZ8Xrh7UpqRfmCIzig1Qiqv4Dlk119cz81QMsFVSSdRp
         tcqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gjz7i08tMElkY0+1hyppk4CvM/kM6HdqsC2ZZrPeT90=;
        fh=2FHUq6NLrfX1jBGLOz+WlHVgjNBOIy9sUl12Ea4Mky8=;
        b=ha7c01HKgE15PdwKip3IWxZFHON/j9gtqKKdhZOqIQ3vpFBlZcvwSwjMG3xVmBXNWY
         sbphCBYSAKri9pWNg2P3sXxhuDRUp8mUdNPm+BISxNwckGIxCA8Vvest3Du0Xxks2sht
         ZimK6ckv3AsZd/+6snNJB/xAU0ATUy8wWG8l4SWfMAv0pAwEgparh6Urr2BORyCEhAtL
         rChWZlFlZaURqE0nUxY+f7fngUok2y7k/bc3lpoelWn96WHmAN5IQAVwpxFO/E5nhWGa
         BPips0SlXw1Wo380tl8CLYUealmTYv0ecMdxE0r/QYCZB499nwUB1gTaYgPhkQNqorL2
         3tRg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222615; x=1797827415; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gjz7i08tMElkY0+1hyppk4CvM/kM6HdqsC2ZZrPeT90=;
        b=cQcIodYGHM73+LHyRZAuzKK1r+MpWvk4u/zbu9WrNQseY0/sJKEclZUJdjs1qwAv/R
         L7NK/8Q+49wCz3tgR1By128a9/Lvq6TRE4hjsttdu8tUXlFjvsojabAq3lVjvM01bHue
         U0zTIc31jyYgw/IDx110xxybrb6xEpl3LiZWa1ojBhB13Px8U3Y5t8A/q03eMuaFUTte
         eTZbKhRlldDF2n+m8+y+MaTBbxLOEjKxUbmAs3EZp1EXBklv7fCCzshreJRqLKb+jgI1
         Mq823kE9r//lj1t+CvGBCrwBMgtQgJU993fnhNonHi0bVnVh5MeLMmgz8zwZRVwJqyr1
         33dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222615; x=1797827415;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjz7i08tMElkY0+1hyppk4CvM/kM6HdqsC2ZZrPeT90=;
        b=eSyI41ILqrex6W/HbEPtvxAPcRB1omq85/VpXDmHF+beYWj4wcLzpBy2tE3oov0o1l
         ga1NnS/sD0h5RZshHEf74sv++ED/gu2Lc57xn9ALuU2hv+vXmWyRfHNxaHP2aEDAY7CO
         bcUkvw8A1ubMkYAaNraNEbLFdbH7mNCZY/faUI39hEOEVEjNB1pXKdK5+iGkut8fsouN
         ixA3l6cW40f+D2d7lq1UDMp5ny/TLDk6gXektYBjM+TOJnJZu1dei46CA6ocZ4mOnRTS
         CZe8cbaS7D1JgYmXDo9z6VxHpnYVl5NCXy9vzQ1sc89zr7Zs4qLmquHHqiwWYcOCQfHe
         Rm1w==
X-Gm-Message-State: AB4q+uFCCYkDIY7LB5a9S9a+5ACkECRejvZEF5f1TNaAIyRu2RF4RLws
	71FAlJQVVku/xCappPBJ1HuPAIDrlD/h4k3uYk1csstd7WL6wkFb8css9ER+jsxmmEECZE1ICBI
	G5JOkbGE9ghAERjTwbVQTwoCY80IKW7E=
X-Gm-Gg: AZFdTZf0oo3G3t6kox6o3OjSI5v2EbVJezz6OpTmoo9OKug7GM/ShtnfguLl1o2dANc
	WkwSMsR+N0WphVpfir1UU+RuUMCid7uWURuMs15poHebXwEhlgIBEAJQSTtbWOMLJlOCBN5+7Yl
	3yixnkmr26kexPEEgwqP7giGloTagGE/SzT+lemFXN7bMefGn5U1zrzkX01ohtP1rHqxJ4yjz03
	zsl3A1AM4TjQzI+yOnxFYzaDqdy2gJ8hV9N6Tfd/0SLpQ6Up5XXMwkDbuDoBtMuIGOXKegQzG6O
	THX0aIFR8RBmH3Kdc60ccKYQohq7VCZxUOoWdnZHqGqykXDt3d3vOBfu8yDqd429p55wvBEnXEe
	BAsz3fDnbeKdzpBN71DHU9zb2pglk0XSwCFfeyAVz3HxGeP+KpP3O5trht1zFYQ==
X-Received: by 2002:ac2:568c:0:b0:5c1:445e:280a with SMTP id
 2adb3069b0e04-5c516081528mr1257839e87.14.1797222614674; Sun, 13 Dec 2026
 20:30:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <28ea15da6f8b3d85e6d068b9ecd96bcd76d556f1.1793726692.git.milan_djokic@epam.com>
 <CAGeoDV_7JWz1RQ9eEsW7+X1iSLfxPB=TjFO3qg_caH_GrfXQNg@mail.gmail.com>
In-Reply-To: <CAGeoDV_7JWz1RQ9eEsW7+X1iSLfxPB=TjFO3qg_caH_GrfXQNg@mail.gmail.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 06:30:03 +0200
X-Gm-Features: Aa3M54paasxXF8_zE95TSKJDQ0OgdBGCVlKQMyWWyBm1DiRJzfhFq_TkSvWG_rg
Message-ID: <CAGeoDV9_46uHVLDKxZVa0N-T+bYUJ4QdCmBZ3aOx5hTJ2gZLkg@mail.gmail.com>
Subject: Re: [PATCH v5 04/22] xen/arm: vIOMMU: add generic vIOMMU framework
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul Singh <rahul.singh@arm.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Jan Beulich <jbeulich@suse.com>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-33051d/1797222615-6E2D04E9-E0624279/0/0
X-purgate-type: clean
X-purgate-size: 8908
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 6:16=E2=80=AFAM Mykola Kvach <xakep.amatop@gmail.co=
m> wrote:
>
> On Tue, Nov 3, 2026 at 8:11=E2=80=AFPM Milan Djokic <milan_djokic@epam.co=
m> wrote:
> >
> > From: Rahul Singh <rahul.singh@arm.com>
> >
> > This patch adds basic framework for vIOMMU.
> >
> > Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> > Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> > ---
> >  xen/arch/arm/dom0less-build.c        |  5 ++
> >  xen/arch/arm/domain.c                | 31 +++++++++++-
> >  xen/arch/arm/domain_build.c          |  2 +
> >  xen/arch/arm/include/asm/viommu.h    | 70 ++++++++++++++++++++++++++++
> >  xen/drivers/passthrough/Kconfig      |  5 ++
> >  xen/drivers/passthrough/arm/Makefile |  1 +
> >  xen/drivers/passthrough/arm/viommu.c | 49 +++++++++++++++++++
> >  xen/include/public/arch-arm.h        |  6 ++-
> >  8 files changed, 167 insertions(+), 2 deletions(-)
> >  create mode 100644 xen/arch/arm/include/asm/viommu.h
> >  create mode 100644 xen/drivers/passthrough/arm/viommu.c
> >
> > diff --git a/xen/arch/arm/dom0less-build.c b/xen/arch/arm/dom0less-buil=
d.c
> > index 7bbb2eafb6..b55218d920 100644
> > --- a/xen/arch/arm/dom0less-build.c
> > +++ b/xen/arch/arm/dom0less-build.c
> > @@ -24,6 +24,7 @@
> >  #include <asm/domain_build.h>
> >  #include <asm/firmware/sci.h>
> >  #include <asm/gic.h>
> > +#include <asm/viommu.h>
> >  #include <asm/grant_table.h>
> >  #include <asm/setup.h>
> >
> > @@ -370,6 +371,10 @@ int __init arch_parse_dom0less_node(struct dt_devi=
ce_node *node,
> >      uint32_t val;
> >
> >      d_cfg->arch.gic_version =3D gic_domctl_hw_version();
> > +    /* Set detected vIOMMU domain type only if IOMMU is enabled for th=
e domain */
> > +    d_cfg->arch.viommu_type =3D d_cfg->flags & XEN_DOMCTL_CDF_iommu ?
> > +                              viommu_get_type() :
> > +                              XEN_DOMCTL_CONFIG_VIOMMU_NONE;
> >      d_cfg->flags |=3D XEN_DOMCTL_CDF_hvm | XEN_DOMCTL_CDF_hap;
> >
> >      if ( domu_dt_sci_parse(node, d_cfg) )
> > diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
> > index 34b5a85f9f..950163a927 100644
> > --- a/xen/arch/arm/domain.c
> > +++ b/xen/arch/arm/domain.c
> > @@ -33,6 +33,7 @@
> >  #include <asm/vgic.h>
> >  #include <asm/vpci.h>
> >  #include <asm/vpsci.h>
> > +#include <asm/viommu.h>
> >  #include <asm/vtimer.h>
> >
> >  #include "vuart.h"
> > @@ -659,6 +660,21 @@ int arch_sanitise_domain_config(const struct xen_d=
omctl_createdomain *config)
> >          return -EINVAL;
> >      }
> >
> > +    if ( !(config->flags & XEN_DOMCTL_CDF_iommu) &&
> > +         config->arch.viommu_type !=3D XEN_DOMCTL_CONFIG_VIOMMU_NONE )
> > +    {
> > +        dprintk(XENLOG_INFO,
> > +                "vIOMMU requested while iommu not enabled for domain\n=
");
> > +        return -EINVAL;
> > +    }
> > +
> > +    if ( config->arch.viommu_type !=3D XEN_DOMCTL_CONFIG_VIOMMU_NONE )
> > +    {
> > +        dprintk(XENLOG_INFO,
> > +                "vIOMMU type requested not supported by the platform o=
r Xen\n");
> > +        return -EINVAL;
> > +    }
> > +
> >      return sci_domain_sanitise_config(config);
> >  }
> >
> > @@ -758,6 +774,9 @@ int arch_domain_create(struct domain *d,
> >      if ( (rc =3D sci_domain_init(d, config)) !=3D 0 )
> >          goto fail;
> >
> > +    if ( (rc =3D domain_viommu_init(d, config->arch.viommu_type)) !=3D=
 0 )
> > +        goto fail;
> > +
> >      return 0;
> >
> >  fail:
> > @@ -818,7 +837,8 @@ static void resume_ctx_reset(struct resume_info *ct=
x)
> >  void arch_domain_destroy(struct domain *d)
> >  {
> >      resume_ctx_reset(&d->arch.resume_ctx);
> > -
> > +    if ( viommu_relinquish_resources(d) )
> > +        printk(XENLOG_ERR "%pd: Domain vIOMMU teardown failed\n", d);
> >      tee_free_domain_ctx(d);
> >      /* IOMMU page table is shared with P2M, always call
> >       * iommu_domain_destroy() before p2m_final_teardown().
> > @@ -1054,6 +1074,7 @@ static int relinquish_memory(struct domain *d, st=
ruct page_list_head *list)
> >   */
> >  enum {
> >      PROG_pci =3D 1,
> > +    PROG_viommu,
> >      PROG_sci,
> >      PROG_tee,
> >      PROG_xen,
> > @@ -1101,6 +1122,14 @@ int domain_relinquish_resources(struct domain *d=
)
> >          if ( ret )
> >              return ret;
> >  #endif
> > +    /*
> > +     * PCI devices may rely on the vIOMMU, so its resources
> > +     * should be relinquished only after the PCI devices are released.
> > +     */
> > +    PROGRESS(viommu):
> > +        ret =3D viommu_relinquish_resources(d);
> > +        if (ret )
> > +            return ret;
> >
> >      PROGRESS(sci):
> >          ret =3D sci_relinquish_resources(d);
> > diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> > index 1ee1f1f6a7..f749f9ae10 100644
> > --- a/xen/arch/arm/domain_build.c
> > +++ b/xen/arch/arm/domain_build.c
> > @@ -37,6 +37,7 @@
> >  #include <asm/arm64/sve.h>
> >  #include <asm/cpufeature.h>
> >  #include <asm/domain_build.h>
> > +#include <asm/viommu.h>
> >  #include <xen/event.h>
> >
> >  #include <xen/irq.h>
> > @@ -1988,6 +1989,7 @@ void __init create_dom0(void)
> >      dom0_cfg.arch.nr_spis =3D vgic_def_nr_spis();
> >      dom0_cfg.arch.tee_type =3D tee_get_type();
> >      dom0_cfg.max_vcpus =3D dom0_max_vcpus();
> > +    dom0_cfg.arch.viommu_type =3D viommu_get_type();
> >
> >      if ( iommu_enabled )
> >          dom0_cfg.flags |=3D XEN_DOMCTL_CDF_iommu;
> > diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/a=
sm/viommu.h
> > new file mode 100644
> > index 0000000000..95f82d9cf5
> > --- /dev/null
> > +++ b/xen/arch/arm/include/asm/viommu.h
> > @@ -0,0 +1,70 @@
> > +/* SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-2-Clause) */
> > +#ifndef __ARCH_ARM_VIOMMU_H__
> > +#define __ARCH_ARM_VIOMMU_H__
> > +
> > +#include <xen/lib.h>
> > +#include <xen/types.h>
> > +#include <public/xen.h>
> > +
> > +struct viommu_ops {
> > +    /*
> > +     * Called during domain construction if toolstack requests to enab=
le
> > +     * vIOMMU support.
> > +     */
> > +    int (*domain_init)(struct domain *d);
> > +
> > +    /*
> > +     * Called during domain destruction to free resources used by vIOM=
MU.
> > +     */
> > +    int (*relinquish_resources)(struct domain *d);
> > +};
> > +
> > +struct viommu_desc {
> > +    /* vIOMMU domains init/free operations described above. */
> > +    const struct viommu_ops *ops;
> > +
> > +    /*
> > +     * ID of vIOMMU. Corresponds to xen_arch_domainconfig.viommu_type.
> > +     * Should be one of XEN_DOMCTL_CONFIG_VIOMMU_xxx
> > +     */
> > +    uint8_t viommu_type;
> > +};
> > +
> > +#ifdef CONFIG_ARM_VIRTUAL_IOMMU
> > +
> > +int domain_viommu_init(struct domain *d, uint8_t viommu_type);
> > +int viommu_relinquish_resources(struct domain *d);
> > +uint8_t viommu_get_type(void);
> > +
> > +#else
> > +
> > +static inline uint8_t viommu_get_type(void)
> > +{
> > +    return XEN_DOMCTL_CONFIG_VIOMMU_NONE;
> > +}
> > +
> > +static inline int domain_viommu_init(struct domain *d, uint8_t viommu_=
type)
> > +{
> > +    if ( likely(viommu_type =3D=3D XEN_DOMCTL_CONFIG_VIOMMU_NONE) )
> > +        return 0;
> > +
> > +    return -ENODEV;
> > +}
> > +
> > +static inline int viommu_relinquish_resources(struct domain *d)
> > +{
> > +    return 0;
> > +}
> > +
> > +#endif /* CONFIG_ARM_VIRTUAL_IOMMU */
> > +
> > +#endif /* __ARCH_ARM_VIOMMU_H__ */
> > +
> > +/*
> > + * Local variables:
> > + * mode: C
> > + * c-file-style: "BSD"
> > + * c-basic-offset: 4
> > + * indent-tabs-mode: nil
> > + * End:
> > + */
> > diff --git a/xen/drivers/passthrough/Kconfig b/xen/drivers/passthrough/=
Kconfig
> > index b413c33a4c..a92cfbea98 100644
> > --- a/xen/drivers/passthrough/Kconfig
> > +++ b/xen/drivers/passthrough/Kconfig
> > @@ -35,6 +35,11 @@ config IPMMU_VMSA
> >           (H3 ES3.0, M3-W+, etc) or Gen4 SoCs which IPMMU hardware supp=
orts stage 2
> >           translation table format and is able to use CPU's P2M table a=
s is.
> >
> > +config ARM_VIRTUAL_IOMMU
> > +       bool "Virtual IOMMU Support (UNSUPPORTED)" if UNSUPPORTED
>
> Shouldn't this depend on HAS_PASSTHROUGH?
>
> With CONFIG_MPU=3Dy, HAS_PASSTHROUGH is not selected, so
> drivers/passthrough/ is not built. However, ARM_VIRTUAL_IOMMU
> can still be enabled, which leads to linker errors.
>
> Alternatively, would it make sense to add "if HAS_PASSTHROUGH"
> before "if ARM" and close it at the end of the file?

One more question.

Should ARM_VIRTUAL_IOMMU also depend on ARM_64 for now?

Patches 05 and 13 fail to build on ARM32 with
CONFIG_ARM_PA_BITS_32=3Dy due to the use of PRIx64 for paddr_t.

Best regards,
Mykola

