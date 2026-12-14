Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70338606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SxiZx+49
Received: from list by lists.xenproject.org with outflank-mailman.1529615.1712381 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd1nr-0002gG-6b; Mon, 14 Dec 2026 08:53:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529615.1712381; Mon, 14 Dec 2026 08:53:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd1nr-0002g9-3v; Mon, 14 Dec 2026 08:53:03 +0000
Received: by outflank-mailman (input) for mailman id 1529615;
 Mon, 14 Dec 2026 08:53:01 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xd1np-0002g3-0m
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 08:53:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd1nn-00EBBn-Ul
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:52:59 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1fae68-e002-0a2a0a5209dd-0a2a4503c1e8-22
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:52:59 +0100
Received: from [209.85.167.53] (helo=mail-lf1-f53.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1fae6b-fae8-0a2a45030019-d155a735ed87-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:52:59 +0100
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-5be53e5fce1so4426554e87.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 00:52:59 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797238379; cv=none;
        d=google.com; s=arc-20260327;
        b=DD8a9sWL1j8DP8GYOB6kkb/plWUpl0FDiiz9IJmbm2GI0VKdUJwFx//dW9RTny6DWl
         jl8B3NXnh6Ldm0pddVtRBftbQbfH1iPyoJo0zxSvoSCSdKS/ey846OQLM5J71lMXayRi
         t3AnkYktjDFMTBpw81CueVj7Zvo5u++0bD3KFbbeF0j3VvcENhFhEOMsC5dPr+0a+fJY
         KVQo2tdo6IgMMTZvLrNRmuRKz/k3MDkNp6FbI8cOcofeSfIo4jwtMT43ftZZ82W0LGvD
         6cUTQakU1/20P5VEkGAVLdVLM61Pv6l/IUjEnPb7MH2hBCDIJ4G8LCqGrKGeOlZMTDmm
         3uMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qyQDTNBOF+P/XCFmStX0BBVVEHbViQ1yorS1PMW7VBk=;
        fh=ygdkZ+u3RZOUqvtD3LXUVICOJiL56BYa7avZ7HnCtxQ=;
        b=K5kh7j8vmwdhxKhFJE6D0leB7QVs80wi4m8xpKGQAGVtBauy6D82tH54VTwROcN8a+
         Nr0SMEztVQNPqnQvKAb6TjVqmk9luoXJcbpsxSCulYydUJ+OyCkhwb4Qa3P1CprBgA5d
         9xelyAihAOaul53B4lB3m+NXHTWTi0+oH1FxsuegjJKuGNFdGLHkk7WVcE96qonobfTn
         xHOwoBZ/w1qYs1YjLhzWeYftiOVVq+UTeAYTH+K+gRj79clVmHe6qnPZVPPbp81AOZP0
         100d7kzDdK8QMeSvPU99Pc0RwLC8Lw4aE9W25FT3qdMARz7Lq1Qy191y7ICXC/uvBHqJ
         sbsA==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238379; x=1797843179; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qyQDTNBOF+P/XCFmStX0BBVVEHbViQ1yorS1PMW7VBk=;
        b=SxiZx+49EgIcADe9hLqJ1XhTPAxwi5KZf0LXhsPUeKdx4jyFcJbzr6DxupZHU1zrcq
         tiXP6m5DPctalQUKoKNzDI660lv5Aj9KjDIXg1MKcIoXgFKiEbRTdM3k2/O/+ThH1V5S
         cdawSQNbRNzufWrpYFzuRCOXXu2NT42/HKfvbYTVPOLg/NxX4fofBMyNjwfE0SiPaIMm
         nat41qyANkstYSlp1pBojSIyiKgRAOfVV/KIgCtMwxAy7+2t4SLz5FZ8El+nT+pCqIE2
         fGcaHb1iiD6IK8dkJA2KLYvsCC4y1lbmnE7N8ct7f7WSPv0t7qtA4kOedGH3EpHtymBn
         KqgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238379; x=1797843179;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyQDTNBOF+P/XCFmStX0BBVVEHbViQ1yorS1PMW7VBk=;
        b=rGCaOWqYnt4ok8dw+EvnFwvaFUPSmnhsvK6ANI12KMBpI/GNl2x2plG4o7V99mLL4M
         UI0WhR8JbF5KDJ1p+atRkwHaPWoydKPDeFRNVZQ2WpePJLptsuS7l9Xd1TUVifGrJp97
         4TjF8XTlsGYwDwkh4ZtfdJ+KuCB3W9odL0TiyXLKhN8uG4m8EcKZL9QwIevLgtNV3Oxp
         mR6BqDJs8O+tV7KBe9xgOYneXlNhFJhXGtoo7+snlvrejmcL/0VCU+Djx0EDJhXDVuFj
         xtCpOX0RDSnboQYK79NoGSjGlhURCJ6BfyNv8DI+8F8rh5QAEnXxm7lNCy1bY8IAf3i1
         LIYg==
X-Gm-Message-State: AB4q+uGiyQ4LjwQyGY/ud9Rs41yArbndrC84HUXTdbew5b9VGXWKYtXU
	z+DaWCr6c2ohXy+IhJyR1WlrwySxW/sYW/meaZNjKYyTn55E3rr8/pky76cx0qv/DQ6cuo+kG7Y
	PXKAJ2a3tIWa71u6NbnfZ6DUqQmxDe6I=
X-Gm-Gg: AZFdTZdsNaOpsB0iS22uyRm56QNWtCZC6JRNbFxhgZLFy4H+U4lR5RvXi8Ks/sstzga
	Rzrjq8L4cpGf/rCsPX1j/oqkbG2Roi0qsT5qpPZYSIoQkXDQp6JgghfTsaj6cwQWXpQfC2TmntQ
	VPdcAnnLPFhuBiBWUNuYqHpFK5oQF/YYbgEO6QJzuiquoPbUBa1/Mll8nBcVSmGBI8baHiuAhis
	PQmFmddfmfcu+la2SEDYickW7xSt59yvKas/GAgVIQYKz2kkYiZU2MVlas9oiwq6J2TGW7m91Q7
	sTagaEzThOZD7oH6BVcNFGU7RY+Snmm//aO6JUU5zBJKwI17tXKfUC8BFIuJuIoQNv/LHGi5VM7
	tNZiEWmSy9IZcDT/h33F8e0zeFka7nY5bbI/n3Wc=
X-Received: by 2002:a05:6512:33d2:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c518921ed8mr1355938e87.28.1797238378666; Mon, 14 Dec 2026
 00:52:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <4f7bd0e5cbe5e46f3ba12a7276ca9a49635d6b95.1793726692.git.milan_djokic@epam.com>
In-Reply-To: <4f7bd0e5cbe5e46f3ba12a7276ca9a49635d6b95.1793726692.git.milan_djokic@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 10:52:47 +0200
X-Gm-Features: Aa3M54rYqQk2Iri2CQndnybTHjBlT-sQvh5fMauMnE8mF9xYJkZPU7jUdkTBl78
Message-ID: <CAGeoDV_Pe+mm0yJMtXHgfVjDg-_0YkoytrM3yQc7W=nu_qk6Xw@mail.gmail.com>
Subject: Re: [PATCH v5 08/22] xen/arm: vsmmuv3: Add support for registers emulation
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul Singh <rahul.singh@arm.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-33051d/1797238379-758824E9-69F52F03/0/0
X-purgate-type: clean
X-purgate-size: 16517
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 3, 2026 at 7:30=E2=80=AFPM Milan Djokic <milan_djokic@epam.com>=
 wrote:
>
> From: Rahul Singh <rahul.singh@arm.com>
>
> Add initial support for various emulated registers for virtual SMMUv3
> for guests and also add support for virtual cmdq and eventq.
>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> ---
>  xen/drivers/passthrough/arm/vsmmu-v3.c | 573 ++++++++++++++++++++++++-
>  1 file changed, 571 insertions(+), 2 deletions(-)
>
> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthr=
ough/arm/vsmmu-v3.c
> index e3ef68d193..070fe7af79 100644
> --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
> @@ -1,31 +1,589 @@
>  /* SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-2-Clause) */
>
> +/*
> + * IOMMU stage-1 emulation for ARM SMMUv3.
> + *
> + * TODO: Using ARM generic implementer/product/variant to avoid activati=
ng
> + * errata workarounds in the guest driver due to emulation layer.
> + * This needs to be fully handled in the future.
> + */
> +
>  #include <xen/param.h>
>  #include <xen/sched.h>
>  #include <xen/domain-layout.h>
>  #include <asm/mmio.h>
> +#include <asm/vgic-emul.h>
>  #include <asm/viommu.h>
> +#include <asm/vreg.h>
>
>  #include "smmu-v3.h"
>  #include "vsmmu-v3.h"
>
> +/* Register Definition */
> +#define ARM_SMMU_IDR2       0x8
> +#define ARM_SMMU_IDR3       0xc
> +#define ARM_SMMU_IDR4       0x10
> +#define IDR0_TERM_MODEL     (1 << 26)
> +#define IDR3_RIL            (1 << 10)
> +/* Only CMDQ, EVENTQ and SMMUEN supported */
> +#define CR0_RESERVED        0xFFFFFFF2U
> +/* TODO: Right now only 16-bit SID size is supported */
> +#define SMMU_IDR1_SIDSIZE   16
> +/* The CMDQ/EVTQ sizes are currently set to the architectural maximum. *=
/
> +#define SMMU_CMDQS          19
> +#define SMMU_EVTQS          19
> +#define DWORDS_BYTES        8
> +
> +/* virtual smmu queue */
> +struct arm_vsmmu_queue {
> +    uint64_t    q_base; /* base register */
> +    uint32_t    prod;
> +    uint32_t    cons;
> +    uint8_t     ent_size;
> +    uint8_t     max_n_shift;
> +};
> +
>  struct virt_smmu {
>      struct      domain *d;
>      struct      list_head viommu_list;
>      uint32_t    features;
> +    paddr_t     addr;
> +    uint32_t    cr[3];
> +    uint32_t    cr0ack;
> +    uint32_t    gerror;
> +    uint32_t    gerrorn;
> +    uint32_t    strtab_base_cfg;
> +    uint64_t    strtab_base;
> +    uint32_t    irq_ctrl;
> +    uint64_t    gerror_irq_cfg0;
> +    uint64_t    evtq_irq_cfg0;
> +    struct      arm_vsmmu_queue evtq, cmdq;
> +    spinlock_t  cmd_queue_lock;
> +    spinlock_t  evt_queue_lock;
> +    spinlock_t  gerror_lock;
> +    spinlock_t  cr0_lock;
> +    spinlock_t  cr1_lock;
> +    spinlock_t  cr2_lock;
> +    spinlock_t  strtab_cfg_lock;
> +    spinlock_t  irq_cfg_lock;
>  };
>
> +/* Helper functions */
> +static inline bool smmu_get_smmu_enabled(struct virt_smmu *smmu)
> +{
> +    bool enabled;
> +
> +    spin_lock(&smmu->cr0_lock);
> +    enabled =3D FIELD_GET(CR0_SMMUEN, smmu->cr[0]);
> +    spin_unlock(&smmu->cr0_lock);
> +
> +    return enabled;
> +}
> +
> +static inline bool smmu_get_cmdq_enabled(struct virt_smmu *smmu)
> +{
> +    bool enabled;
> +
> +    spin_lock(&smmu->cr0_lock);
> +    enabled =3D FIELD_GET(CR0_CMDQEN, smmu->cr[0]);
> +    spin_unlock(&smmu->cr0_lock);
> +
> +    return enabled;
> +}
> +
> +static inline bool smmu_get_evtq_enabled(struct virt_smmu *smmu)
> +{
> +    bool enabled;
> +
> +    spin_lock(&smmu->cr0_lock);
> +    enabled =3D FIELD_GET(CR0_EVTQEN, smmu->cr[0]);
> +    spin_unlock(&smmu->cr0_lock);
> +
> +    return enabled;
> +}
> +
>  static int vsmmuv3_mmio_write(struct vcpu *v, mmio_info_t *info,
>                                register_t r, void *priv)
>  {
> -    BUG_ON("unimplemented");
> +    struct virt_smmu *smmu =3D priv;
> +    uint64_t reg;
> +    uint32_t reg32;
> +    struct hsr_dabt dabt =3D info->dabt;
> +    uint64_t offset =3D info->gpa - smmu->addr;
> +
> +    if ( offset & 0x10000 )
> +    {
> +        /* page 1 */
> +        switch ( info->gpa & 0xffff )
> +        {
> +        case VREG32(ARM_SMMU_EVTQ_PROD):
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            /*  Write allowed only when SMMU_CR0.EVTQEN =3D=3D 0 */
> +            if ( smmu_get_evtq_enabled(smmu) )
> +                break;
> +            spin_lock(&smmu->evt_queue_lock);
> +            reg32 =3D smmu->evtq.prod;
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->evtq.prod =3D reg32;
> +            spin_unlock(&smmu->evt_queue_lock);
> +            break;
> +        case VREG32(ARM_SMMU_EVTQ_CONS):
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            spin_lock(&smmu->evt_queue_lock);
> +            reg32 =3D smmu->evtq.cons;
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->evtq.cons =3D reg32;
> +            spin_unlock(&smmu->evt_queue_lock);
> +            break;
> +        default:
> +            printk(XENLOG_G_ERR
> +                "%pd: vSMMUv3: unhandled write r%d offset %"PRIpaddr"\n"=
,
> +                v->domain, info->dabt.reg, (unsigned long)info->gpa & 0x=
ffff);
> +            return IO_HANDLED;
> +        }
> +    }
> +    else
> +    {
> +        /* page 0 */
> +        switch ( info->gpa & 0xffff )
> +        {
> +        case VREG32(ARM_SMMU_CR0):
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            spin_lock(&smmu->cr0_lock);
> +            reg32 =3D smmu->cr[0];
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->cr[0] =3D reg32;
> +            smmu->cr0ack =3D reg32 & ~CR0_RESERVED;

Do we need to synchronize this with arm_vsmmu_write_evtq()?

Events can be forwarded from a Xen tasklet, independently
of guest command processing.

How do we make sure that an ongoing event queue write has
finished before clearing EVENTQEN in CR0ACK?

See Arm IHI 0070 H.a, section 6.3.9.4.


How do we handle disabling the virtual SMMU?

I couldn't find any emulation of GBPA. What happens to the
physical STEs when the guest clears CR0.SMMUEN?

Shouldn't new transactions bypass guest Stage 1 or be aborted,
depending on GBPA.ABORT, once CR0ACK.SMMUEN is clear?

See Arm IHI 0070 H.a, sections 6.3.9.6 and 6.3.15.


> +            spin_unlock(&smmu->cr0_lock);
> +            break;
> +
> +        case VREG32(ARM_SMMU_CR1):
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            spin_lock(&smmu->cr1_lock);
> +            reg32 =3D smmu->cr[1];
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->cr[1] =3D reg32;
> +            spin_unlock(&smmu->cr1_lock);
> +            break;
> +
> +        case VREG32(ARM_SMMU_CR2):
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;

Could you please ignore writes to CR2 once CR0ACK.SMMUEN is set?
Arm IHI 0070 H.a, section 6.3.12, says CR2 is read-only at this point.

> +            spin_lock(&smmu->cr2_lock);
> +            reg32 =3D smmu->cr[2];
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->cr[2] =3D reg32;
> +            spin_unlock(&smmu->cr2_lock);
> +            break;
> +
> +        case VREG64(ARM_SMMU_STRTAB_BASE):
> +            /*  Must only be written when SMMU_CR0.SMMUEN =3D=3D 0, othe=
rwise ignore */
> +            if ( smmu_get_smmu_enabled(smmu) )
> +                break;
> +            if ( dabt.size !=3D DABT_DOUBLE_WORD && dabt.size !=3D DABT_=
WORD )
> +                goto bad_width;
> +            spin_lock(&smmu->strtab_cfg_lock);
> +            reg =3D smmu->strtab_base;
> +            vreg_reg64_update(&reg, r, info);
> +            smmu->strtab_base =3D reg;
> +            spin_unlock(&smmu->strtab_cfg_lock);
> +            break;
> +
> +        case VREG32(ARM_SMMU_STRTAB_BASE_CFG):
> +            /*  Must only be written when SMMU_CR0.SMMUEN =3D=3D 0, othe=
rwise ignore */
> +            if ( smmu_get_smmu_enabled(smmu) )
> +                break;
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            spin_lock(&smmu->strtab_cfg_lock);
> +            reg32 =3D smmu->strtab_base_cfg;
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->strtab_base_cfg =3D reg32;
> +            spin_unlock(&smmu->strtab_cfg_lock);
> +            break;
> +
> +        case VREG64(ARM_SMMU_CMDQ_BASE):
> +            /*  Must only be written when SMMU_CR0.CMDQEN =3D=3D 0, othe=
rwise ignore */
> +            if ( smmu_get_cmdq_enabled(smmu) )
> +                break;
> +            if ( dabt.size !=3D DABT_DOUBLE_WORD && dabt.size !=3D DABT_=
WORD )
> +                goto bad_width;
> +            spin_lock(&smmu->cmd_queue_lock);
> +            reg =3D smmu->cmdq.q_base;
> +            vreg_reg64_update(&reg, r, info);
> +            smmu->cmdq.q_base =3D reg;
> +            smmu->cmdq.max_n_shift =3D FIELD_GET(Q_BASE_LOG2SIZE, smmu->=
cmdq.q_base);
> +            if ( smmu->cmdq.max_n_shift > SMMU_CMDQS )
> +                smmu->cmdq.max_n_shift =3D SMMU_CMDQS;
> +            spin_unlock(&smmu->cmd_queue_lock);
> +            break;
> +
> +        case VREG32(ARM_SMMU_CMDQ_PROD):
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            spin_lock(&smmu->cmd_queue_lock);
> +            reg32 =3D smmu->cmdq.prod;
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->cmdq.prod =3D reg32;
> +            spin_unlock(&smmu->cmd_queue_lock);
> +            break;
> +
> +        case VREG32(ARM_SMMU_CMDQ_CONS):
> +            /*  Must only be written when SMMU_CR0.CMDQEN =3D=3D 0, othe=
rwise ignore */
> +            if ( smmu_get_cmdq_enabled(smmu) )
> +                break;
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            spin_lock(&smmu->cmd_queue_lock);
> +            reg32 =3D smmu->cmdq.cons;
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->cmdq.cons =3D reg32;
> +            spin_unlock(&smmu->cmd_queue_lock);
> +            break;
> +
> +        case VREG64(ARM_SMMU_EVTQ_BASE):
> +            /*  Must only be written when SMMU_CR0.EVTQEN =3D=3D 0, othe=
rwise ignore */
> +            if ( smmu_get_evtq_enabled(smmu) )
> +                break;
> +            if ( dabt.size !=3D DABT_DOUBLE_WORD && dabt.size !=3D DABT_=
WORD )
> +                goto bad_width;
> +            spin_lock(&smmu->evt_queue_lock);
> +            reg =3D smmu->evtq.q_base;
> +            vreg_reg64_update(&reg, r, info);
> +            smmu->evtq.q_base =3D reg;
> +            smmu->evtq.max_n_shift =3D FIELD_GET(Q_BASE_LOG2SIZE, smmu->=
evtq.q_base);
> +            if ( smmu->evtq.max_n_shift > SMMU_EVTQS )
> +                smmu->evtq.max_n_shift =3D SMMU_EVTQS;
> +            spin_unlock(&smmu->evt_queue_lock);
> +            break;
> +
> +        case VREG32(ARM_SMMU_IRQ_CTRL):
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            spin_lock(&smmu->irq_cfg_lock);
> +            reg32 =3D smmu->irq_ctrl;
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->irq_ctrl =3D reg32;
> +            spin_unlock(&smmu->irq_cfg_lock);
> +            break;
> +
> +        case VREG64(ARM_SMMU_GERROR_IRQ_CFG0):
> +            if ( dabt.size !=3D DABT_DOUBLE_WORD && dabt.size !=3D DABT_=
WORD )
> +                goto bad_width;
> +            spin_lock(&smmu->irq_cfg_lock);
> +            reg =3D smmu->gerror_irq_cfg0;
> +            vreg_reg64_update(&reg, r, info);
> +            smmu->gerror_irq_cfg0 =3D reg;
> +            spin_unlock(&smmu->irq_cfg_lock);
> +            break;
> +
> +        case VREG64(ARM_SMMU_EVTQ_IRQ_CFG0):
> +            if ( dabt.size !=3D DABT_DOUBLE_WORD && dabt.size !=3D DABT_=
WORD )
> +                goto bad_width;
> +            spin_lock(&smmu->irq_cfg_lock);
> +            reg =3D smmu->evtq_irq_cfg0;
> +            vreg_reg64_update(&reg, r, info);
> +            smmu->evtq_irq_cfg0 =3D reg;
> +            spin_unlock(&smmu->irq_cfg_lock);
> +            break;
> +
> +        case VREG32(ARM_SMMU_GERRORN):
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            spin_lock(&smmu->gerror_lock);
> +            reg32 =3D smmu->gerrorn;
> +            vreg_reg32_update(&reg32, r, info);
> +            smmu->gerrorn =3D reg32;
> +            spin_unlock(&smmu->gerror_lock);
> +            break;
> +
> +        default:
> +            printk(XENLOG_G_ERR
> +                "%pd: vSMMUv3: unhandled write r%d offset %"PRIpaddr"\n"=
,
> +                v->domain, info->dabt.reg, (unsigned long)info->gpa & 0x=
ffff);
> +            return IO_HANDLED;
> +        }
> +    }
> +
> +    return IO_HANDLED;
> +
> + bad_width:
> +    gprintk(XENLOG_G_ERR,
> +            "%pd: vSMMUv3: bad write width %d r%d offset %"PRIpaddr"\n",
> +            v->domain, dabt.size, dabt.reg, info->gpa & 0xffff);
>      return IO_HANDLED;
>  }
>
>  static int vsmmuv3_mmio_read(struct vcpu *v, mmio_info_t *info,
>                               register_t *r, void *priv)
>  {
> -    BUG_ON("unimplemented");
> +    struct virt_smmu *smmu =3D priv;
> +    uint64_t reg;
> +    struct hsr_dabt dabt =3D info->dabt;
> +    uint64_t offset =3D info->gpa - smmu->addr;
> +
> +    if ( offset & 0x10000 )
> +    {
> +        /* page 1 */
> +        switch ( info->gpa & 0xffff )
> +        {
> +            case VREG32(ARM_SMMU_EVTQ_PROD):
> +                if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +                spin_lock(&smmu->evt_queue_lock);
> +                *r =3D vreg_reg32_extract(smmu->evtq.prod, info);
> +                spin_unlock(&smmu->evt_queue_lock);
> +                break;
> +
> +            case VREG32(ARM_SMMU_EVTQ_CONS):
> +                if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +                spin_lock(&smmu->evt_queue_lock);
> +                *r =3D vreg_reg32_extract(smmu->evtq.cons, info);
> +                spin_unlock(&smmu->evt_queue_lock);
> +                break;
> +
> +            default:
> +                printk(XENLOG_G_ERR
> +                    "%pd: vSMMUv3: unhandled read r%d offset %"PRIpaddr"=
\n",
> +                    v->domain, info->dabt.reg, (unsigned long)info->gpa =
& 0xffff);
> +                return IO_HANDLED;
> +        }
> +    }
> +    else
> +    {
> +        /* page 0 */
> +        switch ( info->gpa & 0xffff )
> +        {
> +        case VREG32(ARM_SMMU_IDR0):
> +            if ( dabt.size !=3D DABT_WORD ) goto bad_width;
> +            /*
> +             * Emulated SMMU capabilities.
> +             *
> +             * Some architectural capabilities are currently not impleme=
nted
> +             * by the stage-1 emulation layer or underlying Xen SMMU sup=
port,
> +             * therefore they are not advertised atm even if supported b=
y the HW
> +             */
> +            reg  =3D FIELD_PREP(IDR0_S1P, 1) |
> +                /*
> +                 * TODO: Coherent access not supported by the emulation =
atm.
> +                 * Guest must perform explicit cache clean
> +                 */
> +                FIELD_PREP(IDR0_COHACC, 0) |
> +                /* Transaction stall on fault not implemented */
> +                FIELD_PREP(IDR0_STALL_MODEL, 1) |
> +                /* Terminating a transaction with RAZ/WI behavior not im=
plemented */
> +                FIELD_PREP(IDR0_TERM_MODEL, 1);
> +
> +            /* HW reflected capabilities */
> +            reg |=3D FIELD_PREP(IDR0_ST_LVL,
> +                            smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB =
?
> +                            1 : 0);

Since Xen walks the guest stream table in software, do we really need
to depend on physical SMMU support for two-level stream tables?

We always advertise SIDSIZE =3D 16, and according to Arm IHI 0070 H.a,
section 6.3.2, ST_LEVEL must be non-zero if SIDSIZE >=3D 7.

Could we always advertise two-level stream table support here?

Best regards,
Mykola

