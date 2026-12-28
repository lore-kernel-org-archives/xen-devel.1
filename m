Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F02606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dQaBUT91
Received: from list by lists.xenproject.org with outflank-mailman.1551499.1723198 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0u2-0005X8-4X; Mon, 28 Dec 2026 02:56:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551499.1723198; Mon, 28 Dec 2026 02:56:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0u1-0005Wx-Vm; Mon, 28 Dec 2026 02:56:01 +0000
Received: by outflank-mailman (input) for mailman id 1551499;
 Mon, 28 Dec 2026 02:56:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xi0u0-0005Wr-BX
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 02:56:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi0tz-00EL24-On
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 03:55:59 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cf70-8faa-0a2a0a5109dd-0a2a4504c61a-26
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:55:59 +0100
Received: from [209.85.215.171] (helo=mail-pg1-f171.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cfbe-b57f-0a2a45040019-d155d7abecd9-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:55:59 +0100
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-ce3fbd1c7a1so1839854a12.0
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 18:55:59 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9afd23eb2sm43826642a91.1.2026.12.27.18.55.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 18:55:57 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798426558; x=1799031358; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F8TKzoKd1Ya+2rZkEJTBCyztON0OxgjjVwf4sQ6iIqk=;
        b=dQaBUT91buElwBAXQ4nI84SqewpcCJ6bv3fBJBkcd/idaVZU/c++Ff9WzWEza30gzP
         p6xD6qfYXYO+VlNkKahyzAY61b6vHbGTpsnqKcTI8MvbmdER693pnrQX2Mql2opvy3IZ
         904iSe1aRHKs2CXz6+GACmfaf7cZWaB+ySijpB8YPS9gJdmPESQX357n3dQ4rqgIBFMR
         HS7JdEOjVjfQPtJVXnZB6KphodqrUQ8ljJxCGCx73+yR2UgKspD52TiYfKkf+tQZ+WdJ
         +3cpUY8h4/wg3sM/sAgOLZh731v1JMtzjkmvgRmPl2/6a3BkComZCAQwCSXtyWFNri8W
         kMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426558; x=1799031358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F8TKzoKd1Ya+2rZkEJTBCyztON0OxgjjVwf4sQ6iIqk=;
        b=wkRrl1kjYnWvefGuV03cndNCQF8Yll/8kPkNV19xYkQpJTYTk24k5iZjJTWT5xhCNw
         f/sRRZErapP4Dfqwj0ZvfBWbaa0EILk+W4yYMq46dtOKF0Ik+SQCqQ7O6uECFof2OFGK
         LWc6Rqzl9VhHy88/BJ3qi1q7LsyFSZifKL97jcuuPLhu8WEWvz+KWZQCe6plFjr5COMV
         Gqv12De2Q7Jt7HppXA83RdOQZR1Fgu72mqx4gw7EVuiX9WrzlMa56JsSkQND/bQ6WlhP
         7ztGgYFi3fm/jlmK+v4XUG5LGlCkPZ4+0vtQyvVQspk+9xQdaiJ7Q0T9j0u+U1OexLQA
         FOPg==
X-Gm-Message-State: AB4q+uEC68DTiDguQuKv9KdMzFKVcMkxGA5OhFEBdPRQ2gMqW4FBdCri
	LzFwFnqERpIZQfWn3WsLmUnNvB2R9ioabA68UZkeAvcM4iT9cpy8M+eB/xJyrFAX
X-Gm-Gg: AZFdTZdYOmHv4oXW1YJEUPSpK/NYyDSsOFhq2ESHflBFuFG/gQwMan4MtYEQV8Bx0y+
	gPtBcGD0UfntG8QpeDVx/VBGMJrXOamrV1Gk1So1H2SbJeX+7zByAejoNTwoGjSE2MPzvosY39c
	72h0Ah/3PXa6rQeC02cpyQqogSLYYdnDTEL0cgxScPx5RQrDrwFeWn0XSpX5tgKqztl0cldcSAg
	z0XSWqoAtQU73ZI6kkUj5G5E5HL2C3dyo58zkTIwmsqU5v/QTob/z40heTIbIQztqSM6MAMFU4g
	OoN30W5YhIv1Vz1XFRytsAHEuEq98COUdHYIQj+bJTJ60RfshS7SviITQFDCSHVIGyvR8fyYXRQ
	wb5IktYWjlhErL8D9hoJWwD/x7GyZN4KVJwNaaXARqQU6DheSCWSNwL13Wi8QO+d3bBSYyWK69k
	rkpeTg3S0KTsMwA3MQs2kQwIJS2ZFC+dp+ATQw/YWE0CYYTkToTiXRCcHVWVF/N8aYdOx0lXTto
	kY4Hjjb5ivwIHINtjgjrsKcPATvgCD8pS4U2TTBoqpT1/EJpr4RxhtY/GvcTeaNrGmlFqSEw+U5
	koIdI7IVg91VcWkt8u+VnuFYOraZqdDGJvO8+9cS/6hmYKEUu70xRjsq2Zv7eQx9vEz1QKoWxAW
	IG/2AhB0sJrBBUOGrT4UHKiNdb8ECFMtNMA==
X-Received: by 2002:a17:90a:38a5:b0:3bb:c083:e817 with SMTP id 98e67ed59e1d1-3bbc083eae3mr10922509a91.50.1798426557530;
        Sun, 27 Dec 2026 18:55:57 -0800 (PST)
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
Subject: [PATCH v2 0/6] xen/arm: Virtualise the PMU for vPMU domains
Date: Mon, 28 Dec 2026 02:55:35 +0000
Message-ID: <20261228025541.348597-1-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798426559-51AD0B50-EC3E9AD4/0/0
X-purgate-type: clean
X-purgate-size: 3265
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

Changes in v2:
 - Patch 2: keep the PPI's number when the vCPU is created, use the
   PPI's descriptor of the current pCPU, and make the PPI active when
   the guest sets the virtual PPI pending (Gabriel).
 - Patch 3: link the virtual PPI at vCPU creation, and do not
   deactivate a stray PPI that the running vCPU now owns.

Testing: built for arm64, arm64 with CONFIG_NEW_VGIC, and arm32 at every
patch. On a NanoPC-T4 (RK3399) on staging, perf stat ran in Dom0, and
perf record in Dom0 and a DomU, alone and together, with vCPUs moving
between pCPUs, sharing a pCPU and going offline. Both problems found
in v1 were reproduced with a test module in the DomU, and are fixed in
v2.

Open questions:
 - Patch 4 toggles PMCR.E on every entry and exit. Should a later
   series use MDCR_EL2.HPMD with PMCR.DP, or MDCR_EL2.HCCD, where
   the PMU has them?
 - Is the vGIC the right place for hardware-mapped PPIs? The virtual
   timer could use them too.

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
 tools/libs/light/libxl_arm.c         |  24 ++
 xen/arch/arm/Makefile                |   1 +
 xen/arch/arm/domain.c                |  11 +
 xen/arch/arm/domain_build.c          |  44 ++++
 xen/arch/arm/gic-vgic.c              | 166 +++++++++++++-
 xen/arch/arm/gic.c                   |   2 +
 xen/arch/arm/include/asm/cpregs.h    |  11 +
 xen/arch/arm/include/asm/domain.h    |   1 +
 xen/arch/arm/include/asm/processor.h |   2 +
 xen/arch/arm/include/asm/vgic.h      |  29 +++
 xen/arch/arm/include/asm/vpmu.h      |  19 ++
 xen/arch/arm/setup.c                 |   2 +
 xen/arch/arm/smpboot.c               |   2 +
 xen/arch/arm/traps.c                 |   7 +
 xen/arch/arm/vgic.c                  |   5 +
 xen/arch/arm/vpmu.c                  | 319 +++++++++++++++++++++++++++
 xen/include/public/arch-arm.h        |   1 +
 19 files changed, 655 insertions(+), 9 deletions(-)
 create mode 100644 xen/arch/arm/include/asm/vpmu.h
 create mode 100644 xen/arch/arm/vpmu.c

-- 
2.43.0


