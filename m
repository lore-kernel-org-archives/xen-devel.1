Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB7C606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kyd9K10P
Received: from list by lists.xenproject.org with outflank-mailman.1530877.1713453 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdDtq-0006z1-3N; Mon, 14 Dec 2026 21:48:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530877.1713453; Mon, 14 Dec 2026 21:48:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdDtp-0006ys-VA; Mon, 14 Dec 2026 21:48:01 +0000
Received: by outflank-mailman (input) for mailman id 1530877;
 Mon, 14 Dec 2026 21:48:01 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdDtp-0006yj-2F
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:48:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdDto-00GQJO-FR
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 22:48:00 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2063c1-2eae-0a2a0a5409dd-0a2a4507ecb0-38
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:48:00 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b20640e-b4ea-0a2a45070019-aceafc1fa59c-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:47:59 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 97EDD40549;
 Mon, 14 Dec 2026 21:47:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6951F00936;
 Mon, 14 Dec 2026 21:47:56 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284877;
	bh=Jn4OWacU8DDkiAKdq/o+//wLfSsgAz+AWK2arr5BtBc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Kyd9K10PyirReJstyDSY71axGTFvfyTI/UN+f/1rUCCg2nVoM+ejta9ROtGy6U+XM
	 GvaEyQKfr0AFsM4yCMr86RvkNg8pZMZjlqTWOaMZI8XwP0hBwxTS3UKy9yeBDoPBdQ
	 VgFfOQFlesi1xJgPiEvhV8woSvXsxsv0a+HAQ4ipnZTCMdNcbURAS41i6xoxiRnmf0
	 8k/fkDPqwE/86ab8IPymD96+IoBGHeeYftN0SJUOpuVwlBSrCaotaFnSF/iv9jeBiQ
	 odUskLa1/gqEaV1DBYjs6Rh8yZY2ZpOLAYh22m2aDy3iVMxHKYeMSI+MVVjnwa38VU
	 OGHaEfFDek8Aw==
Date: Mon, 14 Dec 2026 13:47:50 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: "Orzel, Michal" <michal.orzel@amd.com>
cc: Daisuke Nishimura <nishimura@valinux.co.jp>, 
    xen-devel@lists.xenproject.org, 
    Leonid Komarianskyi <leonid_komarianskyi@epam.com>, 
    Volodymyr Babchuk <volodymyr_babchuk@epam.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>
Subject: Re: [PATCH v2] xen/arm: Set MDCR_EL2.HPMN for domains with vPMU
 enabled
