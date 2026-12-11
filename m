Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FC8606A329
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpitiJqt
Received: from list by lists.xenproject.org with outflank-mailman.1524435.1710816 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc4EA-0008Ud-GD; Fri, 11 Dec 2026 17:16:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524435.1710816; Fri, 11 Dec 2026 17:16:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc4EA-0008UV-CV; Fri, 11 Dec 2026 17:16:14 +0000
Received: by outflank-mailman (input) for mailman id 1524435;
 Fri, 11 Dec 2026 17:16:12 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xc4E8-0008UP-Kh
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 17:16:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc4E8-00Gv3R-1Z
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 18:16:12 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c2fcd-8faa-0a2a0a5109dd-0a2a4508d84e-20
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 18:16:12 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c2fdb-f659-0a2a45080019-d155802fa848-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 18:16:11 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso8152125e9.0
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 09:16:11 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ad69fesm44141925e9.2.2026.12.11.09.16.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:16:10 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009371; x=1797614171; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ehh7IXJy9zRaNUega+hpqqdzd8TsK/D1gyMOCFweHxY=;
        b=rpitiJqtLBLHExxLN6AEZMlv1FGNtb8+LmWvVkBYLXYogNohlZJiSM+clUU6LYCF6F
         UVmPkeoRok+3u+hcQRTubNoN5EXaJFf6I8TxjFM7u5kzyWfuFtg2j3SyoSKP46Kz0tXI
         2hyEgzwqn1RgGWfQcdEygBOjZQBEtYOcfYamfU4KGSF33SBLy4t3Gaze5SVwXhjwnZTA
         YW2kJRo7HcELr9oUatnWlcEJ7qcsWMhfI+vOzDbX5qSYN2v7UYqQlPOMl5sSkz7tFrPQ
         q7EDBhx5MqTmxpfRaOt1zeBaEhTK2wKFkiIkz028HTQTq+nTtY7EefH75I3Betlq6V70
         3UDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009371; x=1797614171;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ehh7IXJy9zRaNUega+hpqqdzd8TsK/D1gyMOCFweHxY=;
        b=ohE0d9LTs4ByHdJ4DO3P+2QYfbWWeBzKg2u1KdeNAR2WPLg7pMEywpGdVwHZiewbp8
         Q7lMAzpNLRMHfAuXN5S50TJSqAMjSdKlt+aV6zvoYijzFVwErSxyx/y4/NSi6z7O2lbT
         +3tWTHp6gMujDcJBRHdcnAFcUudrl5yHHrJT5lWZrSUuSP7eS/8MisdK9nVoHtdETMNN
         ZrdNX+uNeVrlnbDiwDJ3UkBOaGYsAoAL6Jubchc48sK0UutNc+qKXQjMzWCFxGHhQXBk
         oLfTU2ggqt3BAryE7I6ye78/CkU+3qv3nOphJ+/6bvpT04j/OuwjJa6t0mDWqlY4Vpyi
         n2aw==
X-Gm-Message-State: APuU4Z/5KjJiz9Rp7bqWOEtCtlaBtBdjJI4tKMbASHM78D4PwAZL1zjZ
	7tuSsZIiB6ZlAAkN+wYO0vTW/z0gMVnnyzaN9UsPApG0UqkxMgoGtNEB
