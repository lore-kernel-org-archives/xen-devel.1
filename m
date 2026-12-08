Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABCA606A68C
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+VGY21R
Received: from list by lists.xenproject.org with outflank-mailman.1518595.1707343 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxL5-0008N9-3u; Tue, 08 Dec 2026 15:42:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518595.1707343; Tue, 08 Dec 2026 15:42:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxL5-0008N2-10; Tue, 08 Dec 2026 15:42:47 +0000
Received: by outflank-mailman (input) for mailman id 1518595;
 Tue, 08 Dec 2026 15:42:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xaxL3-0008Af-9Y
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:42:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaxL2-00D2pe-Md
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:42:44 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b182572-2eae-0a2a0a5409dd-0a2a4505e994-8
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:42:44 +0100
Received: from [209.85.218.51] (helo=mail-ej1-f51.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b182574-4cb1-0a2a45050019-d155da33ed0d-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:42:44 +0100
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c5572edd73cso177340066b.1
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 07:42:44 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55770218b0sm93089866b.32.2026.12.08.07.42.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:42:43 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796744564; x=1797349364; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeVb4peRERKhC5mhTk0Q4/1RhGOujNTczI50coGa8qc=;
        b=i+VGY21Rb2iAX1bqHi290Ini8IpbGScsouhXGdsR+9e9clrYtKDvrKKD55bdpx88aK
         iX6h8W4pM0volEV8SzWIrCG0Y4Yj8505RHD3upbqpqDR8n2lFpGPbX2tSqjoRaHkr5ny
         say+5XVJKJKaTTlSTfKlJh6ZV7RTvAWHNCcsPEGYgHp482X6d/534gbPKAQCUVRfubIC
         uaWF/OpvOGHtZHSpm3bXNWcBmdYAtkFjWG54uSlrCiTQZLmPhEPInjMMsf/VSNQY/RdC
         9tGapxYj8RXsJr1BLTJjoexPPqRiMWBHNyD1cbnNBa3QuAqgPh9JUoVJ/E51sR57h8Xc
         tUcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744564; x=1797349364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IeVb4peRERKhC5mhTk0Q4/1RhGOujNTczI50coGa8qc=;
        b=GA6qjeRC2qBj9B0+24qHXKxMNqBPKziWln2JRRFu8UMhi+deM6EGnjqc1FyxWCIrYP
         /DC8TeA3iqM4LQUY9pfv2ZwQpG3wonCDLvSe4q7LW3Mjb/xWrgDiBOiTrbzKwNp4e/5t
         m+Ddjs2m0f+dwk5rU4Y0TUvQn1kShI89Q4WIUiRxt7d2LRtMhnleRH8aZkHUrGep+pqs
         xzBJ+9jxiEbImvg5+jfEoMearVt2akor0iwtYbvTqbNfp5XwR4SKx95JsHXuMlPVuvIC
         d2X1s/FEIm1iB6q6TTIxc0aqZccwBFWwsQD+cAM7Jw5MGdFvsZEsJhjOrPJpyad+x3J6
         6MsA==
X-Gm-Message-State: APuU4Z9gdJheyJRfniQgJ+jWT+Pf0PB3w+BQcoquGdQOfI1mlwwVdHvs
	Rsoe5n67FAHqT8lXunbE11A0PFYv+UcpOzvW6jUdkEdXSshy8s3H5B4367gwpg==
X-Gm-Gg: AZFdTZf1WTlplRYe1Zq0MmwXSupUTnRJTe8RIYk8P++qiVeTxtcKKL5xsFJCuSUwgSb
	JppxfTFZFxEDWf3VSWlYpcwrKXR0cFAss9AfiVm1UnQjE3fasIPl1Vok7rT2lBAytcF3y5DRxRq
	/1Opy7lE74IPwk/kca/1hC/Gqzlg/0MCnTATX0Y0KwFF8dwsPvfz5uK4yA7FtOLMH+1jK24CI9Z
	8cM43oDd7mS27ZTRdKkTXL9i3llU5tTBEtFNe9ERs21mPytDcMatyVlF3VC2uEyAM55EwhBVNFx
	pY3Yx+myqbiB1WGh1y7+1eMWue99INmyHxSTlZhmgHWL8/HpcysU0i8OmbxxIdcdS6OUc5I2P8V
	6iPbu6GRcQyaE5XGVL7SZZyx4Dcg7VxdX8YIzg/bPEVuColUJZNw8CbAAtZuMR4jCj2JRGbuhSZ
	vUfdzn2h9q4zE73gNMlvWb+3ZASty+9ngGr1ZD4W98EYtodDkHAbcAJwgZK29DpyR+ms+yTZaeq
	b2/v/TeRUxEv2CewsCGIHrJxB5yCbZBewZPTxxFAsG1Jl0vyJRW2sqG7IrdD2vXUEpZRzprtEEi
	X+I8ZEMowTALk9zdPUNvWRyj5aMVaezm6Mbw76Fd2GgADzeuHWyTWPfaG4Xk3mXNUxTA
X-Received: by 2002:a17:907:d1e:b0:c29:5d41:dfe8 with SMTP id a640c23a62f3a-c52624ceab2mr940946366b.43.1796744564030;
        Tue, 08 Dec 2026 07:42:44 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.com>,
	Rahul Singh <rahul.singh@arm.com>
Subject: [PATCH 1/2] xen/iommu-dt: move iommu_fwspec to common code
Date: Tue,  8 Dec 2026 16:42:37 +0100
Message-ID: <6d4eda093f6fdd9826fcd637e25d03a244531955.1796743127.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796743127.git.oleksii.kurochko@gmail.com>
References: <cover.1796743127.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1796744564-F6CB02A1-34E40BE8/10/73395122804
X-purgate-type: spam
X-purgate-size: 11358
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iommu_fwspec keeps the IOMMU of a device and the IDs the device presents
to it, as described by the firmware. Nothing about it is Arm specific:
drivers/passthrough/device_tree.c, which is common code, already relies
on it to hand the "iommus" specifiers over to the IOMMU drivers.

Move it from drivers/passthrough/arm/ and asm/iommu_fwspec.h to
drivers/passthrough/iommu-fwspec.c and xen/iommu-fwspec.h, built along
with device_tree.c, so that other architectures using the device tree
based IOMMU support don't need a copy of it. List the new files in
MAINTAINERS next to device_tree.c.

While at it:
- use SPDX tags instead of the license boilerplate and drop the file
  names from the headers;
- include only what iommu-fwspec.c uses;
- let dev_iommu_fwspec_get() take a const struct device;
- use the xv*() allocation functions, preferred to the x*() ones, and
  XVFREE() to free the fwspec and clear the pointer to it at once.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Would it be better to use xen/passthrough prefix instead of xen/iommu-dt.h?
---
---
 MAINTAINERS                                   |  3 ++
 xen/drivers/passthrough/Makefile              |  1 +
 xen/drivers/passthrough/arm/Makefile          |  2 +-
 xen/drivers/passthrough/arm/ipmmu-vmsa.c      |  2 +-
 xen/drivers/passthrough/arm/smmu-v3.c         |  2 +-
 xen/drivers/passthrough/arm/smmu.c            |  2 +-
 xen/drivers/passthrough/device_tree.c         |  3 +-
 .../{arm/iommu_fwspec.c => iommu-fwspec.c}    | 38 +++++--------------
 .../xen/iommu-fwspec.h}                       | 36 +++++++-----------
 9 files changed, 31 insertions(+), 58 deletions(-)
 rename xen/drivers/passthrough/{arm/iommu_fwspec.c => iommu-fwspec.c} (53%)
 rename xen/{arch/arm/include/asm/iommu_fwspec.h => include/xen/iommu-fwspec.h} (49%)

