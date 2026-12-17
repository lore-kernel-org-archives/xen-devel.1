Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6855606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bQmiDQuP
Received: from list by lists.xenproject.org with outflank-mailman.1536395.1716529 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6GN-0001aB-Lu; Thu, 17 Dec 2026 07:50:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536395.1716529; Thu, 17 Dec 2026 07:50:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6GN-0001a4-Hs; Thu, 17 Dec 2026 07:50:55 +0000
Received: by outflank-mailman (input) for mailman id 1536395;
 Thu, 17 Dec 2026 07:50:55 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xe6GN-0001Zy-1n
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 07:50:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6GM-005Ask-Ae
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:50:54 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b23945e-2eae-0a2a0a5409dd-0a2a4504e508-2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 08:50:54 +0100
Received: from [209.85.214.175] (helo=mail-pl1-f175.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b23945b-b57f-0a2a45040019-d155d6afd058-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 08:50:53 +0100
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f066274caeso2676685ad.2
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 23:50:52 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.5.58])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a56039sm64772075ad.27.2026.12.16.23.50.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:50:50 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797493851; x=1798098651; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TStHDU+CKOeHQOhPPbs+MwKgM3XKa2uFQcxkPZZ0OXo=;
        b=bQmiDQuP4D4AyvtYwh3LcdkbVu2iin2CkRzdY4jymUDnuCSYl9NhKAuXnGTG9f8RsM
         pKvSKBdwWjg5cbleIO24p9zDrcoi9n0KSfeaeq0yy6gcenDG9mDN6lKf8OBekr0/vY58
         kt53cLqIf/tFM4vrg0A0Z+10qNC3bdQxGuT1F8z2hQUlAakeGTybb78cZutzyMVE1sHI
         rvNrJQCExGssfmx4SvG8Dj37jrJ6qNSOvu+OfnU0/pbH2Cplrrpi/I7hL1zIlSGQkFmH
         Ygq7PVsgwvER30zzFSNy7ESM5gTSFZCqg05sx8HEuukElrNfPbsIMPjw7fr90Ltz7Fsn
         HN7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493851; x=1798098651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TStHDU+CKOeHQOhPPbs+MwKgM3XKa2uFQcxkPZZ0OXo=;
        b=MCLLKZZcfPOOtgsVmid9kzQoaFqimudmN2FhTWg7CorHN/jk4pMES5CqSgtuRuZD7s
         4sVO0NWJk8kP3/gCQqLbHJXUATxpvu575IyRb/80lqvIHn2JosYVqHC41hWLDMjlTN9J
         mCWbirgo7A9u0qdsq38po5asm1PekXkQM2r1vELLW2uBYoFIa8obFWC0IyhM5sPM1rsr
         NVcR7f/CgGdTItbgJNjlJMOez2dncUdUwBV1B5bO/w6NGh5BoEfYnTFSmc8yzsMhDmet
         ge90MuipgH+1QJITjw1phv81M+4CNfh6eX8mvKgzejEdGaEpIJ49pVMBNW68Fvmoht51
         bd8A==
X-Gm-Message-State: AB4q+uF4yLLfC3ECuY0BeGWxKbWi/9g2CBIU4AT2glDhlNUu1jTm5Ilu
	x9VZHvCCuZwW5FCG2Q+DAAMOvk5uTGbfvVicmCmuTrWYMVW/9KJE/ExJSW8sbvdiUn8=
X-Gm-Gg: AZFdTZeoRXg37iqwg07jW+9Isz0Bhu68z2uLIVpiT3OtCJUMpIcz14t6u516OWC50uh
	812ZG43C2+60C3Gi/aH2q3EVmXQ+BJIKEZJtMnpyoDe3yCW1Hhx/jsYXKzCg1BQnVSTaZR9DhXc
	BaQk8pPMc/sczHEODyfacG2I2/iYz0rNtu17+ESeiTArqBbiKP62iMijMIITkM8zSLddj7vjJB9
	R2XaOw47WvQHHajJ6WRyP0utoZS7fgdyGxWsMwsFZIbmdMw7hbJ1AZ9cymrVlW5Eo2kYly1IhJc
	i2QEtZgAMmdxe8NdlszNmDhDsyqE5DjhOW5GVLycAC6nVjvIH2WCbiuP9vEtWcAA9z4mJBlHWb8
	ppUWbwyBDPbFhtdE4Q3NL8gqLC1PFdQrgB4RQBsOiZSzHg8H25/Y6USrWw8kfDJN3TsNtA4SAXp
	SFwiwQQYL+OWX9IZfriO74v62VHgN9GGAfiDvD5Xx2GujYCbGEOQFivmCGTlite/Hr7yRmVommL
	eockxC1ci2WaGiC3YuLRSvWB0SrltK4Xr/xqR3YOJvatNOol+plmzheHhzXJFs0T58X7Obm3Bqz
	EjczUwBHIIzMDLyqI+IOv/7xz548mye5BIXvZOd8UlPls95wSTAi9paRJysg7PJ8dy9QMzx8suy
	Q4IKInjLHvqKAvD4LS1OBlkmNcnsxYHze5/fjLC2DBcSxbZo=
