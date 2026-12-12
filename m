Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38151606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DyKOHo11
Received: from list by lists.xenproject.org with outflank-mailman.1526233.1711698 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcJrj-0006D1-Vt; Sat, 12 Dec 2026 09:58:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526233.1711698; Sat, 12 Dec 2026 09:58:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcJrj-0006Cu-S9; Sat, 12 Dec 2026 09:58:07 +0000
Received: by outflank-mailman (input) for mailman id 1526233;
 Sat, 12 Dec 2026 09:58:06 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <pbonzini@redhat.com>) id 1xcJri-0006Bd-Hy
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 09:58:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcJrh-008fU2-TR
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 10:58:05 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1d1a78-e002-0a2a0a5209dd-0a2a45069a5c-48
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 10:58:05 +0100
Received: from [170.10.129.124] (helo=us-smtp-delivery-124.mimecast.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1d1aac-195a-0a2a45060019-aa0a817ca9d5-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 10:58:05 +0100
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-679-P-6pyaLhMfCZOjqGaVbx3A-1; Sat,
 12 Dec 2026 09:58:00 +0000
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2A904195608C; Sat, 12 Dec 2026 09:57:56 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D49CF30002D3; Sat, 12 Dec 2026 09:57:48 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mimecast20190719 header.d=redhat.com header.i="@redhat.com" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797069485;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=huaXAe1AmE1K5Ym/l+mvkMggH9smuzgKG7bdzu6SH98=;
	b=DyKOHo11NWnOVGUfm+gIYeEIlW30vAvJUFZk7+G/EV4YVV7Sib6SbR5tuBYeFKG3l9cCgf
	S9s7cPVoVUOwMMy/2YL9IIwE9vY2SxDBTBqm4v2Mobr+MA5NCA6462DuxMUQaL8PSv+rMq
	eqAxhNFrNaYHu7ke0s+2ttraB4oa+k4=
X-MC-Rep: binary re single
X-MC-Unique: P-6pyaLhMfCZOjqGaVbx3A-1
X-Mimecast-MFC-AGG-ID: P-6pyaLhMfCZOjqGaVbx3A_1797069477
From: Paolo Bonzini <pbonzini@redhat.com>
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Paul Durrant <paul@xen.org>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Jack Allister <jalliste@amazon.com>,
	Dongli Zhang <dongli.zhang@oracle.com>,
	joe.jin@oracle.com,
	David Woodhouse <dwmw@amazon.co.uk>
Subject: Re: [PATCH v13 04/26] KVM: x86: Allow KVM master clock mode when TSCs are offset from each other
Date: Sat, 12 Dec 2026 10:57:46 +0100
Message-ID: <20261212095747.1362498-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-5-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-5-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: 0aypD4iyjaBbyPOSsxo5ol6zZPoJrYEAOIz38v0Heas_1797069477
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797069485-1FACA77B-099BBAFD/35/111497
X-purgate-type: clean
X-purgate-size: 10276
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026 10:09:00 -0800, David Woodhouse wrote:
>  	/*
> -	 * This also protects nr_vcpus_matched_tsc and
> -	 * all_vcpus_matched_tsc, which are read from preemption-disabled
> -	 * regions, so it must be a raw spinlock.
> +	 * This also protects the matched-state fields
> +	 * ({nr_vcpus_matched,all_vcpus_matched}_{tsc,freq} and
> +	 * cur_tsc_freq_generation), which are read from

This also protects nr_vcpus_matched_*, all_vcpus_matched_*,
cur_tsc_freq_generation, which are read from

>  	/*
> -	 * To use the masterclock, the host clocksource must be based on TSC
> -	 * and all vCPUs must have matching TSCs.  Note, the count for matching
> -	 * vCPUs doesn't include the reference vCPU, hence "+1".
> +	 * Track whether all vCPUs have matching TSC offsets (for
> +	 * PVCLOCK_TSC_STABLE_BIT) and matching frequencies (for
> +	 * master clock eligibility).
> +	 */
> +
> +	/*
> +	 * A new vCPU might already have incremented ->online_vcpus
> +	 * and cause a temporary false negative here. But will then

But it will call...

> +	 * call kvm_synchronize_tsc() from kvm_arch_vcpu_postcreate()
> +	 * and finish the job.
> +	 */
> +	int online = atomic_read(&vcpu->kvm->online_vcpus);
> +	/*
> +	 * WRITE_ONCE() pairs with the READ_ONCE() in kvm_guest_time_update(),
> +	 * which samples the flag locklessly (outside both tsc_write_lock and
> +	 * its pvclock seqcount read section); the race is benign (a stale
> +	 * value merely delays the PVCLOCK_TSC_STABLE_BIT broadcast to the
> +	 * masterclock update which is requested below).

Drop parentheses. You can add an em dash before "a stale value" :)

> +	 */
> +	WRITE_ONCE(ka->all_vcpus_matched_tsc,
> +		   ka->nr_vcpus_matched_tsc >= online);
> +

Here: /* If all_vcpus_matched_tsc changed, broadcast PVCLOCK_TSC_STABLE_BIT */

> +	update_mclock |= (prev_matched_tsc != ka->all_vcpus_matched_tsc);
> +
> +	/*
> +	 * all_vcpus_matched_freq starts true and is cleared when
> +	 * __kvm_synchronize_tsc() detects a frequency mismatch.
> +	 * Re-enable when all vCPUs have synced with matching frequency.
> +	 * If all offsets also match, that implies frequencies match too.
>  	 */

Not clear why you need to check ka->nr_vcpus_matched_tsc >= online as
well, and cannot just test if (ka->nr_vcpus_matched_freq >= online).
Also not clear why "if ()" and not just assign as for all_vcpus_matched_tsc?

> -	ka->all_vcpus_matched_tsc = (ka->nr_vcpus_matched_tsc + 1 ==
> -				     atomic_read(&vcpu->kvm->online_vcpus));
> +	if (ka->all_vcpus_matched_tsc ||
> +	    ka->nr_vcpus_matched_freq >= online)
> +		ka->all_vcpus_matched_freq = true;
>  
>  	/*
> -	 * Request a masterclock update if the masterclock needs to be toggled
> -	 * on/off, or when starting a new generation and the masterclock is
> -	 * enabled (compute_guest_tsc() requires the masterclock snapshot to be
> -	 * taken _after_ the new generation is created).
> +	 * Request a masterclock update if needed: toggling master clock,
> +	 * new generation requiring a fresh snapshot, or a change in
> +	 * all_vcpus_matched_tsc (to broadcast PVCLOCK_TSC_STABLE_BIT).
>  	 */
> -	if ((ka->use_master_clock && new_generation) ||
> +	if ((ka->use_master_clock && update_mclock) ||
>  	    (ka->use_master_clock != use_master_clock))
>  		kvm_make_request(KVM_REQ_MASTERCLOCK_UPDATE, vcpu);

The comment here is not needed with above changes, the code is pretty self
explanatory.

> @@ -1336,12 +1378,50 @@ static void __kvm_synchronize_tsc(struct kvm_vcpu *vcpu, u64 offset, u64 tsc,
>  	 * bookkeeping, recorded even for a protected guest TSC — a scaled
>  	 * protected guest (TDX, SNP Secure TSC) must not leave the master
>  	 * clock computing with the host's unscaled frequency.
> +	 *
> +	 * If the frequency changed, master clock mode can no longer be used
> +	 * since the kvmclock scaling factors differ between vCPUs.
>  	 */
> +	if (vcpu->arch.virtual_tsc_khz != kvm->arch.cur_tsc_khz) {
> +		kvm->arch.cur_tsc_freq_generation++;
> +		kvm->arch.all_vcpus_matched_freq = false;
> +		kvm->arch.nr_vcpus_matched_freq = 0;
> +	}
> +
> +	/* Count each vCPU once per freq generation */
> +	if (vcpu->arch.this_tsc_freq_generation != kvm->arch.cur_tsc_freq_generation) {
> +		vcpu->arch.this_tsc_freq_generation = kvm->arch.cur_tsc_freq_generation;
> +		kvm->arch.nr_vcpus_matched_freq++;
> +	}
> +
>  	kvm->arch.cur_tsc_khz = vcpu->arch.virtual_tsc_khz;
>  	kvm->arch.cur_tsc_scaling_ratio = vcpu->arch.l1_tsc_scaling_ratio;
>  
> -	if (vcpu->arch.guest_tsc_protected)
> +	if (vcpu->arch.guest_tsc_protected) {
> +		/*
> +		 * A protected vCPU synchronizes only here (from postcreate,
> +		 * host-initiated MSR_IA32_TSC writes and KVM_VCPU_TSC_OFFSET
> +		 * writes) and never reaches
> +		 * kvm_track_tsc_matching() — the only other place the
> +		 * frequency match is re-latched. Without this, the first
> +		 * vCPU's bump above (cur_tsc_khz starts at zero) would
> +		 * clear the match for the life of the VM, turning the
> +		 * master clock off for exactly the guests the init-to-true
> +		 * serves. On the transition back to matched, request the
> +		 * masterclock update that kvm_track_tsc_matching() would
> +		 * have: a refresh in the mismatched window (another vCPU's
> +		 * creation racing this sync) has latched use_master_clock
> +		 * off, and nothing else ever re-runs it for a protected
> +		 * guest.
> +		 */

/*
 * A protected vCPU synchronizes only here (reached from postcreate,
 * host-initiated MSR_IA32_TSC writes and KVM_VCPU_TSC_OFFSET writes).
 * It never reaches kvm_track_tsc_matching(), so do a subset of its
 * work here: request a master clock update once all the frequencies
 * match, in case the "vcpu->arch.virtual_tsc_khz != kvm->arch.cur_tsc_khz"
 * test was true temporarily during vCPU setup.
 */

Paolo

> +		if (kvm->arch.nr_vcpus_matched_freq >=
> +		    atomic_read(&kvm->online_vcpus) &&
> +		    !kvm->arch.all_vcpus_matched_freq) {
> +			kvm->arch.all_vcpus_matched_freq = true;
> +			kvm_make_request(KVM_REQ_MASTERCLOCK_UPDATE, vcpu);
> +		}
>  		return;
> +	}
>  
>  	if (user_set_tsc)
>  		vcpu->kvm->arch.user_set_tsc = true;
> @@ -1357,6 +1437,16 @@ static void __kvm_synchronize_tsc(struct kvm_vcpu *vcpu, u64 offset, u64 tsc,
>  	 */
>  	vcpu->arch.tsc_offset_adjustment = 0;
>  
> +	/*
> +	 * If the offset changes, the guest-visible pvclock must be
> +	 * rewritten before the vCPU runs again: its tsc_timestamp was
> +	 * computed with the old offset, and the masterclock (which now
> +	 * survives offset changes) will not request the refresh for a
> +	 * matched write.
> +	 */
> +	if (offset != vcpu->arch.l1_tsc_offset)
> +		kvm_make_request(KVM_REQ_CLOCK_UPDATE, vcpu);
> +
>  	kvm_vcpu_write_tsc_offset(vcpu, offset);
>  
>  	if (!matched) {
> @@ -1368,17 +1458,18 @@ static void __kvm_synchronize_tsc(struct kvm_vcpu *vcpu, u64 offset, u64 tsc,
>  		 * exact software computation in compute_guest_tsc()
>  		 */
>  		kvm->arch.cur_tsc_generation++;
> +		WRITE_ONCE(kvm->arch.all_vcpus_matched_tsc, false);
> +		kvm->arch.nr_vcpus_matched_tsc = 0;
>  		kvm->arch.cur_tsc_nsec = ns;
>  		kvm->arch.cur_tsc_write = tsc;
>  		kvm->arch.cur_tsc_offset = offset;
> -		kvm->arch.nr_vcpus_matched_tsc = 0;
> -		kvm->arch.all_vcpus_matched_tsc = false;
> -	} else if (vcpu->arch.this_tsc_generation != kvm->arch.cur_tsc_generation) {
> +	}
> +
> +	if (vcpu->arch.this_tsc_generation != kvm->arch.cur_tsc_generation) {
> +		vcpu->arch.this_tsc_generation = kvm->arch.cur_tsc_generation;
>  		kvm->arch.nr_vcpus_matched_tsc++;
>  	}
>  
> -	/* Keep track of which generation this VCPU has synchronized to */
> -	vcpu->arch.this_tsc_generation = kvm->arch.cur_tsc_generation;
>  	vcpu->arch.this_tsc_nsec = kvm->arch.cur_tsc_nsec;
>  	vcpu->arch.this_tsc_write = kvm->arch.cur_tsc_write;
>  
> @@ -1596,10 +1687,10 @@ static void pvclock_update_vm_gtod_copy(struct kvm *kvm)
>  #ifdef CONFIG_X86_64
>  	struct kvm_arch *ka = &kvm->arch;
>  	int vclock_mode;
> -	bool host_tsc_clocksource, vcpus_matched;
> +	bool host_tsc_clocksource, freqs_matched;
>  
>  	lockdep_assert_held(&kvm->arch.tsc_write_lock);
> -	vcpus_matched = ka->all_vcpus_matched_tsc;
> +	freqs_matched = ka->all_vcpus_matched_freq;
>  
>  	/*
>  	 * If the host uses TSC clock, then passthrough TSC as stable
> @@ -1609,7 +1700,7 @@ static void pvclock_update_vm_gtod_copy(struct kvm *kvm)
>  					&ka->master_kernel_ns,
>  					&ka->master_cycle_now);
>  
> -	ka->use_master_clock = host_tsc_clocksource && vcpus_matched
> +	ka->use_master_clock = host_tsc_clocksource && freqs_matched
>  				&& !ka->backwards_tsc_observed
>  				&& !ka->boot_vcpu_runs_old_kvmclock;
>  
> @@ -1639,7 +1730,7 @@ static void pvclock_update_vm_gtod_copy(struct kvm *kvm)
>  
>  	vclock_mode = pvclock_gtod_data.clock.vclock_mode;
>  	trace_kvm_update_master_clock(ka->use_master_clock, vclock_mode,
> -					vcpus_matched);
> +					freqs_matched);
>  #endif
>  }
>  
> @@ -1927,7 +2018,7 @@ int kvm_guest_time_update(struct kvm_vcpu *v)
>  
>  	/* If the host uses TSC clocksource, then it is stable */
>  	hv_clock.flags = 0;
> -	if (use_master_clock)
> +	if (use_master_clock && READ_ONCE(ka->all_vcpus_matched_tsc))
>  		hv_clock.flags |= PVCLOCK_TSC_STABLE_BIT;
>  
>  	if (vcpu->pv_time.active) {
> @@ -9607,6 +9698,7 @@ void kvm_arch_vcpu_postcreate(struct kvm_vcpu *vcpu)
>  	if (!vcpu->arch.guest_tsc_protected) {
>  		raw_spin_lock_irqsave(&ka->tsc_write_lock, flags);
>  		WRITE_ONCE(ka->all_vcpus_matched_tsc, false);
> +		ka->all_vcpus_matched_freq = false;
>  		raw_spin_unlock_irqrestore(&ka->tsc_write_lock, flags);
>  	}
>  
> @@ -10095,6 +10187,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
>  	ratelimit_state_init(&kvm->arch.kvmclock_update_rs, HZ, 10);
>  	ratelimit_set_flags(&kvm->arch.kvmclock_update_rs, RATELIMIT_MSG_ON_RELEASE);
>  	kvm->arch.kvmclock_offset = -get_kvmclock_base_ns();
> +	kvm->arch.all_vcpus_matched_freq = true;
>  
>  	/*
>  	 * Start with all (zero) vCPUs considered matched, so that a VM whose
> -- 
> 2.43.0


