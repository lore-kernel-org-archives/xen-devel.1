Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AE9606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 13:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wyTtRoe
Received: from list by lists.xenproject.org with outflank-mailman.1549833.1722969 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5oa-00065O-Vb; Fri, 25 Dec 2026 13:58:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549833.1722969; Fri, 25 Dec 2026 13:58:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh5oa-00065G-SO; Fri, 25 Dec 2026 13:58:36 +0000
Received: by outflank-mailman (input) for mailman id 1549833;
 Fri, 25 Dec 2026 13:58:35 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xh5oZ-000657-Bz
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 13:58:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh5oY-00EOW4-PF
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 14:58:34 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b2e760b-e002-0a2a0a5209dd-0a2a4502de18-34
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:58:34 +0100
Received: from [209.85.128.45] (helo=mail-wm1-f45.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b2e768a-4900-0a2a45020019-d155802db404-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 14:58:34 +0100
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso27174695e9.0
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 05:58:34 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.4.190])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102b098sm394190135e9.7.2026.12.25.05.58.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 05:58:33 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207114; x=1798811914; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbwrAC8bQeogEDTmaw1FIynHOu8B68rOVtLJPxyaRuA=;
        b=0wyTtRoer+AiS72UPbKo7iLYUUdv3IAnT6Ehvnc6lAT9Tmmnp46Mo4pJy7xGH/3RB8
         v9sWAHS8FJ5+0GBgWy0Lr0JWOl+Bt/e7IDKyS/NSFsbIqOAN5UKsZrvsxqnIq08lJs3X
         Y+/8bSX4yDgbyYk21TCxGoyMoyAjOJVyjGcJMVRiEJYSCPCCkvl2UximLvo7jTojgyOH
         7Kccs4ruoh90cUB9eyM/p/wJ9dBZVvOYJWgd9VgtfcH8UyxPdA7zbNjKGaTBM6RuLMoS
         A9qTf4sU1iv1lk5BToaL7lWT9YMfAIzUdq8bDNGu7jqQQwKlS29CcbWMqfRclP11nCeH
         CeAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207114; x=1798811914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbwrAC8bQeogEDTmaw1FIynHOu8B68rOVtLJPxyaRuA=;
        b=RVnvMAbdnTB5esebjVMOXiDjPJnegaSUytgNh00fJdMEcCtlhGeTM+KSAma1Un36Uy
         Guq39QRECLa5S1xLqksInkpL+hUiwPt7LWipeDDq3Coch/eq55G4Pdmse9gcuuN3N2v9
         k1DwELD6faZ73bNCMmtWD0D+QMOrmDKZL3TolewGKTcLwrMi7pLlhu5HUaEUotoiyzAy
         f+5Ab0iDGKDfFCiaBZnrfsIkBPWYALeZGCvr2Kbhs6rdrehPlTxvKq28888vV18glbRA
         Oxq4plB7NUcnia46uVspwsLor/cLo5DsLBWOyFFIzeoHAspyypyvKA7gcz7c+L6cuVht
         YN1A==
X-Gm-Message-State: AB4q+uH45N68TBHokK7N9+AW2pf+O3CCfQCp1bsyqUSA/XVjNMnF2RRx
	5qWepR0k1V6bgBjOSQtVXJPXQQq+l4R8S0WSCgggNmiSjM9fISZfjClsCyZeyw==
X-Gm-Gg: AZFdTZep57scd7XM2YdRyLt0jmRw5OIQfBfuABkGedWwIZW7wHPt0Plg7zKAYeTgSBP
	IqzTPDdx0z5MJxf0OzHo60NV1f2dPX9BA/7o6QAA/ZpnQgsRwGEZWr/nQ4WIqGe84nfCexqlSXm
	xv1wWOktUOReeLZp76mKSgGyWkE4Sgf+1FV5wL8kuFzB3Qsh6ovdXPlKhTUoZlhvm3V2IUezpHX
	A7D53jBaaRNeqnHbvl0kGJeYwwKZzL+HBtUTeA43WEEsy8mEcNfcvf1d12/3lKUpV6+HCgcdghJ
	EYoi8hrltRLbuyLva1S7bcZ+YwkGoijGbWzFi1R3BNC1pxXmJyhCZc5BeZwj02+O5ZnsZfGVQ81
	j4lfTLMF1gLmIqAgNj+6IrglFKhFir7WnixM79BfuUwFR5IDlW4ZeigTLMx9RufbrEwmU1yLYIp
	rP1TaFuRme1ZNsmtguxOBJiKjAmsb22TcDJa/H8WzVtKii01ci8mvPlKnAgMxW51446Xd2VNh4t
	xUAFtcB6SmWw9HMrbzOVGLEwCNOkan1O0dudezZducKGxMHqQGimb145ENkebM0WNTTYmVY/9Us
	3gDTaWJdGjkdprj9+TpZ9D3ldD+YU8Y0w6s9ysu7/cA6N2/c83pibSbI1gBA5cCMFwJzvZ9P5It
	x8UYnin+bJLw/vmi4z3O2J+SOeAOwPiz3h6QQPQXRPXJzSuRKiQ==
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr212698225e9.6.1798207113804;
        Fri, 25 Dec 2026 05:58:33 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: haseeb.ashraf@siemens.com,
	jbeulich@aol.com,
	sstabellini@kernel.org,
	julien@xen.org,
	bertrand.marquis@arm.com,
	michal.orzel@amd.com,
	Volodymyr_Babchuk@epam.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	roger@xenproject.org,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	dpsmith@apertussolutions.com
