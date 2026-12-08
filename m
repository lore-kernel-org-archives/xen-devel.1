Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A9E606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpRwJfBn
Received: from list by lists.xenproject.org with outflank-mailman.1518596.1707348 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxL5-0008PQ-Bi; Tue, 08 Dec 2026 15:42:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518596.1707348; Tue, 08 Dec 2026 15:42:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxL5-0008PC-7d; Tue, 08 Dec 2026 15:42:47 +0000
Received: by outflank-mailman (input) for mailman id 1518596;
 Tue, 08 Dec 2026 15:42:46 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xaxL4-0008Cy-7U
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:42:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaxL3-00D2pe-KM
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:42:45 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b18255f-2eae-0a2a0a5409dd-0a2a450c87b0-28
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:42:45 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b182575-f479-0a2a450c0019-d155da2ab9d9-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:42:45 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so326531266b.3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 07:42:45 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55770218b0sm93089866b.32.2026.12.08.07.42.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:42:44 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796744565; x=1797349365; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6KoVjRUq1Kz9UMYL0Jdi5H0X0NQzsfngM4LNZEkiYc=;
        b=DpRwJfBnOFyDGYp0wsYnHqrEz0+v1pJRwbzhjUas3qiLOOEW1NQlwjPU6YrLrVP+/t
         qcvXuEu9BmU+sn9hBkF0EYrr0GiWlMyV9cUMNXYBQS9OFYL4hrJjpuDtLVF+/mIRdfBD
         igVPRHOtz7goMPkmMoC5Ejs8ie9EBVcc71e2H2yZXzi6oUpmDbnZsYHs8eKpk+fM/Voc
         F4HKngkw6kVoW6nu+GGxNX0E/8jJgGxnqzl1aUyimeqC4ahoQMc3TgMb+3DwLXCICfUo
         xlKoY+8UMBjN9tujzJeDxEDMqLvTM9uBt0BLlPfgU8a5mHzCeEuexupcb6g6FQNf5lA+
         of5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744565; x=1797349365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F6KoVjRUq1Kz9UMYL0Jdi5H0X0NQzsfngM4LNZEkiYc=;
        b=lDRHzp0OnwqfuSX5QZcS52km89M7esOc7Tylsr4ndpdB7A7Uqc9MG8JO5sp0aqxXzK
         udkfb3y+F6RXacMKjQU4AH8+i+FiesvvPYzGP6oWl3wdnLFQxqWSYw9YxwRKgewxOHtC
         Dr57OKXjy+C4vS0BPz6caPP2HhZ3apZHnWiS0p8LPIhOzvh1fyM5ZVi16f0ZD2w9Mpws
         PXKPjK3MFerkM0De4ud+XmsTg+4ecs+Nge4EgumJhAaMiWaIOiWOZLzwyUuJdbV1RpMs
         9z9b8IxSPdOhjwl6dpCtN5c90D1sS12xEsJy9CR2YaT3p5Tn5/3DYUdlzl7yciomDx5I
         MJJw==
X-Gm-Message-State: APuU4Z86d7AAA6AK+7XEqF/9odYyy5eXqlpXRxnbn9cHShQKsqa6VLi0
	1Vt95rL3DUYfGgmF/9YzMbtLXg32/L0gZLezPjtAyrSJVgt37Xzjd6Cxm2OlQA==
X-Gm-Gg: AZFdTZf0HuBitjL99GJDvzk4A/j+qJVU36943ROD8FHlKZd0G8LJvaODIQ9kUxGD/bq
	V1yUyCAvP4EppYUV6lrv0nYWfrxCcYwjQ1B1cFMGtcQh2m79NIk1SAPYh/uzdcuJDYIS134Ec8M
	GgUHByFoOI+FAL4dWaCGrQO7puGOlj2Hs2e6ZWPmL0/rkVo+dbJMkZtJWAEKZTm3t4aGF8xjIEN
	ECwzGRk3ue08QgglVPjL5yWuu/HBLAHxdm8FKbNKKbJnJkocGBZKfV62H8djm0rtcORD2TnJbJL
	5/ppVeOrLSGJRsHP5YJEdv3G3T9118GH0FK4bmHKdAzQczuajNNLGBxIGtd1FK4J1juuLtaQgU2
	MkjF/mEP8Q+dNh1BqC62cvVlx/JB5fUACBZgVst6t+sln9bp4RmIRiWAxtLYhUHICyx+SRAyAne
	/Km/wSu+wMw1t+lgFwtmNY3w5pZYQvvSAH4ZZM4t/mqszbVYFrmRDmiTjIbWmMDJQeB1HbnB+mR
	5bEeMSiUWSatG6xzkXRJKCv4tWEPNc5IkoFglO34sHNzrnGj42/awiCe0Asq9nm528ues5ABz6j
	xTy9Sir3h12fzYihDEhaNiyX/K6AJB0eNNSx2TLO489aHufeAiDgLDLiLrOApaKtLtZxYb7+w1C
	PTfMw/dIkRboPdg==
