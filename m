Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA11C606A68E
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 00:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu
Received: from list by lists.xenproject.org with outflank-mailman.1543521.1718941 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQwX-0001Pk-3Y; Mon, 21 Dec 2026 00:07:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543521.1718941; Mon, 21 Dec 2026 00:07:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQwX-0001Pd-0a; Mon, 21 Dec 2026 00:07:57 +0000
Received: by outflank-mailman (input) for mailman id 1543521;
 Mon, 21 Dec 2026 00:07:55 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <mst@redhat.com>) id 1xfQwV-0001PX-Lk
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:07:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQwV-00AoEk-2b
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 01:07:55 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <mst@redhat.com>)
 id 6b286d61-2eae-0a2a0a5409dd-0a2a450a8d7a-26
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 01:07:54 +0100
Received: from [170.10.129.124] (helo=us-smtp-delivery-124.mimecast.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <mst@redhat.com>)
 id 6b286dd9-f2d2-0a2a450a0019-aa0a817c747f-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 01:07:54 +0100
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-299-zcDy48HkPhGibCLu64bDQA-1; Mon, 21 Dec 2026 00:07:51 +0000
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bdc05dbf05so3770915e9.2
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 16:07:47 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mimecast20190719 header.d=redhat.com header.i="@redhat.com" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=izlofZeu+zj/QQtAFlIK3KSxdaDynUbc9n1QrAyamUrHqlMl+jDu6fR2hyLqvGUO6fa7Cc
	3Tg9qim2EOP1EkTgAU0ePavbUux5lPiwml+N5fQ06INsW+3MUUDQarvQmDkIq5H7qUgdx8
	pKHyUphf6TE4x72LXMVAgtlKJmglngA=
X-MC-Unique: zcDy48HkPhGibCLu64bDQA-1
X-Mimecast-MFC-AGG-ID: zcDy48HkPhGibCLu64bDQA_1797811670
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=ehTet/qSClcbaJqtDkJmXMi/dMXd3kpAqyfYuGINW6U2AGk23EvijIpsvVvBmOXkXB
         CderLm82N/JWA9XEX5lGmc7XTvI2kcP5+eCFbtDZfN9Tx1tOEjfnnDmYjqHlQMiosbQL
         irGBY2MzsxkILbSWVs30KlpeDKNYJVqzp8ryu5X2QfiJi7auPeZWYEK08wS1+eLXwSsD
         rXfPVgb+VcdueBzEVfqGvNcxdaf7XIrSldInXyr3Zshtpb/PxXfkdntK6BE8UUMP4yPs
         aBKlNBh0Csrrc9yp6PnX9Gh7hKZr4JBYW+ckcP+9TNARFpAd5XeCX4Tf7Eg7ZobtsUyl
         GQrg==
X-Forwarded-Encrypted: i=1; AL+hErGzy65Wx2lU/ycLIiIYAhbJGY73zA7w/5vW4eaI5AEsPf95fYP8uFf2s46K3dOyv6wWGXuWC/NDp08=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEenGwgFeD9dDDKAzVbnMrlGLLDA4EQ8S4smVjw4e07amGqRjD4
	2d7yl7K08b50wLe5AglQsaserAdWW8lvMEIMFkIwSHEJtlTgptbCDmuN5EEpeFtUVoIl3v0Eul3
	dzKOitRDianiCwoegw9SqzsMGxj4dI0glFYvOFLv8ZawWZV5zwJDKVHpmCzeGxNXxAYgk
X-Gm-Gg: AZFdTZcDppv7BvHPVHv9tSQK5neEOShfTuCWZbBglPflAfBmcJ2WqpkPHXqFYoG22OL
	8AAD6OrMax0/ASN7ko36aej2bK8rpxEyyXjHmmfe+MDYmP4n5hGAmEvWk4bsSio4ytTxAQNnLuv
	B2OgWagBmkbHCMr+wU35rShLJxduF/a5Dguhuh5ZAG/bsrJRILD7xfL89uHXfiw9uFW+T0E1cNs
	voSoa+SvjtApHk8byYwAxjLW6CZd7W4I295i6oElIsoYbxXPQtKUp2nUkepXPgn2QQqpd4qEy/M
	P1GGIdRxZXAo8u2wnT9UmKyMZrsG5gew69hf4X1tM9Ua932rEHBq7ProYVJiI6Met09aATUqie7
	argAi2r8Sz0YCnU3S7hUCrAVvQMxeBAEA3kX5a7zPEUtTyltzCN08Fw==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75662275e9.6.1797811670219;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 4K73r10WS02Qk_ky_JTqugnCV8VPTzmvVJuMMzRo4Bc_1797811670
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-purgate-ID: tlsNG-4011c0/1797811674-514C7CFC-3158F2E0/35/111497
X-purgate-type: clean
X-purgate-size: 2126
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>