Subject: [XEN][PATCH v10 0/1] xen/arm: batch removal of guest pages
Date: Fri, 25 Dec 2026 18:58:21 +0500
Message-ID: <20261225135822.285684-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798207114-F25946C6-32FDA7FD/0/0
X-purgate-type: clean
X-purgate-size: 12285
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

This series adds a batched removal of guest pages for Arm: the
XENMEM_remove_from_physmap_batch hypercall and its Arm implementation,
which invalidates the TLBs once per batch and uses range operations where
they pay off. It is a single patch.

It is what remains of v5. Three of the v5 patches are merged: IPA-based
invalidation (f90d1d932afb), Arm64 range TLBI (f7ae86262ea2) and removal of
the translation-fault flush (63bf1201ae8d). The two FEAT_nTLBPA patches (v5
patches 2 and 3) are dropped, as FEAT_nTLBPA does not establish that an IPA
invalidation covers combined stage-1 and stage-2 translations (Stefano
Stabellini).

Patch:

  #  Change                            Condition and bound
  -- --------------------------------- --------------------------------
  1  XENMEM_remove_from_physmap_batch  Opt-in for callers, Arm with an
     hypercall and its Arm helper      MMU (HAS_PHYSMAP_REMOVE_BATCH),
     (one p2m lock per chunk, one      -EOPNOTSUPP elsewhere
     TLB invalidation per batch)

Invalidation of a batch

A batch is invalidated in one of two ways. Either with one call of the
range helper for the range from the lowest to the highest removed GFN,
which also invalidates the GFNs in between, or page by page: the stage-2
entries of the removed pages one by one and the stage-1 entries once. The
range is used on Arm32, where the helper flushes the whole VMID, and with
FEAT_TLBIRANGE if the removed pages fill at least a quarter of the GFNs of
the range. Page by page costs N+1 TLBIs for N pages, where N removals with
one hypercall each cost 2N, so a batch never costs more than the same
removals one by one. Without FEAT_TLBIRANGE a range costs a TLBI per page,
also for pages that were not removed, so batches go page by page there.

The quarter limits the cost of a range when the removed GFNs are far apart,
which Julien Grall asked about (for example GFN 0 and GFN 0xFFFFF) and
Stefano Stabellini raised in v7 (two pages 510 apart). v8 used range
operations for the whole span, however the batch looked. Such a batch now
goes page by page.

Dropped: bulk copy of XENMEM_add_to_physmap_batch

The bulk-copy patch of v8 (3/3) is dropped. It reduced the guest address
translations of XENMEM_add_to_physmap_batch, which are costly with AT
instructions when Xen runs nested. As Julien Grall pointed out, AT is used
by the guest copies of all hypercalls, and get_page_from_gva() already has
a software walk of the stage-1 tables as a fallback. The software walk gave
relatively better performance than AT in my tests, which makes a workaround
in one hypercall less attractive. I will evaluate AT against the software
walk separately, including how Xen could detect that it runs nested, and
leave the bulk copy out for now.

Use from Linux

Julien Grall asked how the hypercall fits into the use by Linux and the
toolstack. On Linux the caller is xen_xlate_unmap_gfn_range() in
drivers/xen/xlate_mmu.c, which unmaps foreign mappings of auto-translated
guests (Arm, x86 PVH), for example when a device model drops an entry of
its mapcache. It removes the frames of the range one
XENMEM_remove_from_physmap at a time, so a 64 KiB mapping costs sixteen
hypercalls. The Linux patch removes them up to 128 (64 on 32-bit) per
XENMEM_remove_from_physmap_batch, remembers an -ENOSYS or -EOPNOTSUPP
result and falls back to XENMEM_remove_from_physmap, as it does when a
batch fails. The toolstack needs no change: libxenforeignmemory unmaps with
munmap() and the kernel does the rest. I posted the Linux patch as an RFC
in reply to Julien [1]; I plan to send it to LKML once the interface is
agreed.

