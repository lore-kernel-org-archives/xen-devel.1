Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A89606A31D
	for <xen-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYOy+n0w
Received: from list by lists.xenproject.org with outflank-mailman.1528420.1712053 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xckMg-0001ji-Br; Sun, 13 Dec 2026 14:15:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1528420.1712053; Sun, 13 Dec 2026 14:15:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xckMg-0001ja-8J; Sun, 13 Dec 2026 14:15:50 +0000
Received: by outflank-mailman (input) for mailman id 1528420;
 Sun, 13 Dec 2026 14:15:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xckMe-0001jU-B6
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 14:15:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xckMd-00AIqO-Jv
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 15:15:47 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b1ea88d-bab6-0a2a0a5309dd-0a2a45048272-8
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 15:15:47 +0100
Received: from [209.85.218.54] (helo=mail-ej1-f54.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b1ea893-b57f-0a2a45040019-d155da36b57b-3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 15:15:47 +0100
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c516a192844so326957266b.1
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 06:15:47 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.152])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40db0ef8fsm1040406a12.21.2026.12.13.06.15.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 06:15:46 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797171347; x=1797776147; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NuCqz+2F7+V6uB50iTo6Sc39h8vBPjoN2uCZ6/lBdY=;
        b=wYOy+n0wBj4T1NWJcYXRAe7cUl6KAdpcwsLVlmwD3C5V+VpTp84ZiyfUk3jZCDTOAt
         3bl7pah/tnp3YCzlcpA/9jQTrHV/8LiT5X1UIwr0vZbjkX2Yej0xBDeDQ8ghys7Wkh8/
         NIZbfkiSGkBRT3qiB9l/dN4cwKWK9MyH5wOOBQRi2dXlPov8rBdg/kfyjkr0kn4Twfto
         uHIMAVNAOLa4YC7UgdvaxoRqMuDFJhTphegc6Qdyh0imaLQXYunODhS+JOQRNul8c885
         UODsfx777OPB1/NL4hrSdxWFifRY5vno7v8n5rlGaIoZ/zLEUrRaECknd9dJqKK8/6RY
         hqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171347; x=1797776147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9NuCqz+2F7+V6uB50iTo6Sc39h8vBPjoN2uCZ6/lBdY=;
        b=hKRvx8wA/9X7MAJKXJdX9bhGJwfxU83Hu/fiiu1cTChiKabBBkxZIxCno+PjJJlFAA
         o3adH8Ck40zf8r8KB4ZRlRyQFmvug/ht9KA0VmeOeDc5F0Z5wEt/dZZsDX8bmBCai+De
         Qvk7kzma1jnEk/wu3IsKsmSRndNGT+pT+gMKUrgjC+T6KYq6CEPG5kxUqPxjehgOPTxF
         M8mXWkHam/b04pRhqxXpNkHvKtgF2lav7zyqxsfSHBdomOyaXqz0OhFGCNdrLc3iG4vG
         6broN6KXbTNzMn6B7A3c2ANgKGe8/V7gdg38qHVzbBzHWoh7kC8WU6D2S/d93nIBKjF5
         EJ9g==
X-Gm-Message-State: APuU4Z/lvRLSQol0CHauIuji2u18jawc0VCe8fBe47CaES+p0e3OOnwD
	ZAYg7Hqo0BG51atYa9c/y9nsN1ezTsPoV7ba/y2P042ShpiHj9IWi/qv7GYYbA1A
X-Gm-Gg: AZFdTZexMAoZ578hoH598eKQE/D+1r7lozLQ+cukbtFvM371KY2KRIKV+8Ovbx4nykD
	b6/Kelb9yQKaMI+ahfbV2BRRRmksg9BvrFNt1hQ5d65nnz4DYSQHV8EEDBva0I1zNpycoipMmWt
	oid7YnWFcKaPHwqSNXv1a7Bj8iDhLvRcUAE0hTWsBQ/zBxt6eWWeb5/ZNA2gXCiMBEjO983+iQb
	s4HduK7PF/qIkLxMk18gIDhTkpF82UhzXneVg+WCYZZTs/u1jRedbwerXuaJUCr3qfEdqnHlJTk
	d3kXuwKKmW3JTrdMcx/EnSXDfqVV3TFhNSF99yAESy/wOAttyIWP1NP9WJ3AlkkXD4aBgJWf0Zv
	f+nVfT+yw1dlpjWPqPih5CAzfFaUPLPnroWBZy/2TC9mMzWY/HMr6bNH9QmwBzeQ6fWmRunfNRw
	ByZ4BMYdTqI4otlhx9gDD/5NC4sfyPEMoLAQZZcm4aMkkSWwnxwCQ2udjtUZuBt6NyB7A7TPJHn
	c/0xtfGUaGxiFF4vOFuw1eb2c1qBHdh15RnysT2maLwzdWC5AwmKfzXnZEeL0epVWyiwgJT1+H7
	nkhWjHxlvqXsRHEVPGO3v6cR9mcwxnmWc/OloS/ckmc8+5cLdJ815vOepGYfgeEoOl/jwt0CvDD
	pODdXY6Pi7Mt5XjkByZpe9kOm+xo6
