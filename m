Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6A9606A32F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 04:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQr279fR
Received: from list by lists.xenproject.org with outflank-mailman.1529346.1712232 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcxUY-00012q-0B; Mon, 14 Dec 2026 04:16:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529346.1712232; Mon, 14 Dec 2026 04:16:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcxUX-00012i-Sq; Mon, 14 Dec 2026 04:16:49 +0000
Received: by outflank-mailman (input) for mailman id 1529346;
 Mon, 14 Dec 2026 04:16:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xcxUW-00012c-6s
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 04:16:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcxUV-00BlK9-Cb
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 05:16:47 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f6d5e-bab6-0a2a0a5309dd-0a2a4502a59a-14
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:16:47 +0100
Received: from [209.85.167.44] (helo=mail-lf1-f44.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f6daf-4900-0a2a45020019-d155a72cd4ad-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:16:47 +0100
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-5c3a86bdcc4so2023902e87.0
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 20:16:47 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797221807; cv=none;
        d=google.com; s=arc-20260327;
        b=XYuOp6ORBVBrHooDXAA8K+bQa74kgUeLZSlwpmIDpdwVKITv8jx/arrC71fuZg5fwv
         9/QpqLfy+WqAFtRhGIiRm8tB8xZuvjM037qkF995ach6WalhT8xd/Y2YVqYAdzyyEUWg
         aMNYixqL3f9TE5g3IK5Wo+92I5/+NHGf8vv66V49dcTgVO3b0wcdFElrDCuYAfL+y8lc
         l7ssbBEBWlwzPmTpKqBEGhOA7daRjB9pO9w4qUFvzJ0KhLUbG5ano2G/E/VAAQUFEXfD
         av1jsKaVm0N/V+GwYWHuCLCF+tGlS1iV5vrZyt9kHV6ajBTul1fzMAVbRESI8l6kSIDJ
         P5+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B3Z30R2xgitBjsmjpP6wROgJtCY0GcW6Ngcfbk/acn8=;
        fh=2FHUq6NLrfX1jBGLOz+WlHVgjNBOIy9sUl12Ea4Mky8=;
        b=OzMKxpQb+3FkiCBJU5Eo7KCmM9s7TWW5wdA0CYyQv1V9pp8YKYsgKfQpfiWDAUAAHQ
         vBGaijhsBITKb3tCVC6ug7qqsM3/DOm4OQBkBKhSzjDarql9LtQfT74G3nbH3Kw3zrXw
         DPhFRRHgPjQXwl6ssJ/702MYlkNECQd3BDtMf2OzmA7TYxi+eOZB5qaZvW4vPofSq0rs
         pxjEw1zN/x3EpEojUKUWIuLUYADArFywqKaSAeJwvfnyQ8Wmb+yni0HJHVG8Hxbp4qLS
         I9QSfVt0NZ+zBcrBSnIZPotJBolL39u0G1oDhGjpLPwteS5pNWrfzD7fuROWkads8pT2
         gG9Q==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221807; x=1797826607; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3Z30R2xgitBjsmjpP6wROgJtCY0GcW6Ngcfbk/acn8=;
        b=RQr279fRfBakSrxSeSorBHS0zkbyQlC5J+1/esHS0h3+ntvrVPUFIymHzPQ3YvgpHc
         YC44ZaiRVaV/ItjAHpMySuNGyMAiCMoTI4T+9NPu2EmrLxFhvSnm7996oUpezIph8noP
         PeR4403BQKYkC0mOBUwpRmx6njEpacntToAha62OfIqPGZpL0uNv0pTFubvvjYHfATZV
         emOQ3kkHitigqgHHpYG+/fxeAxZw8ZtEooaWs4N1+XauNtT6RCW3dmAw7L0hHqI4iTe0
         IPShQXVnTlgG+AQmjleTiWQrqUfEqp2g43LfiuBgsGdwLzpsKsBm0SdN3I1/TBNUAd4L
         CzkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221807; x=1797826607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3Z30R2xgitBjsmjpP6wROgJtCY0GcW6Ngcfbk/acn8=;
        b=UNhs0VQHSVHGQnkbUf7all5I5VPOPAXaUTUJWArrRnftbnWPVJGgMw1EkQywkIUXcE
         wyTd+xg3zhXStxERm55JHMDIfXqsycHWmdIBHOtHcjX6qBQ3Fyw5GKZpK1C8N2+ZL2KU
         NIynzcQGOZT+P0+c73FlfdpaOajZPxE9RUb4pWkRyWpWtUXiTHVwuCSkn9TSN2sF4+a4
         njG74u3cdAQn6IsFBrHMrxsq2aVcLP+Bew9DpMPuShS2JrajO538kH5VSagy+SIDwM/S
         NKB0mEuPGOgbT0pS8MSfad0uei6rgiZ0pEnKCPXeaf6XnFrWSaIBZcApEUlUd6+Q6CGa
         cL/w==
X-Gm-Message-State: AB4q+uEC2tW0WpmfYJ2+GVB/xckn24LDO2TAfS1FAeecWci57LnuI6DP
	devr2afYZXxFj/11LjGGsr0tVkff+wnKUHCgXgtV48xqgPRpaYfEWd09I+9zSnjxIYrR+zpfFTX
	x/H7WvTgfD0oI/VoUAfsQp+3q88QbIBU=
X-Gm-Gg: AZFdTZdVxXPj8n7UuuAtWGeA2u0aU/Ww6+Nkur6bVqdH41H8wsjZRKFI0tAV3L+u9+d
	dQDJq9GLRqtBgkEws1vmGfGGRujHA6X425tBZgZHYj3ph8Y5Rzk+lVJuqtXPlMWzjwdB6L81J8t
	7J/hnwMaSOlm4dXcG+N4aQxzVfbPOla1onBpqv+BYGRvIJZhyzkMBcCTx9VmW+BHIn2pO/Rl4If
	z2m8eKQI2Zrd+/r08DMcvuahAK9HExPWsy8D2gqIGaK4PWN+hHKz9ul24CnCxthffntaOYkE4Tx
	MpARBVSrq92nH/WdUGwNWi6G+VD+zs6cA1fiLj5yhgV/92RbD/c8ACfIwAp9xv5BkS4VCSNVHK7
	7bydx9sn3Of0jux2EXcwz0EjVdQWG3coCs41FPpM=
X-Received: by 2002:a05:6512:3d16:b0:5c3:8fd0:4b08 with SMTP id
 2adb3069b0e04-5c5189d7bf7mr830512e87.53.1797221806549; Sun, 13 Dec 2026
 20:16:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <28ea15da6f8b3d85e6d068b9ecd96bcd76d556f1.1793726692.git.milan_djokic@epam.com>
In-Reply-To: <28ea15da6f8b3d85e6d068b9ecd96bcd76d556f1.1793726692.git.milan_djokic@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 06:16:34 +0200
X-Gm-Features: Aa3M54oaTPeQpwbU2aCDigDHzMBJwnpPuxtA68dZRjGvQ76UtRH8R_AfE0RuMwA
Message-ID: <CAGeoDV_7JWz1RQ9eEsW7+X1iSLfxPB=TjFO3qg_caH_GrfXQNg@mail.gmail.com>
Subject: Re: [PATCH v5 04/22] xen/arm: vIOMMU: add generic vIOMMU framework
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul Singh <rahul.singh@arm.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Jan Beulich <jbeulich@suse.com>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1797221807-F1D886C6-BD1F68EF/0/0
X-purgate-type: clean
X-purgate-size: 8143
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 3, 2026 at 8:11=E2=80=AFPM Milan Djokic <milan_djokic@epam.com>=
 wrote:
>
> From: Rahul Singh <rahul.singh@arm.com>
>
> This patch adds basic framework for vIOMMU.
>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> ---
>  xen/arch/arm/dom0less-build.c        |  5 ++
>  xen/arch/arm/domain.c                | 31 +++++++++++-
>  xen/arch/arm/domain_build.c          |  2 +
>  xen/arch/arm/include/asm/viommu.h    | 70 ++++++++++++++++++++++++++++
>  xen/drivers/passthrough/Kconfig      |  5 ++
>  xen/drivers/passthrough/arm/Makefile |  1 +
>  xen/drivers/passthrough/arm/viommu.c | 49 +++++++++++++++++++
>  xen/include/public/arch-arm.h        |  6 ++-
>  8 files changed, 167 insertions(+), 2 deletions(-)
>  create mode 100644 xen/arch/arm/include/asm/viommu.h
>  create mode 100644 xen/drivers/passthrough/arm/viommu.c
>
> diff --git a/xen/arch/arm/dom0less-build.c b/xen/arch/arm/dom0less-build.=
c
> index 7bbb2eafb6..b55218d920 100644
> --- a/xen/arch/arm/dom0less-build.c
> +++ b/xen/arch/arm/dom0less-build.c
> @@ -24,6 +24,7 @@
>  #include <asm/domain_build.h>
>  #include <asm/firmware/sci.h>
>  #include <asm/gic.h>
> +#include <asm/viommu.h>
>  #include <asm/grant_table.h>
>  #include <asm/setup.h>
>
> @@ -370,6 +371,10 @@ int __init arch_parse_dom0less_node(struct dt_device=
_node *node,
>      uint32_t val;
>
>      d_cfg->arch.gic_version =3D gic_domctl_hw_version();
> +    /* Set detected vIOMMU domain type only if IOMMU is enabled for the =
domain */
> +    d_cfg->arch.viommu_type =3D d_cfg->flags & XEN_DOMCTL_CDF_iommu ?
> +                              viommu_get_type() :
> +                              XEN_DOMCTL_CONFIG_VIOMMU_NONE;
>      d_cfg->flags |=3D XEN_DOMCTL_CDF_hvm | XEN_DOMCTL_CDF_hap;
>
>      if ( domu_dt_sci_parse(node, d_cfg) )
> diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
> index 34b5a85f9f..950163a927 100644
> --- a/xen/arch/arm/domain.c
> +++ b/xen/arch/arm/domain.c
> @@ -33,6 +33,7 @@
>  #include <asm/vgic.h>
>  #include <asm/vpci.h>
>  #include <asm/vpsci.h>
> +#include <asm/viommu.h>
>  #include <asm/vtimer.h>
>
>  #include "vuart.h"
> @@ -659,6 +660,21 @@ int arch_sanitise_domain_config(const struct xen_dom=
ctl_createdomain *config)
>          return -EINVAL;
>      }
>
> +    if ( !(config->flags & XEN_DOMCTL_CDF_iommu) &&
> +         config->arch.viommu_type !=3D XEN_DOMCTL_CONFIG_VIOMMU_NONE )
> +    {
> +        dprintk(XENLOG_INFO,
> +                "vIOMMU requested while iommu not enabled for domain\n")=
;
> +        return -EINVAL;
> +    }
> +
> +    if ( config->arch.viommu_type !=3D XEN_DOMCTL_CONFIG_VIOMMU_NONE )
> +    {
> +        dprintk(XENLOG_INFO,
> +                "vIOMMU type requested not supported by the platform or =
Xen\n");
> +        return -EINVAL;
> +    }
> +
>      return sci_domain_sanitise_config(config);
>  }
>
> @@ -758,6 +774,9 @@ int arch_domain_create(struct domain *d,
>      if ( (rc =3D sci_domain_init(d, config)) !=3D 0 )
>          goto fail;
>
> +    if ( (rc =3D domain_viommu_init(d, config->arch.viommu_type)) !=3D 0=
 )
> +        goto fail;
> +
>      return 0;
>
>  fail:
> @@ -818,7 +837,8 @@ static void resume_ctx_reset(struct resume_info *ctx)
>  void arch_domain_destroy(struct domain *d)
>  {
>      resume_ctx_reset(&d->arch.resume_ctx);
> -
> +    if ( viommu_relinquish_resources(d) )
> +        printk(XENLOG_ERR "%pd: Domain vIOMMU teardown failed\n", d);
>      tee_free_domain_ctx(d);
>      /* IOMMU page table is shared with P2M, always call
>       * iommu_domain_destroy() before p2m_final_teardown().
> @@ -1054,6 +1074,7 @@ static int relinquish_memory(struct domain *d, stru=
ct page_list_head *list)
>   */
>  enum {
>      PROG_pci =3D 1,
> +    PROG_viommu,
>      PROG_sci,
>      PROG_tee,
>      PROG_xen,
> @@ -1101,6 +1122,14 @@ int domain_relinquish_resources(struct domain *d)
>          if ( ret )
>              return ret;
>  #endif
> +    /*
> +     * PCI devices may rely on the vIOMMU, so its resources
> +     * should be relinquished only after the PCI devices are released.
> +     */
> +    PROGRESS(viommu):
> +        ret =3D viommu_relinquish_resources(d);
> +        if (ret )
> +            return ret;
>
>      PROGRESS(sci):
>          ret =3D sci_relinquish_resources(d);
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index 1ee1f1f6a7..f749f9ae10 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -37,6 +37,7 @@
>  #include <asm/arm64/sve.h>
>  #include <asm/cpufeature.h>
>  #include <asm/domain_build.h>
> +#include <asm/viommu.h>
>  #include <xen/event.h>
>
>  #include <xen/irq.h>
> @@ -1988,6 +1989,7 @@ void __init create_dom0(void)
>      dom0_cfg.arch.nr_spis =3D vgic_def_nr_spis();
>      dom0_cfg.arch.tee_type =3D tee_get_type();
>      dom0_cfg.max_vcpus =3D dom0_max_vcpus();
> +    dom0_cfg.arch.viommu_type =3D viommu_get_type();
>
>      if ( iommu_enabled )
>          dom0_cfg.flags |=3D XEN_DOMCTL_CDF_iommu;
> diff --git a/xen/arch/arm/include/asm/viommu.h b/xen/arch/arm/include/asm=
/viommu.h
> new file mode 100644
> index 0000000000..95f82d9cf5
> --- /dev/null
> +++ b/xen/arch/arm/include/asm/viommu.h
> @@ -0,0 +1,70 @@
> +/* SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-2-Clause) */
> +#ifndef __ARCH_ARM_VIOMMU_H__
> +#define __ARCH_ARM_VIOMMU_H__
> +
> +#include <xen/lib.h>
> +#include <xen/types.h>
> +#include <public/xen.h>
> +
> +struct viommu_ops {
> +    /*
> +     * Called during domain construction if toolstack requests to enable
> +     * vIOMMU support.
> +     */
> +    int (*domain_init)(struct domain *d);
> +
> +    /*
> +     * Called during domain destruction to free resources used by vIOMMU=
.
> +     */
> +    int (*relinquish_resources)(struct domain *d);
> +};
> +
> +struct viommu_desc {
> +    /* vIOMMU domains init/free operations described above. */
> +    const struct viommu_ops *ops;
> +
> +    /*
> +     * ID of vIOMMU. Corresponds to xen_arch_domainconfig.viommu_type.
> +     * Should be one of XEN_DOMCTL_CONFIG_VIOMMU_xxx
> +     */
> +    uint8_t viommu_type;
> +};
> +
> +#ifdef CONFIG_ARM_VIRTUAL_IOMMU
> +
> +int domain_viommu_init(struct domain *d, uint8_t viommu_type);
> +int viommu_relinquish_resources(struct domain *d);
> +uint8_t viommu_get_type(void);
> +
> +#else
> +
> +static inline uint8_t viommu_get_type(void)
> +{
> +    return XEN_DOMCTL_CONFIG_VIOMMU_NONE;
> +}
> +
> +static inline int domain_viommu_init(struct domain *d, uint8_t viommu_ty=
pe)
> +{
> +    if ( likely(viommu_type =3D=3D XEN_DOMCTL_CONFIG_VIOMMU_NONE) )
> +        return 0;
> +
> +    return -ENODEV;
> +}
> +
> +static inline int viommu_relinquish_resources(struct domain *d)
> +{
> +    return 0;
> +}
> +
> +#endif /* CONFIG_ARM_VIRTUAL_IOMMU */
> +
> +#endif /* __ARCH_ARM_VIOMMU_H__ */
> +
> +/*
> + * Local variables:
> + * mode: C
> + * c-file-style: "BSD"
> + * c-basic-offset: 4
> + * indent-tabs-mode: nil
> + * End:
> + */
> diff --git a/xen/drivers/passthrough/Kconfig b/xen/drivers/passthrough/Kc=
onfig
> index b413c33a4c..a92cfbea98 100644
> --- a/xen/drivers/passthrough/Kconfig
> +++ b/xen/drivers/passthrough/Kconfig
> @@ -35,6 +35,11 @@ config IPMMU_VMSA
>           (H3 ES3.0, M3-W+, etc) or Gen4 SoCs which IPMMU hardware suppor=
ts stage 2
>           translation table format and is able to use CPU's P2M table as =
is.
>
> +config ARM_VIRTUAL_IOMMU
> +       bool "Virtual IOMMU Support (UNSUPPORTED)" if UNSUPPORTED

Shouldn't this depend on HAS_PASSTHROUGH?

With CONFIG_MPU=3Dy, HAS_PASSTHROUGH is not selected, so
drivers/passthrough/ is not built. However, ARM_VIRTUAL_IOMMU
can still be enabled, which leads to linker errors.

Alternatively, would it make sense to add "if HAS_PASSTHROUGH"
before "if ARM" and close it at the end of the file?

Best regards,
Mykola