[1] https://lore.kernel.org/all/20261220144323.478851-1-haseebashraf091@gmail.com/

Stack use

Stefano Stabellini measured the stack use of v9: the batch code inlined
into do_memory_op() enlarged its frame for every subop, and the page
references of the Arm helper took 1 KiB on top of the buffers of the common
code. v10 keeps xenmem_remove_from_physmap_batch() out of line, so that
do_memory_op() does not pay for it, and allocates the page references of a
chunk before the p2m lock is taken, with -ENOMEM returned before anything
of the chunk is removed. The 128 GPFNs and 128 results of a chunk stay on
the stack of xenmem_remove_from_physmap_batch(), as the guest handles
cannot be accessed with the p2m lock held.

Results

There are no new measurements for v9. The results are in the cover letters
of v8 and v7:

  v8: https://lore.kernel.org/all/20261217075036.173978-1-haseebashraf091@gmail.com/
  v7: https://lore.kernel.org/all/cover.1797310505.git.haseeb.ashraf@siemens.com/

v8 has the TLBI handler counts without FEAT_TLBIRANGE; its Tables 2 and 3
show the invalidation of stage-1 once per batch, which is part of this
patch since the squash. v7 has the wall clock and TLBI traps of creating
and destroying an L2 guest with FEAT_TLBIRANGE. v9 differs from v8 only for
batches whose removed pages are sparse in their range on CPUs with
FEAT_TLBIRANGE; dense batches, such as the contiguous ones of the guest
creation measured before, take the same path as in v8 and v7.

Changes in v10:
- Do not inline xenmem_remove_from_physmap_batch() into do_memory_op()
  (Stefano Stabellini).
- Allocate the page references of the Arm helper before the p2m lock is
  taken, and return -ENOMEM before anything in the chunk is removed
  (Stefano Stabellini).

Changes in v9:
- Drop the bulk copy of XENMEM_add_to_physmap_batch (v8 3/3), see above.
- Squash v8 patch-1 and patch-2, which invalidates the stage-1 entries once
  per batch, into patch 1.
- Invalidate the range from the lowest to the highest removed GFN only
  if at least a quarter of its GFNs are removed pages, otherwise each
  removed page on its own, so that a sparse batch never costs more than
  single removals (Julien Grall, Stefano Stabellini).
- Clarify that Arm32 flushes the whole VMID and that the batch range
  stays below the helper's 8 GiB whole-VMID threshold. Reword two
  comments (Stefano Stabellini).
- Say that Arm32 never calls p2m_force_tlb_flush_pages_sync(), and assert
  it in the Arm32 version of the helper (Stefano Stabellini).

Changes in v8:
- Patch 1: without FEAT_TLBIRANGE, invalidate each page right after its
  removal, as XENMEM_remove_from_physmap does, instead of one range over the
  span, which costs a TLBI per page of the span. Unchanged with
  FEAT_TLBIRANGE and on Arm32 (Stefano Stabellini).
- Patch 1: stage the entries on the stack, in chunks of 128, instead of
  three runtime allocations, and keep the page references inside
  guest_physmap_remove_page_batch(), which loses its pages[] argument (Jan
  Beulich).
- Patch 1: use a case label next to the other pass-through operations in
  the compat layer, and one case label with IS_ENABLED() in
  do_memory_op(). Rename the field size to nr_gpfns (Jan Beulich).
- Patch 2 is new. Patch 3 remains optional.
- Patch 3: default the chunk size to one on all architectures, share the
  space of errs[] with idxs[] (2 KiB of stack at 128 entries), increment i
  once in the loop and drop the INVALID_GFN check (Jan Beulich). Stefano
  Stabellini's Reviewed-by is dropped, as the patch changed.

Changes in v7:
- Patch 1: invalidate the range from the lowest to the highest removed GFN
  with one call of the range helper, instead of one call per run of GFNs.
  Stefano suggested flushing up to 16 runs and the whole VMID otherwise;
  that adds a tunable threshold. Here the helper's existing limits choose
  between RIPAS2E1IS, IPAS2E1IS and VMALLS12E1IS. The GFNs between removed
  ones are invalidated too. Feedback welcome.
- Patch 1: define and validate the ABI padding field, and clarify in the
  changelog that Arm MPU does not support the operation.
