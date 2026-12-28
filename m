Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D4E606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rg7QEABo
Received: from list by lists.xenproject.org with outflank-mailman.1551508.1723242 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uL-0006oB-Cz; Mon, 28 Dec 2026 02:56:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551508.1723242; Mon, 28 Dec 2026 02:56:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi0uL-0006nw-9B; Mon, 28 Dec 2026 02:56:21 +0000
Received: by outflank-mailman (input) for mailman id 1551508;
 Mon, 28 Dec 2026 02:56:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xi0uK-0006mJ-C2
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 02:56:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi0uJ-00EL7a-PL
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 03:56:19 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cf70-8faa-0a2a0a5109dd-0a2a4504c61a-46
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:19 +0100
Received: from [209.85.216.50] (helo=mail-pj1-f50.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b31cfd2-b57f-0a2a45040019-d155d832e4ac-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 03:56:19 +0100
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3bbfd658606so2555102a91.0
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 18:56:19 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9afd23eb2sm43826642a91.1.2026.12.27.18.56.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 18:56:17 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798426578; x=1799031378; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VauPSszn0TI0M7LpLBuYF8rwr5BmLLA7OrVAoIwpoIo=;
        b=Rg7QEABorP3DFIiF6eLZzXm6FeQmt0hmjS0Zm6Ega5P6Pgb2cjDPVU1An9iZsyOUE3
         a22ttSKX3YE/s5QQ7xHX80asyLUb5+D2KnxrwN9G6yNEFPhQxCZ2gdnq9A3R/Gqwwnth
         XvklXTxZNhhJ4yRmrlyPdVavzKUBRk0dnNp1L3obJPqBjOim1DI+YIPWywMxAyhDSWRy
         B85IM/kBo/1zf1KtlHeXDHbu82+uvT6e634PcBCOIyKILXIvbFQe5m1nxxIaPVyCTgPP
         RXukJAZ+YNbDhjY8p/9JO02V9KSz4it1lsob1JTPAy4C2EaHBM74qOHReAeit26KvIux
         dRnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426578; x=1799031378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VauPSszn0TI0M7LpLBuYF8rwr5BmLLA7OrVAoIwpoIo=;
        b=OEeR4mibbFgrn8BtpAk3kCmfqgTQiCt8/oshE6G6YZUzuCpqo8i8hinMWVc+EnYOuG
         s8waLRTG17uikAJNWnRmczAnySjKDyoUTnJZ60OnxGhSxVOtqEhW7nqKW/doy7t5QHZo
         9wa67aEjm+j4bhTykzkUh0B+E8afbeak1EstwSuGO0XLHVRi4LjqdFi03NT3/9VQQGWo
         ssNYyiMqFxunEXOz8h8UrhSYcP/eAZmxjtSP5/Z2ZQitVQQz79VLduW1BoDOGq2+DMlZ
         koTKMvlpmB8p/J6IEtLqHn7rF0EpFv9ru0qVfeq3F76ufd6lKa37crgAWwn1W9dsA/ec
         /tpA==
X-Gm-Message-State: AB4q+uE+046q89NLKMNzIQkCj4R+dmhp2bcXFT1I2VDAfDZTw5kHAsi9
	OTebwTpcQKn0IbKe6BqUeOgh5pr9O0hduwiuXRFdB0o8+kSn6mzyxa+h3T1iYCz7
X-Gm-Gg: AZFdTZdoELHELavphvJ9rcge42IXA4CLocpzdZFatmfHPrGNK6IiFcKxNdIoEOx26RL
	kvYzv76yqeNlLl5gvnw8jB9n459fvmg+aZU7y2nGXoy+86+pOgjAzdxS2Cgrkkht4m5rbsnxhkB
	th/S7FIQIbJSyRbLbEbXR9yPNhB6ZRKBb6N5oJN3W+I9wLg2VJqbKsBL51Ffecutb81rEtXv6ym
	jgsVNAVYM7+9wiam68aWArdbr0iYwLI/xI8VEPOL7QGv06b3M+d1jiZnGvzS3fJTgJk7YONhlHk
	9Rdxdf2/TJM3GqCZj36eCsHlBdILPq3JhyENBsA52XPytSgnAQ+GRpBUHd2um+yNU1PIWNL3+FX
	5mHipvzKQ+eiXIVreekdTvL866k0bp0lEu8hzTefdeBisFzxE1TChiME8TSvVYiqw/01wotdxVi
	lT1zA0dhsi3fjeh6TBoCVSapbJMR4SdIICk2nNqhutkmbjepzByI4qYBoW60skY7iCEXErs9yLb
	1T4PRlMSP+iinmTpiaH+Emm+1j3cwlTBo2x75ZF33X5YWeuyXUoPaV26N2V+YphF8lkpkugStjl
	YPyTeu5Pa7Pds9yuukOF+6ZrxxJmWuxb9TNKwcUhBBqk/E1mhhoQTkxZC9GxOFOpWYG62gG9OKs
	dZ/dbnz3l8nti1YQnaRI9oPNMdspFmDFDAA==
X-Received: by 2002:a17:90b:2804:b0:3bb:e342:9753 with SMTP id 98e67ed59e1d1-3bbe3429b84mr11578452a91.33.1798426577687;
        Sun, 27 Dec 2026 18:56:17 -0800 (PST)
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
	Deepak Das <deepakdas.linux@gmail.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH v2 5/6] tools/libxl: Add a PMU node to the guest device tree with vPMU