X-Gm-Gg: AZFdTZfGYP4kCgLP4emF5ony8jyr8erDcOQJbdBCxsNQlue6iPBhk24Prk3fI1R0QsP
	SXc34OhZeOnIOeMMu8svdoKaRdTFUnVBlOO1t2QO8FeG6KRYACd38xp3GEdZP4CfuvxJWNZLr/p
	iAIt7Z6dj8wBViWRUvfqj0Kqs6D7yK9XcuYpJ9twfhwUzDvBIr90FpWHMzLGKNRpiZalZ2IL45K
	H/dGVg0sfaC7bue49ICWBXG635Cd9zl/fUZFHO2RqPtw2KGc4taeMb04ed3VV5L1ZzlPHZSQonu
	zz/UZHOdQ9SjYQtD3A+6PDzv1hjolR/SlO5az0SrmLHBmuRkHmms+uAug/jaiJWXfw7jbNVvO6f
	z8wfDm2NGaUEQ2vM4k8WlU9yIzEWpg3mfP3pPFTNloTfR1uTC4+QHgRUdCdDH5zD006WUSiqayD
	qqU/5SgCp/xQVS8pvUK91BvQkqpCLjsGMwwyXLDblUCjrRgy2krOvajHHAlY11Y/3Ys56Qg0Mwj
	HEXpamaTICfSRhS4X+C8w+4ZU+HwqHqSGKAPrKFtC5jqiWhOrWC3zmJTzeC800swQS7lDG0kAWd
	sPCPwI9LmZIdzoGOZ+vGTpkc2V0OuR3T0HU651KHM7ERPsV21ITDBUyK84jFhjBOAB7xyImo166
	KZidp3D+nFoNosfvkomG8vjQ=
X-Received: by 2002:a05:600c:524c:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bc318fd3d6mr1372225e9.16.1797009371190;
        Fri, 11 Dec 2026 09:16:11 -0800 (PST)
Message-ID: <65be4df8-bd5c-47bb-b4b2-e5b7a414a82f@gmail.com>
Date: Fri, 11 Dec 2026 18:16:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 11/42] xen/riscv: implement vCPU context switching
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <e9b5c201bcee144bde27788a56bf66db0394443e.1794562488.git.oleksii.kurochko@gmail.com>
 <1796739621.8631fc262581453bbf619ec5b2062170.1a25606e138000ad91@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796739621.8631fc262581453bbf619ec5b2062170.1a25606e138000ad91@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1797009371-DFCD387B-DD26EF68/0/0
X-purgate-type: clean
X-purgate-size: 10526
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 3:20 PM, Baptiste Le Duc wrote:
> Hello Oleksii,
> 
> I'll review the full patch here, but I think it would be easier to

Thanks for that.

> follow split in two, with the VMID part first:
> 
> - xen/riscv: claim the VMID before writing HGATP
> - xen/riscv: implement vCPU context switching
> 
> context_switch() is still a stub before this patch and
> p2m_ctxt_switch_to() has no caller, so the VMID changes can go first
> without any functional change. Setting last_cpu in
> p2m_vmid_switch_to() instead of schedule_tail() would make that patch
> self-contained.

Lets try to do in this way.

> 
> 
>> Implement context_switch() and the helpers it needs: save/restore of
>> H/VS CSRs, virtual timer and P2M context, and __context_switch() in
>> assembly, which switches Xen's own callee-saved state (and thereby the
>> stack) from prev to next. The virtual interrupt controller state isn't
>> switched here.
>>
>> Add offsets of struct arch_vcpu's xen_saved_context to asm-offsets.c for
>> use by __context_switch().
>>
>> henvcfg, htimedelta and vsie are 64-bit on both RV32 and RV64, so store
>> them as uint64_t and access them with csr_{read,write}64(). For that
>> purpose introduce csr_read64().
>>
>> The VMID has to be claimed on the context switch rather than on guest
>> entry: once p2m_ctxt_switch_to() writes HGATP, speculation can populate
>> G-stage entries under whatever VMID is written there. This is done by
>> p2m_vmid_switch_to(), called right before the HGATP write:
> Nit: It might be not clear how it is done currently and under which conditions
> this speculative problem could happend and what the patch fix, here is a
> suggestion:
> 
> The VMID is currently claimed on guest entry, but the context switch
> writes HGATP before that, with the VMID the vCPU last held. That VMID
> may be stale (e.g. after a generation wrap it may already have been
> reissued to a vCPU of another domain). According to the spec, VSATP
> stays active in HS-mode, so the hart may speculatively walk the incoming
> domain's P2M from the HGATP write on, and cache its G-stage translations
> under that stale VMID. The other vCPU then hits them without any flush,
> giving it access to this domain's memory. Therefore, claim the VMID in
> p2m_ctxt_switch_to(), right before the HGATP write. Here is the rework
> claim logic:
> 
>>   - VMIDs are a per-hart resource, so the (generation, vmid) pair of a
>>     vCPU which last ran on another hart is invalidated before a VMID is
>>     claimed for it. The local flush for a wrapped generation moves along
>>     with the claim.
>>
>    - VMIDs are a per-hart resource, so the (generation, vmid) pair of a
>      vCPU which last ran on another hart is invalidated and we claim a
>      new vmid or bump the generation with a local flush if no more vmid are
>      available.
> 
>>   - Nothing is switched in for the idle vCPU, so HGATP keeps pointing at
>>     the p2m of the domain which ran on the hart last. Track that domain
>>     per hart (hgatp_owner) and keep the hart in its dirty_cpumask until a
> So hgatp_owner is per hart and tracks the last non-idle domain which
> ran on it, i.e. the one whose P2M HGATP still points at. Could it be
> renamed to something that says that more directly? What about
> hgatp_domain? "owner" reads as if the domain owned the hart. It would
> also read better ...
>>     vCPU of another domain is switched in: p2m_tlb_flush() then goes on
>>     reaching the hart, and a domain which idles between two runs on the
>>     same hart keeps its VMIDs.
>>   - When the owner changes, the hart leaves the old owner's dirty_cpumask
> ... "When the domain changes, the hart leaves the old domain's
> dirty_cpumask while its TLB may still hold that domain's G-stage translation [...]"