X-Received: by 2002:a17:906:d553:b0:c54:9fc0:dfc9 with SMTP id a640c23a62f3a-c55edb1aeffmr235526266b.13.1797171346655;
        Sun, 13 Dec 2026 06:15:46 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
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
Subject: [XEN][PATCH v6 0/2] xen/arm: batch physmap updates
Date: Sun, 13 Dec 2026 19:15:35 +0500
Message-ID: <20261213141537.510757-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795336377.git.haseebashraf091@gmail.com>
References: <cover.1795336377.git.haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797171347-C24CBB50-52C48D7D/0/0
X-purgate-type: clean
X-purgate-size: 10704
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

This series adds a batched removal of guest pages for Arm, with the
XENMEM_remove_from_physmap_batch hypercall that uses it, and an optional
reduction of the guest-copy overhead of XENMEM_add_to_physmap_batch.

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
     (one p2m lock per chunk, one      -EOPNOTSUPP elsewhere
     range flush per run of GFNs)
  2  Optional: copy add_to_physmap_    EXPERT choice of 1-128 entries;
     batch entries in chunks           defaults to 128 on Arm, one elsewhere

Patch 1: results, Xen as L1, creation and destruction of an L2 guest

Patch 1 continues the merged range TLBI work. A range invalidation covers
many pages with a few instructions, but removing one page per hypercall
hands it a one-page range each time. Batching the removals lets Xen
invalidate a run of contiguous GFNs with one range invalidation.

Setup: an AmpereOne host runs Linux 6.18.29-arm64 with KVM as L0. Xen
4.23-unstable and its Dom0 run as an L1 guest, and a DomU is the L2 guest
(8 GiB of RAM). The same Xen image was booted twice. In the "single" boot,
Dom0 removes pages with XENMEM_remove_from_physmap, one page per hypercall;
in the "batch" boot it uses XENMEM_remove_from_physmap_batch. Each lifecycle
creates the DomU, waits 10 seconds and runs "xl destroy". Each boot has one
warm-up, 10 untraced lifecycles for the times and five separate traced
lifecycles for the counts, from a bpftrace script on L0 that counts the KVM
handlers of the TLBI instructions that L1 traps on, for all threads of the
L1 QEMU process, separately for each command and for the 10 second wait
between them.

Table 1: wall clock of each command, untraced, median (range) of 10 runs

  Mode    Creation, s              xl destroy, s
  ------  -----------------------  -----------------------
  single  4.253 (4.174 - 4.454)    2.795 (2.788 - 4.802)
  batch   3.699 (3.547 - 3.792)    2.792 (2.782 - 2.996)

Table 2: TLBI traps emulated by L0 KVM per window, median (range) of five

  Mode    Creation  Wait                      xl destroy
  ------  --------  ------------------------  ------------------------
  single    22,258  14,146 (12,672 - 16,472)  77,926 (75,046 - 88,454)
  batch        189     662 (   640 -    710)   3,614 ( 3,573 -  4,089)

  The five creation windows of each boot all gave the same count.

The creation takes 0.55 s less with the batch (13.0% shorter), and the
traps fall from 22,258 to 189 (118x fewer) in the creation and from 77,926
to 3,614 (21.6x fewer) in the destroy. The destroy command takes the same
time in both modes, about 2.8 s, and can return before Xen finishes the
teardown, so the improvement there is the reduced number of traps. In the
single boot the RIPAS2E1IS and VMALLE1IS counts are equal, one pair per
removed page; with the batch, one pair covers a run of GFNs. The gain
differs between windows (118x and 21.6x); it depends on how contiguous the
removed pages are, which was not measured. Two VMALLS12E1IS remain in
every creation and destroy window in both modes. The wait window is the
10 seconds after the creation with the guest running; its traps also fall
with the batch.

Patch 2 (optional): bulk guest copies in XENMEM_add_to_physmap_batch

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

Why optional: the patch benefits my downstream use case, where a
virtio-gpu backend installs host-visible GPU memory into a guest with
XENMEM_add_to_physmap_batch, in batches of up to 1024 entries that all
succeed, and the guest waits for them. I am not sure it would benefit
upstream in the same way. The in-tree callers I found either send one entry
per hypercall (Linux privcmd foreign mapping with 4 KiB pages) or are
ACPI-only (device MMIO mapping in Dom0), and bare metal was not measured.
The patch is independent of patch 1 and can be dropped without affecting
it.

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

 CHANGELOG.md                 |   3 +
 xen/arch/arm/Kconfig         |   1 +
 xen/arch/arm/p2m.c           | 100 +++++++++++++++++++++---
 xen/common/Kconfig           |  15 ++++
 xen/common/compat/memory.c   |   4 +
 xen/common/memory.c          | 182 +++++++++++++++++++++++++++++++++++++++----
 xen/include/public/memory.h  |  43 +++++++++-
 xen/include/xen/p2m-common.h |  20 +++++
 8 files changed, 342 insertions(+), 26 deletions(-)

base-commit: 2bd1a40c2a3405c2cebdd92c60bcf3ad2c08fdbb
-- 
2.43.0

