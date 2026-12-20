Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDD9606A335
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Km5gnUN6
Received: from list by lists.xenproject.org with outflank-mailman.1543436.1718834 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ8w-0003b9-OT; Sun, 20 Dec 2026 23:16:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543436.1718834; Sun, 20 Dec 2026 23:16:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ8w-0003az-KZ; Sun, 20 Dec 2026 23:16:42 +0000
Received: by outflank-mailman (input) for mailman id 1543436;
 Sun, 20 Dec 2026 23:16:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ8v-0003aG-SH
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:16:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ8v-00Aj2M-9H
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:16:41 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b28617f-8faa-0a2a0a5109dd-0a2a4502cf60-14
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:41 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861d8-4900-0a2a45020019-ac6904fecbb0-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:41 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D2DFD60E93;
 Sun, 20 Dec 2026 23:16:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C631A1F000DA;
 Sun, 20 Dec 2026 23:16:32 +0000 (UTC)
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
	s=k20260515; t=1797808599;
	bh=lEKRRTi7WhJyU9vVxg4RzQRmiNrSfPiWuKBA5Ysbk+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Km5gnUN6w3yUawoCcSw4niUylw7MyJ+9l1rVjDZnEOMnqFim86Xh4N1/syA1Q9rGk
	 uO6DCjrLv/9F37taXQgiUUBf2/Q5Mkku7bxuc2E4UmdiGDAaXm4N9egrcnjaOfRVjZ
	 kb221bGPTJfC8f7KVAceHq4g9IMPzTS901epps7YaUxeKvnqvQBqaTf4GFD9qRcvuK
	 14RVa5T2HHze2khvkXVjsCHfuK2D+L0P13VCvbxRAYAW864zQ0p5EzvIfQVTE9vlJx
	 8podFw/ULJGGL2mCqHCDoyxpoYuQTchUygZHRc/yjmj2nwFRk2Dh7Lv6ETV5w2LAHm
	 6eOVGJ1bzNDkw==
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
Subject: [PATCH 02/10] docs: driver-model: document driver_override restrictions
Date: Mon, 21 Dec 2026 00:15:46 +0100
Message-ID: <20261220231616.2142382-3-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797808601-F8F226C6-17C01497/0/0
X-purgate-type: clean
X-purgate-size: 2056
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a driver has not opted in, device_match_driver_override() now returns
0 by default even if the driver name matches.

Document how drivers opt in, the allow_driver_override boot parameter
and when an override taints the kernel and the driver module.

Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 Documentation/driver-api/driver-model/binding.rst | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/driver-model/binding.rst b/Documentation/driver-api/driver-model/binding.rst
index fa0888c2b3b9..168cd2b1ef30 100644
--- a/Documentation/driver-api/driver-model/binding.rst
+++ b/Documentation/driver-api/driver-model/binding.rst
@@ -109,6 +109,12 @@ a device's ``driver_override`` sysfs attribute.  When set, only a driver
 whose name matches the override will be considered during binding.  This
 bypasses all bus-specific matching (OF, ACPI, ID tables, etc.).
 
+By default, only drivers that set ``.support_driver_override = true``
+in their ``struct device_driver`` can match via an override.  Passing
+``allow_driver_override`` on the kernel command line permits overrides
+for drivers that have not opted in.  Such matches taint the kernel
+and the driver's module, if any, with ``TAINT_DRIVER_OVERRIDE`` (``Z``).
+
 The override may be cleared by writing an empty string, which returns
 the device to standard matching rules.  Writing to ``driver_override``
 does not automatically unbind the device from its current driver or
@@ -140,8 +146,8 @@ its own matching, using ``device_match_driver_override()``::
   }
 
 ``device_match_driver_override()`` returns > 0 if the override matches
-the given driver, 0 if the override is set but does not match, or < 0 if
-no override is set at all.
+the given driver and is allowed, 0 if the override is set but does not
+match or is denied, or < 0 if no override is set at all.
 
 Additional helpers are available:
 
-- 
2.56.1


