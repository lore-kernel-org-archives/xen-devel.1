Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF5A606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=UoiVx6B4
Received: from list by lists.xenproject.org with outflank-mailman.1529836.1712652 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3oi-0003oQ-SG; Mon, 14 Dec 2026 11:02:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529836.1712652; Mon, 14 Dec 2026 11:02:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3oi-0003oJ-O5; Mon, 14 Dec 2026 11:02:04 +0000
Received: by outflank-mailman (input) for mailman id 1529836;
 Mon, 14 Dec 2026 11:02:03 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274377291000a182@swg.vates.tech>)
 id 1xd3oh-0003oD-MF
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:02:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd3oh-00GzrK-2i
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:02:03 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274377291000a182@swg.vates.tech>)
 id 6b1fcca9-8faa-0a2a0a5109dd-0a2a45088f7e-12
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:02:03 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274377291000a182@swg.vates.tech>)
 id 6b1fccaa-f659-0a2a45080019-b9ff1c22af0b-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:02:02 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a274377291000a182.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 11:02:00 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id CE2908350B;
 Mon, 14 Dec 2026 12:01:59 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=CikSwY+/lbah8juqKYkAIwlHX9cfljDLtjshfCeHnxM=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=UoiVx6B4alOS6OXf6TFiDH1hDPw0IFV12Kg/rXvF2UGneg0MAyraZ6v56aNaBnkm1D2uKeFiv
 fv2MzrxalpfZfDMK3hvkfSce+e4LwN3iHCo8TJLE0EEY1/18CfbrWmbQdcrk8koHz/qHwnZ1cri
 kKLFwfY824N9zAARCVWChrRpB8iTwnugdjIsHOMlRtHEGq2saU4NtLkPzP1QQQKL3TEbhuukZjF
 mY+TGftBFotgj9COBcoO8Hn7PcZ6MzrU79vxWdHNznceK3ZbM/ieFPmPFGad7dRhvbUcLaAue0Y
 769sG/wXdkTY0bZNd750udGcAYsyMjJ3VGwOBc197mWw==
X-Zone-Loop: 02976e380c51c000668ebeb207ef4d569045d2380ee2
x-campaign-type: default
x-transaction-id: a4398b89-66f8-493f-8389-e74065fd9c21
x-swg-uid: 01-dedcc177-9cc6-4b20-956c-96052bf1adf4
X-Mailer: Sweego
Message-ID:
 <1797246120.8631fc262581453bbf619ec5b2062170.1a274377291000a182@vates.tech>
x-swg-bid: 1797246120.8631fc262581453bbf619ec5b2062170.1a274377291000a182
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
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <65be4df8-bd5c-47bb-b4b2-e5b7a414a82f@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <e9b5c201bcee144bde27788a56bf66db0394443e.1794562488.git.oleksii.kurochko@gmail.com>
 <1796739621.8631fc262581453bbf619ec5b2062170.1a25606e138000ad91@vates.tech>
 <65be4df8-bd5c-47bb-b4b2-e5b7a414a82f@gmail.com>
