Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CC9606A334
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzQD1sE1
Received: from list by lists.xenproject.org with outflank-mailman.1543432.1718816 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ8k-00037T-8q; Sun, 20 Dec 2026 23:16:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543432.1718816; Sun, 20 Dec 2026 23:16:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQ8k-00037M-58; Sun, 20 Dec 2026 23:16:30 +0000
Received: by outflank-mailman (input) for mailman id 1543432;
 Sun, 20 Dec 2026 23:16:28 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQ8i-00037G-6E
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:16:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQ8h-00Aj2M-JD
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:16:27 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b28617f-8faa-0a2a0a5109dd-0a2a4502cf60-10
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:27 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b2861ca-4900-0a2a45020019-aceafc1fd8b4-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:16:27 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4EBA84106F;
 Sun, 20 Dec 2026 23:16:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ADB61F000D9;
 Sun, 20 Dec 2026 23:16:18 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="From:To:Cc:Subject:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808585;
	bh=86RO/MwQqr/HNpZrSMqFoMDpjGz6NoKDcS9tt8o5LAA=;
	h=From:To:Cc:Subject:Date;
	b=dzQD1sE1sofOeJZ6kl2LWTD+y17lnwStXCjc7dytLzlXvLHsIejazeTcqGiXGDz3V
	 5cDH4qcShJXP4SumI3KhtxIFEBpYyrOHUY6r7VW/VGTlGuQYggny8VR650kkfifXtR
	 yKfiNAhyy5VcRbn9JPa9x/ofZ6Jlp0at9p0bswLkFcvnFh3RvdfFDcDmlsawl98+uH
	 kmxZEuYJkwvoJBUJrjuP9nlorADIWXLHaG6qz0AEbXXCkL2mpztFrekUOp1d/sfuAR
	 NjvPUS0GAko1U4KySZlkVj+mhEjgQu2m74AmhGxZsk30NerSm40a+qsCKHJ73kHIL6
	 UhYTRRWOEJdBg==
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
Subject: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Date: Mon, 21 Dec 2026 00:15:44 +0100
Message-ID: <20261220231616.2142382-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797808587-F07856C6-98F30EE7/0/0
X-purgate-type: clean
X-purgate-size: 1933
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series follows up on commit 9472d33e3998 ("driver core: Disable driver
overriding by default") by opting in a few more drivers for which binding via
driver_override is an expected use case.

It also addresses a regression in SPI's new_device interface, which sets
driver_override even when the named driver already matches the device.

The intent here is solely to avoid regressions. Whether driver_override is the
right mechanism for each of these use cases is a separate question.

Danilo Krummrich (10):
  driver core: fix allow_driver_override in the workaround comment
  docs: driver-model: document driver_override restrictions
  nvdimm: ramdax: Allow untainted use of driver_override
  gpio: aggregator: Allow untainted use of driver_override
  bus: simple-pm-bus: Allow untainted use of driver_override
  vdpa: Allow untainted use of driver_override
  xen/pciback: Allow untainted use of driver_override
  dma-mapping: benchmark: Allow untainted use of driver_override
  driver core: Add device_driver_override_excludes()
  spi: Fix driver matching for devices created via new_device

 .../driver-api/driver-model/binding.rst       | 10 ++-
 Documentation/spi/instantiating-devices.rst   |  5 +-
 drivers/base/bus.c                            | 72 +++++++++++++------
 drivers/bus/simple-pm-bus.c                   |  1 +
 drivers/gpio/gpio-aggregator.c                |  1 +
 drivers/nvdimm/ramdax.c                       |  1 +
 drivers/spi/spi.c                             | 18 +++--
 drivers/vhost/vdpa.c                          |  1 +
 drivers/virtio/virtio_vdpa.c                  |  1 +
 drivers/xen/xen-pciback/pci_stub.c            |  1 +
 include/linux/device.h                        |  2 +
 kernel/dma/map_benchmark.c                    |  2 +
 12 files changed, 82 insertions(+), 33 deletions(-)


base-commit: 35eaa53af173f9a52366eecf53205906e6e7415c
-- 
2.56.1


