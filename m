Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8071606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6OxQIJ5
Received: from list by lists.xenproject.org with outflank-mailman.1543442.1718853 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9C-0004Pz-9V; Sun, 20 Dec 2026 23:16:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543442.1718853; Sun, 20 Dec 2026 23:16:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9C-0004Oy-3Y; Sun, 20 Dec 2026 23:16:58 +0000
Received: by outflank-mailman (input) for mailman id 1543442;
 Sun, 20 Dec 2026 23:16:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ9A-0004JA-EK
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:16:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ99-00Aj2M-QJ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:16:55 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861e0-8faa-0a2a0a5109dd-0a2a450aa4d0-2
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:55 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861e6-f2d2-0a2a450a0019-aceafc1fcfb0-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:55 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 087CE430C8;
 Sun, 20 Dec 2026 23:16:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BE41F000D9;
 Sun, 20 Dec 2026 23:16:47 +0000 (UTC)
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
	s=k20260515; t=1797808613;
	bh=i/xj/2dPpilIRnKCzcKsSzEDOSqGGdgalV0LNuN0hoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H6OxQIJ5oJog0o9yFaUPb8m/vkZTsiSF18g6Nd0m7F0f4UIs7dCF9ZN8nWRO7Kuse
	 EbAM5UXpfi/ts6cRgxv/muMprmlCEnAVE4dVCP73tlaNZ2oavj5Iq5fiEcb66jAn0l
	 dLZVIFlWLHAYhWysQLuOYmMbTyXC+p27CaezFXGmZOQu6dCYMYOJkREbbXbWRU5wsZ
	 uMPVFMH/ZeI5EOoA4bzPJj9H7EIkCA/x8yMzoA1lYDj5fw6cAxkr90NybzLn5m4uRW
	 Ox3EUIAKxIt8b6Hk/yNMRObpRp2EPJrGwFpJDsjRfU7/nLlS+W5kdkjVZ3SHRTDTKa
	 Wx8pfYoCdbmWA==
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
Subject: [PATCH 04/10] gpio: aggregator: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:48 +0100
Message-ID: <20261220231616.2142382-5-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1797808615-4B2D8CFC-DC7511E9/0/0
X-purgate-type: clean
X-purgate-size: 1023
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPIO Aggregator can serve as a generic driver for GPIO-operated
devices described in DT. Userspace can bind such a device to the driver
via driver_override without adding its compatible string to
gpio_aggregator_dt_ids[].

Set .support_driver_override to restore the manual binding procedure
documented in Documentation/admin-guide/gpio/gpio-aggregator.rst.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpio/gpio-aggregator.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-aggregator.c b/drivers/gpio/gpio-aggregator.c
index dbf5115edceb..39d85693ba0e 100644
--- a/drivers/gpio/gpio-aggregator.c
+++ b/drivers/gpio/gpio-aggregator.c
@@ -1660,6 +1660,7 @@ static struct platform_driver gpio_aggregator_driver = {
 		.name = DRV_NAME,
 		.groups = gpio_aggregator_groups,
 		.of_match_table = gpio_aggregator_dt_ids,
+		.support_driver_override = true,
 	},
 };
 
-- 
2.56.1


