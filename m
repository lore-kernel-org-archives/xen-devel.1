Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88E4606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=iJWQ/Je+
Received: from list by lists.xenproject.org with outflank-mailman.1551643.1723360 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi84t-0006TX-Ve; Mon, 28 Dec 2026 10:35:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551643.1723360; Mon, 28 Dec 2026 10:35:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi84t-0006TQ-Qw; Mon, 28 Dec 2026 10:35:43 +0000
Received: by outflank-mailman (input) for mailman id 1551643;
 Mon, 28 Dec 2026 10:35:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@swg.vates.tech>)
 id 1xi84s-0006TK-LU
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:35:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi84q-004EB7-Mw
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:35:40 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@swg.vates.tech>)
 id 6b323b74-e002-0a2a0a5209dd-0a2a4504aac8-16
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:35:40 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@swg.vates.tech>)
 id 6b323b7c-b57f-0a2a45040019-b9ff1c1284eb-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:35:40 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc3851060005ffa.009 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 10:35:37 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id EB959920043;
 Mon, 28 Dec 2026 10:35:35 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=8cDC29oLX0Q7OyVxQ+DUZ/K7SKXHu9vcW/LRzjmedag=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:feedback-id;
 b=iJWQ/Je+EnL0SvEG0SKq+cpJ27BDOWFjhHEuyGdx7ViG3fJ+3hd6zL3JP3Xb9dLYsiPB10Al5
 WOPqXp9OrfrDDD6pRnf3WPYgg5MBbazuYu29k44MAn2bSBAAJ4f8UJRlPFnYLwCZn8SXSAXegEn
 1UWyHD35fJt35E4Xea1pC71qXqfzebAjaewb3AJrQZ9693RSEAgSlV6QV1ZFqGnIeLV+c0VLGAI
 x+RZ+WfliE3HKyH+XLT3Iu8U9+HkfYSSW/9bwgHeS8+tuZpWwhv3kVsBWhRHgcRfFSJi2ii8e7V
 fOVSKHQmM/L+I6oqSv6E825VTy4PhAEo+6JVgR9Xbayw==
X-Zone-Loop: 413ae0e2e866c33a0966b7a909df96a2ec1ac6a888b8
x-campaign-type: default
x-transaction-id: 33199d3d-ab63-421b-b309-f9988c2a7432
x-swg-uid: 01-73bce4d0-2db4-4d44-baa9-2a003cd56388
X-Mailer: Sweego
Message-ID:
 <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
x-swg-bid: 1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Hiago De Franco <hfranco@baylibre.com>,
	Michal Orzel <michal.orzel@arm.com>
Subject: [XTF][PATCH v2 0/8] Add minimal RISC-V support
Date: Mon, 28 Dec 2026 11:35:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261126-riscv-support-98e604a3e407
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798454084; l=4338; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=iTMhbhA86iOJJ2XCY+ERP3bCC8sn1HZti0erLCDkdF8=; b=312wdWA3FguD2QX8/kKAtxXD0DNkToRmdH4pq9WQksUgArSqzmLrDFvH5di8+F/FSEJcXRZe+ PF3yWqN1dCFCd9L52VR4MiSUmlTRLuwn0RvYFweUlZaQLh/15ZNBgOC
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798454136212
X-purgate-ID: tlsNG-ebf023/1798454140-C0CDFB50-66EEB379/0/0
X-purgate-type: clean
X-purgate-size: 4340
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

XTF only builds for x86, so it can't be used to test Xen on RISC-V. This
series makes the build system compatible with multiple architectures and
adds enough RISC-V support to build a test image that Xen can boot as an
RV64 guest.

It is built on earlier work from Andrew Cooper's arm-wip branch [1]: Michal
Orzel's multi-arch build refactor (patch 2, reworked) and Andrew's RISC-V
prototype (patch 4).

