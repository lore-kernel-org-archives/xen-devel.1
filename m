Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB16A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h98vtht7
Received: from list by lists.xenproject.org with outflank-mailman.1548791.1722797 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq22-0004c5-2i; Thu, 24 Dec 2026 21:07:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548791.1722797; Thu, 24 Dec 2026 21:07:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgq21-0004bw-WA; Thu, 24 Dec 2026 21:07:25 +0000
Received: by outflank-mailman (input) for mailman id 1548791;
 Thu, 24 Dec 2026 21:07:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <deepakdas.linux@gmail.com>) id 1xgq20-0004ZQ-EA
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 21:07:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgq1z-00CXEP-RR
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 22:07:23 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d8905-e002-0a2a0a5209dd-0a2a45029f4c-46
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:23 +0100
Received: from [74.125.82.172] (helo=mail-dy1-f172.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <deepakdas.linux@gmail.com>)
 id 6b2d898a-4900-0a2a45020019-4a7d52acc524-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 22:07:23 +0100
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-38ab8092b33so4994229eec.1
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 13:07:23 -0800 (PST)
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.165])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm58042198c88.8.2026.12.24.13.07.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 13:07:21 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798146442; x=1798751242; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VauPSszn0TI0M7LpLBuYF8rwr5BmLLA7OrVAoIwpoIo=;
        b=h98vtht78g9PixZ5rTFv9YtBD+XuayxZefVu3NRtIRzKMurVXpts3+wVjCVQxCCxGd
         +xW7yUUim5l7Rr+wk2OD0ruZseA9Oi2n7jOyxlUaTOjlXu4/26LFgzbxC7kgN/uoy6gu
         bXl0q6PUFgIzh1KO2U7YJj621eHDLMG0GlDE++BeiV43s0tALqOPSp2D7wWYtnrhBCP6
         YxN/n/pYS6qTmODNecQmQPuFdWcSzxa7uc3eMOnKolRk5XQGKBtfLvmqOzmeoODOQSr5
         HxiLRl92MFP1I6OAwO3J5GrAYzlVeTzkxW2bMCfAwccrdXbhYTCczc7mY/aiMraDyfjE
         SbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146442; x=1798751242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VauPSszn0TI0M7LpLBuYF8rwr5BmLLA7OrVAoIwpoIo=;
        b=Qz9Ijl58+7tUgem+teypg6Q5/acXynRGaaodkOBbqc1r1ZZIxz0sRNLoaFqIrSt0dT
         ZZ/PJkEW1UbDIwQK4SNBZgnVkp/6+B9VfNP2+wWwqo4oF8wGXQ8DKrdEUG+Rd5Yilh3+
         JvZb39VUccS/E7nClrayy/fF266eAQnWoJtePBnSXiSvjj6K+aOLATHFkBUcDTxpCVzY
         y0rFxQ4zKTwQj0+YC6MaUuNCNTU1mMvDyLfFOnjoPAzBBzJavCcuheb/BUTsPfwoZbBE
         EfZIcJbXswoa61oaOfvsqDhCVw97Yh6R37kxDcusPd3+xstjDXK+WPWsgpl++Kj4zz8w
         16nA==
X-Gm-Message-State: AB4q+uGovdY1FgjuAecFKhl7oOo2X0KPnaIcYC5MLS48ac4YqjFP/hID
	t2fNQmxo6Mn/mFN1koUS9gYrw190C1elIJz3Sv/Zk+Kh3rwzcRkN7H3SvvqKXQ==
X-Gm-Gg: AZFdTZebIzXrRgKGQkExmsq3jlAHz5n/dmz64QYtNi+rDg6zKNwofN2ViO3njSpc6Hr
	yXGDkdJ6Quoro5xaHBLQa4YMbZFOrkzoD5AH/0zc2N45fScBuvl28cHkqKvVVg5Yw/ETNJkseui
	XByCha1WblEGPiLc+bAhA61bQ+u657TSQ52Cn6MMBSYtc18jNc3W40lTvkoxzrKxXaaCwZsC5gS
	hy9eqPTfB/c+w+mZ21kuhdKkVV5ikgusN8dWeb8O+MsomlPR9glvtZikccXraL5YjxgJ4+h6wST
	MGfU5PTqR+6g9rALR9KIIIMXdlehMk3rp7QXFJTlVxSKnAWgX8ObjKDsRzZcxjESKXV74r6VLOw
	5a8cFj5P3u2m3hyS8VO6efIqZ/CzuI2JiNi8FZruL8XFVTSwTzhmtzO4a5A6/vEDkgqRyEv1oEC
	sZmQB6joepW9i2iHNjxvOJCAvr7Om/KzesQ6IgYThrEssP4aFInwPLKrhKvYixw7kKZ/zLH7A6X
	GiLJFq8Jn/RCpcPmGxeQVEsVUY1ipZp/dEpfCf5mghBSofxv52Sgu0IWFdms9ZDL84NFmpMSUu6
	tAhQbaXpm4jtzHybeAH/55jGvkZz7Q2hLApSRCrxNBowHQEN51qxGbhFPBVq/FzDNhDr2kGera/
	c0vQjDRDM2kU91nPIKtt56qQ=
X-Received: by 2002:a05:701a:699f:20b0:1b2:4e79:bfb0 with SMTP id a92af1059eb24-1c9b8c28015mr8733027c88.23.1798146441502;
        Thu, 24 Dec 2026 13:07:21 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Leonid Komarianskyi <leonid_komarianskyi@epam.com>,
	Daisuke Nishimura <nishimura@valinux.co.jp>,
	Deepak Das <deepakdas.linux@gmail.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH 5/6] tools/libxl: Add a PMU node to the guest device tree with vPMU
Date: Thu, 24 Dec 2026 21:06:09 +0000
Message-ID: <20261224210611.146084-6-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224210611.146084-1-deepakdas.linux@gmail.com>
References: <20261224210611.146084-1-deepakdas.linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1798146443-33B9F6C6-8807D03D/0/0
X-purgate-type: clean
X-purgate-size: 2837
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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