X-Received: by 2002:a17:907:daa:b0:c55:66c3:72 with SMTP id a640c23a62f3a-c5566c30339mr398832966b.11.1796744564841;
        Tue, 08 Dec 2026 07:42:44 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 2/2] xen/iommu-dt: move the DT IOMMU probing to common code
Date: Tue,  8 Dec 2026 16:42:38 +0100
Message-ID: <361bbee0bfb8622c5d8e7642eb0617e4a55f4cc1.1796743127.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796743127.git.oleksii.kurochko@gmail.com>
References: <cover.1796743127.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1796744565-034D7A5B-CCBFAEDB/10/73395122804
X-purgate-type: spam
X-purgate-size: 7165
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iommu_hardware_setup(), which probes the IOMMUs described in the device
tree, deferring the ones which ask for it, has nothing Arm specific:
move it from drivers/passthrough/arm/iommu.c to
drivers/passthrough/device_tree.c, along with the rest of the device
tree based IOMMU support, so that other architectures using it don't
need a copy of it.

x86, which doesn't select HAS_DEVICE_TREE_DISCOVERY, has its own
iommu_hardware_setup(), so it isn't affected.

No functional change.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
---
 xen/drivers/passthrough/arm/iommu.c   | 79 ---------------------------
 xen/drivers/passthrough/device_tree.c | 79 +++++++++++++++++++++++++++
 2 files changed, 79 insertions(+), 79 deletions(-)

diff --git a/xen/drivers/passthrough/arm/iommu.c b/xen/drivers/passthrough/arm/iommu.c
index 461e01703e7e..30c97afbcbb5 100644
--- a/xen/drivers/passthrough/arm/iommu.c
+++ b/xen/drivers/passthrough/arm/iommu.c
@@ -16,19 +16,10 @@
  */
 
 #include <xen/acpi.h>
-#include <xen/device_tree.h>
 #include <xen/iommu.h>
 #include <xen/lib.h>
 #include <xen/suspend.h>
 
-#include <asm/device.h>
-
-/*
- * Deferred probe list is used to keep track of devices for which driver
- * requested deferred probing (returned -EAGAIN).
- */
-static __initdata LIST_HEAD(deferred_probe_list);
-
 static const struct iommu_ops *iommu_ops;
 
 const struct iommu_ops *iommu_get_ops(void)
@@ -54,76 +45,6 @@ void __init iommu_set_ops(const struct iommu_ops *ops)
 #endif
 }
 