There is no libxtf support for RISC-V yet. Xen on RISC-V doesn't support
hypercalls yet either, so the only test is a stand-alone stub. It prints
its result through the legacy SBI console and spins, because it has no way
to shut the domain down yet.

This series:
    1: Pass -fno-pic to the assembler too
    2-3: Refactor build system to support multiple arch, and restrict
         tests to the environments of their architecture
    4-5: Add minimal riscv build support and make the test image loadable
         by Xen
    6: Add a minimal RISC-V stub test
    7: CI: build-test RISC-V
    8: Add a MAINTAINERS file

On x86, the same tests are built for the same environments as before, so no
functional changes.

The test boots as a dom0less guest under QEMU and it was tested on top of
staging branch.

v1 was a GitHub pull request [2], as Andrew suggested. v2 is sent to the
mailing list instead, to get a more public review.

Test CI pipeline:
https://github.com/baptleduc/xtf/actions/runs/51857973407

[1] https://github.com/andyhhp/xtf/commits/arm-wip
[2] https://github.com/andyhhp/xtf/pull/17

---
Changes in v2:
- Address Oleksii's review of v1. The details are in each patch. Calling
  xtf_main() instead of test_main() is left for a follow-up, as it needs
  hypercall and console support on RISC-V.
- Replace the CODEOWNERS file with a Xen style MAINTAINERS file (patch 8).
- Link to v1: https://github.com/andyhhp/xtf/commits/11bd802a08f10c8e73d8b8460d142b06ea3de85f
---
Baptiste Le Duc (7):
      build: pass -fno-pic to the assembler too
      build: restrict tests to the environments of their architecture
      riscv: add minimal build support
      riscv: make the test image loadable by Xen
      tests: add a minimal RISC-V stub test
      CI: build-test RISC-V
      MAINTAINERS: add a MAINTAINERS file

Michal Orzel (1):
      build: refactor build system to support multiple arch

 .github/workflows/build.yml          |  44 +++++++++--
 INSTALL                              |  10 ++-
 MAINTAINERS                          | 146 +++++++++++++++++++++++++++++++++++
 Makefile                             |   4 +-
 arch/riscv/head.S                    |  50 ++++++++++++
 arch/riscv/include/arch/asm_macros.h |  21 +++++
 arch/riscv/include/arch/config.h     |  17 ++++
 arch/riscv/include/arch/image.h      |  13 ++++
 arch/riscv/include/arch/link.lds.h   |  24 ++++++
 arch/riscv/include/arch/page.h       |  16 ++++
 arch/riscv/include/arch/setup.h      |   9 +++
 arch/riscv/setup.c                   |   5 ++
 build/common.mk                      |  60 +++++++-------
 build/gen.mk                         |  38 +++++----
 build/riscv/arch.mk                  |  27 +++++++
 build/riscv/files.mk                 |   4 +
 build/x86/arch.mk                    |  36 +++++++++
 build/{ => x86}/files.mk             |   0
 common/link.lds.S                    |   6 +-
 config/default-riscv.cfg.in          |   6 ++
 docs/all-tests.dox                   |   2 +
 docs/introduction.dox                |  12 ++-
 tests/argo/Makefile                  |   2 +-
 tests/cpuid-faulting/Makefile        |   2 +-
 tests/cpuid/Makefile                 |   2 +-
 tests/debug-regs/Makefile            |   2 +-
 tests/example/Makefile               |   2 +-
 tests/msr/Makefile                   |   2 +-
 tests/selftest/Makefile              |   2 +-
 tests/stubriscv/Makefile             |   9 +++
 tests/stubriscv/main.c               |  46 +++++++++++
 tests/xsa-122/Makefile               |   2 +-
 tests/xsa-188/Makefile               |   2 +-
 tests/xsa-317/Makefile               |   2 +-
 34 files changed, 563 insertions(+), 62 deletions(-)
---
base-commit: f4813a8980d05bf66691ae3a289456692103ecb4
change-id: 20261126-riscv-support-98e604a3e407

Best regards,
-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>


