Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85F8606A31F
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jepbCoO1
Received: from list by lists.xenproject.org with outflank-mailman.1555010.1725166 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxha-0006fT-9Z; Sat, 02 Jan 2027 11:55:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555010.1725166; Sat, 02 Jan 2027 11:55:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxha-0006fI-5Z; Sat, 02 Jan 2027 11:55:14 +0000
Received: by outflank-mailman (input) for mailman id 1555010;
 Sat, 02 Jan 2027 11:55:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xjxhZ-0006fC-57
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 11:55:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjxhX-006OAx-B4
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 12:55:11 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e58f-02d0-0a2a0a5309dd-0a2a450ab07c-16
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:11 +0100
Received: from [209.85.216.45] (helo=mail-pj1-f45.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e59d-f2d2-0a2a450a0019-d155d82da529-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:11 +0100
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3bbeab7f0c3so3897550a91.1
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 03:55:10 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb79f00fd9sm68688109a91.14.2027.01.02.03.55.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 03:55:08 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798890909; x=1799495709; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d6C0xQwP2T4eYGSPTU6ayNPJT1/L+nwsR7Fl3BUXnKA=;
        b=jepbCoO1dwK+b2JfFb+duvZhRbxC8GJBrh9yvI8WhEokM9Vs9JYdEgR/y2RlEQZQZA
         MRCOEBTaGkAcshPS20vrBWNuh351M4aL2LRPyt+Szwg2YPoPzDQJbx119uwxqX4/Gr8Y
         nW5uQLMzTjlsQqCMUXosQEseuinV3qbFKtuUpAIo87oag5FY7BaD93qAk3JXpcUmwh4h
         u1alHaHi8wcEym/kCX2AL1xtUb7ErIHThoRzUbk97Cv3MdXDb7pGK6iyKSydiUNCSShU
         B36/mkJ0cnSSpBZmJUSDM0qcNJRHD0L2tKg+wKdNs6BFOc88NND0sBAYqsd7syAXZNQV
         utRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890909; x=1799495709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6C0xQwP2T4eYGSPTU6ayNPJT1/L+nwsR7Fl3BUXnKA=;
        b=D/3I8cjkGtgwJaAwyZsKID/SV+DUN1OwGwE7IHJWcxg8oPfbi2xXrsXdyIF56ujNEb
         09LXaKIHK9LYv/CFqgnwbqUdt1jN2LRJFIt2wduShglgPYV4OCkl1NDeAkFAmOrXY7bw
         9ZGyejXxSwvl5qhM/XtBVvBIK0zSTG3PKc7VfhHBMe4JCer23wSty08BsXOLihtl4GO0
         kcs7ggeOL+S3A5PMCak9BACfGIKVfN3h4JZWO0MQt7I98NsoObPLCiQa4osaZtah4B6v
         roZdnk8laYd25teecMuHMojMvG+oP7yjMlQQKGqMqAsMbqoLxWtCSWXl07oBGx5fFJuR
         +U1w==
X-Gm-Message-State: AB4q+uHcu5CfUcb/qr2LHvA97os37HZpeALVZm5YJ8HngEAi8FFXILEd
	QoQSjPQRQ3Z2z4ale2gxSuP6L8hmbASItLr8f3rtKf+IWRY7bmGhCaNxbkg4QeKq
X-Gm-Gg: AZFdTZf26hA4fXawvvTZvXFvhkFovxakA82HmHdAleetktq0xhv6pUq56GcDogYivsL
	vySCH3ZMVCLSJXph8yD0V8eHqc/WBIyti4XnHoGveeuQGckn9yB03e8zS1AY/MefwaMCE+gSwor
	onI/sc93xyUJGheWN91uJ95wq3kxKOW7dyunlxPjjYG0Zcjs1MTwhjRVEasSNyCbqXHNbYioETI
	DEGBBGKKCKqIDAry5F5+WJZt/rutdNnyQ/+vsb2u9wu+9ioC1wd87jvsZs5C8+ziJwv5sS73HMX
	46efwQfQXOqEYKhVEwvn3NrWDLk+kwgVaZurDNq1vY/Z8lMRIN7PfqY3dkub+c+u6sd6nPMzwVe
	L77lyqn5Fc9BA5Z47RbKnMFCmscA2xzBwO5CedFCPYeW9DaL5Tt880yQbmS0JU5TQovg1g5sSrG
	ZroAwH2MdI1nihXbsW1a08bSPTli7gnkj1v+vAtBy3A22g5rOwayTTao+QSAytKHdwTNNhnxOQ0
	vFDK42FhyGAy7evGTKKw8Qi9x0iXZMnxuhetvwa8TKsrpM9t4PO7KwjhlWZZD7SVwqPRfGM5xI6
	8h8Gl5CqCkWsyuLvIxEY7eoPpRQ99FNKP3y0L929bKJMRBBnjXehS2r0DaLnWpNRwqcOawM7Ez7
	fVglMoQ+kNQMZ38RNpBnFHSydXBNLfRhyRQ==
X-Received: by 2002:a17:90b:39a5:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3bbbb7b4640mr18385964a91.30.1798890908908;
        Sat, 02 Jan 2027 03:55:08 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Leonid Komarianskyi <leonid_komarianskyi@epam.com>,
	Daisuke Nishimura <nishimura@valinux.co.jp>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Deepak Das <deepakdas.linux@gmail.com>
Subject: [PATCH v3 0/6] xen/arm: Virtualise the PMU for vPMU domains
Date: Sat,  2 Jan 2027 11:54:26 +0000
Message-ID: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1798890911-5A5DBCFC-3813769A/0/0
X-purgate-type: clean
X-purgate-size: 3644
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Arm vpmu option only removes the PMU traps. The registers are not
context switched, the overflow interrupt is not delivered, and the
guest has no PMU node, so perf in a guest can at best count, and counts
leak between vCPUs sharing a pCPU.

This series:
 1. saves and restores the PMU registers on context switch;
 2. adds hardware-mapped virtual PPIs to the vGIC;
 3. forwards the PMU overflow PPI to the running vPMU vCPU with them,
    so the guest's EOI deactivates the physical PPI;
 4. stops the guest's counters while Xen runs;
 5. adds a PMU node to the guest device tree;
 6. adds dom0=vpmu for the hardware domain.

With CONFIG_NEW_VGIC the vPMU gets no interrupt, as the new vGIC has no
hardware-mapped PPIs.

Changes in v3:
 - Patches 2 and 3: use the vIRQ's in-flight state to decide when the
   PPI must be active, instead of two per-vCPU bitmaps. The vGIC makes
   the PPI active before each entry to the guest while the vIRQ is in
   flight, deactivates it when the vCPU is switched out, and handles
   stray PPIs, so the PMU code only injects.
 - Patch 4: test the vIRQ's in-flight state.

Changes in v2:
 - Patch 2: keep the PPI's number when the vCPU is created, use the
   PPI's descriptor of the current pCPU, and make the PPI active when
   the guest sets the virtual PPI pending (Gabriel).
 - Patch 3: link the virtual PPI at vCPU creation, and do not
   deactivate a stray PPI that the running vCPU now owns.

Testing: built for arm64, arm64 with CONFIG_NEW_VGIC, and arm32 at every
patch. On a NanoPC-T4 (RK3399) on staging, perf record ran in Dom0 and
in a DomU, alone and at the same time, with vCPUs moving between pCPUs,
a pCPU going offline, guest CPU hotplug, and a guest setting the PMU
interrupt pending itself.

Open questions:
 - Patch 4 toggles PMCR.E on every entry and exit. Should a later
   series use MDCR_EL2.HPMD with PMCR.DP, or MDCR_EL2.HCCD, where
   the PMU has them?
 - Is the vGIC the right place for hardware-mapped PPIs? The virtual
   timer could use them too.

v2: https://lists.xenproject.org/archives/html/xen-devel/2026-12/msg01942.html
v1: https://lists.xenproject.org/archives/html/xen-devel/2026-12/msg01893.html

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
 xen/arch/arm/gic-vgic.c              | 125 +++++++++++-
 xen/arch/arm/gic.c                   |   1 +
 xen/arch/arm/include/asm/cpregs.h    |  11 +
 xen/arch/arm/include/asm/domain.h    |   1 +
 xen/arch/arm/include/asm/processor.h |   2 +
 xen/arch/arm/include/asm/vgic.h      |  23 +++
 xen/arch/arm/include/asm/vpmu.h      |  18 ++
 xen/arch/arm/setup.c                 |   2 +
 xen/arch/arm/smpboot.c               |   2 +
 xen/arch/arm/traps.c                 |   5 +
 xen/arch/arm/vpmu.c                  | 291 +++++++++++++++++++++++++++
 xen/include/public/arch-arm.h        |   1 +
 18 files changed, 571 insertions(+), 9 deletions(-)
 create mode 100644 xen/arch/arm/include/asm/vpmu.h
 create mode 100644 xen/arch/arm/vpmu.c

-- 
2.43.0


