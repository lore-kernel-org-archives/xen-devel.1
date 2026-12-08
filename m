Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7414606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=sHy76rvL
Received: from list by lists.xenproject.org with outflank-mailman.1518449.1707194 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaw3P-0007P7-6N; Tue, 08 Dec 2026 14:20:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518449.1707194; Tue, 08 Dec 2026 14:20:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaw3P-0007P0-3a; Tue, 08 Dec 2026 14:20:27 +0000
Received: by outflank-mailman (input) for mailman id 1518449;
 Tue, 08 Dec 2026 14:20:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25606e138000ad91@swg.vates.tech>)
 id 1xaw3N-0007Ou-Hr
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:20:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaw3M-00Cmc6-NK
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:20:24 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25606e138000ad91@swg.vates.tech>)
 id 6b181226-e002-0a2a0a5209dd-0a2a4509b87c-8
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:20:24 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25606e138000ad91@swg.vates.tech>)
 id 6b181228-be1a-0a2a45090019-b9ff1c229def-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:20:24 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25606e138000ad91.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 08 Dec 2026 14:20:21 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 2FFC881EE3;
 Tue,  8 Dec 2026 15:20:20 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=ygmE9PHnpuMZocqN+L9CtiyjJf6UbVOJEGIuWl6g844=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=sHy76rvLsZzfGC1uuY5sTcpUREMY4Enddmuaa9X2apiSDfEumIwmdmRMJfEdjl87ABzg9rMkN
 HZgFN5QPWTrDg/U3Hee+lDpSz1IgGdDVj1f9FulWUbo4CVD4BIf64jv7AWxwigMZeggee8/dHEu
 8W7xFfwevrsNzzHXjuAUE/kG9/rPbezm/6PfEQOmz+VQDCfoULo8eptN/g14it+KtHz4hdXDLuu
 yBv5WirVJ2GhwJejNYuF73EyqeL2XXuuXWn5/x5fNXmhV0pUoEMmgCn7sJ1uKiwPbtXVg2/EHn0
 +ZN0fbtM00u+09K2Cqj4ziD3aH/RmwcRysLgSb66NKIw==
X-Zone-Loop: 80902ead6775655e9304aa4a313f65580044bd560503
x-campaign-type: default
x-transaction-id: f1972a1c-81c2-498b-979e-c6a48e982edf
x-swg-uid: 01-7543b375-4d35-4230-8adb-4c18e3b7fb4a
X-Mailer: Sweego
Message-ID:
 <1796739621.8631fc262581453bbf619ec5b2062170.1a25606e138000ad91@vates.tech>
x-swg-bid: 1796739621.8631fc262581453bbf619ec5b2062170.1a25606e138000ad91
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 11/42] xen/riscv: implement vCPU context switching
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <e9b5c201bcee144bde27788a56bf66db0394443e.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <e9b5c201bcee144bde27788a56bf66db0394443e.1794562488.git.oleksii.kurochko@gmail.com>
Date: Tue, 08 Dec 2026 15:20:13 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796739614; l=6877;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=jSZ0D2XK3Oo3FewX07IOqY+kmhFoW00EMSrmbw+l9fc=;
 b=LlJ0TECahCpSnBbqzi9rlFvvm74jOz4i4vOoe5XnP/8E08WVvazoKOy4LFkTbn55tPHYdJED7
 3i+T84IXpBrDWM3XmQpBNclF1tmFVzoPNjAHTIZTtfqVVtwtmx7DDbt
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796739620406
X-purgate-ID: tlsNG-bad1c0/1796739624-FC212034-0010FE05/0/0
X-purgate-type: clean
X-purgate-size: 6877
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Oleksii,

I'll review the full patch here, but I think it would be easier to
follow split in two, with the VMID part first:

- xen/riscv: claim the VMID before writing HGATP
- xen/riscv: implement vCPU context switching

context_switch() is still a stub before this patch and
p2m_ctxt_switch_to() has no caller, so the VMID changes can go first
without any functional change. Setting last_cpu in
p2m_vmid_switch_to() instead of schedule_tail() would make that patch
self-contained.


> Implement context_switch() and the helpers it needs: save/restore of
> H/VS CSRs, virtual timer and P2M context, and __context_switch() in
> assembly, which switches Xen's own callee-saved state (and thereby the
> stack) from prev to next. The virtual interrupt controller state isn't
> switched here.
> 
> Add offsets of struct arch_vcpu's xen_saved_context to asm-offsets.c for
> use by __context_switch().
> 
> henvcfg, htimedelta and vsie are 64-bit on both RV32 and RV64, so store
> them as uint64_t and access them with csr_{read,write}64(). For that
> purpose introduce csr_read64().
>
> The VMID has to be claimed on the context switch rather than on guest
> entry: once p2m_ctxt_switch_to() writes HGATP, speculation can populate
> G-stage entries under whatever VMID is written there. This is done by
> p2m_vmid_switch_to(), called right before the HGATP write:
Nit: It might be not clear how it is done currently and under which conditions
this speculative problem could happend and what the patch fix, here is a
suggestion:

