Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42AF606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxZ6YXSm
Received: from list by lists.xenproject.org with outflank-mailman.1548783.1722753 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq1j-0003LP-Re; Thu, 24 Dec 2026 21:07:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548783.1722753; Thu, 24 Dec 2026 21:07:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq1j-0003LI-P0; Thu, 24 Dec 2026 21:07:07 +0000
Received: by outflank-mailman (input) for mailman id 1548783;
 Thu, 24 Dec 2026 21:07:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xgq1i-0003LC-Hc
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 21:07:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgq1g-00CXA8-EM
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 22:07:04 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d8903-bab6-0a2a0a5309dd-0a2a450ba286-44
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:04 +0100
Received: from [74.125.82.179] (helo=mail-dy1-f179.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d8976-c87a-0a2a450b0019-4a7d52b3e568-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:04 +0100
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-33fb4680717so3404341eec.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:07:03 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm58042198c88.8.2026.12.24.13.06.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:07:01 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798146422; x=1798751222; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4mS4crnGakR8XGmRFa+xxe+NymUzrXbxZ/N15FUyzU=;
        b=ZxZ6YXSmajSHQFYyA7wcQCTKgOHq5GcvTFKJNFvfp82lv0gjRporNGxt+Oh2Nczpf6
         leDMF3M8in91L2ujSsW2wqU4wRSHgTzxDiQO1MI/D4pKQip3TlH9L9vMM2CmDkZblkCQ
         xbcpi9/EdNSJAPlueZbRKTFP+Twcy2MiqXqR8min+TI8lXHPg+CTVlvsbodpeSt3e5jx
         /HfzSqJovosVSmpjHs1PrKO/GWGWSFNzKCuA0XQud9zP5Ka0genlIVsrkJ+gACOph2hu
         Eh9CyfLRH/Fa71j3Aa/FnuR37+feHTkgivc+S5zzLreRF7+fIKMOGXkStkLErZT2u431
         Nreg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146422; x=1798751222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d4mS4crnGakR8XGmRFa+xxe+NymUzrXbxZ/N15FUyzU=;
        b=UvXKNsGqsmdfw92oCfDYSBipSuV2x8QrXjq6PYicYyC2aV5TZ9bqP/f8RrVPZ5B/zT
         x0rRPvnnd7l6rIpQr5fr3JBX/J/ilbIHe9MPWrVz8UmgTGBp5q4Pf1lWhBDia2Ji0d/l
         zsWZVSdTzPuI6xDvFPepMnpXKCf/B8YBqucz8hDNn6YY26slg0rAb6L/Sr8M6x78H6Y/
         cuoYjwA6Yvhlw+FRKA8JNvRTZl18wIo90PMW8VzlEFoVm5gkI+B5HXRS8k0mWAKK3lRn
         T9lOtD5IXQneb14F/1WFNsk5Ot0akROSsvL8plgkrtj7Q3S66ax2oFlsRJmy2Xz35Vve
         1l5A==
X-Gm-Message-State: AB4q+uHv2w4nnuwKDcIKDi3thmtLHjLCPY2HdtJmtP3mIoEd9Z1bITWU
	GCCOPiOyjvpNSmrux1XUY5f3fq20ic9CfcSJZzSD1DRmWYZtKu6vuAKgkcn5CQ==
X-Gm-Gg: AZFdTZeEMYHF3ECewE8L9+0WI2mByhCUwsiJMIoNqKK9xdffbHE6U1VYCLkduEmglNE
	pQkzkIAAh6crpJ8iHR7cRX9PgGYNVQoHmRlcUgEdZ9ELmmbZux5d36Tsm3tqv0CQm3RRZVpwIJ/
	DhQHX6Y2ZSRCLqxkWrtc1FiNk0Aq/FN2XJ2o9t+Bvfm67UHnZOKZkfz37QnS9hfLF5LQvq48BAN
	6F9tSa/IApdegvXPMri4KgB5MMPUY47oa+O2lDjwXtScmvpDG8Zw+k9PaqfYra54CqFN3acCHRm
	z1/0gc5yFiothMFCnmZHiV8VQWGkLefQmylpmEmYrA1XedcwOx/sT5i6ngIwqiJG2d0TFdh//dN
	Z1y71GFd4geUy5rJJHmqGkunRXX7cs/gq7ldnsAkeooeWwZFKmHs8Jh39EpZLZH8GjyFllQPUku
	Dp21+KLkJqPPkF8tHk6Oj93pqI56WDhE39kpKmZ0nkCNcm9fo/XM4HPme5M9r/XGNiCcTUHS8XU
	+q+EJAumO61vdlZdpTZgcmMN4ebWBNvZgghERFEs//iVzpabwCc6QeVNc+jaorLcxGGcWBr+SNT
	f1josl/z6SONPEfXQObz7l5viJGrbYyS/jYtg1tEWlv0TTmlP6KCIjQtfJb38rOFh4kpu2aKPct
	CipsGX2pMLQ4gK4zaeWoBeWo=
X-Received: by 2002:a05:7300:3241:b0:387:464a:9778 with SMTP id 5a478bee46e88-38b2790ab45mr15095058eec.13.1798146421880;
        Thu, 24 Dec 2026 13:07:01 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Leonid Komarianskyi <leonid_komarianskyi@epam.com>,
	Daisuke Nishimura <nishimura@valinux.co.jp>,
	Deepak Das <deepakdas.linux@gmail.com>
Subject: [PATCH 0/6] xen/arm: Virtualise the PMU for vPMU domains
Date: Thu, 24 Dec 2026 21:06:04 +0000
Message-ID: <20261224210611.146084-1-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1798146424-6611664D-DA5C8AC2/0/0
X-purgate-type: clean
X-purgate-size: 3867
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Arm vpmu option only removes the PMU traps. The registers are not
part of the vCPU context, the overflow interrupt is not delivered, and
the guest is not told about the PMU, so perf in the guest can at best
count, and counts leak between vCPUs sharing a pCPU.

This series builds on commit d33b42329f ("xen/arm: Set MDCR_EL2.HPMN
for domains with vPMU enabled") and:
 1. saves and restores the PMU registers on context switch;
 2. adds hardware-mapped virtual PPIs to the vGIC: Xen handles the PPI,
    injects a virtual PPI with the HW bit set, and moves the active
    state of the PPI with the vCPU when it changes pCPU;
 3. forwards the PMU overflow PPI to the running vPMU vCPU as
    GUEST_PMU_PPI (23), using patch 2, so the guest's EOI deactivates
    the physical PPI and Xen masks nothing;
 4. stops the guest's counters while Xen runs, as the guest can set
    PMEVTYPER<n>.NSH and there is no MDCR_EL2.HPMD before PMUv3p1;
 5. adds an arm,armv8-pmuv3 node to the guest device tree;
 6. adds dom0=vpmu so the hardware domain can use the PMU too. Like the
    timer, it uses the host PMU PPI.

The guest accesses the PMU directly, as today. The new vGIC has no
hardware-mapped PPIs, so with CONFIG_NEW_VGIC the vPMU gets no
interrupt.

Testing

Built for arm64, arm64 with CONFIG_NEW_VGIC, and arm32 at every patch.
Run on a NanoPC-T4 (RK3399) with a debug build of this series on
staging, Linux 7.2 in Dom0 (dom0=vpmu, four vCPUs pinned to the A53s)
and in a DomU (vpmu = 1, two vCPUs on the A72s):
 - perf stat in Dom0, for example 8.2G cycles and 15.9G instructions
   for a dd;
 - perf record -F 10000 and -c 200000 in both, and perf record in
   Dom0 and the DomU at the same time;
 - the DomU's vCPUs re-pinned between the two A72s in a loop while
   perf record runs, which moves the active PPI between pCPUs;
 - both DomU vCPUs pinned to one pCPU while perf record runs;
 - CPU 1 of the DomU taken offline and online 20 times under load.
perf reported no lost samples, and xl dmesg showed no "unable to
inject", WARN, BUG or assertion.

Open questions:
 - Patch 4 toggles PMCR.E on every entry and exit. On PMUv3p1 and
   later, MDCR_EL2.HPMD could be used instead. Worth doing in this
   series?
 - Is the vGIC the right place for hardware-mapped PPIs (patch 2)? The
   virtual timer could use them too; vtimer.c has a TODO for it.

Deepak Das (6):
  xen/arm: Save and restore PMU registers for vPMU domains
  xen/arm: vgic: Add hardware-mapped virtual PPIs
  xen/arm: Forward the PMU overflow interrupt to vPMU domains
  xen/arm: Do not let vPMU domains count events in Xen
  tools/libxl: Add a PMU node to the guest device tree with vPMU
  xen/arm: Allow vPMU for the hardware domain

 docs/man/xl.cfg.5.pod.in             |  11 +-
 docs/misc/xen-command-line.pandoc    |   7 +
 tools/libs/light/libxl_arm.c         |  24 +++
 xen/arch/arm/Makefile                |   1 +
 xen/arch/arm/domain.c                |  11 +
 xen/arch/arm/domain_build.c          |  44 ++++
 xen/arch/arm/gic-vgic.c              | 102 +++++++++
 xen/arch/arm/gic.c                   |   2 +
 xen/arch/arm/include/asm/cpregs.h    |  11 +
 xen/arch/arm/include/asm/domain.h    |   1 +
 xen/arch/arm/include/asm/processor.h |   2 +
 xen/arch/arm/include/asm/vgic.h      |  23 ++
 xen/arch/arm/include/asm/vpmu.h      |  19 ++
 xen/arch/arm/setup.c                 |   2 +
 xen/arch/arm/smpboot.c               |   2 +
 xen/arch/arm/traps.c                 |   7 +
 xen/arch/arm/vgic.c                  |   4 +-
 xen/arch/arm/vpmu.c                  | 309 +++++++++++++++++++++++++++
 xen/include/public/arch-arm.h        |   1 +
 19 files changed, 578 insertions(+), 5 deletions(-)
 create mode 100644 xen/arch/arm/include/asm/vpmu.h
 create mode 100644 xen/arch/arm/vpmu.c

-- 
2.43.0


