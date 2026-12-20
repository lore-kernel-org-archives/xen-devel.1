Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00596606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0oH/Kn+
Received: from list by lists.xenproject.org with outflank-mailman.1543486.1718907 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQAr-0008AZ-Pt; Sun, 20 Dec 2026 23:18:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543486.1718907; Sun, 20 Dec 2026 23:18:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQAr-0008AS-M2; Sun, 20 Dec 2026 23:18:41 +0000
Received: by outflank-mailman (input) for mailman id 1543486;
 Sun, 20 Dec 2026 23:18:39 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQAp-00089n-Lo
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:18:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQAp-00AjBY-2s
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:18:39 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b286232-8faa-0a2a0a5109dd-0a2a45068150-20
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:18:39 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b286211-195a-0a2a45060019-aceafc1fd878-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:38 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1C2AB43BD2;
 Sun, 20 Dec 2026 23:17:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4051F000D9;
 Sun, 20 Dec 2026 23:17:30 +0000 (UTC)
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
	s=k20260515; t=1797808657;
	bh=e72VOjMWxi4dD7GxKVJJdLN4C7sZb7dVcNbb+wCsAkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o0oH/Kn+pVOq59AmyWEx0J1M/6OfHfHjcatgqL8jAoXrbZ2xflFzWWXXWBxLdbF8g
	 wHTDmEg3K10+aoYiul+IqDqI2vhkZ3fUjMq3qEEE1BPJgO1Gvdi2CHgwNU0rKjdgPS
	 5IKopPYs5XoYGowE6xgzaMODFL+KTET3AoYOpL1KQVJhEIUyoO0TqPiqDF4/QiaWQ4
	 N/qWjd3++bZcudtVTQprTRwcgcqlHBNbGCQMU9vGXFKiuomp1++mRsworCsWX+IJai
	 V8QJpmLbFTVdMEw+J0jOssKLQX0gXOxVYeYBvHwk7qnM14VTxsstXSWhG6EkzatlNE
	 JtONkTb8T+0Lg==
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
Subject: [PATCH 10/10] spi: Fix driver matching for devices created via new_device
Date: Mon, 21 Dec 2026 00:15:54 +0100
Message-ID: <20261220231616.2142382-11-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797808659-FC80577B-901CDC62/0/0
X-purgate-type: clean
X-purgate-size: 4102
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit e0db3f62dbe6 ("spi: add new_device/delete_device sysfs interface")
set both modalias and driver_override to the supplied driver name. This
lets drivers like spidev bind even though their SPI ID table omits their
own name.

Disabling driver overrides by default unintentionally prevented drivers
that already match the modalias from binding as well. For example,

	echo ad7314 0 1000000 > /sys/class/spi_master/spi0/new_device

now creates an unbound device even though ad7314 is both the driver name
and a valid SPI ID.

Simply dropping driver_override would allow drivers other than the one
requested by userspace to bind. For example, dac124s085 is both the name
of an LED driver and a valid SPI ID of the ti-dac082s085 IIO driver.

Setting .support_driver_override for all drivers without an SPI ID table
would let them match arbitrary SPI devices. It would also not fix
ad7314, which has an ID table.

When the driver name matches the modalias, check the driver's SPI ID
table if it has one. If the driver matches, use driver_override only to
exclude other drivers. This also applies to explicit overrides on
devices instantiated by other means.

Keep requiring drivers to opt in to forced matches by default.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 Documentation/spi/instantiating-devices.rst |  5 ++---
 drivers/spi/spi.c                           | 18 ++++++++++++------
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/Documentation/spi/instantiating-devices.rst b/Documentation/spi/instantiating-devices.rst
index ec07353b425d..9a67bfc26680 100644
--- a/Documentation/spi/instantiating-devices.rst
+++ b/Documentation/spi/instantiating-devices.rst
@@ -40,9 +40,8 @@ device (a string), the chip select number, and optionally
   <modalias> <chip_select> [<max_speed_hz> [<mode>]]
 
 The modalias is set both as the device's ``modalias`` field and as its
-``driver_override``. This ensures that the device binds to the named
-driver directly, bypassing the normal bus matching logic (OF, ACPI,
-and ``id_table``). This is necessary because drivers like ``spidev``
+``driver_override``. This restricts binding to the named driver.
+Drivers like ``spidev`` also need the override because they
 deliberately exclude generic names from their ``id_table``.
 
 If ``max_speed_hz`` is omitted or 0, ``spi_setup()`` clamps it to
diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 8a06fb4e309a..11fa7c919f6f 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -386,11 +386,8 @@ new_device_store(struct device *dev, struct device_attribute *attr,
 	strscpy(spi->modalias, modalias, sizeof(spi->modalias));
 
 	/*
-	 * Set driver_override so that the device binds to the driver
-	 * named by modalias regardless of whether that driver's
-	 * id_table contains a matching entry.  This is needed because
-	 * some drivers (e.g. spidev) deliberately omit generic names
-	 * from their id_table.
+	 * Restrict binding to the named driver. Drivers like spidev also
+	 * need the override because they omit their name from id_table.
 	 */
 	status = device_set_driver_override(&spi->dev, modalias);
 	if (status) {
@@ -561,7 +558,16 @@ static int spi_match_device(struct device *dev, const struct device_driver *drv)
 	const struct spi_driver	*sdrv = to_spi_driver(drv);
 	int ret;
 
-	/* Check override first, and if set, only use the named driver */
+	/*
+	 * new_device sets both the modalias and the override to the driver
+	 * name. If the driver already matches, the override only restricts
+	 * driver selection; it does not force an otherwise invalid match.
+	 */
+	if (streq(spi->modalias, drv->name) &&
+	    (!sdrv->id_table || spi_match_id(sdrv->id_table, spi->modalias)))
+		return !device_driver_override_excludes(dev, drv);
+
+	/* Otherwise, check the override before normal bus matching. */
 	ret = device_match_driver_override(dev, drv);
 	if (ret >= 0)
 		return ret;
-- 
2.56.1


