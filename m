Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC00B606A31F
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ldm4IM9h
Received: from list by lists.xenproject.org with outflank-mailman.1555018.1725215 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhr-0007tg-K2; Sat, 02 Jan 2027 11:55:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555018.1725215; Sat, 02 Jan 2027 11:55:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjxhr-0007tX-Ft; Sat, 02 Jan 2027 11:55:31 +0000
Received: by outflank-mailman (input) for mailman id 1555018;
 Sat, 02 Jan 2027 11:55:31 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xjxhr-0007qK-2J
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 11:55:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjxhq-002P0q-FZ
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 12:55:30 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e5ad-e002-0a2a0a5209dd-0a2a4509846c-2
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:30 +0100
Received: from [209.85.215.177] (helo=mail-pg1-f177.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b38e5b1-be1a-0a2a45090019-d155d7b1b9bf-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 12:55:30 +0100
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-ce1d6df6071so4155557a12.3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 03:55:29 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb79f00fd9sm68688109a91.14.2027.01.02.03.55.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 03:55:27 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798890928; x=1799495728; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VauPSszn0TI0M7LpLBuYF8rwr5BmLLA7OrVAoIwpoIo=;
        b=Ldm4IM9hU7oLNSIafIVp9eI28quwtmPN2/WE75YP+kYH7tCdAYI4zuRkd9psZakMmK
         6NZfPo77spL/JST+BVIgMnIkv8WoSBjPHRxohUbm+0A6GaBUyNbZ+UvzNrOaZ+nAhpO6
         cL9s1Xnnj5z7ag6c9farH0twP8Oa2VNMnO7+v0oORgN33Wpp0oSYtQmQhozEMfGp8A4H
         /mHj5WGeTVzQQI7dwaFrv2PQtlTMDmlJ9OwqfGw8z8cGOj8Ct8MB6DARakQJCsnqKiBl
         llroaodkcZlKdpzPNGn+FviWZ5wsd+9Xga4SKp8NOK8/vTpT+UrJpFWrB77idN4TSJyD
         +ixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890928; x=1799495728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VauPSszn0TI0M7LpLBuYF8rwr5BmLLA7OrVAoIwpoIo=;
        b=grCOdEC+JH+RG955AUMEyLtryQQVqSNMlwoEsvxZkQCeQfM/XVbNPLB7r4H7fwVCHL
         KwSr6To1Pv00EOr2fDjm+AGJofCQljCp384lKjp8WJHG3qyEcm9wa8s3wXS7iyD0i/WL
         2VcJjZtUi3Qh0/4JcQUyFyBaMcdBESbmRLsJXRTs/Nx9ya6eV9Vb1u1BvhoJGlu4xrnC
         dR2kpezBVQ+yLziH/lEhdoVo7RLHg/mMOyIuWOS7EHshSyJtxO7/VS0fkejVJRytNFWD
         KFP7J6uaqnd/zOVIPkCKxF9UM+Yzyb3ZSM5ozoi3C36sonrTUsTpbFkBlfwWTWuGB91j
         Mmnw==
X-Gm-Message-State: AB4q+uFAEBQxwBC5oZTGJPL39hpeQGaQVDLvNuGrkga8eIhcmsimkwo8
	1U5cB7XMn4PPWnr0+wXxy3xtrsZF58QtjnzZMJe5OCuAxUJcyVJZkY5ssQy4ZPU8
X-Gm-Gg: AZFdTZckaONfuE2R40uQQWhex4LHkZv9TOcAYqpOKa0Ijd4l/wXf4BorWWbbEoYpav/
	ZoGdnY4Mi4Ud63QHZefHmU46BiE+5dXebn4VVidYMH3p+UVlOpHWkqruswLhqAM69dWKcb4SWb3
	M/xx9ZoriMUufNoCJ6CkrGsyXp3Ajfkr5UCo90pO3NsPx3AaezmF4oGHDYN8S9RtJxL/yNa4Qou
	CFiFXI5r/yBubj0u+VELgWAWNd7ttRpNVYEEfbiX4Bds/TJJ1V0bNd1KJUCk7Pk/+ICJSw+0Qb6
	9rDLhob4t53YjmOBKPfpLvQzN/m4c9DvjM5sgTH6OLCo36bsSU2BFFmlUO3y4ZdSdGiujf7qcTe
	Y41uMWPJCXVLduC0Ys7Rk+lS/KBz2ROY7Vt1ah7WEhfjOWUjkv6Sh3gsrkJ4e46WIzp5KwH6f9d
	pt7t4FTlcmaioZJs47wbfgiwdtm53St2p1lkipBpLsyEg7k/4o2q0b3A5E+tL8bU3LaY2MNt0Jd
	osvEICqwrbE8DAYAwRT/0DZF2FgRI+5cjBN6XFb1JsU/8gvK5MFdxRH3BL1+wmQSpSrFdUeL1zt
	p+/4PCELvu8YdkGvV2Tn5cCRQ0yM423Nz89JC9G4uLeNy9/9Cl4xtIEedABlYeCkvzzyo3UNMzM
	cIogHmuecAzDKNfLYNBXzU4oUIUGhePHyMA==
X-Received: by 2002:a17:90b:1c09:b0:3b9:744d:1f5a with SMTP id 98e67ed59e1d1-3bbbb8dde74mr25634069a91.50.1798890928373;
        Sat, 02 Jan 2027 03:55:28 -0800 (PST)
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
Subject: [PATCH v3 5/6] tools/libxl: Add a PMU node to the guest device tree with vPMU
Date: Sat,  2 Jan 2027 11:54:31 +0000
Message-ID: <20270102115433.1018827-6-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
References: <20270102115433.1018827-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1798890930-FCA16034-62123774/0/0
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


