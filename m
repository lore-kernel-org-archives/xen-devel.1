Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9B2606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=kk/brrgb
Received: from list by lists.xenproject.org with outflank-mailman.1527282.1711998 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcUSm-0004oM-5u; Sat, 12 Dec 2026 21:17:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527282.1711998; Sat, 12 Dec 2026 21:17:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcUSm-0004oE-33; Sat, 12 Dec 2026 21:17:04 +0000
Received: by outflank-mailman (input) for mailman id 1527282;
 Sat, 12 Dec 2026 21:17:02 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcUSk-0004o7-20
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 21:17:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcUSj-00AQCD-BV
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 22:17:01 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db987-e002-0a2a0a5209dd-0a2a45078358-36
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:17:01 +0100
Received: from [79.135.106.99] (helo=mail-10699.protonmail.ch)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db9cc-b4ea-0a2a45070019-4f876a638e4f-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:17:01 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797110220; x=1797369420;
	bh=bvCJiS4/rN+2c+4quXZzyhHOrBx+SEimJsIs0+l3TzM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=kk/brrgbbCU5vWqMx3WrC8dxdDrOfNzwBR+n9f/X0D6cpAdDD9ZDsY9iEgjuR+K0t
	 u7GZEkXyP9Q0zcuQHuIe/Yv+adadELfOiiTa4UCiPYTZqirGscHwumy9iEHbnCiv0K
	 gKW0J4dR9ltBRJMBskcv/8nZrvCK28BUF2j+UBHhJbchySAzKJo2+ZWXTrWdPmDgXO
	 BeluXjmwhrkVTvOUA6g1TWVu2VhYV877Xt09lEy+UkSJ9/XFNUlYxG+A/i7qd7W0Pv
	 J4U3t0VX2dUarL50G3GobjTj/ggYH53AgaNpxnBhkeo6EDureI1+MkoU81gwOlgjX6
	 MMOmda0mwMhMg==
Date: Sat, 12 Dec 2026 21:16:57 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>
Subject: [RFC PATCH 0/2] VT-d: walk all fault registers and stop RMRR scope walks at the end
Message-ID: <179711021235.3735659.5086459426218107048@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: afe04f8af0adbeab97c2d27d1c0c2a56e55d3058
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ef75cf/1797110221-344CBAE4-45791D9D/0/0
X-purgate-type: clean
X-purgate-size: 2522
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small, independent VT-d fixes.

Patch 1 makes clear_fault_bits() clear all fault recording registers.
Today it stops after the first one, so on an IOMMU with several of
them, F bits left in the others (and with them PPF) stay set after the
IOMMU is enabled or resumed.

Patch 2 stops for_each_rmrr_device() from reading one element past the
end of the RMRR device scope array at the end of every walk. The value
is never used, so this is a correctness fix only.

I don't know of a security impact for either.

There is no Signed-off-by: I contribute under a pseudonym, so I can't
certify the DCO. If the changes look right, please take them over
under your own name. The patches and this analysis were prepared with
an AI coding assistant.

Tested on staging fd1959f8f6f5 (x86_64, gcc 13.3), Xen booted under
QEMU q35 with an emulated intel-iommu (intremap=3Don) inside KVM.

Patch 1: QEMU's VT-d model has a single fault recording register, so
for this test QEMU was built with four (DMAR_FRCD_REG_NR =3D 4) and sets
F in FRCD[0..2] and PPF at reset. QEMU's trace of the register state
when Xen writes FSTS at the end of clear_fault_bits():

  stock:   FRCD[0..3].F=3D[0,1,1,0] FSTS=3D0x2 (PPF=3D1)
  patched: FRCD[0..3].F=3D[0,0,0,0] FSTS=3D0x0 (PPF=3D0)

Patch 2: the extra read isn't visible in Xen, because xmalloc rounds
the small array up. The macro was checked in a userspace build with
AddressSanitizer and a one-entry scope: the stock macro reports
"heap-buffer-overflow ... READ of size 2", the patched one walks the
entry and stops. Xen with "rmrr=3D0xf0=3D00:02.0" registers the RMRR with
both versions ("Adding RMRR for 1 device ([0]: 0x10) range [f0-f0]").

Regression: Xen with both patches (debug and release), booted with
"iommu=3Dforce,verbose rmrr=3D0xf0=3D00:02.0", brings up a Linux dom0 with
DMA and interrupt remapping enabled, runs an HVM guest (XTF selftest
passes) and logs no IOMMU faults, same as stock.

Not tested: real VT-d hardware.

Logs, the QEMU change and the test code:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/9c59367ef779dc=
3a476fadacfc69e426e95e919d/proofs/xen__staging-rfc-e2e-2026-12-12/README.md

faycalbaklouti (2):
  VT-d: clear_fault_bits() should walk all fault recording registers
  VT-d: check the index before reading the RMRR device scope array

 xen/drivers/passthrough/vtd/dmar.h  | 4 ++--
 xen/drivers/passthrough/vtd/iommu.c | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)



