Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943A9606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TOiDVlre
Received: from list by lists.xenproject.org with outflank-mailman.1525239.1711267 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcA51-0005ea-KM; Fri, 11 Dec 2026 23:31:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525239.1711267; Fri, 11 Dec 2026 23:31:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcA51-0005eT-GU; Fri, 11 Dec 2026 23:31:11 +0000
Received: by outflank-mailman (input) for mailman id 1525239;
 Fri, 11 Dec 2026 23:31:09 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <pbonzini@redhat.com>) id 1xcA4z-0005ci-GV
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 23:31:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcA4y-00AV0Z-M3
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 00:31:08 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1c8783-bab6-0a2a0a5309dd-0a2a450ce93a-30
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 00:31:08 +0100
Received: from [170.10.129.124] (helo=us-smtp-delivery-124.mimecast.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1c87bb-f479-0a2a450c0019-aa0a817c7c31-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 00:31:08 +0100
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-435-rYLfTpOlObK-jAkeerRSiA-1; Fri,
 11 Dec 2026 23:31:02 +0000
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 50850180034F; Fri, 11 Dec 2026 23:30:58 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 81AEF1800447; Fri, 11 Dec 2026 23:30:50 +0000 (UTC)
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
	s=mimecast20190719; t=1797031868;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MF5VEBrtyys4dirljvZShaQ60fURSwsyGF5m6s+TD2A=;
	b=TOiDVlreplAjyTWcJ42g/1cjWYm2vULSVIA+poCW9hAQijt+p1Im/uk3qL3KtsrC2CymU3
	FrHcafzNC/Yxtl9klBoI9L59cygmlKhTnvJucrrKusQk3MUGOM7xMSRP0pNiVwL2ARgUUd
	taooEiIRn0byQm3jk/1zvjYMaB1YuuI=
X-MC-Rep: binary re single
X-MC-Unique: rYLfTpOlObK-jAkeerRSiA-1
X-Mimecast-MFC-AGG-ID: rYLfTpOlObK-jAkeerRSiA_1797031859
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
Subject: Re: [PATCH v13 00/26] KVM: x86: Cleaning up the KVM clock mess, part 2
Date: Sat, 12 Dec 2026 00:30:46 +0100
Message-ID: <20261211233048.1287415-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-1-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: rZMqYBulYoXGy_4i0JhuLScMQSAakkCUb5l-Dl04mco_1797031859
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1797031868-52132A5B-78F47871/35/111497
X-purgate-type: clean
X-purgate-size: 12497
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026 10:08:56 -0800, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
>
> This is the second half of the KVM clock series which has been churning
> since about 2024. The first half¹ is upstream as of 7.4-rc1 (yay!).  This is
> the remainder — the masterclock overhaul, and new API for fixing migration.
>
> Sashiko is helping by finding lots of things which have been fairly hosed
> in kvmclock since its inception, as well as things I've managed to screw
> up for myself along the way.
>
> As of v12, a guest can no longer force the KVM clock out of masterclock
> mode at all. Even the old SYSTEM_TIME MSR (and that SUSE kernel from 2006)
> is satisfied by updating the master clock when the MSR is rewritten.
>
> Tree: https://git.infradead.org/users/dwmw2/linux.git/shortlog/refs/heads/kvmclock13
>
> v13 follows one more on-list sashiko round, a second 0day report⁴, and
> eleven rounds of review-and-fixup with sashiko locally. Two
> pre-existing bugs the review flushed out are split out as standalone
> fixes with Fixes: tags (new patches 7 and 9), so the series is now 26
> patches. In detail:

I would say Reviewed-by, but honestly the amount of asinine comments in
the code is preventing me from doing that.

Tell a friend of your friend (translation: a model from a different vendor)
to go through them with a fine-toothed comb, and make sure that they are useful
and grammatical.  And if it really wants em dashes they must be old school
TeX "---", not Unicode crap that doesn't even look like an em dash.

This is what I have:

======
Write comments in plain technical English. Avoid "fortune cookie" aphorisms and
excessively decorated prose.  In particular:

- Don't personify code or data. Say what the code does.
- Prefer imperative in inline comments.
- Don't use "what" clauses as subjects. Bad: "What stands between two executions...";
  good: "the time interval in which the process is idle...".
- Use precise verbs and standard terms. Bad: "lands in", "carries", "says";
  good: "is stored in", "contains", "means".
- Be prudent when using figurative verbs, but keep the point that they
  make. Bad: "the vm exits of its own accord"; good: "the vmexit comes
  from a hypercall, not from an intercept or an event on the host".
- Prefer direct, positive statements over negations and indirection. Bad:
  "slots that are not there"; good: "empty slots", "an empty vector" [of slots].
- One idea per sentence. Avoid long chains of clauses, em-dashes, and using
  avoid colons to separate ideas.  At most one semicolon per sentence,
  and with moderation.
- Doc comments start with what the item is or does, then why.
- Whenever the codebase invents a term, define it in a doc comment in the
  item that introduces the concept, or at the root of the file if particularly
  important.
======

Paolo

> KVM_SET_TSC_KHZ:
>  • The {guest TSC, host clock} tuple could be sampled just before a sibling
>    opened a newer generation, wrapping the elapsed time — and the first
>    fix, clamping it to zero, inflated the matching error from |F1-F2|·Δt
>    to F1·Δt, spuriously splitting the generation when two vCPUs raced
>    through the ioctl.
>  • The 1ms matching window for exact kernel-internal samples was
>    unreachable unless userspace had already written a TSC.
>  • preempt_disable() did not actually make the fallback {TSC, ns} read
>    pair coherent; interrupts could still land between the two reads.
>  • A creation-time frequency the hardware cannot scale to left the vCPU
>    with virtual_tsc_khz == 0 for its whole life.
>  • An internal preserved sample of exactly zero took the userspace
>    zero-write path and was snapped onto the generation line.
>  • A forced synchronization of an unrun vCPU racing a sibling through
>    the ioctl could wrap its extrapolated TSC below zero, which an
>    unstable-TSC host then re-anchored the guest TSC to at vcpu_load.
>  • The 1ms window computation needed libgcc's __udivdi3 on i386 (kernel
>    test robot⁴).
>  • The fix for stale always-catchup state is now its own patch with a
>    Fixes: tag, since the bug predates this series (new patch 9), as is
>    the fix for the Hyper-V TSC page latching stale parameters from a
>    superseded snapshot (new patch 7).
>
> The master clock:
>  • A scaled protected guest TSC (TDX, SNP Secure TSC) left the master
>    clock computing with the host's unscaled frequency.
>  • The first protected-TSC synchronization cleared the frequency match
>    for the life of the VM, since such vCPUs never reach
>    kvm_track_tsc_matching() to re-latch it — and the re-latch then had to
>    raise the masterclock update itself, or a refresh racing a second
>    vCPU's creation latched the master clock off forever.
>  • An aborted vCPU creation could clear matched state which a racing
>    host-initiated TSC write on the already-live fd had made correct, and
>    for a protected-TSC first vCPU it skipped the snapshot refresh forever.
>  • KVM_GET_CLOCK's no-vCPU staleness check compared two reads nothing
>    kept coherent, so a reader preempted for a second mid-ioctl served the
>    flag-less fallback from a healthy snapshot.
>  • Deduplicated masterclock updates removed the accidental heal for a
>    Hyper-V TSC page rewritten from a stale snapshot: a vCPU preempted
>    between its pvclock read and the page write consumed the HOST_CHANGED
>    mark against the old snapshot and set HV_TSC_PAGE_SET, permanently.
>    kvm_hv_setup_tsc_page() now revalidates the pvclock seqcount under
>    its own lock, and the updater re-marks the page once the new snapshot
>    is published.
>  • The CLOCK_UPDATE broadcast sat inside the pvclock seqcount write
>    section, growing the interrupts-off window with the vCPU count.
>  • A CPU hotplug runs the backwards-TSC compensation while vCPU threads
>    are live, and the unlocked consume of tsc_offset_adjustment in
>    vcpu_load could discard a delta the generation reference kept.
>  • kvm_vm_ioctl_set_clock()'s epoch-wrap guard left the anchor off
>    master_kernel_ns, wrapping system_time for a near-zero clock instead.
>  • Patch 12's subject and opening described an earlier patch's work; it
>    is now "Keep the master clock trustworthy while the VM has no vCPUs".
>
> KVM_[GS]ET_CLOCK_GUEST:
>  • GET after a host suspend with the VM paused combined the post-resume
>    offset with the pre-suspend snapshot — frequencies still matched, so
>    the destination accepted garbage. GET now services the vCPU's pending
>    masterclock update first, and fails with -ENODATA.
>
> Elsewhere:
>  • The TSC migration documentation's step 7b multiplication wraps a
>    signed 64-bit value after ~51 minutes of pause at 3GHz; it now carries
>    the same 128-bit note as step 2d, and the exemplar selftest does the
>    arithmetic in 128 bits.
>  • Selftests reported a loaded host as a kernel regression instead of a
>    TAP skip, printed no TAP output at all, carried a fourth private copy
>    of the pvclock arithmetic, and the divergent-offset correction check
>    could not fail against a silently ignored KVM_SET_CLOCK_GUEST.
>  • The CPUID timing test's ratio cross-check skip keyed off the very
>    ratio it exists to verify, and the first-write test's
>    frequency-change arm could pass on a buggy kernel under adverse
>    scheduling.
>  • The clock library helpers now also convert the pre-existing
>    open-coded call sites.
>  • Various comments and commit messages overclaimed ("invisible to any
>    correct guest", "definitely identical", "the only synchronization a
>    protected vCPU ever performs") and have been made honest.
>
> ¹ https://lore.kernel.org/all/20260826213303.914988-1-seanjc@google.com
> ² https://lore.kernel.org/all/20261105154955.2525419-1-dwmw2@infradead.org
> ³ https://lore.kernel.org/all/20261109012112.3415328-1-dwmw2@infradead.org
> ⁴ https://lore.kernel.org/all/202611091411.tSxUx2Bj-lkp@intel.com
>
>
> David Woodhouse (23):
>   KVM: x86: Improve synchronization in kvm_synchronize_tsc()
>   KVM: x86: Kill last_tsc_{nsec,write,offset} fields
>   KVM: x86: Replace nr_vcpus_matched_tsc count with all_vcpus_matched_tsc bool
>   KVM: x86: Allow KVM master clock mode when TSCs are offset from each other
>   KVM: x86: Factor out kvm_use_master_clock()
>   KVM: x86: Avoid gratuitous global clock updates
>   KVM: x86: Don't latch the Hyper-V TSC page from a superseded snapshot
>   KVM: x86: Avoid redundant masterclock updates from multiple vCPUs
>   KVM: x86: Stop TSC catchup when a frequency change no longer needs it
>   KVM: x86: Re-synchronize TSC after KVM_SET_TSC_KHZ
>   KVM: x86: Cache host vclock_mode for masterclock eligibility checks
>   KVM: x86: Remove pvclock_gtod_data and private timekeeping code
>   KVM: x86: Keep the master clock trustworthy while the VM has no vCPUs
>   KVM: selftests: Use UAPI pvclock-abi.h in xen_shinfo_test
>   KVM: selftests: Add library helpers for clock and TSC-offset ioctls
>   KVM: x86: Add KVM_VCPU_TSC_SCALE and fix the documentation on TSC migration
>   KVM: selftests: Add master clock offset test
>   KVM: selftests: Add Xen/generic CPUID timing leaf test
>   KVM: selftests: Add Xen runstate migration test
>   KVM: selftests: Test that the first user TSC write is honoured exactly
>   KVM: x86/xen: Drop open-coded fallback clock read in kvm_xen_start_timer()
>   KVM: x86: Use a single time snapshot in kvm_vm_ioctl_set_clock()
>   KVM: x86: Keep master clock for guests using legacy MSR_KVM_SYSTEM_TIME
>
> Jack Allister (3):
>   UAPI: x86: Move pvclock-abi to UAPI for x86 platforms
>   KVM: x86: Add KVM_[GS]ET_CLOCK_GUEST for accurate KVM clock migration
>   KVM: selftests: Add KVM/PV clock selftest to prove timer correction
>
>  Documentation/virt/kvm/api.rst                |   64 +
>  Documentation/virt/kvm/devices/vcpu.rst       |  144 +-
>  Documentation/virt/kvm/locking.rst            |    3 +-
>  MAINTAINERS                                   |    4 +-
>  arch/x86/include/asm/kvm_host.h               |   21 +-
>  arch/x86/include/uapi/asm/kvm.h               |    7 +
>  arch/x86/include/{ => uapi}/asm/pvclock-abi.h |   27 +-
>  arch/x86/kvm/hyperv.c                         |   20 +-
>  arch/x86/kvm/hyperv.h                         |   10 +-
>  arch/x86/kvm/msrs.c                           |   30 +-
>  arch/x86/kvm/trace.h                          |   12 +-
>  arch/x86/kvm/x86.c                            | 1275 ++++++++++++++---
>  arch/x86/kvm/x86.h                            |    2 +-
>  arch/x86/kvm/xen.c                            |   50 +-
>  include/uapi/linux/kvm.h                      |    4 +
>  scripts/xen-hypercalls.sh                     |    2 +-
>  tools/arch/x86/include/asm/pvclock-abi.h      |   48 -
>  tools/arch/x86/include/uapi/asm/kvm.h         |    6 +
>  tools/testing/selftests/kvm/Makefile.kvm      |    6 +
>  .../selftests/kvm/include/x86/processor.h     |   50 +
>  .../kvm/system_counter_offset_test.c          |    3 +-
>  .../testing/selftests/kvm/x86/hyperv_clock.c  |    2 +-
>  .../selftests/kvm/x86/kvm_clock_test.c        |    6 +-
>  .../kvm/x86/masterclock_offset_test.c         |  249 ++++
>  .../kvm/x86/pvclock_migration_test.c          |  503 +++++++
>  .../testing/selftests/kvm/x86/pvclock_test.c  |  525 +++++++
>  .../selftests/kvm/x86/tsc_user_set_test.c     |  193 +++
>  .../selftests/kvm/x86/xen_cpuid_timing_test.c |  293 ++++
>  .../selftests/kvm/x86/xen_migration_test.c    |  227 +++
>  .../selftests/kvm/x86/xen_shinfo_test.c       |   35 +-
>  30 files changed, 3454 insertions(+), 367 deletions(-)
>  rename arch/x86/include/{ => uapi}/asm/pvclock-abi.h (82%)
>  delete mode 100644 tools/arch/x86/include/asm/pvclock-abi.h
>  create mode 100644 tools/testing/selftests/kvm/x86/masterclock_offset_test.c
>  create mode 100644 tools/testing/selftests/kvm/x86/pvclock_migration_test.c
>  create mode 100644 tools/testing/selftests/kvm/x86/pvclock_test.c
>  create mode 100644 tools/testing/selftests/kvm/x86/tsc_user_set_test.c
>  create mode 100644 tools/testing/selftests/kvm/x86/xen_cpuid_timing_test.c
>  create mode 100644 tools/testing/selftests/kvm/x86/xen_migration_test.c
>
> -- 
> 2.43.0


