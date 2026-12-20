Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4172606A332
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/hPeUcv
Received: from list by lists.xenproject.org with outflank-mailman.1543466.1718888 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9e-0006Bq-8A; Sun, 20 Dec 2026 23:17:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543466.1718888; Sun, 20 Dec 2026 23:17:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9e-0006Bh-4H; Sun, 20 Dec 2026 23:17:26 +0000
Received: by outflank-mailman (input) for mailman id 1543466;
 Sun, 20 Dec 2026 23:17:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ9d-00067a-AK
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:17:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ9c-00AjBY-MR
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:17:24 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b28617f-8faa-0a2a0a5109dd-0a2a4502cf60-32
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:24 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b286203-4900-0a2a45020019-aceafc1f97ce-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:24 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B88B54328D;
 Sun, 20 Dec 2026 23:17:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D84751F000D9;
 Sun, 20 Dec 2026 23:17:15 +0000 (UTC)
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
	s=k20260515; t=1797808642;
	bh=6BfWXmzomeunkKATtT9+bla9PQJW+ZOTNaAPr6sjL74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X/hPeUcv1urpg0zHm5CvsbnpaBjv36cYi4u0Zgv38Yr1jFjRljmewUSvDKelhcLD5
	 2n7sTMzNMu03/myDb9UpmxgLl8AQbZxa5fcfapv9Dn+XxxOOhd1u5b3EeHwWaf2tw0
	 a0g7C9exS6eSFsAgmDZE21borsgzSbdKbmDYRrytiW6kzyoTtz29Obpv/5w0RJ35CI
	 /M/bNua/bHZ68nmCDPfHEzyvtlkCvIZN9DScRdgc+1OD4fa6FolpdX8gi+gxiU6tOT
	 EYJNqu4U4kz/BXKt4PJ9EiGCm8B9RLTKeAmwofT4d+hcy49CHY/3g6UP6PNhEtU2oc
	 w+o8n6LUeF9/g==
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
Subject: [PATCH 08/10] dma-mapping: benchmark: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:52 +0100
Message-ID: <20261220231616.2142382-9-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797808644-F9B286C6-3F9A2B33/0/0
X-purgate-type: clean
X-purgate-size: 1491
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 65789daa8087 ("dma-mapping: add benchmark support for streaming
DMA APIs") documents how to use driver_override to bind
dma_map_benchmark to a specific platform or PCI device. This lets
userspace benchmark the DMA mapping implementation used by that device.

Neither benchmark driver opted in, so the driver core now rejects
matches via driver_override for both drivers by default.

Set .support_driver_override for both drivers to restore this binding
path.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 kernel/dma/map_benchmark.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/dma/map_benchmark.c b/kernel/dma/map_benchmark.c
index 04ec87c27de8..f2aa9bfa66c9 100644
--- a/kernel/dma/map_benchmark.c
+++ b/kernel/dma/map_benchmark.c
@@ -532,6 +532,7 @@ static int map_benchmark_platform_probe(struct platform_device *pdev)
 static struct platform_driver map_benchmark_platform_driver = {
 	.driver		= {
 		.name	= "dma_map_benchmark",
+		.support_driver_override = true,
 	},
 	.probe = map_benchmark_platform_probe,
 };
@@ -545,6 +546,7 @@ map_benchmark_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 static struct pci_driver map_benchmark_pci_driver = {
 	.name	= "dma_map_benchmark",
 	.probe	= map_benchmark_pci_probe,
+	.driver.support_driver_override = true,
 };
 
 static int __init map_benchmark_init(void)
-- 
2.56.1


