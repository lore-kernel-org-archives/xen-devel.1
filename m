Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674B0606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErNDcGeg
Received: from list by lists.xenproject.org with outflank-mailman.1544324.1719595 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgcQ-00057L-IC; Mon, 21 Dec 2026 16:52:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544324.1719595; Mon, 21 Dec 2026 16:52:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfgcQ-00057E-Fh; Mon, 21 Dec 2026 16:52:14 +0000
Received: by outflank-mailman (input) for mailman id 1544324;
 Mon, 21 Dec 2026 16:52:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xfgcP-000577-JZ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 16:52:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfgcO-0017dL-4w
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 17:52:12 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b29592d-bab6-0a2a0a5309dd-0a2a4506a728-22
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:52:12 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b29593b-195a-0a2a45060019-d155802ce4f2-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 17:52:12 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so31933345e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 08:52:12 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad3e6esm198103255e9.2.2026.12.21.08.52.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:52:10 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871931; x=1798476731; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p4p1fVG+mE7BB8z4UKHQuBkEcroeMnu84pbBsilAou8=;
        b=ErNDcGegMyI9zJ/SlwdEWMugEbCJmASaFEnMRMRloqo1y3auxl7y8ki0kojWqRNvk2
         mZYtGtA0ZmYZlj/WWB4GNDhdN6ZTq5t7ndXwdKOaeMFEmXXzPNLtpCvRI7qC/7uqVkH9
         bcFQen5SZ1HZvuffZVcNrGBjpU5AE4bfykGjpzEj+zRDMvCi9xJ/VvOuf41F8M0b4NeP
         5/ouPv5imFeXX0dPo1RHneP9PRMx3INe1nXEwqZinReWsZ+VVXSsUDPDlOfEdYwdinri
         gYvBGlHDhktKf6uzIjOjaxBXaTokT3lxFmxzq1hdzEFHYA18n40Cv2dEJw/xghKKr8m+
         2Axg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871931; x=1798476731;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p4p1fVG+mE7BB8z4UKHQuBkEcroeMnu84pbBsilAou8=;
        b=MtVkwtZJ5me0yDD4DF3YUFcOjOWsV1bsrp0pj21rD9PLUuzX70lgR7ruf6YMGYJEJl
         Od3xrChIMOcpsDyi2iUUui5eEbjE0ENL64AFWcapjA7Q8lw10qSQojV6s61Wy8R9ba12
         Vxs/v7s91bFZNti+bNhROES12APnGaX0QHa2OmVJ6y2IKVkq8ZP+G+pGX28wygvUnPSA
         9pmdu3M91Hv8pvOcYfrRnr6OGeeTESHsP0BObSOmMwLdTWxB4/X3TjDZ4j0TrZaPve9d
         pWTY4nA/P/Apn6qlCB270DAGxixiyhtnxa5X92mitLQHxSzwVgB/Q46ppxaX+0GtZWFB
         0joA==
X-Gm-Message-State: AB4q+uEeUGG/3rN5xj36U5VisXwVhJWUbeebeoyMeetCysnDUhE/Nb1I
	6L5TxoJM84X3J9KHBLt4NKnP/weD2/76+C6oWAsxh3sb7ss7up3zwp9I0xGlwdsW