Date: Mon, 28 Dec 2026 02:55:40 +0000
Message-ID: <20261228025541.348597-6-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228025541.348597-1-deepakdas.linux@gmail.com>
References: <20261228025541.348597-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798426579-53CC7B50-044C6D1A/0/0
X-purgate-type: clean
X-purgate-size: 2837
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The guest cannot discover the PMU, and its overflow interrupt, without
a device tree node.

When vpmu is enabled, create an "arm,armv8-pmuv3" node using
GUEST_PMU_PPI, and update the xl.cfg documentation to describe the
current behaviour.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
 docs/man/xl.cfg.5.pod.in     | 11 ++++++++---
 tools/libs/light/libxl_arm.c | 24 ++++++++++++++++++++++++
 2 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/docs/man/xl.cfg.5.pod.in b/docs/man/xl.cfg.5.pod.in
index 158ffb3ec5..acd29210c1 100644
--- a/docs/man/xl.cfg.5.pod.in
+++ b/docs/man/xl.cfg.5.pod.in
@@ -702,9 +702,14 @@ Currently ARM only.
 Specifies whether to enable the access to PMU registers by disabling
 the PMU traps.
 
-The PMU registers are not virtualized and the physical registers are directly
-accessible when this parameter is enabled. There is no interrupt support and
-Xen will not save/restore the register values on context switches.
+The physical PMU registers are directly accessible when this parameter is
+enabled. Xen saves and restores them on context switches and forwards the
+PMU overflow interrupt to the guest. A PMU node is added to the guest
+device tree.
+
+The guest sees the PMU of the physical CPU it runs on. On systems with
+different types of CPUs, the vCPUs must be restricted (e.g. using a cpupool)
+to CPUs with the same PMU.
 
 vPMU, by design and purpose, exposes system level performance
 information to the guest. Only to be used by sufficiently privileged
diff --git a/tools/libs/light/libxl_arm.c b/tools/libs/light/libxl_arm.c
index df8a13af5d..e8e9678bba 100644
--- a/tools/libs/light/libxl_arm.c
+++ b/tools/libs/light/libxl_arm.c
@@ -836,6 +836,28 @@ static int make_timer_node(libxl__gc *gc, void *fdt,
     return 0;
 }
 
+static int make_pmu_node(libxl__gc *gc, void *fdt)
+{
+    int res;
+    gic_interrupt intr;
+
+    res = fdt_begin_node(fdt, "pmu");
+    if (res) return res;
+
+    res = fdt_property_compat(gc, fdt, 1, "arm,armv8-pmuv3");
+    if (res) return res;
+
+    set_interrupt(intr, GUEST_PMU_PPI, 0xf, DT_IRQ_TYPE_LEVEL_HIGH);
+
+    res = fdt_property_interrupts(gc, fdt, &intr, 1);
+    if (res) return res;
+
+    res = fdt_end_node(fdt);
+    if (res) return res;
+
+    return 0;
+}
+
 #define MAX_NR_EXT_REGIONS   256
 
 static int make_hypervisor_node(libxl__gc *gc, void *fdt,
@@ -1408,6 +1430,8 @@ next_resize:
         }
 
         FDT( make_timer_node(gc, fdt, ainfo, state->clock_frequency) );
+        if (libxl_defbool_val(info->vpmu))
+            FDT( make_pmu_node(gc, fdt) );
         FDT( make_hypervisor_node(gc, fdt, vers) );
 
         if (info->arch_arm.vuart == LIBXL_VUART_TYPE_SBSA_UART)
-- 
2.43.0