diff --git a/MAINTAINERS b/MAINTAINERS
index 774a1a87b546..e43f650be075 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -317,6 +317,8 @@ F:	xen/include/xen/libfdt/
 F:	xen/include/xen/bootfdt.h
 F:	xen/include/xen/device_tree.h
 F:	xen/drivers/passthrough/device_tree.c
+F:	xen/drivers/passthrough/iommu-fwspec.c
+F:	xen/include/xen/iommu-fwspec.h
 
 ECLAIR
 R:	Nicola Vetrini <nicola.vetrini@bugseng.com>
@@ -401,6 +403,7 @@ X:	xen/drivers/passthrough/amd/
 X:	xen/drivers/passthrough/arm/
 X:	xen/drivers/passthrough/vtd/
 X:	xen/drivers/passthrough/device_tree.c
+X:	xen/drivers/passthrough/iommu-fwspec.c
 F:	xen/include/xen/iommu.h
 
 KCONFIG
diff --git a/xen/drivers/passthrough/Makefile b/xen/drivers/passthrough/Makefile
index eb4aeafb428f..c6fb23b5000c 100644
--- a/xen/drivers/passthrough/Makefile
+++ b/xen/drivers/passthrough/Makefile
@@ -6,5 +6,6 @@ obj-$(CONFIG_ARM) += arm/
 obj-y += iommu.o
 obj-$(CONFIG_HAS_PCI) += pci.o
 obj-$(CONFIG_HAS_DEVICE_TREE_DISCOVERY) += device_tree.o