X-Received: by 2002:a17:902:fc48:b0:2f1:950d:f7ee with SMTP id d9443c01a7336-2f54888227cmr11450625ad.2.1797493851049;
        Wed, 16 Dec 2026 23:50:51 -0800 (PST)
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
Subject: [XEN][PATCH v8 0/3] xen/arm: batch physmap updates
Date: Thu, 17 Dec 2026 12:50:33 +0500
Message-ID: <20261217075036.173978-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797310505.git.haseeb.ashraf@siemens.com>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797493853-C24CBB50-C7645784/0/0
X-purgate-type: clean
X-purgate-size: 13446
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

This series adds a batched removal of guest pages for Arm, with the
XENMEM_remove_from_physmap_batch hypercall that uses it, a reduction of the
guest-copy overhead of XENMEM_add_to_physmap_batch, and a cheaper
invalidation of the batched removal on CPUs without FEAT_TLBIRANGE.

It is what remains of v5. Three of the v5 patches are merged: IPA-based
invalidation (f90d1d932afb), Arm64 range TLBI (f7ae86262ea2) and removal of
the translation-fault flush (63bf1201ae8d). The two FEAT_nTLBPA patches (v5
patches 2 and 3) are dropped, as FEAT_nTLBPA does not establish that an IPA
invalidation covers combined stage-1 and stage-2 translations (Stefano
Stabellini).

Patches:

  #  Change                            Condition and bound
  -- --------------------------------- --------------------------------
  1  XENMEM_remove_from_physmap_batch  Opt-in for callers, Arm with an
     hypercall and its Arm helper      MMU (HAS_PHYSMAP_REMOVE_BATCH),
     (one p2m lock per chunk; one      -EOPNOTSUPP elsewhere
     range flush with FEAT_TLBIRANGE,
     one flush per page without)
  2  Invalidate stage-1 once per       Arm64 without FEAT_TLBIRANGE
     batch, without FEAT_TLBIRANGE
  3  Optional: copy                    EXPERT choice: 1-128 entries;
     add_to_physmap_batch entries      default one
     in chunks

Patch 2 is separate from patch 1 on purpose. Patch 1 is what was asked for
in the review of v7, and Table 2 below measures it alone, while patch 2 is
a further optimization that can be reviewed, or dropped, on its own.
Patches 1 and 2 can be squashed into one on request. Patch 3 is optional:
it targets the cost of guest copies that trap to an outer hypervisor, so it
is most useful in nested setups. It is independent of patches 1 and 2 and
can be dropped without affecting them.

Results

The results of v7 are in the v7 cover letter,
https://lore.kernel.org/all/cover.1797310505.git.haseeb.ashraf@siemens.com/
: the wall clock of the creation and destruction of an L2 guest, the TLBI
traps emulated by L0 KVM, both with FEAT_TLBIRANGE in use, and the
benchmark of the bulk-copy patch (patch 2 in v7). They are not repeated
here.

With FEAT_TLBIRANGE, patch 1 invalidates as in v7, so the v7 results still
apply to it. The chunk is now 128 entries instead of 256; the Dom0 caller
used in the tests sends at most 128 entries per hypercall, so it is not
affected. The benchmark of the bulk-copy patch was run with the v7 code. v8
shares the storage of two of its buffers and makes the same guest copies.
In it, a 128-entry call that maps 128 pages took 2,067 us with a chunk of
one entry and 128 us with 128 (16.2x).

Patches 1 and 2 without FEAT_TLBIRANGE

