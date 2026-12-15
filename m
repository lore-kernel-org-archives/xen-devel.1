Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE84E606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkmIshrK
Received: from list by lists.xenproject.org with outflank-mailman.1532318.1714512 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRNL-0002rB-PE; Tue, 15 Dec 2026 12:11:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532318.1714512; Tue, 15 Dec 2026 12:11:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRNL-0002r3-MY; Tue, 15 Dec 2026 12:11:23 +0000
Received: by outflank-mailman (input) for mailman id 1532318;
 Tue, 15 Dec 2026 12:11:22 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xdRNK-0002qr-KP
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 12:11:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRNK-003KKQ-0x
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 13:11:22 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b212e60-e002-0a2a0a5209dd-0a2a45089d4c-14
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:11:22 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b212e69-f659-0a2a45080019-d155dd2cd037-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:11:21 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso497178f8f.2
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 04:11:21 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.64.209])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc6b55sm3244554f8f.37.2026.12.15.04.11.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 04:11:20 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336681; x=1797941481; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ok7brXu4sXV6Hx4Rjr5qGTXBrIT2+crmLJRYUHN0nQ=;
        b=tkmIshrKuDbXcKjIX68r3wJLUF0kQmv+Twcvl1kUbp2YUSYMxdzwUgG6FHlo2gyZPK
         gFRbavE3jbr5mwiFcR8bhQdxY5T1d1ffCMcjVgVdWN641MxjPeDUuolP9by2jqyso+3l
         s95NW6pfFjLu/XchInQdpJmEBxBbf/CHUWGcA5YCBMc8ZcU+A+OcxJc6GojrMYwrJLQk
         8DsNMZMWXiN3Z6rzfHkSHHfeMo/K1KbKw/Sc/tKKmPnhj0Mm6hCtxHvBQCCvJYPc4iDT
         6socWpSDqIfLZ8Q9D5ZpoDRv9MPhBzenIImfHXElJ5mUbupATbGiajF12bXYR6jN9n9R
         BcGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336681; x=1797941481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ok7brXu4sXV6Hx4Rjr5qGTXBrIT2+crmLJRYUHN0nQ=;
        b=2xE4GeSjZvQg2dOC8fiUyf/D7fV0L2F5/jc2/fuRiNrzcs/MOE6hdhEmmnijDsFeDW
         t9PjO+wJZ0iWh1NjU9oD2JRU32IqZ0d1I6wy0qramWr41Vqt3Pg08JOHLU+DOUyx5tuV
         SCPRhLJtpg64YOzW55sh3xVtao12r9OpPAQNxC/0uiHQDRNYBuqWZEtseqYzKD8zxmKy
         uEcKL3wJn7NKnn2UqnsiFbxWvoLED/p6+FXdPSUWFQ6mwZf3JYWx6i8wLeeyivw5mnyZ
         R6lz/pzT6QeXs3jyoq628w0yZdR/z1qrO4Fj4u0ptTuDA6EqCspPGtgmk/ELl3GztuDs
         /e9Q==
X-Gm-Message-State: AB4q+uFTht+EhmEAr3jsJ6UXBbMzTcLnRMyMZpi5OH89C6R7uFsRBesv
	npa28z7nudxcogOcYJ16gFp5N5W+L/+hNySyuItCwl7B151l3WEC7FwfFk6h8g==
X-Gm-Gg: AZFdTZc9kxzSxFpRtZCfxfGa8YH2CUVB9c1Br7PmNz3otsBJVXpA5HhOE8p4SmuiCKe
	r0VatUJItrugcFGT4QQw+i0qdfyfdX7GpTt31ZldnsvQfN4DyDlcUSp8kun//gy+Rj0fxtFJuPe
	g4263QNlLKR9s1AR/Z2PDmhfQ+fnRg4nBHkxU4LdWczpLkU9subkW7hd0gfpzrSez/0uuIL9Yms
	wbhmeteifCAzWUaOz/saNeS24M26QL820rh5egu6gBsSujNehrTlHOmSa5RNX1gPdAgM+ACDWFw
	rcxpHkowxz97zfROrvBPu29wVyV302nt+qse87AR/EJ/V58hLe4U4VFT/cB0x/FIXut8uJgV3pQ
	sbMc1uzQfRfPzQo6q4p3QmeKlkIwrjGLk+D5xI27sLVYPGoLdRR81+jCPtBUjn/W4te4bwgvqKM
	8nb6NDn5E2TRcdU+eLW/5T60zyaMhdy7p5DHg18NuiBSud27XQyjrY5SnpXuPKbhxn8L5W0mi9G
	KWWlZSz5bNHcor7dcHXVlUYu7oGdd862C3tffoUDH0n2EPlaElqT/vc3/ujUp5HwBhR785DI4+9
	IBp5RapC6R1eMdhizL8T+c6ApFbZPXLpZFedSY2pO9IOzzbMjDwSYGH9CgoZiEnYVwOjI6ujVbH
	lCDv7UL3BOZgbT5m30nEMups4Yg8NzlLtBWiUs1TiQa4zUw==