Agreed, I'll take your wording for the description of the problem,
without the part on VSATP. Zeroing it in p2m_ctxt_switch_from() only
keeps the outgoing guest's VS-stage tables from being walked through the
new HGATP. It doesn't close the window: with VSATP zero, a speculative
access still goes through the G-stage of the p2m HGATP points at, and
p2m_ctxt_switch_to() writes the incoming vCPU's VSATP right after HGATP
anyway, long before the VMID used to be claimed on guest entry. So the 
following will be used:

     The VMID is currently claimed on guest entry, by p2m_handle_vmenter(),
     but the context switch writes HGATP before that, with the VMID the vCPU
     last held. That VMID may be stale: after a generation wrap, it may
     already have been re-issued to a vCPU of another domain. From the HGATP
     write on, the hart may speculatively walk the incoming domain's p2m,
     even while still in HS-mode, and cache its G-stage translations under
     that stale VMID. The other vCPU would then hit them with no flush in
     between, and so get access to this domain's memory.

     Therefore, claim the VMID in p2m_vmid_switch_to(), called by
     p2m_ctxt_switch_to() right before the HGATP write. The claim logic is
     reworked as follows:
...

Does it look okay to you?

Regarding renaming, I will just apply your suggestion.


>> [ ... 119 lines skipped ... ]
>> +    p->arch.hvip = csr_read(CSR_HVIP);
>> +
>> +    p->arch.vsstatus = csr_read(CSR_VSSTATUS);
>> +    p->arch.vsie = csr_read64(VSIE);
>> +    p->arch.vstvec = csr_read(CSR_VSTVEC);
>> +    p->arch.vsscratch = csr_read(CSR_VSSCRATCH);
>> +    p->arch.vscause = csr_read(CSR_VSCAUSE);
>> +    p->arch.vstval = csr_read(CSR_VSTVAL);
>> +    p->arch.vsepc = csr_read(CSR_VSEPC);
> 
> Guests can also access senvcfg (vcpu_csr_init() sets hstateen0.ENVCFG)
> and scounteren (no stateen gate). Neither has a VS copy, from the H spec:
> "Some standard supervisor CSRs (senvcfg, scounteren, and scontext,
> possibly others) have no matching VS CSR [...] Hypervisor software is
> expected to manually swap the contents of these registers as needed."
> 
> As they aren't switched here, whatever guest A writes to them is what
> guest B runs with (and reads back) after a context switch, and the other
> way around. So I think we need to add them to struct arch_vcpu and save them as
> well:
> 
>      if ( riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) )
>          p->arch.senvcfg = csr_read(CSR_SENVCFG);
>      p->arch.scounteren = csr_read(CSR_SCOUNTEREN);
> 
> with the matching csr_write() in ctxt_switch_to(), and both initialised
> to 0 for a new vCPU so it doesn't inherit the previous guest's value.
> 

