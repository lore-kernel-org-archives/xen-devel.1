Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982F2606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdN24QZm
Received: from list by lists.xenproject.org with outflank-mailman.1517809.1706526 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xakq4-0005YT-Vo; Tue, 08 Dec 2026 02:21:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517809.1706526; Tue, 08 Dec 2026 02:21:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xakq4-0005YM-Rt; Tue, 08 Dec 2026 02:21:56 +0000
Received: by outflank-mailman (input) for mailman id 1517809;
 Tue, 08 Dec 2026 02:21:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xakq3-0005YG-S6
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 02:21:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xakq2-00Aa8V-Eg
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:21:54 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1769c2-e002-0a2a0a5209dd-0a2a450cd406-0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:21:54 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1769c1-f479-0a2a450c0019-ac6904fecc5e-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 03:21:54 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B8C1605CB;
 Tue,  8 Dec 2026 02:21:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2D11F0092B;
 Tue,  8 Dec 2026 02:21:50 +0000 (UTC)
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
	s=k20260515; t=1796696512;
	bh=C1hx7qyzRdSUR3zjuZvQRY0nOUaxp296BYmPMJezAN8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZdN24QZm7LveVX6A2FuV9RfAXlsnKuxQc/uEpJg4dS8zUfjCBfeX1cDKBlL5+yBp6
	 C4KXtrT9YVLHRyM2hQkZIaRC6Q4lNE3tLyAATWrZUkcfpQOLbTueMvXi6z839TwSku
	 PCPSbmRREglvBSEiM81/aWvEGaQMd3gXakNkZNykluqwmbZzm22AnRal5biqnIjVP1
	 ol5psy2ZcMNBtjKDIhWznbBQYoZosdPYbyHMOy+xGgkNnORgaMsjE1O/kcOFMgS6Jm
	 UlL39VzUGTAvSO1CahZc1qFe5MJGQWVUSFX8KLDs6An+2eWbKVTtyZWY61H60YAQZi
	 ya/cp8uP2iaWg==
Date: Mon, 7 Dec 2026 18:21:50 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Jan Beulich <jbeulich@suse.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Teddy Astie <teddy.astie@vates.tech>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v2] x86/vLAPIC: only accept interrupts on enabled
 LAPICs
In-Reply-To: <0692b458-1b58-4a5f-9672-0181deb72730@suse.com>
Message-ID: <b94af78c-eeec-b194-3d4e-234c2f7ce0ab@kernel.org>
References: <0692b458-1b58-4a5f-9672-0181deb72730@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1777861609-1796696511=:156362"
X-purgate-ID: tlsNG-d25034/1796696514-770D9A5B-040CA6A8/0/0
X-purgate-type: clean
X-purgate-size: 11308
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1777861609-1796696511=:156362
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 1 Dec 2026, Jan Beulich wrote:
> In hardware-disabled mode the APIC behaves as if absent altogether. In
> software-disabled mode it only accepts INIT, NMI, SMI, and SIPI.
> 
> Integrate the enabled checking into vlapic_match_dest(), requiring the
> delivery mode to be passed in. This way (for vlapic_lowest_prio() and
> vioapic_deliver()) the cheaper check also is done first.
> 
> Modernize a few involved types at the same time.
> 
> Fixes: 7429bfd50dd7 ("This patch provide local APIC support for vmx guest")
> Fixes: e03ad58f0b8c ("x86 hvm: Clean up vlapic/vioapic/vmsi delivery")
> Fixes: d75c52c50c4b ("iommu: Fix pirq conflict issue when guest adopts per-cpu vector")
> Fixes: 023e3bc72dc3 ("x86: Make assigned devices' interrupts delivery to right vcpu")
> Fixes: 7242e0dc2c6c ("hvm: Improve APIC INIT/SIPI emulation, fixing it for call paths other than x86_emulate()")
> Fixes: 35a1caf8b6b5 ("pass-through: update IRTE according to guest interrupt config changes")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> What correct (or maybe merely "best") behavior is in _hvm_dpci_msi_eoi()
> isn't quite clear to me: SDM section "Local APIC State After It Has Been
> Software Disabled" doesn't cover the EOI register's behavior in that mode.
> Nor does APM's "Local APIC Enable" section. Do we perhaps need a fake
> APIC_DM_EOI mode which would then also only check HW-disabled?

