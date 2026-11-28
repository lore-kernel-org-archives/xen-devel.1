Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2D4606A321
	for <xen-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1tRK3UW
Received: from list by lists.xenproject.org with outflank-mailman.1506626.1700216 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXMgu-0005MI-Pa; Sat, 28 Nov 2026 17:58:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1506626.1700216; Sat, 28 Nov 2026 17:58:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXMgu-0005M5-K1; Sat, 28 Nov 2026 17:58:28 +0000
Received: by outflank-mailman (input) for mailman id 1506626;
 Sat, 28 Nov 2026 17:58:26 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xXMgs-0005Lz-Li
 for xen-devel@lists.xenproject.org; Sat, 28 Nov 2026 17:58:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXMgs-00HK7f-2L
 for xen-devel@lists.xenproject.org; Sat, 28 Nov 2026 18:58:26 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b0b1621-2eae-0a2a0a5409dd-0a2a450ce0fa-26
 for <xen-devel@lists.xenproject.org>; Sat, 28 Nov 2026 18:58:26 +0100
Received: from [209.85.208.43] (helo=mail-ed1-f43.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b0b1641-f479-0a2a450c0019-d155d02bb401-3
 for <xen-devel@lists.xenproject.org>; Sat, 28 Nov 2026 18:58:26 +0100
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6b88b74e54eso11076721a12.0
 for <xen-devel@lists.xenproject.org>; Sat, 28 Nov 2026 09:58:26 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1795888705; cv=none;
        d=google.com; s=arc-20260327;
        b=sEAkpx+sw+V/Ulo/4AiRvvYfl2f/A6aznty2eXUIqWrviVUpEgTPVUPxtgi8u2/Ncy
         KvfZEfgONtvNjp0uRENAegZEQwhbaF+Fyc8BN4a0b2aM0hVWQIzcWc3SENV1hdTnPGfQ
         WwlLn5OjdOdCXYsZJs/2W6efLwbpp7QbHU/1oZR92Qkm4x87iB1vXLHMKsqeZ9oNr0pA
         USimy67v8zewe34Mfd6fwKOLIHcHujh7QZvqhJp98m6s2u0ElwIQB0EcsRLhXx3eOKIK
         ZrQNvoFjvQoJbOKhpZ1i/EVu3dPNT64XwvWgbImcFnkxScq5ymUNLX273t1zmfpOauJh
         wHgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=V6q8RxH9hE7iftoxV0Svz/fpN2S1O4VYF69KJrkSkiE=;
        fh=2MwiQ0NPPymAVGa17gJzacK0ckYPalt543saBDyqEgE=;
        b=RGtu7NRliWp+GuqG2aaQ6UDaGsUrtkopSnyDZMRPLjOPQbqz9XZ+UBB/CD6AIHjn2z
         bpMBnS8l2zB4+ClWkQAqXG6JKUSOCUYpTIMbSjhHre7pwcG0whMJoEUz9yXIGokGZZ63
         2BAFCOtUOHZyXSPXBf5D9cXIWe8O0QxeO9zPCEy7qkT2+Fh6r3pv+mtM0dpLLy+LK3F5
         Uv0cBxTXmqHvy7obCauSVKWXhvjNW0aDrv8d25ahA0xpjL2nP6CPU6eO/ZjBDHT+PTyi
         JTH1e086PdUO1md7F7PPW32iTM5/Ps9GerAPeHLt719M1pFdVA+6CGOUa5Od5gGMH3hw
         mmRQ==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888705; x=1796493505; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V6q8RxH9hE7iftoxV0Svz/fpN2S1O4VYF69KJrkSkiE=;
        b=m1tRK3UWowVKw3TJGM7lEjGQfRq2td4zho5rI0kObuoNmbTvrN46K65gDWzoDmb5y8
         MI7aVe6NeGH74wDkF2JVXbhDmO0QldzH6/9UDrCaN4oNdkIvu6wxSKuWTzfv8PKjeymA
         JzJPCoq9zQE6CK9Q4V1l2S44UiuqiOUiNdeYRHA8A4Sc3SU2YtIgB5tQSKO5qZGQBioq
         Zykh4yG5v7ZqFCDHfEB8kSyvKB+3jjUaXhOnwOVePuSdSo3d8qd4MHPs3X7ISDPfdJKn
         +UqE07X3ShTIRmhvxNJ5RCkUy/NNGjUuvJ10F7JeJDZwnsUwSP517M6Pe2B81vcAwpPx
         x7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888705; x=1796493505;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V6q8RxH9hE7iftoxV0Svz/fpN2S1O4VYF69KJrkSkiE=;
        b=h2j/avH9ngs+q96S5Tlxh9IDoX9DOX2FCAPfXb4mQZ6Y3TybPL2oYphUpz1yCFHoR8
         qrYChaxX0cHDPvEPFuOFp+0BTbVgrGfaKnx5gfgf8i/q2RqQUYI/5zvmOZ2Esh+Tpp73
         hYeoXPYzL0zAweA4Cu7tswqkCeZ3AWxDilXIdJtROlIxau/5V15zFJ/5VLm93Qhd3rPl
         SWOj2E5se16rWtN5OMsggdK87uVW23TjqF9tGwDKJSC1RqLExDgdNwAq1MitBeCOKJ9H
         l4RDhfnjhdStpg7MK02q0M/qQtbJzgj9DPNCPaHMF1772lkEk22kP61zUPk0bfBWs6Rk
         Vi4Q==
X-Gm-Message-State: APuU4Z+YPOv8o44e6yBUV28CMU+qRuXLVjA/sAu3l1wjF/8gIQL7rUZD
	nP4pw/1JYFB2cOwtPtCWfX0LdRBjxO4VA4oFGsf0YgqaiXYN95UNt0pY2P4ClFIHtV5bQ3L9MCS
	aI4UmFswV63v1RGb0drZ+C+LdBvCg3n6mGydNi4U=
X-Gm-Gg: AZFdTZecqTPqhKG7oxXTObxujciRa3yEoiMuz+9qlOysWMtnWTEHNB1MMS/gi8b1mD7
	+iTA34Iz6crYtETtQhysGNrJ+hbkL0RxVvapJxr754febJ52JZHpr8nNr7MAeghQzB33Xt6cmL8
	tf11ZeHMi/4f2Q4qZeMmJdJc4/jIk02NRFndoFklPM8ypKuPiV9IPhs0pwc1gJCUJbI7Q7A2nt9
	hBB7Zmg442nqgBiTkLyPke+5IC/EGfXT82+SF/3abeBsL0pN14I/587DDDKmL1GKeX2xs9qWYX9
	XfUIm+Y/dzozq3n+fgbWOCnuIwxDwLhBcnE2dLHVMYyjqPkRVttrYmAHJ0Jt6h3akUvjSu1GRAf
	XZCuPL/kp/PP1YN4Gc0A2Mqu/M5FJQwNAWf0Z4Q==
X-Received: by 2002:a05:6402:42cd:b0:6b7:b872:27c0 with SMTP id
 4fb4d7f45d1cf-6ba37ebff16mr21567932a12.44.1795888705559; Sat, 28 Nov 2026
 09:58:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
Date: Sat, 28 Nov 2026 18:58:14 +0100
X-Gm-Features: Aa3M54pharXcXght_A5v0ucDnLp6SUK7vmk6hV0TwiYpQ--zqRwHWiNWCsIrBpA
Message-ID: <CAJ9nuZRFa+Tb1oMbAFGz=WV6=JOBkSoiDEOpX3hSNQVqoDARFw@mail.gmail.com>
Subject: [RFC] xen/arm: guard pages and overflow detection for vCPU stacks
To: xen-devel@lists.xenproject.org
Cc: sstabellini@kernel.org, "Orzel, Michal" <michal.orzel@amd.com>, bertrand.marquis@arm.com, 
	julien@xen.org, Volodymyr_Babchuk@epam.com, stewart.hildebrand@amd.com
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-d25034/1795888706-004CFA5B-13832EC0/0/0
X-purgate-type: clean
X-purgate-size: 3561
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

In the "Stack checking on Arm" thread [1], Julien suggested, and
Stefano agreed, that we eventually want stack guards on Arm. As far
as I can see in current staging, nothing like this has landed yet.
This is complementary to the stack protector work [2].

I'd like to work on this, and agree on the approach before writing
patches.

Proposal:

Part 1: vCPU stacks in the vmap area, with a guard page

   arch_vcpu_create() keeps allocating STACK_ORDER physically
   contiguous pages, but switches from alloc_xenheap_pages() to
   alloc_domheap_pages(). It then maps them with __vmap(), asking for
   an alignment of 2 * STACK_SIZE. The vmap allocator always leaves
   at least one unmapped page below each allocation, so every stack
   gets a guard page right below it.

   The physical layout of the stack is the same as today. Only the
   virtual address changes. get_cpu_info(), show_trace() and
   guest_mode() mask with STACK_SIZE, and they keep working because
   the stack is still STACK_SIZE aligned.

   cpu0_boot_stack is only used until start_xen() switches to idle
   vCPU 0, so it stays as it is.

Part 2: Overflow detection on arm64

   On its own, a guard page turns an overflow into a recursive data
   abort, because entry.S pushes the frame on the same stack. I would
   follow what KVM does for the nVHE hypervisor [3][4]. Because the
   stack is aligned to twice its size, bit log2(STACK_SIZE) of SP is
   clear while SP is inside the stack and set once it has dropped
   below it. In the EL2h vectors, I'd test that bit before saving any
   state and without clobbering a GPR. On overflow, the handler
   switches to a small per-CPU overflow stack and panics. Traps from
   the guest go through the lower-EL vectors and start on an empty
   stack, and therefore skip the check and get no extra overhead.

   The bit test is the only reason for aligning to 2 * STACK_SIZE
   rather than just STACK_SIZE.

   Part 1 already covers arm32. For this part, I'd start with arm64
   and look at arm32 afterwards.

So far I've looked at what could break with a vmap'ed stack.

virt_to_page() only works on directmap addresses, but the only place
that uses it on a stack address is the free_xenheap_pages() in
arch_vcpu_destroy(), and that goes away anyway.

I didn't find anything that hands the physical address of a stack
buffer to hardware or firmware. Even if there were, the allocation
stays physically contiguous.

On arm32 each CPU has its own root table. prepare_secondary_mm()
copies all of CPU0's entries into it (except the domheap ones). The
vmap area is below 1GB, under a second-level table that all CPUs
share, so a stack mapped after the copy is visible on every CPU.

Two things I'd like your opinion on:

-  Aligning each stack to 64K costs up to 32K of extra VA per vCPU.
   The 1GB arm64 vmap area then fits about 16k stacks, shared with
   ioremap and the other vmap users. Is that acceptable, or would you
   prefer a dedicated region?
-  Always on for MMU builds, or behind a Kconfig option?

If the direction looks fine, I'll send part 1 first, and part 2 as a
separate series.

Best regards,
Gabriel

[1] https://lists.xenproject.org/archives/html/xen-devel/2024-07/msg01578.html
[2] be2a6a1096 ("xen: common: add ability to enable stack protector")
[3] Linux 1a919b17ef01 ("KVM: arm64: Add guard pages for pKVM
(protected nVHE) hypervisor stack")
[4] Linux 66de19fad9ef ("KVM: arm64: Detect and handle hypervisor
stack overflows")

