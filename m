Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5EA606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 00:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpE1uNtY
Received: from list by lists.xenproject.org with outflank-mailman.1543514.1718933 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQre-0000eV-IJ; Mon, 21 Dec 2026 00:02:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543514.1718933; Mon, 21 Dec 2026 00:02:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQre-0000eO-Fa; Mon, 21 Dec 2026 00:02:54 +0000
Received: by outflank-mailman (input) for mailman id 1543514;
 Mon, 21 Dec 2026 00:02:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dakr@kernel.org>) id 1xfQrc-0000eI-OL
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:02:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQra-00Evgi-6Q
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 01:02:50 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dakr@kernel.org>)
 id 6b286c56-2eae-0a2a0a5409dd-0a2a4508e1e6-46
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 01:02:50 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dakr@kernel.org>)
 id 6b286ca8-f659-0a2a45080019-ac6904fe9084-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 01:02:49 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0818160534;
 Mon, 21 Dec 2026 00:02:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D3751F000D9;
 Mon, 21 Dec 2026 00:02:41 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:Subject:Cc:To:From:References:In-Reply-To"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811367;
	bh=6xcCD1TwWpId8Xc9mFDm6Fw3kSXlo3bJ2ezosIg5oEo=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=WpE1uNtY1F4eJJj4KCiz6UItKBSoQPeRR4aYwkAHT6TZY9VCZQknlIbaAPE61GiYJ
	 Lq4S0llDVwW4gDfwKsvORFJonrnA8W4H9uMsBOmVwo3IlEjEVq//KzD+IwR4G+G1mK
	 Al6K87Nt1zmTHayqfyZk3G6RfKpebLJZugAV4hyC7MCyrrhhCycqUqBRDaRa3Ee4+J
	 UK5weKeDAE43XPF/nskhVu/cQwrxf9j0dsF9VDcECtBibIHVCK+6ZEc1XVGE8HDcbn
	 nn2gd50Qu6ivvC2aNflX/CvZOgxfsGgVRNsZk51WShMefIzEmQTTShZAkLpkW3HboT
	 bSxhWG7b2+ytw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 01:02:39 +0100
Message-Id: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Cc: <gregkh@linuxfoundation.org>, <rafael@kernel.org>, <johan@kernel.org>,
 <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
 <broonie@kernel.org>, <geert+renesas@glider.be>, <linusw@kernel.org>,
 <brgl@kernel.org>, <vishal.l.verma@intel.com>, <dave.jiang@intel.com>,
 <alison.schofield@intel.com>, <iweiny@kernel.org>, <jasowangio@gmail.com>,
 <eperezma@redhat.com>, <xuanzhuo@linux.alibaba.com>, <jgross@suse.com>,
 <sstabellini@kernel.org>, <oleksandr_tyshchenko@epam.com>,
 <baohua@kernel.org>, <xiaqinxin@huawei.com>, <m.szyprowski@samsung.com>,
 <robin.murphy@arm.com>, <u.kleine-koenig@baylibre.com>,
 <driver-core@lists.linux.dev>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-spi@vger.kernel.org>,
 <linux-gpio@vger.kernel.org>, <nvdimm@lists.linux.dev>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <netdev@vger.kernel.org>, <xen-devel@lists.xenproject.org>,
 <iommu@lists.linux.dev>
To: "Michael S. Tsirkin" <mst@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261220182928-mutt-send-email-mst@kernel.org>
X-purgate-ID: tlsNG-c1860d/1797811370-D4D7087B-C6C4C696/0/0
X-purgate-type: clean
X-purgate-size: 1909
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
>> Commit 539fec78edb4 ("vdpa: add driver_override support") added
>> driver_override so userspace can choose which vDPA driver binds to a
>> device. Without an override, vdpa_dev_match() matches all vDPA drivers
>> and the first one to probe successfully binds.
>>=20
>> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
>> rejects matches via driver_override for both drivers by default.
>>=20
>> Set .support_driver_override for both drivers to restore explicit driver
>> selection.
>>=20
>> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default"=
)
>> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
>
> But can actually limit what is the override?

Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which al=
ready
match all vDPA devices unconditionally in the absence of an override.

> Because the reason we have these is just so people
> can bind virtio-vdpa as an option.

Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDP=
A
treats driver_override as a regular uAPI rather than a pure debug mechanism=
, is
that correct?

If so, without this patch setting driver_override would either fail, or wit=
h
allow_driver_override in the kernel command line taint the kernel.

If that is fine, that'd be even better, as I'd like to reduce the use of
driver_override, and I'm happy to drop the patch. :)

> It is not an arbitrary driver.

The comment in vdpa_dev_match() says

        /* Currently devices must be supported by all vDPA bus drivers */

and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
override.

Hence, driver_override only restricts which of the otherwise matching drive=
rs
can bind to a vDPA device.

