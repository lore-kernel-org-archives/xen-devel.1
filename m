Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816FE606A339
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K/Vo0EoP
Received: from list by lists.xenproject.org with outflank-mailman.1543460.1718879 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9X-0005if-0S; Sun, 20 Dec 2026 23:17:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543460.1718879; Sun, 20 Dec 2026 23:17:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9W-0005iT-SM; Sun, 20 Dec 2026 23:17:18 +0000
Received: by outflank-mailman (input) for mailman id 1543460;
 Sun, 20 Dec 2026 23:17:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ9V-0005et-UI
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:17:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ9V-00G6OL-BQ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:17:17 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861de-e002-0a2a0a5209dd-0a2a4503a730-20
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:17 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861fb-fae8-0a2a45030019-aceafc1fd78c-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:17 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8C1F643085;
 Sun, 20 Dec 2026 23:17:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF3B1F000DC;
 Sun, 20 Dec 2026 23:17:08 +0000 (UTC)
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
	s=k20260515; t=1797808635;
	bh=CXhEKzeP9aorQMvv4wJvt+pPJx1sT1voJurEF5YqksU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K/Vo0EoPa65i7F4WBWqbMhqdazuBAdGkepF5W0GcKgYfKTrm2sroxQiIY2sZFFhI3
	 rfarmf2yKqhOVR7C2vEwTXkCOFGg8ZpoXO99f3yymCFSi3gK2OqnB3KiBXotEocajQ
	 kRF/IzJ1N2Nq3BVIxOxEG/bBMIjk+Osc/akatN7S0tc5oQJYT9OpLrIjGeT8MlRLmb
	 IzNxJDK28xdkXXLbbpkMA1ALBZIy9u8bm0f4vjDtm3jsb2M2j2dpTgXOTU72fJHvyw
	 2LcWPDFpjKSOTi+weBjlbf31mG/sXox0KyJVJh98Hr6ySqvcp4p92o3qgqbmAeBBUT
	 Jqzmt/mV7f1Bg==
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
Subject: [PATCH 07/10] xen/pciback: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:51 +0100
Message-ID: <20261220231616.2142382-8-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1797808637-6F4C74E9-C2AC4746/0/0
X-purgate-type: clean
X-purgate-size: 1106
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit b057878b2aad ("xen/pciback: support driver_override") added
support for binding a PCI device to pciback via driver_override without
first writing its PCI address to new_slot.

Since pciback did not opt in, pci_match_device() now rejects the
override by default before pcistub_probe() can check it.

Set .support_driver_override to restore this binding path.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/xen/xen-pciback/pci_stub.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/xen/xen-pciback/pci_stub.c b/drivers/xen/xen-pciback/pci_stub.c
index d1a335233aab..177f018cf9c1 100644
--- a/drivers/xen/xen-pciback/pci_stub.c
+++ b/drivers/xen/xen-pciback/pci_stub.c
@@ -1047,6 +1047,7 @@ static struct pci_driver xen_pcibk_pci_driver = {
 	.probe = pcistub_probe,
 	.remove = pcistub_remove,
 	.err_handler = &xen_pcibk_error_handler,
+	.driver.support_driver_override = true,
 };
 
 static inline int str_to_slot(const char *buf, int *domain, int *bus,
-- 
2.56.1


