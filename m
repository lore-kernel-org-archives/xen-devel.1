Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E4B606A31F
	for <xen-devel@archiver.kernel.org>; Sun, 27 Dec 2026 22:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNGp0bav
Received: from list by lists.xenproject.org with outflank-mailman.1551455.1723161 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhwhK-00022L-Sv; Sun, 27 Dec 2026 22:26:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551455.1723161; Sun, 27 Dec 2026 22:26:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhwhK-000229-Nt; Sun, 27 Dec 2026 22:26:38 +0000
Received: by outflank-mailman (input) for mailman id 1551455;
 Sun, 27 Dec 2026 22:26:37 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xhwhI-000223-RF
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 22:26:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhwhH-000S4o-Hy
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 23:26:35 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b319096-2eae-0a2a0a5409dd-0a2a4503e342-6
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 23:26:35 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b319099-b64b-0a2a45030019-aceafc1fdf18-3
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 23:26:35 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 223FF43AA1;
 Sun, 27 Dec 2026 22:26:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 263501F000D9;
 Sun, 27 Dec 2026 22:26:25 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:Cc:To:From:Subject:References:In-Reply-To"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798410393;
	bh=PuT30I2fIccr/k3XS7DXsZiuEHvCEL6WKrKP1CoEVcI=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=YNGp0bavQAMMSTqD/q4C340VHMvCid20jmDTYJBBrFrI+RiJiTYJx3sl0iLC0u6jj
	 2M1IVMhvGUjUty3rP/N4ErrEXjwg8Si3m+0M99Gzl8FTT7HwqDc6JoWeltP0TjFWOO
	 8tthO2tcjqoIINPU2bNjClckPRlz/AM9wd4rWhcnLZEjJNhvjguagsFV27nraVZQ3X
	 eSrOiJ5AkiUL21hjyW7QNTFaof6Lb3fK12SPIramBkJv1iT+SFu4lfD2CxgEGMo6Q/
	 NuoGXOmJFXpbHE5K6Tw2Ihkcao/oXBt53WrFeCllFDwC1deu0/FcgOcnwaJkdOvmni
	 WxRcyry5khICA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 23:26:24 +0100
Message-Id: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
Cc: <driver-core@lists.linux.dev>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-spi@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, <nvdimm@lists.linux.dev>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <netdev@vger.kernel.org>, <xen-devel@lists.xenproject.org>,
 <iommu@lists.linux.dev>
To: <gregkh@linuxfoundation.org>, <rafael@kernel.org>, <johan@kernel.org>,
 <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
 <broonie@kernel.org>, <geert+renesas@glider.be>, <linusw@kernel.org>,
 <brgl@kernel.org>, <vishal.l.verma@intel.com>, <dave.jiang@intel.com>,
 <alison.schofield@intel.com>, <iweiny@kernel.org>, <mst@redhat.com>,
 <jasowangio@gmail.com>, <eperezma@redhat.com>,
 <xuanzhuo@linux.alibaba.com>, <jgross@suse.com>, <sstabellini@kernel.org>,
 <oleksandr_tyshchenko@epam.com>, <baohua@kernel.org>,
 <xiaqinxin@huawei.com>, <m.szyprowski@samsung.com>, <robin.murphy@arm.com>,
 <u.kleine-koenig@baylibre.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
References: <20261220231616.2142382-1-dakr@kernel.org>
In-Reply-To: <20261220231616.2142382-1-dakr@kernel.org>
X-purgate-ID: tlsNG-33051d/1798410395-30B4887D-5F0A0B6F/0/0
X-purgate-type: clean
X-purgate-size: 811
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
>   driver core: fix allow_driver_override in the workaround comment
>   docs: driver-model: document driver_override restrictions
>   nvdimm: ramdax: Allow untainted use of driver_override
>   gpio: aggregator: Allow untainted use of driver_override
>   bus: simple-pm-bus: Allow untainted use of driver_override
>   vdpa: Allow untainted use of driver_override
>   xen/pciback: Allow untainted use of driver_override
>   dma-mapping: benchmark: Allow untainted use of driver_override
>   driver core: Add device_driver_override_excludes()
>   spi: Fix driver matching for devices created via new_device

I'd like to include this in a -fixes PR to Linus before -rc1, please let me=
 know
if there are any concerns.

Thanks,
Danilo