+obj-$(CONFIG_HAS_DEVICE_TREE_DISCOVERY) += iommu-fwspec.o
 obj-$(CONFIG_HAS_PCI) += ats.o
 obj-$(CONFIG_HAS_PCI_MSI) += msi.o
diff --git a/xen/drivers/passthrough/arm/Makefile b/xen/drivers/passthrough/arm/Makefile
index c5fb3b58a510..74dcb39fee9a 100644
--- a/xen/drivers/passthrough/arm/Makefile
+++ b/xen/drivers/passthrough/arm/Makefile
@@ -1,4 +1,4 @@
-obj-y += iommu.o iommu_helpers.o iommu_fwspec.o
+obj-y += iommu.o iommu_helpers.o
 obj-$(CONFIG_ARM_SMMU) += smmu.o
 obj-$(CONFIG_IPMMU_VMSA) += ipmmu-vmsa.o
 obj-$(CONFIG_ARM_SMMU_V3) += smmu-v3.o
diff --git a/xen/drivers/passthrough/arm/ipmmu-vmsa.c b/xen/drivers/passthrough/arm/ipmmu-vmsa.c
index 7fb3cd69c157..3987dfe4bb65 100644
--- a/xen/drivers/passthrough/arm/ipmmu-vmsa.c
+++ b/xen/drivers/passthrough/arm/ipmmu-vmsa.c
@@ -40,6 +40,7 @@
 #include <xen/delay.h>
 #include <xen/err.h>
 #include <xen/iommu.h>
+#include <xen/iommu-fwspec.h>
 #include <xen/irq.h>
 #include <xen/lib.h>
 #include <xen/list.h>
@@ -50,7 +51,6 @@
 #include <asm/atomic.h>
 #include <asm/device.h>
 #include <asm/io.h>
-#include <asm/iommu_fwspec.h>
 #include "../arch/arm/pci/pci-host-rcar.h"
 
 #define dev_name(dev) dt_node_full_name(dev_to_dt(dev))
diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthrough/arm/smmu-v3.c
index 7d893f966ec4..73642236acee 100644
--- a/xen/drivers/passthrough/arm/smmu-v3.c
+++ b/xen/drivers/passthrough/arm/smmu-v3.c
@@ -77,6 +77,7 @@
 #include <xen/delay.h>
 #include <xen/errno.h>
 #include <xen/err.h>
+#include <xen/iommu-fwspec.h>
 #include <xen/irq.h>
 #include <xen/lib.h>
 #include <xen/linux-compat.h>
@@ -89,7 +90,6 @@
 #include <asm/atomic.h>
 #include <asm/device.h>
 #include <asm/io.h>