Date: Mon, 14 Dec 2026 12:01:54 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797246114; l=7874;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=H7SXUSEPLETrhmRvAxSpltNF699H9CRZWTurOlIWlpA=;
 b=iqWo9BkX8CFPw8SXOyIk9hE/HDhJsPCt10JbztoPqqP/FEb4vc5fjhdeLf6VFmQEOA7/VBt67
 H4uUcQkpaKQAdU2US+hD+15zVXUtNrM5575jikZxuAKMNCcn7ompbPB
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797246120046
X-purgate-ID: tlsNG-c1860d/1797246122-D614687B-AA6D421B/0/0
X-purgate-type: clean
X-purgate-size: 7874
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 18:16:09+01:00, Oleksii Kurochko wrote:
> On 12/8/26 3:20 PM, Baptiste Le Duc wrote:
> 
> > Hello Oleksii,
> > 
> > I'll review the full patch here, but I think it would be easier to
> 
> Thanks for that.
> 
> > follow split in two, with the VMID part first:
> > 
> > - xen/riscv: claim the VMID before writing HGATP
> > - xen/riscv: implement vCPU context switching
> > 
> > context_switch() is still a stub before this patch and
> > p2m_ctxt_switch_to() has no caller, so the VMID changes can go first
> > without any functional change. Setting last_cpu in
> > p2m_vmid_switch_to() instead of schedule_tail() would make that patch
> > self-contained.
> 
> Lets try to do in this way.
> 
> > Nit: It might be not clear how it is done currently and under which conditions
> > this speculative problem could happend and what the patch fix, here is a
> > suggestion:
> > 
> > The VMID is currently claimed on guest entry, but the context switch
> > writes HGATP before that, with the VMID the vCPU last held. That VMID
> > may be stale (e.g. after a generation wrap it may already have been
> > reissued to a vCPU of another domain). According to the spec, VSATP
> > stays active in HS-mode, so the hart may speculatively walk the incoming
> > domain's P2M from the HGATP write on, and cache its G-stage translations
> > under that stale VMID. The other vCPU then hits them without any flush,
> > giving it access to this domain's memory. Therefore, claim the VMID in
> > p2m_ctxt_switch_to(), right before the HGATP write. Here is the rework
> > claim logic:
> > 
> >    - VMIDs are a per-hart resource, so the (generation, vmid) pair of a
> >      vCPU which last ran on another hart is invalidated and we claim a
> >      new vmid or bump the generation with a local flush if no more vmid are
> >      available.
> > 
> > So hgatp_owner is per hart and tracks the last non-idle domain which
> > ran on it, i.e. the one whose P2M HGATP still points at. Could it be
> > renamed to something that says that more directly? What about
> > hgatp_domain? "owner" reads as if the domain owned the hart. It would
> > also read better ...
> > ... "When the domain changes, the hart leaves the old domain's
> > dirty_cpumask while its TLB may still hold that domain's G-stage translation [...]"
> 
> Agreed, I'll take your wording for the description of the problem,
> without the part on VSATP. Zeroing it in p2m_ctxt_switch_from() only
> keeps the outgoing guest's VS-stage tables from being walked through the
> new HGATP. It doesn't close the window: with VSATP zero, a speculative
> access still goes through the G-stage of the p2m HGATP points at, and
> p2m_ctxt_switch_to() writes the incoming vCPU's VSATP right after HGATP
> anyway, long before the VMID used to be claimed on guest entry. So the 
> following will be used:
> 
>      The VMID is currently claimed on guest entry, by p2m_handle_vmenter(),
>      but the context switch writes HGATP before that, with the VMID the vCPU
>      last held. That VMID may be stale: after a generation wrap, it may
>      already have been re-issued to a vCPU of another domain. From the HGATP
>      write on, the hart may speculatively walk the incoming domain's p2m,
>      even while still in HS-mode, and cache its G-stage translations under
>      that stale VMID. The other vCPU would then hit them with no flush in
>      between, and so get access to this domain's memory.
> 
>      Therefore, claim the VMID in p2m_vmid_switch_to(), called by
>      p2m_ctxt_switch_to() right before the HGATP write. The claim logic is
>      reworked as follows:
> ...
> 
> Does it look okay to you?
Yes perfect.
> 
> Regarding renaming, I will just apply your suggestion.
> 
> >> [ ... 119 lines skipped ... ]
> > 
> > Guests can also access senvcfg (vcpu_csr_init() sets hstateen0.ENVCFG)
> > and scounteren (no stateen gate). Neither has a VS copy, from the H spec:
> > "Some standard supervisor CSRs (senvcfg, scounteren, and scontext,
> > possibly others) have no matching VS CSR [...] Hypervisor software is
> > expected to manually swap the contents of these registers as needed."
> > 
> > As they aren't switched here, whatever guest A writes to them is what
> > guest B runs with (and reads back) after a context switch, and the other
> > way around. So I think we need to add them to struct arch_vcpu and save them as
> > well:
> > 
> >      if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) )
> >          p->arch.senvcfg = csr_read(CSR_SENVCFG);
> >      p->arch.scounteren = csr_read(CSR_SCOUNTEREN);
> > 
> > with the matching csr_write() in ctxt_switch_to(), and both initialised
> > to 0 for a new vCPU so it doesn't inherit the previous guest's value.
> 
> Right, both are accessible to a guest and have no VS copy, so they
> have to be switched. I'll add them in v5, with two differences:
> 
> - senvcfg is switched unconditionally: without Smstateen there is no 
> hstateen0 to gate it, so the guest has access to it all the more. It 
> exists whenever henvcfg does, which is already written unconditionally.
> 
> - No explicit initialisation is needed: struct vcpu is allocated zeroed, 
> so a new vCPU starts with both at 0 and they are written on its first 
> switch-in.
> 
> So just:
> 
> /* csrs_ctxt_switch_from() */
> p->arch.scounteren = csr_read(CSR_SCOUNTEREN);
> p->arch.senvcfg = csr_read(CSR_SENVCFG);
> 
> /* csrs_ctxt_switch_to() */
> csr_write(CSR_SCOUNTEREN, n->arch.scounteren);
> csr_write(CSR_SENVCFG, n->arch.senvcfg);
> 
> will be enough.
> 
> Any concerns?
No it is fine, thanks.
> 
> >> [ ... 23 lines skipped ... ]
> > Nit(style): vCPU
> 
> Acked.
> 
> >> [ ... 212 lines skipped ... ]
> > 
> > Nit(style): "struct vcpu *asmlinkage", no blank after the *.
> 
> Acked. Just for me where did you found that it should be in this way? I 
> don't see any specific rule in code style doc and in tree I saw both 
> options with and without space.
I just found it not coherent in comparasion with other variables you initialised in
riscv/ tree. Feel free to use what you want, it's a nit :).
> [ ... 7 lines skipped ... ]
> > But the bump makes the VMIDs of all vCPUs which ran on this hart stale,
> > not only those of the owner's vCPUs, so none of these entries can be
> > reached anymore anyway. Wouldn't it be simpler to do a local
> > HFENCE.GVMA and reset next_vmid to 1 here, as on the wrap path? It
> > costs one fence per owner change, but it doesn't use up the VMID space
> > on every domain switch, and it drops the dead entries right away
> > instead of leaving them in the TLB until the wrap.
> 
> Right on both points: the bump makes the VMIDs of all vCPUs which ran
> on this hart stale, and the dead entries stay in the TLB until they are
> evicted or next_vmid wraps.
> 
> In general, it's a good idea to avoid unnecessary fences, as they hurt
> performance. That's why I'd still keep it this way. A local HFENCE.GVMA
> here costs one fence per domain change on the hart. Bumping the
> generation costs at most one VMID per vCPU switched in afterwards, and
> a fence only once the VMID space wraps, so it never needs more fences
> than the HFENCE.GVMA approach, and far fewer with a VMID space of a
> reasonable size. A fence here wouldn't drop anything useful either, as
> after the bump all G-stage entries in the TLB are dead anyway, but it
> isn't needed for correctness, and dead entries just get evicted by the
> live ones over time.
> 
> If performance data ever shows that the VMID space wraps too often,
> this can be revisited.
I'm fine with this idea! Thanks for your detailed explanation.
> 
> Thanks for review!
Welcome!

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

