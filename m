Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2201606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxo/ljdS
Received: from list by lists.xenproject.org with outflank-mailman.1552970.1724429 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj3tU-0004Rk-AM; Thu, 31 Dec 2026 00:19:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552970.1724429; Thu, 31 Dec 2026 00:19:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj3tU-0004RZ-4p; Thu, 31 Dec 2026 00:19:48 +0000
Received: by outflank-mailman (input) for mailman id 1552970;
 Thu, 31 Dec 2026 00:19:46 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xj3tS-0004RT-3S
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 00:19:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj3tR-00CYRQ-5R
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 01:19:45 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b359f35-2eae-0a2a0a5409dd-0a2a4506ad5e-44
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 01:19:44 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b359f9f-3eaf-0a2a45060019-aceafc1fc29c-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 01:19:44 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A469640948;
 Thu, 31 Dec 2026 00:19:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01971F000DC;
 Thu, 31 Dec 2026 00:19:35 +0000 (UTC)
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
	s=k20260515; t=1798676382;
	bh=uaLE+EFdNvR1qlnJI7zamIbhRHg5QQjUVgaBBOBrROY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lxo/ljdScbKdfFrluvehzn+U9sEPrUl1tnWKm6yFM3dMThcleMHwiPIxwYSHtzPnz
	 PqD0iqeIKUgRrrSVTl7NmSe8JJeePC13c1qoVRnG2V/Bs9hk1R0PgidEMmqRgptCFw
	 od8+DNsocjHP19Pp3QZwzGFfe6SLiNfEQ/VIWIyAtzcdGd12nMWH6Ws5Cu0pT+ChYY
	 BWGVvjgofADcECSY3gPrUiCE1flZneENK9kBN229NXagGFi6HEwxoKv/eERCfAfSQR
	 s9uAcb25cZe8fGV9QX5Oyg5Rn9Ih1VQpWJJ5EmIy0TD5Vne62TMwURNzPyyDu+Xfk/
	 hPB1DCqqkEyUw==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org,
	rafael@kernel.org,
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
	u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev,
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
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Date: Thu, 31 Dec 2026 01:19:32 +0100
Message-ID: <20261231001932.2318970-1-dakr@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1798676384-84906099-2D4594F5/0/0
X-purgate-type: clean
X-purgate-size: 1383
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 00:15:44 +0100, Danilo Krummrich wrote:
> [PATCH 00/10] driver core: Follow-up fixes for driver_override

Applied, thanks!

  Branch: driver-core-linus
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/10] driver core: fix allow_driver_override in the workaround comment
      commit: 3a9abc0857d2
[2/10] docs: driver-model: document driver_override restrictions
      commit: dc7080be850d
[3/10] nvdimm: ramdax: Allow untainted use of driver_override
      commit: 7b99e1a53afb
[4/10] gpio: aggregator: Allow untainted use of driver_override
      commit: 6126861e7144
[5/10] bus: simple-pm-bus: Allow untainted use of driver_override
      commit: 66348918af27
[6/10] vdpa: Allow untainted use of driver_override
      commit: 7d765b8c520a
[7/10] xen/pciback: Allow untainted use of driver_override
      commit: 6231549185b5
[8/10] dma-mapping: benchmark: Allow untainted use of driver_override
      commit: b8abacb23b6a
[9/10] driver core: Add device_driver_override_excludes()
      commit: 45be613bdec4
[10/10] spi: Fix driver matching for devices created via new_device
      commit: c773cf0e4928

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for Linus's tree and should land in the next -rc
release.