-#include <asm/iommu_fwspec.h>
 #include <asm/platform.h>
 #include <asm/suspend.h>
 
diff --git a/xen/drivers/passthrough/arm/smmu.c b/xen/drivers/passthrough/arm/smmu.c
index 4d2f71f1525b..0b9c3ec973f9 100644
--- a/xen/drivers/passthrough/arm/smmu.c
+++ b/xen/drivers/passthrough/arm/smmu.c
@@ -41,6 +41,7 @@
 #include <xen/delay.h>
 #include <xen/errno.h>
 #include <xen/err.h>
+#include <xen/iommu-fwspec.h>
 #include <xen/irq.h>
 #include <xen/lib.h>
 #include <xen/linux-compat.h>
@@ -54,7 +55,6 @@
 #include <asm/atomic.h>
 #include <asm/device.h>
 #include <asm/io.h>
-#include <asm/iommu_fwspec.h>
 #include <asm/platform.h>
 
 /* Xen: The below defines are redefined within the file. Undef it */
diff --git a/xen/drivers/passthrough/device_tree.c b/xen/drivers/passthrough/device_tree.c
index ab1e07ac9934..9ddbdf61e1db 100644
--- a/xen/drivers/passthrough/device_tree.c
+++ b/xen/drivers/passthrough/device_tree.c
@@ -18,12 +18,11 @@
 #include <xen/device_tree.h>
 #include <xen/guest_access.h>
 #include <xen/iommu.h>
+#include <xen/iommu-fwspec.h>
 #include <xen/lib.h>
 #include <xen/sched.h>
 #include <xsm/xsm.h>
 
-#include <asm/iommu_fwspec.h>
-
 static spinlock_t dtdevs_lock = SPIN_LOCK_UNLOCKED;
 
 int iommu_assign_dt_device(struct domain *d, struct dt_device_node *dev)
diff --git a/xen/drivers/passthrough/arm/iommu_fwspec.c b/xen/drivers/passthrough/iommu-fwspec.c
similarity index 53%
rename from xen/drivers/passthrough/arm/iommu_fwspec.c
rename to xen/drivers/passthrough/iommu-fwspec.c
index 8c97c7ca4807..c1fd79f860c4 100644
--- a/xen/drivers/passthrough/arm/iommu_fwspec.c
+++ b/xen/drivers/passthrough/iommu-fwspec.c
@@ -1,33 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * xen/drivers/passthrough/arm/iommu_fwspec.c
+ * Functions to maintain the per-device firmware data of the IOMMUs.
  *
- * Contains functions to maintain per-device firmware data
- *
- * Based on Linux's iommu_fwspec support you can find at:
- *    drivers/iommu/iommu.c
+ * Based on Linux's iommu_fwspec support: drivers/iommu/iommu.c
  *
  * Copyright (C) 2007-2008 Advanced Micro Devices, Inc.
- *
  * Copyright (C) 2019 EPAM Systems Inc.
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms and conditions of the GNU General Public
- * License, version 2, as published by the Free Software Foundation.
- *
- * This program is distributed in the hope that it will be useful,
- * but WITHOUT ANY WARRANTY; without even the implied warranty of
- * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
- * General Public License for more details.
- *
- * You should have received a copy of the GNU General Public
- * License along with this program; If not, see <http://www.gnu.org/licenses/>.
  */
 