I lean towards the APIC_DM_EOI mode idea, or keeping the old match for
EOI. It can be a follow-up. 


> ---
> v2: Add missing "break" in vlapic_match_dest() and use vlapic_disabled()
>     there. Re-base.
> 
> --- a/xen/arch/x86/hvm/vioapic.c
> +++ b/xen/arch/x86/hvm/vioapic.c
> @@ -438,9 +438,8 @@ static void vioapic_deliver(struct hvm_v
>  
>          /* Force to pick vCPU 0 if part of the destination list */
>          if ( (irq == hvm_isa_irq_to_gsi(0)) && pt_active(&d->arch.vpit.pt0) &&
> -             vlapic_match_dest(lapic0, NULL, 0, dest, dest_mode) &&
> -             /* Mimic the vlapic_enabled check found in vlapic_lowest_prio. */
> -             vlapic_enabled(lapic0) )
> +             vlapic_match_dest(lapic0, NULL, 0, dest, dest_mode,
> +                               APIC_DM_LOWEST) )
>              target = lapic0;
>          else
>  #endif
> @@ -463,8 +462,8 @@ static void vioapic_deliver(struct hvm_v
>          {
>              struct vlapic *vlapic = vcpu_vlapic(v);
>  
> -            if ( vlapic_enabled(vlapic) &&
> -                 vlapic_match_dest(vlapic, NULL, 0, dest, dest_mode) )
> +            if ( vlapic_match_dest(vlapic, NULL, 0, dest, dest_mode,
> +                                   APIC_DM_FIXED) )
>                  ioapic_inj_irq(vioapic, vlapic, vector, trig_mode,
>                                 delivery_mode);
>          }
> @@ -473,8 +472,8 @@ static void vioapic_deliver(struct hvm_v
>      case dest_NMI:
>      {
>          for_each_vcpu ( d, v )
> -            if ( vlapic_match_dest(vcpu_vlapic(v), NULL,
> -                                   0, dest, dest_mode) &&
> +            if ( vlapic_match_dest(vcpu_vlapic(v), NULL, 0, dest, dest_mode,
> +                                   APIC_DM_NMI) &&
>                   !test_and_set_bool(v->arch.nmi_state.pending) )
>                  vcpu_kick(v);
>          break;
> --- a/xen/arch/x86/hvm/vlapic.c
> +++ b/xen/arch/x86/hvm/vlapic.c
> @@ -238,12 +238,29 @@ static bool vlapic_match_logical_addr(co
>  
>  bool vlapic_match_dest(
>      const struct vlapic *target, const struct vlapic *source,
> -    int short_hand, uint32_t dest, bool dest_mode)
> +    unsigned int short_hand, uint32_t dest, bool dest_mode, unsigned int dm)
>  {
>      HVM_DBG_LOG(DBG_LEVEL_VLAPIC, "target %p, source %p, dest %#x, "
>                  "dest_mode %#x, short_hand %#x",
>                  target, source, dest, dest_mode, short_hand);
>  
> +    switch ( dm )
> +    {
> +    default:
> +        if ( vlapic_disabled(target) )
> +            return false;
> +        break;
> +
> +    case APIC_DM_SMI:
> +    case APIC_DM_REMRD:
> +    case APIC_DM_NMI:
> +    case APIC_DM_INIT:
> +    case APIC_DM_STARTUP:
> +        if ( vlapic_hw_disabled(target) )
> +            return false;
> +        break;
> +    }
> +
>      switch ( short_hand )
>      {
>      case APIC_DEST_NOSHORT:
> @@ -317,7 +333,8 @@ static void cf_check vlapic_init_sipi_ac
>      struct vcpu *origin = data;
>      uint32_t icr = vcpu_vlapic(origin)->init_sipi.icr;
>      uint32_t dest = vcpu_vlapic(origin)->init_sipi.dest;
> -    uint32_t short_hand = icr & APIC_SHORT_MASK;
> +    unsigned int short_hand = icr & APIC_SHORT_MASK;
> +    unsigned int dm = icr & APIC_DM_MASK;
>      bool dest_mode = icr & APIC_DEST_MASK;
>      struct vcpu *v;
>  
> @@ -327,7 +344,7 @@ static void cf_check vlapic_init_sipi_ac
>      for_each_vcpu ( origin->domain, v )
>      {
>          if ( vlapic_match_dest(vcpu_vlapic(v), vcpu_vlapic(origin),
> -                               short_hand, dest, dest_mode) )
> +                               short_hand, dest, dest_mode, dm) )
>              vlapic_init_sipi_one(v, icr);
>      }
>  
> @@ -399,8 +416,8 @@ struct vlapic *vlapic_lowest_prio(
>      do {
>          v = v->next_in_list ? : d->vcpu[0];
>          vlapic = vcpu_vlapic(v);
> -        if ( vlapic_match_dest(vlapic, source, short_hand, dest, dest_mode) &&
> -             vlapic_enabled(vlapic) &&
> +        if ( vlapic_match_dest(vlapic, source, short_hand, dest, dest_mode,
> +                               APIC_DM_LOWEST) &&
>               ((ppr = vlapic_get_ppr(vlapic)) < target_ppr) )
>          {
>              target = vlapic;
> @@ -498,13 +515,14 @@ void vlapic_ipi(
>  {
>      unsigned int dest;
>      unsigned int short_hand = icr_low & APIC_SHORT_MASK;
> +    unsigned int dm = icr_low & APIC_DM_MASK;
>      bool dest_mode = icr_low & APIC_DEST_MASK;
>  
>      HVM_DBG_LOG(DBG_LEVEL_VLAPIC, "icr = 0x%08x:%08x", icr_high, icr_low);
>  
>      dest = _VLAPIC_ID(vlapic, icr_high);
>  
> -    switch ( icr_low & APIC_DM_MASK )
> +    switch ( dm )
>      {
>      case APIC_DM_INIT:
>      case APIC_DM_STARTUP:
> @@ -546,7 +564,7 @@ void vlapic_ipi(
>          for_each_vcpu ( vlapic_domain(vlapic), v )
>          {
>              if ( vlapic_match_dest(vcpu_vlapic(v), vlapic,
> -                                   short_hand, dest, dest_mode) )
> +                                   short_hand, dest, dest_mode, dm) )
>                  vlapic_accept_irq(v, icr_low);
>          }
>          if ( batch )
> --- a/xen/arch/x86/hvm/vmsi.c
> +++ b/xen/arch/x86/hvm/vmsi.c
> @@ -89,8 +89,8 @@ int vmsi_deliver(
>          for_each_vcpu ( d, v )
>          {
>              target = vcpu_vlapic(v);
> -            if ( vlapic_enabled(target) &&
> -                 vlapic_match_dest(target, NULL, 0, dest, dest_mode) )
> +            if ( vlapic_match_dest(target, NULL, 0, dest, dest_mode,
> +                                   MASK_INSR(delivery_mode, APIC_DM_MASK)) )
>                  vmsi_inj_irq(target, vector, trig_mode, delivery_mode);
>          }
>          break;
> @@ -125,7 +125,8 @@ void vmsi_deliver_pirq(struct domain *d,
>  }
>  
>  /* Return value, -1 : multi-dests, non-negative value: dest_vcpu_id */
> -int hvm_girq_dest_2_vcpu_id(struct domain *d, uint8_t dest, uint8_t dest_mode)
> +int hvm_girq_dest_2_vcpu_id(struct domain *d, unsigned int dest, bool dest_mode,
> +                            unsigned int delivery_mode)
>  {
>      int dest_vcpu_id = -1, w = 0;
>      struct vcpu *v;
> @@ -135,7 +136,8 @@ int hvm_girq_dest_2_vcpu_id(struct domai
>   
>      for_each_vcpu ( d, v )
>      {
> -        if ( vlapic_match_dest(vcpu_vlapic(v), NULL, 0, dest, dest_mode) ) 
> +        if ( vlapic_match_dest(vcpu_vlapic(v), NULL, 0, dest, dest_mode,
> +                               MASK_INSR(delivery_mode, APIC_DM_MASK)) )
>          {
>              w++;
>              dest_vcpu_id = v->vcpu_id;
> --- a/xen/arch/x86/include/asm/hvm/hvm.h
> +++ b/xen/arch/x86/include/asm/hvm/hvm.h
> @@ -299,7 +299,8 @@ int vmsi_deliver(
>      uint8_t delivery_mode, uint8_t trig_mode);
>  struct hvm_pirq_dpci;
>  void vmsi_deliver_pirq(struct domain *d, const struct hvm_pirq_dpci *pirq_dpci);
> -int hvm_girq_dest_2_vcpu_id(struct domain *d, uint8_t dest, uint8_t dest_mode);
> +int hvm_girq_dest_2_vcpu_id(struct domain *d, unsigned int dest, bool dest_mode,
> +                            unsigned int delivery_mode);
>  
>  enum hvm_intblk
>  hvm_interrupt_blocked(struct vcpu *v, struct hvm_intack intack);
> --- a/xen/arch/x86/include/asm/hvm/vlapic.h
> +++ b/xen/arch/x86/include/asm/hvm/vlapic.h
> @@ -136,6 +136,6 @@ struct vlapic *vlapic_lowest_prio(
>  
>  bool vlapic_match_dest(
>      const struct vlapic *target, const struct vlapic *source,
> -    int short_hand, uint32_t dest, bool dest_mode);
> +    unsigned int short_hand, uint32_t dest, bool dest_mode, unsigned int dm);
>  
>  #endif /* __ASM_X86_HVM_VLAPIC_H__ */
> --- a/xen/drivers/passthrough/x86/hvm.c
> +++ b/xen/drivers/passthrough/x86/hvm.c
> @@ -191,7 +191,7 @@ static struct vcpu *vector_hashing_dest(
>      for_each_vcpu ( d, v )
>      {
>          if ( !vlapic_match_dest(vcpu_vlapic(v), NULL, APIC_DEST_NOSHORT,
> -                                dest_id, dest_mode) )
> +                                dest_id, dest_mode, APIC_DM_LOWEST) )
>              continue;
>  
>          __set_bit(v->vcpu_id, dest_vcpu_bitmap);
> @@ -371,7 +371,8 @@ int pt_irq_create_bind(
>          delivery_mode = MASK_EXTR(pirq_dpci->gmsi.gflags,
>                                    XEN_DOMCTL_VMSI_X86_DELIV_MASK);
>  
> -        dest_vcpu_id = hvm_girq_dest_2_vcpu_id(d, dest, dest_mode);
> +        dest_vcpu_id = hvm_girq_dest_2_vcpu_id(d, dest, dest_mode,
> +                                               delivery_mode);
>          pirq_dpci->gmsi.dest_vcpu_id = dest_vcpu_id;
>  
>          pirq_dpci->gmsi.posted = false;
> @@ -819,9 +820,11 @@ static int cf_check _hvm_dpci_msi_eoi(
>          unsigned int dest = MASK_EXTR(pirq_dpci->gmsi.gflags,
>                                        XEN_DOMCTL_VMSI_X86_DEST_ID_MASK);
>          bool dest_mode = pirq_dpci->gmsi.gflags & XEN_DOMCTL_VMSI_X86_DM_MASK;
> +        unsigned int dm = MASK_EXTR(pirq_dpci->gmsi.gflags,
> +                                    XEN_DOMCTL_VMSI_X86_DELIV_MASK);
>  
>          if ( vlapic_match_dest(vcpu_vlapic(current), NULL, 0, dest,
> -                               dest_mode) )
> +                               dest_mode, MASK_INSR(dm, APIC_DM_MASK)) )
>          {
>              __msi_pirq_eoi(pirq_dpci);
>              return 1;
> 
--8323329-1777861609-1796696511=:156362--

