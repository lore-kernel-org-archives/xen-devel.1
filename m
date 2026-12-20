Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570CD606A32F
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kulXKTk2
Received: from list by lists.xenproject.org with outflank-mailman.1543438.1718844 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ95-0003vR-0z; Sun, 20 Dec 2026 23:16:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543438.1718844; Sun, 20 Dec 2026 23:16:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ94-0003vG-RV; Sun, 20 Dec 2026 23:16:50 +0000
Received: by outflank-mailman (input) for mailman id 1543438;
 Sun, 20 Dec 2026 23:16:49 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ93-0003tL-8n
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:16:49 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ92-00Aj2M-M6
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:16:48 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861e0-8faa-0a2a0a5109dd-0a2a450aa4d0-0
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:48 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861df-f2d2-0a2a450a0019-ac6904fee8cc-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:48 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0B49660CCA;
 Sun, 20 Dec 2026 23:16:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F140A1F000DA;
 Sun, 20 Dec 2026 23:16:39 +0000 (UTC)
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
	s=k20260515; t=1797808606;
	bh=Ih0cj1IZyHt42C5R6+mfK5a/QdZpfxOfPmju5S6RBVY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kulXKTk27dmQyBmaUJ2wuX3pjGJ+1FWgP394CuWJaZ24YllzGmOlvoT9kdTab8LET
	 rcsRMc0wzKf9hvvfvQzJfxF1YlZX6ea7ioilvzJgsCwwH3rvPlgHQN8lU7PHwFRgf4
	 3I0+J9qyNSxYK6sDqfuqGUBx67alHw+tyqAoZnCOWtF7CC23ZAfagM3tw5p/NAQwlt
	 tahamUhDx+HIGovZEg+iRzYzqyiCZ9Za4Si0SEd+QOkIUJA7bIu2mQsVI6BFQ/5tlI
	 QcLXr5dSN2djcBpoRdeRkSjcOBNlA7x6oC9dpj1WZelLoZXnRcOq4egzOdZoAbo7iG
	 WMmCUKZgHcyyg==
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
Subject: [PATCH 03/10] nvdimm: ramdax: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:47 +0100
Message-ID: <20261220231616.2142382-4-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1797808608-4AEDACFC-BEEC7017/0/0
X-purgate-type: clean
X-purgate-size: 1006
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RAMDAX relies on driver_override to bind to e820_pmem and pmem-region
devices, as documented in the CONFIG_RAMDAX help text.

Neither device matches the driver by name. RAMDAX has no platform ID
table and only uses ramdax_of_matches in ramdax_probe_of(), after the
platform bus has already matched the device.

Set .support_driver_override to restore both binding paths without
requiring the allow_driver_override boot parameter.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/nvdimm/ramdax.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index e76fca736d76..4965bff9b6b4 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -272,6 +272,7 @@ static struct platform_driver ramdax_driver = {
 	.remove = ramdax_remove,
 	.driver = {
 		.name = "ramdax",
+		.support_driver_override = true,
 	},
 };
 
-- 
2.56.1