X-Received: by 2002:a5d:5885:0:b0:4ae:e824:1fa8 with SMTP id ffacd0b85a97d-4e559599512mr15286313f8f.9.1797336681076;
        Tue, 15 Dec 2026 04:11:21 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: haseeb.ashraf@siemens.com,
	sstabellini@kernel.org,
	julien@xen.org,
	bertrand.marquis@arm.com,
	michal.orzel@amd.com,
	Volodymyr_Babchuk@epam.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	jbeulich@suse.com,
	roger@xenproject.org,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	dpsmith@apertussolutions.com
Subject: [XEN][PATCH v7 0/2] xen/arm: batch physmap updates
Date: Tue, 15 Dec 2026 17:11:11 +0500
Message-ID: <cover.1797310505.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213141537.510757-1-haseebashraf091@gmail.com>
References: <20261213141537.510757-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797336681-CF15E87B-44E52341/0/0
X-purgate-type: clean
X-purgate-size: 11135
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

This series adds a batched removal of guest pages for Arm, with the
XENMEM_remove_from_physmap_batch hypercall that uses it, and a reduction
of the guest-copy overhead of XENMEM_add_to_physmap_batch.

It is what remains of v5. Three of the v5 patches are merged:
IPA-based invalidation (f90d1d932afb), Arm64 range TLBI (f7ae86262ea2)
and removal of the translation-fault flush (63bf1201ae8d). The two
FEAT_nTLBPA patches (v5 patches 2 and 3) are dropped, as FEAT_nTLBPA does
not establish that an IPA invalidation covers combined stage-1 and stage-2
translations (Stefano Stabellini).

Patches:

  #  Change                            Condition and bound
  -- --------------------------------- --------------------------------
  1  XENMEM_remove_from_physmap_batch  Opt-in for callers, Arm with an
     hypercall and its Arm helper      MMU (HAS_PHYSMAP_REMOVE_BATCH),
     (one p2m lock and one range      -EOPNOTSUPP elsewhere
     flush per chunk)
  2  Copy add_to_physmap_batch         EXPERT choice: 1-128 entries;
     entries in chunks                 default 128 on Arm, one elsewhere

Patch 1: results, Xen as L1, creation and destruction of an L2 guest

Patch 1 continues the merged range TLBI work. A range invalidation covers
many pages with a few instructions, but removing one page per hypercall
hands it a one-page range each time. Batching the removals lets Xen
invalidate the range spanned by a chunk with one call of the range helper:
with FEAT_TLBIRANGE that is at most four range operations and one stage-1
invalidation, whatever the chunk looks like. Without the feature the helper
uses one IPA TLBI per page below 512 pages and a full-VMID flush beyond,
and Arm32 always uses a full-VMID flush.

Setup: an AmpereOne host runs Linux 6.18.29-arm64 with KVM as L0. Xen
4.23-unstable and its Dom0 run as an L1 guest, and a DomU is the L2 guest
(8 GiB of RAM). The same Xen image was booted twice. In the "single" boot,
Dom0 removes pages with XENMEM_remove_from_physmap, one page per
hypercall; in the "batch" boot it uses
XENMEM_remove_from_physmap_batch. Each lifecycle creates the DomU, waits 10
seconds and runs "xl destroy". Each boot has one
warm-up, 10 untraced lifecycles for the times and five separate traced
lifecycles for the counts, from a bpftrace script on L0 that counts the KVM
handlers of the TLBI instructions that L1 traps on, for all threads of the
L1 QEMU process, separately for each command and for the 10 second wait
between them.