Right, both are accessible to a guest and have no VS copy, so they
have to be switched. I'll add them in v5, with two differences:

- senvcfg is switched unconditionally: without Smstateen there is no 
hstateen0 to gate it, so the guest has access to it all the more. It 
exists whenever henvcfg does, which is already written unconditionally.

- No explicit initialisation is needed: struct vcpu is allocated zeroed, 
so a new vCPU starts with both at 0 and they are written on its first 
switch-in.

So just:

/* csrs_ctxt_switch_from() */
p->arch.scounteren = csr_read(CSR_SCOUNTEREN);
p->arch.senvcfg = csr_read(CSR_SENVCFG);

/* csrs_ctxt_switch_to() */
csr_write(CSR_SCOUNTEREN, n->arch.scounteren);
csr_write(CSR_SENVCFG, n->arch.senvcfg);

will be enough.

Any concerns?

>> [ ... 23 lines skipped ... ]
>> +static void ctxt_switch_from(struct vcpu *p)
>> +{
>> +    /*
>> +     * When the idle VCPU is running, Xen will always stay in hypervisor
> Nit(style): vCPU

Acked.

>> [ ... 212 lines skipped ... ]
>>   
>> +struct vcpu * asmlinkage __context_switch(struct vcpu *prev,
> 
> Nit(style): "struct vcpu *asmlinkage", no blank after the *.
> 

Acked. Just for me where did you found that it should be in this way? I 
don't see any specific rule in code style doc and in tree I saw both 
options with and without space.

>> [ ... 64 lines skipped ... ]
>> +static void p2m_vmid_switch_to(struct vcpu *n)
>> +{
>> +    unsigned int cpu = smp_processor_id();
>> +    struct domain *owner = this_cpu(hgatp_owner);
> The rename to hgatp_domain would give:
> sturct domain *d = this_cpu(hgatp_domain)
>> +    bool need_flush;
>> +
>> +    ASSERT(!is_idle_vcpu(n));
>> +
>> +    if ( owner != n->domain )
>> +    {
>> +        /*
>> +         * Once this hart drops out of the owner's dirty_cpumask it stops
>> +         * being a target of p2m_tlb_flush(), while its TLB may still hold
>> +         * G-stage translations of that domain: none of the vCPUs of that
>> +         * domain which ran here has had its VMID invalidated. Move the hart
>> +         * to a new VMID generation so that none of them can be reached
>> +         * again.
> The TLB still holds entries tagged with the previous generation's VMIDs
> after this. That is fine, as next_vmid isn't reset, so none of those
> VMIDs is issued again before next_vmid wraps, which flushes the TLB.
> 
> But the bump makes the VMIDs of all vCPUs which ran on this hart stale,
> not only those of the owner's vCPUs, so none of these entries can be
> reached anymore anyway. Wouldn't it be simpler to do a local
> HFENCE.GVMA and reset next_vmid to 1 here, as on the wrap path? It
> costs one fence per owner change, but it doesn't use up the VMID space
> on every domain switch, and it drops the dead entries right away
> instead of leaving them in the TLB until the wrap.
> 

Right on both points: the bump makes the VMIDs of all vCPUs which ran
on this hart stale, and the dead entries stay in the TLB until they are
evicted or next_vmid wraps.

In general, it's a good idea to avoid unnecessary fences, as they hurt
performance. That's why I'd still keep it this way. A local HFENCE.GVMA
here costs one fence per domain change on the hart. Bumping the
generation costs at most one VMID per vCPU switched in afterwards, and
a fence only once the VMID space wraps, so it never needs more fences
than the HFENCE.GVMA approach, and far fewer with a VMID space of a
reasonable size. A fence here wouldn't drop anything useful either, as
after the bump all G-stage entries in the TLB are dead anyway, but it
isn't needed for correctness, and dead entries just get evicted by the
live ones over time.

If performance data ever shows that the VMID space wraps too often,
this can be revisited.

Thanks for review!

~ Oleksii