The VMID is currently claimed on guest entry, but the context switch
writes HGATP before that, with the VMID the vCPU last held. That VMID
may be stale (e.g. after a generation wrap it may already have been
reissued to a vCPU of another domain). According to the spec, VSATP
stays active in HS-mode, so the hart may speculatively walk the incoming
domain's P2M from the HGATP write on, and cache its G-stage translations
under that stale VMID. The other vCPU then hits them without any flush,
giving it access to this domain's memory. Therefore, claim the VMID in
p2m_ctxt_switch_to(), right before the HGATP write. Here is the rework
claim logic:

>  - VMIDs are a per-hart resource, so the (generation, vmid) pair of a
>    vCPU which last ran on another hart is invalidated before a VMID is
>    claimed for it. The local flush for a wrapped generation moves along
>    with the claim.
>
  - VMIDs are a per-hart resource, so the (generation, vmid) pair of a
    vCPU which last ran on another hart is invalidated and we claim a
    new vmid or bump the generation with a local flush if no more vmid are
    available.

>  - Nothing is switched in for the idle vCPU, so HGATP keeps pointing at
>    the p2m of the domain which ran on the hart last. Track that domain
>    per hart (hgatp_owner) and keep the hart in its dirty_cpumask until a
So hgatp_owner is per hart and tracks the last non-idle domain which
ran on it, i.e. the one whose P2M HGATP still points at. Could it be
renamed to something that says that more directly? What about
hgatp_domain? "owner" reads as if the domain owned the hart. It would
also read better ...
>    vCPU of another domain is switched in: p2m_tlb_flush() then goes on
>    reaching the hart, and a domain which idles between two runs on the
>    same hart keeps its VMIDs.
>  - When the owner changes, the hart leaves the old owner's dirty_cpumask
... "When the domain changes, the hart leaves the old domain's
dirty_cpumask while its TLB may still hold that domain's G-stage translation [...]"
> [ ... 119 lines skipped ... ]
> +    p->arch.hvip = csr_read(CSR_HVIP);
> +
> +    p->arch.vsstatus = csr_read(CSR_VSSTATUS);
> +    p->arch.vsie = csr_read64(VSIE);
> +    p->arch.vstvec = csr_read(CSR_VSTVEC);
> +    p->arch.vsscratch = csr_read(CSR_VSSCRATCH);
> +    p->arch.vscause = csr_read(CSR_VSCAUSE);
> +    p->arch.vstval = csr_read(CSR_VSTVAL);
> +    p->arch.vsepc = csr_read(CSR_VSEPC);

Guests can also access senvcfg (vcpu_csr_init() sets hstateen0.ENVCFG)
and scounteren (no stateen gate). Neither has a VS copy, from the H spec:
"Some standard supervisor CSRs (senvcfg, scounteren, and scontext,
possibly others) have no matching VS CSR [...] Hypervisor software is
expected to manually swap the contents of these registers as needed."

As they aren't switched here, whatever guest A writes to them is what
guest B runs with (and reads back) after a context switch, and the other
way around. So I think we need to add them to struct arch_vcpu and save them as
well:

    if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) )
        p->arch.senvcfg = csr_read(CSR_SENVCFG);
    p->arch.scounteren = csr_read(CSR_SCOUNTEREN);

with the matching csr_write() in ctxt_switch_to(), and both initialised
to 0 for a new vCPU so it doesn't inherit the previous guest's value.

> [ ... 23 lines skipped ... ]
> +static void ctxt_switch_from(struct vcpu *p)
> +{
> +    /*
> +     * When the idle VCPU is running, Xen will always stay in hypervisor
Nit(style): vCPU
> [ ... 212 lines skipped ... ]
>  
> +struct vcpu * asmlinkage __context_switch(struct vcpu *prev,

Nit(style): "struct vcpu *asmlinkage", no blank after the *.

> [ ... 64 lines skipped ... ]
> +static void p2m_vmid_switch_to(struct vcpu *n)
> +{
> +    unsigned int cpu = smp_processor_id();
> +    struct domain *owner = this_cpu(hgatp_owner);
The rename to hgatp_domain would give:
sturct domain *d = this_cpu(hgatp_domain)
> +    bool need_flush;
> +
> +    ASSERT(!is_idle_vcpu(n));
> +
> +    if ( owner != n->domain )
> +    {
> +        /*
> +         * Once this hart drops out of the owner's dirty_cpumask it stops
> +         * being a target of p2m_tlb_flush(), while its TLB may still hold
> +         * G-stage translations of that domain: none of the vCPUs of that
> +         * domain which ran here has had its VMID invalidated. Move the hart
> +         * to a new VMID generation so that none of them can be reached
> +         * again.
The TLB still holds entries tagged with the previous generation's VMIDs
after this. That is fine, as next_vmid isn't reset, so none of those
VMIDs is issued again before next_vmid wraps, which flushes the TLB.

But the bump makes the VMIDs of all vCPUs which ran on this hart stale,
not only those of the owner's vCPUs, so none of these entries can be
reached anymore anyway. Wouldn't it be simpler to do a local
HFENCE.GVMA and reset next_vmid to 1 here, as on the wrap path? It
costs one fence per owner change, but it doesn't use up the VMID space
on every domain switch, and it drops the dead entries right away
instead of leaving them in the TLB until the wrap.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