Table 1: wall clock of each command, untraced, median (range) of 10 runs

  Mode    Creation, s              xl destroy, s
  ------  -----------------------  -----------------------
  single  4.486 (4.103 - 4.761)    3.396 (2.783 - 4.803)
  batch   3.670 (3.584 - 3.809)    2.839 (2.779 - 2.996)

Table 2: TLBI traps emulated by L0 KVM per window, median (range) of five

  Mode    Creation  Wait                      xl destroy
  ------  --------  ------------------------  ------------------------
  single    22,258  13,986 (11,392 - 15,074)  78,086 (73,030 - 83,462)
  batch        189     646 (   568 -    716)   3,787 ( 3,601 -  3,863)

  The five creation windows of each boot all gave the same count.

Creation is 0.82 s shorter with the batch (18.2%), and traced traps fall
from 22,258 to 189 (118x fewer) in creation and from 78,086 to 3,787
(20.6x fewer) in destroy. The destroy command takes the same time in both
modes, about 2.8 s, and can return before Xen finishes the teardown, so the
improvement there is the reduced number of traps. In the single boot the
RIPAS2E1IS and VMALLE1IS counts are equal, one pair per removed page. With
the batch, a small number of range operations invalidates the span of a
chunk. The reduction depends on the mappings removed and their layout,
which were not measured. Two VMALLS12E1IS remain in every creation and
destroy window in both modes. The wait window is the 10 seconds after
creation with the guest running; its traps also fall with the batch.
These results were collected with v7, which invalidates the span of each
chunk rather than flushing each run of GFNs separately.

Patch 2: bulk guest copies in XENMEM_add_to_physmap_batch

Each entry costs three guest accesses: two input reads and one result
write. On Arm each translates the guest address with an AT instruction,
which traps to L0 when Xen runs as a KVM guest. Patch 2 copies a chunk of
entries at once, so the translations are paid once per chunk.

Benchmark: same host and Dom0 as above, with Dom0 vCPU 0 pinned to one L1
CPU and the benchmark on it, and Xen rebooted for each XENMEM_ATPB_CHUNK
value. Each run makes 1,000 calls of 128 XENMAPSPACE_gmfn_foreign entries
that map 128 RAM pages of one paused domain into another, at fresh GFNs.
Every entry is checked and removed afterwards; all 10.24 million entries of
the 80 runs succeeded. Times are medians of five untraced runs per chunk
size. AT traps come from five separate traced runs, which count the
S12E1R and S12E1W entries to L0 KVM's handle_at_s12() for the QEMU thread
of that L1 CPU.

  Chunk  Median us/call  us per entry  AT traps per call
  -----  --------------  ------------  -----------------
      1        2,067.38         16.15              390.2
      2        1,174.96          9.18              197.6
      4          659.23          5.15              100.4
      8          388.44          3.03               51.8
     16          242.21          1.89               27.5
     32          180.52          1.41               15.3
     64          161.78          1.26                9.3
    128          127.59          1.00                6.2

A 128-entry call takes 2,067 us with chunk size 1 and 128 us with 128
(16.2x); per entry, 16.15 us falls to 1.00 us. The AT traps fall from 390
to 6 per call and follow 6 + 3 per additional chunk (the two input copies
and the result copy) within 3.2%. Time against traps fits a line of about
5.1 us per trap (R^2 0.998), so the translations account for the saving.
Scaled linearly from this measurement (not measured at that size), the
calls for an 8 MiB buffer (2,048 entries) take about 33 ms at chunk size 1
and 2.0 ms at 128.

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

Haseeb Ashraf (2):
  xen/memory: add XENMEM_remove_from_physmap_batch
  xen/memory: copy add_to_physmap batch entries in bulk

 CHANGELOG.md                 |   4 +
 xen/arch/arm/Kconfig         |   1 
 xen/arch/arm/p2m.c           |  93 ++++++++++++++++++--
 xen/common/Kconfig           |  16 +++
 xen/common/compat/memory.c   |   4 +
 xen/common/memory.c          | 185 +++++++++++++++++++++++++++++++++++++---
 xen/include/public/memory.h  |  46 ++++++++++
 xen/include/xen/p2m-common.h |  20 ++++
 8 files changed, 343 insertions(+), 26 deletions(-)

base-commit: 2bd1a40c2a3405c2cebdd92c60bcf3ad2c08fdbb
-- 
2.43.0

