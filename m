Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A266F606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC7ahzHz
Received: from list by lists.xenproject.org with outflank-mailman.1543450.1718860 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9J-0004tG-F2; Sun, 20 Dec 2026 23:17:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543450.1718860; Sun, 20 Dec 2026 23:17:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ9J-0004t0-Bz; Sun, 20 Dec 2026 23:17:05 +0000
Received: by outflank-mailman (input) for mailman id 1543450;
 Sun, 20 Dec 2026 23:17:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ9H-0004on-Os
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:17:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ9H-00G6OL-4b
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:17:03 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861b5-e002-0a2a0a5209dd-0a2a450990ea-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:03 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861ed-be1a-0a2a45090019-aceafc1fa604-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:17:02 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 33AB944177;
 Sun, 20 Dec 2026 23:17:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54EA91F000DA;
 Sun, 20 Dec 2026 23:16:54 +0000 (UTC)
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
	s=k20260515; t=1797808621;
	bh=kFn42XhqgeK/vB9pHKD+Eysbb/Sd2ZP2vMLe1WR3bjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CC7ahzHzx1PBo4yOjnrg/vxKjmV6jeUXgI7EAqxcNctUhE3HTKfCQ/CY3OzPZA6Pt
	 lupVcWKjZ142LyNgrnZIQgie/ijYfr547GhYfmJq+bkycMg+YwyJSwSffy/JKf6BiB
	 7pHISSrhgoVZFWA8pKTd5ULSLKeW5yHqz562ojSs/876aqegUK9EunzRO3j9OR75+T
	 WHkgTNtK5UgSS/L0eh42WFMenMoU/GaPko9f5j8oir6tdk5s1TmKTsb4GdJqSHguoB
	 F9hpRb+5hmmOw3/xtCeRnJfjreh0IdsgI/o3gIjVh4DhG8PBjwLybDT/rG/IGjNCi3
	 eeh615h+1DAcA==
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
Subject: [PATCH 05/10] bus: simple-pm-bus: Allow untainted use of driver_override
Date: Mon, 21 Dec 2026 00:15:49 +0100
Message-ID: <20261220231616.2142382-6-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1797808623-3A4DB034-6E55D924/0/0
X-purgate-type: clean
X-purgate-size: 1056
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 98e96cf80045 ("drivers: bus: simple-pm-bus: Add support for
probing simple bus only devices") added an early return to
simple_pm_bus_probe() for devices matched via driver_override.

As the comment explains, this lets userspace bind simple-pm-bus to
transparent buses whose compatible strings are not listed in
simple_pm_bus_of_match.

Set .support_driver_override to restore this binding path.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/bus/simple-pm-bus.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/bus/simple-pm-bus.c b/drivers/bus/simple-pm-bus.c
index 535658ba5e4b..e2bbe0110952 100644
--- a/drivers/bus/simple-pm-bus.c
+++ b/drivers/bus/simple-pm-bus.c
@@ -159,6 +159,7 @@ static struct platform_driver simple_pm_bus_driver = {
 		.name = "simple-pm-bus",
 		.of_match_table = simple_pm_bus_of_match,
 		.pm = pm_ptr(&simple_pm_bus_pm_ops),
+		.support_driver_override = true,
 	},
 };
 
-- 
2.56.1