-int __init iommu_hardware_setup(void)
-{
-    struct dt_device_node *np, *tmp;
-    int rc;
-    unsigned int num_iommus = 0;
-
-    dt_for_each_device_node(dt_host, np)
-    {
-        rc = device_init(np, DEVICE_IOMMU, NULL);
-        if ( !rc )
-            num_iommus++;
-        else if ( rc == -EAGAIN )
-        {
-            /*
-             * Nobody should use device's domain_list at such early stage,
-             * so we can re-use it to link the device in the deferred list to
-             * avoid introducing extra list_head field in struct dt_device_node.
-             */
-            ASSERT(list_empty(&np->domain_list));
-
-            /*
-             * Driver requested deferred probing, so add this device to
-             * the deferred list for further processing.
-             */
-            list_add(&np->domain_list, &deferred_probe_list);
-        }
-        /*
-         * Ignore the following error codes:
-         *   - EBADF: Indicate the current is not an IOMMU
-         *   - ENODEV: The IOMMU is not present or cannot be used by
-         *     Xen.
-         */
-        else if ( rc != -EBADF && rc != -ENODEV )
-            return rc;
-    }
-
-    /* Return immediately if there are no initialized devices. */
-    if ( !num_iommus )
-        return list_empty(&deferred_probe_list) ? -ENODEV : -EAGAIN;
-
-    rc = 0;
-
-    /*
-     * Process devices in the deferred list if it is not empty.
-     * Check that at least one device is initialized at each loop, otherwise
-     * we may get an infinite loop. Also stop processing if we got an error
-     * other than -EAGAIN.
-     */
-    while ( !list_empty(&deferred_probe_list) && num_iommus )
-    {
-        num_iommus = 0;
-
-        list_for_each_entry_safe ( np, tmp, &deferred_probe_list, domain_list )
-        {
-            rc = device_init(np, DEVICE_IOMMU, NULL);
-            if ( !rc )
-            {
-                num_iommus++;
-
-                /* Remove initialized device from the deferred list. */
-                list_del_init(&np->domain_list);
-            }
-            else if ( rc != -EAGAIN )
-                return rc;
-        }
-    }
-
-    return rc;
-}
-
 void __hwdom_init arch_iommu_check_autotranslated_hwdom(struct domain *d)
 {
     /* ARM doesn't require specific check for hwdom */
diff --git a/xen/drivers/passthrough/device_tree.c b/xen/drivers/passthrough/device_tree.c
index 9ddbdf61e1db..d739a0a648eb 100644
--- a/xen/drivers/passthrough/device_tree.c
+++ b/xen/drivers/passthrough/device_tree.c
@@ -17,12 +17,15 @@
 
 #include <xen/device_tree.h>
 #include <xen/guest_access.h>
+#include <xen/init.h>
 #include <xen/iommu.h>
 #include <xen/iommu-fwspec.h>
 #include <xen/lib.h>
 #include <xen/sched.h>
 #include <xsm/xsm.h>
 
+#include <asm/device.h>
+
 static spinlock_t dtdevs_lock = SPIN_LOCK_UNLOCKED;
 
 int iommu_assign_dt_device(struct domain *d, struct dt_device_node *dev)
@@ -428,3 +431,79 @@ int iommu_do_dt_domctl(struct xen_domctl *domctl, struct domain *d,
 
     return ret;
 }
+
+/*
+ * Deferred probe list is used to keep track of devices for which driver
+ * requested deferred probing (returned -EAGAIN).
+ */
+static __initdata LIST_HEAD(deferred_probe_list);
+
+int __init iommu_hardware_setup(void)
+{
+    struct dt_device_node *np, *tmp;
+    int rc;
+    unsigned int num_iommus = 0;
+
+    dt_for_each_device_node(dt_host, np)
+    {
+        rc = device_init(np, DEVICE_IOMMU, NULL);
+        if ( !rc )
+            num_iommus++;
+        else if ( rc == -EAGAIN )
+        {
+            /*
+             * Nobody should use device's domain_list at such early stage,
+             * so we can re-use it to link the device in the deferred list to
+             * avoid introducing extra list_head field in struct dt_device_node.
+             */
+            ASSERT(list_empty(&np->domain_list));
+
+            /*
+             * Driver requested deferred probing, so add this device to
+             * the deferred list for further processing.
+             */
+            list_add(&np->domain_list, &deferred_probe_list);
+        }
+        /*
+         * Ignore the following error codes:
+         *   - EBADF: Indicate the current is not an IOMMU
+         *   - ENODEV: The IOMMU is not present or cannot be used by
+         *     Xen.
+         */
+        else if ( rc != -EBADF && rc != -ENODEV )
+            return rc;
+    }
+
+    /* Return immediately if there are no initialized devices. */
+    if ( !num_iommus )
+        return list_empty(&deferred_probe_list) ? -ENODEV : -EAGAIN;
+
+    rc = 0;
+
+    /*
+     * Process devices in the deferred list if it is not empty.
+     * Check that at least one device is initialized at each loop, otherwise
+     * we may get an infinite loop. Also stop processing if we got an error
+     * other than -EAGAIN.
+     */
+    while ( !list_empty(&deferred_probe_list) && num_iommus )
+    {
+        num_iommus = 0;
+
+        list_for_each_entry_safe ( np, tmp, &deferred_probe_list, domain_list )
+        {
+            rc = device_init(np, DEVICE_IOMMU, NULL);
+            if ( !rc )
+            {
+                num_iommus++;
+
+                /* Remove initialized device from the deferred list. */
+                list_del_init(&np->domain_list);
+            }
+            else if ( rc != -EAGAIN )
+                return rc;
+        }
+    }
+
+    return rc;
+}
-- 
2.56.1


