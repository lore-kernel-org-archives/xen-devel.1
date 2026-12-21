Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4494D606A336
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIe4zOJz
Received: from list by lists.xenproject.org with outflank-mailman.1543565.1718952 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfXTn-0007MP-5I; Mon, 21 Dec 2026 07:06:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543565.1718952; Mon, 21 Dec 2026 07:06:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfXTm-0007ME-Vx; Mon, 21 Dec 2026 07:06:42 +0000
Received: by outflank-mailman (input) for mailman id 1543565;
 Mon, 21 Dec 2026 01:59:58 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <baohua@kernel.org>) id 1xfSgw-0007il-Gk
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 01:59:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfSgv-001BJt-IR
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 02:59:57 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <baohua@kernel.org>)
 id 6b2887d3-bab6-0a2a0a5309dd-0a2a4506d9ee-16
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 02:59:57 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <baohua@kernel.org>)
 id 6b28881b-195a-0a2a45060019-aceafc1fe438-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 02:59:57 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3B62744D33
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 01:59:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13CBF1F00ACA
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 01:59:55 +0000 (UTC)
Received: by mail-qk1-f173.google.com with SMTP id
 af79cd13be357-952968a0784so109937985a.1
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 17:59:55 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="References:In-Reply-To:From:Date:Subject:To:Cc"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818395;
	bh=Nbi1FpPE/ybUgdE6eDPb2tRuHyCch+XZQV4e8164dCM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cIe4zOJzmugzLza08sBpz6Qv85ejWPKHnV974KQOq7AWNSRdPcGpqRo7iCDLhEtWF
	 Ie5JVbZ2k+7MaqJ2ZKlzH+i4vbj7cvd/pENcuB3RRoNbeytREANCMqK3huAXvIKQpB
	 mBfyIrXL7ubZMMYcFo/lArXSrKdA2C1uI7ZdiJay6kEm0GenxhF/f+75+/f8dmKYeD
	 i5TMf+/gy6f9CWxA16ZsWq4oiJ4ugQpvdCrusUcWb6T+WrTvCT8bUKEqqU+i9/1LV8
	 /Uc4CjcSk6ZkvyQQyuOzHz1leYLb2z7515U3lwWj83lFH3Kp8I728c1sR1F9wcNbbR
	 LSkEkr9/EM1Uw==
X-Forwarded-Encrypted: i=1; AL+hErEcnmOIKuW/ElvrfVH+InIrq0aFfch7gG8z/hp/fOBaWHkSeF7+61Iz34W9WebnO+sx5rAXYvoBcR4=@lists.xenproject.org
X-Gm-Message-State: AB4q+uF6Bg0n936o/wXRfrcaAJsAAdNmuzisXPjkBRRrvgq4av6MWIDH
	QUjRK6tNafDDw7Tbm8TZxmkXsVoJpqmZHyH1k4b5T0M73MpNfm0/kHQyAn3jdQRxoyGoYrK0sG6
	A/MV9/1HA+ruiAVqKcioZ8gRL/f8iDyk=
X-Received: by 2002:a05:620a:a408:10b0:949:7b15:95c9 with SMTP id
 af79cd13be357-951dd1d6861mr721685085a.39.1797818394419; Sun, 20 Dec 2026
 17:59:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220231616.2142382-1-dakr@kernel.org> <20261220231616.2142382-9-dakr@kernel.org>
In-Reply-To: <20261220231616.2142382-9-dakr@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 09:59:42 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zByD5ETZU1efHUcMkQqBmRa27_CQPunRjuk6dDrgp_ig@mail.gmail.com>
X-Gm-Features: Aa3M54qXDeb29lX1EWWgeJOUVfQ4uqJ9KT5dmbMaUKfDngqo7l8rSDizDne4rec
Message-ID: <CAGsJ_4zByD5ETZU1efHUcMkQqBmRa27_CQPunRjuk6dDrgp_ig@mail.gmail.com>
Subject: Re: [PATCH 08/10] dma-mapping: benchmark: Allow untainted use of driver_override
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, 
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, iweiny@kernel.org, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com, 
	jgross@suse.com, sstabellini@kernel.org, oleksandr_tyshchenko@epam.com, 
	xiaqinxin@huawei.com, m.szyprowski@samsung.com, robin.murphy@arm.com, 
	u.kleine-koenig@baylibre.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-spi@vger.kernel.org, linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, 
	kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	xen-devel@lists.xenproject.org, iommu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-16d1c6/1797818397-F580D77B-102BEB11/0/0
X-purgate-type: clean
X-purgate-size: 853
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 7:17=E2=80=AFAM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> Commit 65789daa8087 ("dma-mapping: add benchmark support for streaming
> DMA APIs") documents how to use driver_override to bind
> dma_map_benchmark to a specific platform or PCI device. This lets
> userspace benchmark the DMA mapping implementation used by that device.
>
> Neither benchmark driver opted in, so the driver core now rejects
> matches via driver_override for both drivers by default.
>
> Set .support_driver_override for both drivers to restore this binding
> path.
>
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> ---

We rely on driver_override, as this is how the DMA benchmark is
designed to work.

Acked-by: Barry Song <baohua@kernel.org>