- Patch 2: document the 2.5 KiB stack use on both Arm32 and Arm64, as
  pointed by Stefano Stabellini.

Changes in v6:
- v5 patches 1, 4 and 5 are merged.
- Drop the FEAT_nTLBPA patches (Stefano Stabellini).
- Patch 1: merge the v5 helper and hypercall (Stefano Stabellini), hold
  the p2m lock from lookup to removal (Jan Beulich), return -EOPNOTSUPP
  where not implemented.
- Patch 2: make the chunk size a Kconfig option, 128 on Arm and one
  elsewhere.

Changes in v5 (patch numbers refer to the original eight-patch series):
- Replace the 256MB limit, measured on one platform, with
  TLBI_MAX_PAGE_OPS, the limit of Linux, and use the Linux limit for
  range operations (patches 1 and 4).
- Keep the deferred flush of removals: p2m_remove_mapping() flushes
  its range once, other removals are flushed by p2m_write_unlock() as
  before. Keep the deferred flush of permission-only changes with
  memaccess (patch 1).
- Keep patch 1 independently usable with the MPU stub for
  p2m_force_tlb_flush_range_sync(); defer the locked-helper refactor
  until patch 6, its first user.
- Move Arm32 nTLBPA and UniTLB capability detection from patch 2 to
  patch 3, where the Arm32 IPA-based invalidation first uses it.
- Invalidate the whole old block when a superpage is split (patch 1).
- Do not skip the stage-1 invalidation of the vCPU switch with
  FEAT_nTLBPA: it separates the vCPUs, it is not about walk caches
  (patch 2).
- Complete the stage-2 invalidation before the stage-1 one, as the Arm
  ARM requires, and complete the broadcast sequence before the
  repeat-TLBI workaround (patch 1).
- Fix the Arm64 helper macros of patch 1 so that it builds on its own.
- Put the TLBI instructions in one-instruction helpers (MISRA C
  Directive 4.3) and drop the unused inner-shareable stage-1 helper.
- Add patches 4 to 8. Cite DDI 0487 M.d.

Changes in v4:
- Rebased on master branch
- Reworked the Arm64 IPA-based TLBI sequence to make completion of the
  broadcast TLBI explicit instead of relying on a stage-1 helper for the
  final barriers/workaround.
- Reused __tlb_repeat_sync() for repeat-TLBI workaround handling in the
  Arm64 completion path.
- Fixed the Arm32 IPA-based TLBI helper to fall back to a full guest TLB
  flush when the required capability combination is unavailable, instead
  of becoming a no-op.
- Added a small robustness check in p2m_force_tlb_flush_range_sync().
- Refined comments and commit messages to make the architectural intent
  clearer.

Changes in v3:
- Mainly reworked handling of the repeat-TLBI workaround with IPA-based
  TLBI so that the extra TLBI and DSB are applied only at completion of
  the overall sequence.
- Updated code comments as per feedback. Further details are available in
  each commit's changelog.
- Minor code updates as per feedback. Further details are available in
  each commit's changelog.

Changes in v2:
- Split the original change into three commits. The first commit
  implements the baseline implementation without adding new CPU
  capabilities. CPU capability handling is introduced in follow-up
  commits to make each optimization clearer.
- Moved Arm32 and Arm64 specific TLBI implementations to the respective
  architecture-specific flushtlb.h.
- Added ARM ARM references in code comments.
- Added a threshold to select between IPA-based invalidation and
  fallback to full guest invalidation above that threshold.
- Introduced ARM_HAS_NTLBPA CPU capability for both Arm32 and Arm64.
- Introduced ARM32_HAS_TLB_IPA CPU capability for Arm32 IPA-based TLBI.

Haseeb Ashraf (1):
  xen/memory: add XENMEM_remove_from_physmap_batch

 CHANGELOG.md                       |    4 +
 xen/arch/arm/Kconfig               |    1 
 xen/arch/arm/include/asm/mmu/p2m.h |    5 +
 xen/arch/arm/mmu/p2m.c             |   52 +++++++++++++
 xen/arch/arm/p2m.c                 |  139 +++++++++++++++++++++++++++++++++---
 xen/common/Kconfig                 |    3 +
 xen/common/compat/memory.c         |    2 +
 xen/common/memory.c                |   96 +++++++++++++++++++++++++
 xen/include/public/memory.h        |   46 ++++++++++++
 xen/include/xen/p2m-common.h       |   19 +++++
 10 files changed, 356 insertions(+), 11 deletions(-)

base-commit: 2bd1a40c2a3405c2cebdd92c60bcf3ad2c08fdbb
-- 
2.43.0