In-Reply-To: <07741b87-b805-4c45-8196-74afeabe5e77@amd.com>
Message-ID: <5261cb21-6c78-97ca-9304-0b3e43697c35@kernel.org>
References: <20261214150030.000023eb@valinux.co.jp> <20261214073829.2760644-1-nishimura@valinux.co.jp> <07741b87-b805-4c45-8196-74afeabe5e77@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1797284880-A6EDEAE4-BA9EC279/0/0
X-purgate-type: clean
X-purgate-size: 4268
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Orzel, Michal wrote:
> On 14-Dec-26 08:38, Daisuke Nishimura wrote:
> > From: Leonid Komarianskyi <leonid_komarianskyi@epam.com>
> > 
> > According to arm documentation
> > "When EL2 is implemented and enabled for the current
> >  Security state, reads of this field from EL1
> >  and EL0 return the value of MDCR_EL2.HPMN."
> > 
> > This field is PMCR_EL0.N.
> > 
> > To be able to use PMU counters from guest domain, the
> > counters should be read from pmcr_el0 register and saved
> It's not the counters but the counters number.
> 
> > to mdcr_el2.
> 
> Please also mention the failure effect i.e. a guest using vPMU sees no counters.
> 
> > 
> > Fixes: dbb948110a0e ("xen: Expose the PMU to the guests")
> > Signed-off-by: Leonid Komarianskyi <leonid_komarianskyi@epam.com>
> > Signed-off-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>
> > Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
> > Signed-off-by: Daisuke Nishimura <nishimura@valinux.co.jp>
> > ---
> > (cherry picked from commit 8711910a8f xen-troops, originally)
> > changes in v2:
> > - Simplified to read PMCR_EL0.N once on the boot CPU and drop the
> >   per-CPU minimum tracking, as suggested by Stefano. This also avoids
> >   PMCR_EL0 accesses on CPUs without PMU.
> > - Renamed to name MDCR_EL2.HPMN explicitly; added Fixes: tag.
> > ---
> >  xen/arch/arm/domain.c                 | 2 ++
> >  xen/arch/arm/include/asm/cpregs.h     | 1 +
> >  xen/arch/arm/include/asm/cpufeature.h | 3 +++
> >  xen/arch/arm/include/asm/processor.h  | 4 ++++
> >  xen/arch/arm/setup.c                  | 5 +++++
> >  5 files changed, 15 insertions(+)
> > 
> > diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
> > index 4c34f616e9..589dd48002 100644
> > --- a/xen/arch/arm/domain.c
> > +++ b/xen/arch/arm/domain.c
> > @@ -503,6 +503,8 @@ int arch_vcpu_create(struct vcpu *v)
> >      v->arch.mdcr_el2 = HDCR_TDRA | HDCR_TDOSA | HDCR_TDA;
> >      if ( !is_vpmu_domain(v->domain) )
> >          v->arch.mdcr_el2 |= HDCR_TPM | HDCR_TPMCR;
> > +    else
> > +        v->arch.mdcr_el2 |= pmu_num_cntrs; /* MDCR_EL2.HPMN, bits [4:0] */
> >  
> >      if ( (rc = vcpu_vgic_init(v)) != 0 )
> >          goto fail;
> > diff --git a/xen/arch/arm/include/asm/cpregs.h b/xen/arch/arm/include/asm/cpregs.h
> > index 7e559253d7..0c534be5bc 100644
> > --- a/xen/arch/arm/include/asm/cpregs.h
> > +++ b/xen/arch/arm/include/asm/cpregs.h
> > @@ -480,6 +480,7 @@
> >  #define MIDR_EL1                MIDR
> >  #define MPIDR_EL1               MPIDR
> >  #define PAR_EL1                 PAR
> > +#define PMCR_EL0                PMCR
> >  #define SCTLR_EL1               SCTLR
> >  #define SCTLR_EL2               HSCTLR
> >  #define TCR_EL1                 TTBCR
> > diff --git a/xen/arch/arm/include/asm/cpufeature.h b/xen/arch/arm/include/asm/cpufeature.h
> > index 1c5c6e022b..3fa535a8d0 100644
> > --- a/xen/arch/arm/include/asm/cpufeature.h
> > +++ b/xen/arch/arm/include/asm/cpufeature.h
> > @@ -466,6 +466,9 @@ struct cpuinfo_arm {
> >  
> >  extern struct cpuinfo_arm system_cpuinfo;
> >  
> > +/* Number of PMU event counters (PMCR_EL0.N) of the boot CPU. */
> > +extern unsigned int pmu_num_cntrs;
> > +
> >  extern void identify_cpu(struct cpuinfo_arm *c);
> >  
> >  #ifdef CONFIG_ARM_64
> > diff --git a/xen/arch/arm/include/asm/processor.h b/xen/arch/arm/include/asm/processor.h
> > index fe4125cd75..e5582f6678 100644
> > --- a/xen/arch/arm/include/asm/processor.h
> > +++ b/xen/arch/arm/include/asm/processor.h
> > @@ -446,6 +446,10 @@
> >  #define HDCR_TPM        (_AC(1,U)<<6)           /* Trap Performance Monitors accesses */
> >  #define HDCR_TPMCR      (_AC(1,U)<<5)           /* Trap PMCR accesses */
> >  
> > +/* PMCR_EL0/PMCR Number of event counters field, bits [15:11] */
> > +#define PMCR_N_SHIFT    11
> > +#define PMCR_N_MASK     0x1F
> If you define the mask like (_AC(0x1f,U) << 11), you can drop
> PMCR_N_SHIFT and use MASK_EXTR(READ_SYSREG(PMCR_EL0), PMCR_N_MASK) which reads
> more clearly and avoids extra macros.
> 
> With that:
> Reviewed-by: Michal Orzel <michal.orzel@amd.com>

Hi Michal, good ideas. I made all the changes you suggested on commit.