X-Gm-Gg: AZFdTZeXAymtK3drXvUBSLpGvMF2BrcSeMrAbsYNIi9mWHAt+0fdjWjBm8L15IfBa9O
	wqeMKoutPqxkM1eH0po90zrcP/X4eHVKykM8lqkLhOZNLbcxdkhm/lRwmsaxJzyYN6gS1TkmymW
	mrk4fFjJD0L1GE1oPJh1QmEWgzOBPY+jKloUzFHEg+uKPe2DP6OHbRJEqkKwyeWGFuHXYqJ5VT0
	cBu8o4G1m9ZHU/fVRNKwn4M1sd92Fp1lS1e/cQrbik4wBsB++CxH+usoImVePu2Hy3PbG0JgrIa
	+ljrp3ySG7YZuB0EsDcKZ9n2hqmmNtximcbOY6sWBN8C31G4h+qH8yc1mzdyDkKZrhe0axr44XA
	9mI1sr24lGJDWoe1ZrD+uLKO8z+7DjLl66yPlBwXWnfBhir/M7RgodoXP69n5BT8iFsXmCYN7cn
	UnqPYHCWo7JEEWjjYWkkOV8XkJiPyDFW7SUQ5DyAl0d3mHsHAUCaAAajo8DXSs2la+UTq8AhHTU
	N0nnQ/GjJ/XUQdCQ74hcmj4lne8q3ZNbFrFuB245GeV+q1kjQjgW5kI/ac3398vnLlOzr4qZ57p
	9/wGJbhk+hxbaTKDAHPsqO09iLFej0s7E2VHhIW44b78WUqk8ltArldAZXstvDY+uJ6jZ5NJ/g=
	=
X-Received: by 2002:a05:600c:3e8f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdb2568944mr123083795e9.32.1797871931463;
        Mon, 21 Dec 2026 08:52:11 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 0/2] xen/arm: new VGIC: reduce MMIO accesses when folding LRs
Date: Mon, 21 Dec 2026 17:51:53 +0100
Message-ID: <20261221165155.57204-1-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797871932-F667277B-EA80A696/0/0
X-purgate-type: clean
X-purgate-size: 2256
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every guest exit with LRs in use goes through vgic_v2_fold_lr_state(),
which on GICv2 reads and clears each LR and does a read-modify-write of
GICH_HCR, all of them MMIO accesses to GICH. This series removes the
ones that aren't needed.

Tested on a Raspberry Pi 4 (GIC-400, 4 LRs) with a domU with one vCPU
pinned to its own pCPU. I used a module in the guest that sends itself
four SGIs, waits until they have been handled (GICC_HPPIR reads 1023)
and then times a hypercall with CNTVCT. The exit for that hypercall
folds the four LRs the SGIs used, which are empty by then. I did 3 runs
per build, each of 1e6 iterations.

                  average     minimum
  baseline        13.66 us    4.00-4.02 us
  patch 1         13.25 us    4.00-4.13 us
  patch 1 + 2     13.04 us    3.87-4.04 us

This is the measurement loop.

    for (u64 i = 0; i < reps; i++) {
        dmb(ishst);
        writel_relaxed(val1, gicd_base + GICD_SGIR_OFFSET);
        writel_relaxed(val4, gicd_base + GICD_SGIR_OFFSET);
        writel_relaxed(val5, gicd_base + GICD_SGIR_OFFSET);
        writel_relaxed(val6, gicd_base + GICD_SGIR_OFFSET);
        local_irq_restore(flags);
        while ((readl_relaxed(gicc_base + 0x18) & 0x3FF) != 1023)
            cpu_relax();    /* GICC_HPPIR, with a timeout in the module */
        local_irq_save(flags);
        start = read_cntvct();
        HYPERVISOR_xen_version(XENVER_version, NULL);
        end = read_cntvct();

        delta = end - start;
        total_ticks += delta;
        if (delta < min_ticks)
            min_ticks = delta;
    }

Full module: https://gitlab.com/gabi.qs/xen-test-modules/-/blob/6a27bf8f3aa611d8779352c4b2ec061bff82ae42/fold_elrsr_path/fold_elrsr_path.c

Gabriel Quintáns Souto (2):
  xen/arm: new VGIC: use ELRSR to skip empty LRs when folding
  xen/arm: new VGIC: avoid reading GICH_HCR when clearing UIE

 xen/arch/arm/gic-v2.c               | 17 +++++++++++++++
 xen/arch/arm/include/asm/gic.h      |  4 ++++
 xen/arch/arm/include/asm/new_vgic.h |  4 ++++
 xen/arch/arm/vgic/vgic-v2.c         | 33 ++++++++++++++++-------------
 xen/arch/arm/vgic/vgic.c            |  5 +++++
 5 files changed, 48 insertions(+), 15 deletions(-)

-- 
2.56.1