Following the review of v7, patch 1 now invalidates each removed page right
after its removal on CPUs without FEAT_TLBIRANGE, as
XENMEM_remove_from_physmap does, and patch 2 is new. To measure this path,
range TLBI is intentionally disabled in the runs below, although the
AmpereOne host has FEAT_TLBIRANGE. The setup is the one of the v7 cover
letter: AmpereOne host with KVM as L0, Xen and its Dom0 as L1, an 8 GiB
DomU as L2, the same lifecycle (create the DomU, wait 10 seconds, run "xl
destroy") and the same bpftrace script on L0, which counts the entries of
the KVM handlers of the TLBI instructions that L1 traps on. The tables give
these counts per window and per TLBI opcode, median (range) of five traced
lifecycles. The wall clock was not measured in these runs. For a
like-for-like comparison with v7, these runs use a chunk of 256 entries in
patch 1, as v7 does, although v8 has 128 since its buffers are on the
stack. The Dom0 caller sends at most 128 entries per hypercall, so a chunk
of 128 does not split any of its batches.

Table 1: v7, TLBI handler entries per window, median (range) of five

  TLBI opcode   Creation  Wait                      xl destroy
  ------------  --------  ------------------------  ------------------------
  IPAS2E1IS       11,128   7,536 ( 7,088 -  8,528)  39,634 (39,234 - 40,914)
  RIPAS2E1IS           0       0 (     0 -      0)       0 (     0 -      0)
  VMALLE1IS           93     315 (   307 -    350)   1,786 ( 1,779 -  1,883)
  VMALLS12E1IS         2       0 (     0 -      0)       2 (     2 -      2)
  All handlers    11,223   7,851 ( 7,396 -  8,878)  41,415 (41,024 - 42,799)

Table 2: v8 patch 1 only, TLBI handler entries per window, same format

  TLBI opcode   Creation  Wait                      xl destroy
  ------------  --------  ------------------------  ------------------------
  IPAS2E1IS       11,128   7,232 ( 6,816 -  7,760)  39,154 (38,722 - 42,994)
  RIPAS2E1IS           0       0 (     0 -      0)       0 (     0 -      0)
  VMALLE1IS       11,128   7,232 ( 6,816 -  7,760)  39,154 (38,722 - 42,994)
  VMALLS12E1IS         2       0 (     0 -      0)       2 (     2 -      2)
  All handlers    22,258  14,464 (13,632 - 15,520)  78,310 (77,446 - 85,990)

Table 3: v8 all patches, TLBI handler entries per window, same format

  TLBI opcode   Creation  Wait                      xl destroy
  ------------  --------  ------------------------  ------------------------
  IPAS2E1IS       11,128   7,664 ( 6,736 -  8,688)  40,370 (39,810 - 43,394)
  RIPAS2E1IS           0       0 (     0 -      0)       0 (     0 -      0)
  VMALLE1IS           93     326 (   291 -    357)   1,816 ( 1,746 -  1,935)
  VMALLS12E1IS         2       0 (     0 -      0)       2 (     2 -      2)
  All handlers    11,223   7,991 ( 7,027 -  9,045)  42,187 (41,558 - 45,292)

  The five creation windows of each table all gave the same counts.

Table 2 is patch 1 alone: IPAS2E1IS and VMALLE1IS are equal, one pair per
removed page, as when removing one page per hypercall. The creation window
has 22,258 handler entries, the same as the "single" boot of the v7 cover
letter, so there is no regression against the removal of single pages.

With patch 2 (Table 3) the stage-1 invalidation is done once per chunk
instead of once per page. VMALLE1IS falls from 11,128 to 93 in creation,
from 7,232 to 326 in the wait window and from 39,154 to 1,816 in destroy.
All handlers fall from 22,258 to 11,223 in creation (49.6% fewer), from
14,464 to 7,991 in the wait window (44.8% fewer) and from 78,310 to 42,187
in destroy (46.1% fewer). IPAS2E1IS does not change: one per removed page,
11,128 in creation.

Table 1 and Table 3 are the same within the ranges on this workload. In
creation IPAS2E1IS is 11,128 in both, the number of removed pages, so the
v7 span had no gaps. They differ for sparse batches, which these counts do
not show: without FEAT_TLBIRANGE v7 invalidated every page between the
lowest and the highest removed GFN, including pages that were not
removed, up to the limit of the full-VMID flush, while patch 2
invalidates only the removed pages. Stefano measured this with QEMU,
where two removed pages 510 apart cost 550 us instead of 25 us. Two
VMALLS12E1IS remain in the creation
and destroy windows in all tables, as in the v7 cover letter.

Patch 3, the optional one, is not part of the comparison. XENMEM_ATPB_CHUNK
defaults to one, which does not change the behaviour of
XENMEM_add_to_physmap_batch.

Changes in v8:
- Patch 1: without FEAT_TLBIRANGE, invalidate each page right after its
  removal, as XENMEM_remove_from_physmap does, rather than one range over
  the span, which costs a TLBI per page of the span. Unchanged with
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

Haseeb Ashraf (3):
  xen/memory: add XENMEM_remove_from_physmap_batch
  xen/arm: invalidate stage-1 once per batch without FEAT_TLBIRANGE
  xen/memory: bulk-copy add_to_physmap batch entries

 CHANGELOG.md                       |   4 +
 xen/arch/arm/Kconfig               |   1 +
 xen/arch/arm/include/asm/mmu/p2m.h |   5 +
 xen/arch/arm/mmu/p2m.c             |  48 ++++++++++++
 xen/arch/arm/p2m.c                 | 156 ++++++++++++++++++++++++++++++++--------
 xen/common/Kconfig                 |  15 ++++
 xen/common/compat/memory.c         |   2 +
 xen/common/memory.c                | 142 +++++++++++++++++++++++++++++++++----
 xen/include/public/memory.h        |  46 ++++++++++++
 xen/include/xen/p2m-common.h       |  18 +++++
 10 files changed, 388 insertions(+), 49 deletions(-)

base-commit: 2bd1a40c2a3405c2cebdd92c60bcf3ad2c08fdbb
-- 
2.43.0

