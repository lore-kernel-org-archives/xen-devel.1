Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4543D606A332
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgV0DyuO
Received: from list by lists.xenproject.org with outflank-mailman.1543471.1718897 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9l-0006de-FU; Sun, 20 Dec 2026 23:17:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543471.1718897; Sun, 20 Dec 2026 23:17:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9l-0006dH-Bd; Sun, 20 Dec 2026 23:17:33 +0000
Received: by outflank-mailman (input) for mailman id 1543471;
 Sun, 20 Dec 2026 23:17:32 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ9k-0006ae-E5
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:17:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ9j-003SlB-RM
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:17:31 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b28618a-2eae-0a2a0a5409dd-0a2a4501e46e-42
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:31 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b28620a-5bcc-0a2a45010019-aceafc1fda1a-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:31 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E1A1A43E21;
 Sun, 20 Dec 2026 23:17:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1093D1F000DB;
 Sun, 20 Dec 2026 23:17:22 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="From:To:Cc:Subject:Date:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808649;
	bh=qrnSs2cJR1B+hqq6gb7ofFqA51SoiY10+3Ly2Sb6b/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RgV0DyuOrC1lA7nXUJc6EcDbo+9P1FisjJmZizcR3MaQ5oZh9RvE/zBKyv2SQOt/7
	 Az9ZYaGIHm9lZmm/72tO+acpCXKNF4Ak7A5cvLgoewQd0BECiRfwZnDZhyPhXZu8bL
	 TngDchRlmH/rTEKo/USdZ/4M3F+TuXZOmcbPwoabnHaj9EU0TDgZ0f3CIa258U2fa1
	 QKKbCVmnVrOe0YEEXegZSdxz6Z7hFud3mv1BwXOxMTXACeu8ICBZ2azkscSxqDQooP
	 UWiHjWW9hxXTk6dlon4/KEJ3JhZcxCfjtVj1pzmXuC+f8gtF7Wtk4ZUlgm/knJG5Ic
	 hdYfZj0exlKrA==
From: Danilo Krummrich <dakr@kernel.org>
To: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	broonie@kernel.org,
	geert+renesas@glider.be,
	linusw@kernel.org,
	brgl@kernel.org,
	vishal.l.verma@intel.com,
	dave.jiang@intel.com,
	alison.schofield@intel.com,
	iweiny@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com,
	jgross@suse.com,
	sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com,
	baohua@kernel.org,
	xiaqinxin@huawei.com,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	u.kleine-koenig@baylibre.com
Cc: driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	nvdimm@lists.linux.dev,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: [PATCH 09/10] driver core: Add device_driver_override_excludes()
Date: Mon, 21 Dec 2026 00:15:53 +0100
Message-ID: <20261220231616.2142382-10-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1797808651-CB3425FD-E428BAC5/0/0
X-purgate-type: clean
X-purgate-size: 4322
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SPI's new_device interface sets driver_override even when the named
driver already matches the device. In that case the SPI core only needs
to know whether the override names a different driver.

device_match_driver_override() returns zero both when the override names
a different driver and when the driver core denies a matching override.

Factor the name comparison out into __device_match_driver_override() and
use it to implement device_driver_override_excludes(). Keep the new
helper unexported and leave enforcement of the override policy to
device_match_driver_override().

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/base/bus.c     | 72 +++++++++++++++++++++++++++++-------------
 include/linux/device.h |  2 ++
 2 files changed, 52 insertions(+), 22 deletions(-)

diff --git a/drivers/base/bus.c b/drivers/base/bus.c
index 39de680f729c..4f02b9864b1f 100644
--- a/drivers/base/bus.c
+++ b/drivers/base/bus.c
@@ -615,6 +615,34 @@ static int __init allow_driver_override_setup(char *str)
 }
 __setup("allow_driver_override", allow_driver_override_setup);
 
+static int __device_match_driver_override(struct device *dev,
+					  const struct device_driver *drv)
+{
+	guard(spinlock)(&dev->driver_override.lock);
+
+	if (!dev->driver_override.name)
+		return -1;
+
+	return streq(dev->driver_override.name, drv->name);
+}
+
+/**
+ * device_driver_override_excludes() - Check if driver_override excludes a driver
+ * @dev: device to check
+ * @drv: driver that matches @dev without an override
+ *
+ * Use this only to filter drivers that already match under normal bus
+ * matching rules. To match a driver based on driver_override, buses must
+ * use device_match_driver_override(), which enforces the override policy.
+ *
+ * Return: %true if driver_override names a different driver, %false otherwise.
+ */
+bool device_driver_override_excludes(struct device *dev,
+				     const struct device_driver *drv)
+{
+	return __device_match_driver_override(dev, drv) == 0;
+}
+
 /**
  * device_match_driver_override() - Match a driver against the device's driver_override.
  * @dev: device to check
@@ -627,31 +655,31 @@ __setup("allow_driver_override", allow_driver_override_setup);
 int device_match_driver_override(struct device *dev,
 				 const struct device_driver *drv)
 {
-	guard(spinlock)(&dev->driver_override.lock);
-	if (dev->driver_override.name) {
-		int ret = !strcmp(dev->driver_override.name, drv->name);
-
-		if (ret && !drv->support_driver_override) {
-			if (allow_driver_override) {
-				add_taint_module(drv->owner,
-						 TAINT_DRIVER_OVERRIDE, LOCKDEP_STILL_OK);
-			} else {
-				/*
-				 * If you hit this warning and you need to
-				 * quickly workaround this check, boot with
-				 * allow_driver_override on the kernel
-				 * commandline. The right fix is to set the
-				 * driver's .support_driver_override property.
-				 */
-				dev_warn(dev, "Denied matching to %s via driver override.\n",
-					 drv->name);
-				return 0;
-			}
-		}
+	int ret;
 
+	ret = __device_match_driver_override(dev, drv);
+	if (ret <= 0)
 		return ret;
+
+	if (!drv->support_driver_override) {
+		if (allow_driver_override) {
+			add_taint_module(drv->owner,
+					 TAINT_DRIVER_OVERRIDE, LOCKDEP_STILL_OK);
+		} else {
+			/*
+			 * If you hit this warning and you need to
+			 * quickly workaround this check, boot with
+			 * allow_driver_override on the kernel
+			 * commandline. The right fix is to set the
+			 * driver's .support_driver_override property.
+			 */
+			dev_warn(dev, "Denied matching to %s via driver override.\n",
+				 drv->name);
+			return 0;
+		}
 	}
-	return -1;
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(device_match_driver_override);
 
diff --git a/include/linux/device.h b/include/linux/device.h
index 05413c1a9454..157077fd0f6e 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -907,6 +907,8 @@ static inline bool device_has_driver_override(struct device *dev)
 	return !!dev->driver_override.name;
 }
 
+bool device_driver_override_excludes(struct device *dev,
+				     const struct device_driver *drv);
 int device_match_driver_override(struct device *dev,
 				 const struct device_driver *drv);
 
-- 
2.56.1