-#include <xen/iommu.h>
-#include <xen/lib.h>
-
-#include <asm/device.h>
-#include <asm/iommu_fwspec.h>
+#include <xen/errno.h>
+#include <xen/iommu-fwspec.h>
+#include <xen/xvmalloc.h>
 
 int iommu_fwspec_init(struct device *dev, struct device *iommu_dev)
 {
@@ -46,7 +29,7 @@ int iommu_fwspec_init(struct device *dev, struct device *iommu_dev)
      * Allocate with ids[1] to avoid the re-allocation in the common case
      * where a device has a single device ID.
      */
-    fwspec = xzalloc_flex_struct(struct iommu_fwspec, ids, 1);
+    fwspec = xvzalloc_flex_struct(struct iommu_fwspec, ids, 1);
     if ( !fwspec )
         return -ENOMEM;
 
@@ -58,10 +41,7 @@ int iommu_fwspec_init(struct device *dev, struct device *iommu_dev)
 
 void iommu_fwspec_free(struct device *dev)
 {
-    struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
-
-    xfree(fwspec);
-    dev_iommu_fwspec_set(dev, NULL);
+    XVFREE(dev->iommu_fwspec);
 }
 
 int iommu_fwspec_add_ids(struct device *dev, const uint32_t *ids,
@@ -73,7 +53,7 @@ int iommu_fwspec_add_ids(struct device *dev, const uint32_t *ids,
     if ( !fwspec )
         return -EINVAL;
 
-    fwspec = xrealloc_flex_struct(fwspec, ids, fwspec->num_ids + num_ids);
+    fwspec = xvrealloc_flex_struct(fwspec, ids, fwspec->num_ids + num_ids);
     if ( !fwspec )
         return -ENOMEM;
 
diff --git a/xen/arch/arm/include/asm/iommu_fwspec.h b/xen/include/xen/iommu-fwspec.h
similarity index 49%
rename from xen/arch/arm/include/asm/iommu_fwspec.h
rename to xen/include/xen/iommu-fwspec.h
index 5cdb53f8e84b..f8107829457b 100644
--- a/xen/arch/arm/include/asm/iommu_fwspec.h
+++ b/xen/include/xen/iommu-fwspec.h
@@ -1,31 +1,20 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * xen/include/asm-arm/iommu_fwspec.h
+ * Per-device firmware data of the IOMMUs: the IOMMU of a device and the IDs
+ * the device presents to it.
  *
- * Contains a common structure to hold the per-device firmware data and
- * declaration of functions used to maintain that data
- *
- * Based on Linux's iommu_fwspec support you can find at:
- *    include/linux/iommu.h
+ * Based on Linux's iommu_fwspec support: include/linux/iommu.h
  *
  * Copyright (C) 2007-2008 Advanced Micro Devices, Inc.
- *
  * Copyright (C) 2019 EPAM Systems Inc.
- *
- * This program is free software; you can redistribute it and/or
- * modify it under the terms and conditions of the GNU General Public
- * License, version 2, as published by the Free Software Foundation.
- *
- * This program is distributed in the hope that it will be useful,
- * but WITHOUT ANY WARRANTY; without even the implied warranty of
- * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
- * General Public License for more details.
- *
- * You should have received a copy of the GNU General Public
- * License along with this program; If not, see <http://www.gnu.org/licenses/>.
  */
 
-#ifndef __ARCH_ARM_IOMMU_FWSPEC_H__
-#define __ARCH_ARM_IOMMU_FWSPEC_H__
+#ifndef XEN_IOMMU_FWSPEC_H
+#define XEN_IOMMU_FWSPEC_H
+
+#include <xen/types.h>
+
+#include <asm/device.h>
 
 /* per-device IOMMU instance data */
 struct iommu_fwspec {
@@ -44,7 +33,8 @@ void iommu_fwspec_free(struct device *dev);
 int iommu_fwspec_add_ids(struct device *dev, const uint32_t *ids,
                          unsigned int num_ids);
 
-static inline struct iommu_fwspec *dev_iommu_fwspec_get(struct device *dev)
+static inline struct iommu_fwspec *
+dev_iommu_fwspec_get(const struct device *dev)
 {
     return dev->iommu_fwspec;
 }
@@ -55,7 +45,7 @@ static inline void dev_iommu_fwspec_set(struct device *dev,
     dev->iommu_fwspec = fwspec;
 }
 
-#endif /* __ARCH_ARM_IOMMU_FWSPEC_H__ */
+#endif /* XEN_IOMMU_FWSPEC_H */
 
 /*
  * Local variables:
-- 
2.56.1


