Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FA7606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2UtRlmD
Received: from list by lists.xenproject.org with outflank-mailman.1543491.1718915 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQMK-0002xO-OR; Sun, 20 Dec 2026 23:30:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543491.1718915; Sun, 20 Dec 2026 23:30:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfQMK-0002xH-Le; Sun, 20 Dec 2026 23:30:32 +0000
Received: by outflank-mailman (input) for mailman id 1543491;
 Sun, 20 Dec 2026 23:30:31 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <mst@redhat.com>) id 1xfQMJ-0002ws-DM
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:30:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfQMH-00G7sH-FQ
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 00:30:29 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <mst@redhat.com>)
 id 6b2864bc-bab6-0a2a0a5309dd-0a2a4504d53a-34
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:30:29 +0100
Received: from [170.10.129.124] (helo=us-smtp-delivery-124.mimecast.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <mst@redhat.com>)
 id 6b286513-b57f-0a2a45040019-aa0a817c8559-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 00:30:28 +0100
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-57-MvSbzd7sM2WaSVQuCBN5eg-1; Sun, 20 Dec 2026 23:30:26 +0000
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bd82aa052aso32276685e9.3
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 15:30:25 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:30:23 -0800 (PST)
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
	s=mimecast20190719; t=1797809427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=N2UtRlmDo/r/DJThtwvcazExFE2CodI/jHGuW6K796hZHZM8ZM6d4KtaD7iuX0HFNQ08Gc
	wFYQJqfDmuUSZYPb9rlcgzOhp5EFJGkraviSX8Ks6+Uil29Tuhm4KNRhwDViur806JxwXp
	AKD+G0Q3+ZvaQpSpQzk49kd78jxGNao=
X-MC-Unique: MvSbzd7sM2WaSVQuCBN5eg-1
X-Mimecast-MFC-AGG-ID: MvSbzd7sM2WaSVQuCBN5eg_1797809425
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=WbT5VpcrzniuYWJKd/pNrr2AwqXgtwKeUOszzHv+rqgk40eD7ITmdsG8SGMePacIOv
         tUi1/ZCBSNGsZQRTss4xDujpD0IR+VejWh2O3X84ll+2sBCMjj2qMQ6r007ZtiNJO7Wf
         Gu8SN8SOkXezFzinH3ffyLuNVZc1KnWHVw3quMjyL2ZDLSdILMZFUPkfbelqg4YievAg
         SEqpJPc6x9phLhxSiQqnQOq84UDhksoCMUBdlspMOlccag+9mKOha76ErHUjB1be75tO
         G374u6AK/RbcA6heTyNVtSj8pLS0vIk7gPx087wdmIF0nqQzuwhMaLyHMOdk0e7Ut83s
         w/SA==
X-Forwarded-Encrypted: i=1; AL+hErEqpTlUbyHaWS9FE/mu13gyh/EkNCkRJxGgp3M7TtD0UJ2JmQcDnQYntvEUR3QrJtc9Vetn5ffwSBM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG0r7v3eNqEr66+1s7iTVWTF2GMub8GZoeVWujGJucdg+sc0MeJ
	8XTVuaemq1PhLRN39AqE9ITaDD9dUiepGlYb+6AGtc4oEO5EBfNEXGM2fySSdyUffcRSLylz5Hd
	P5ij67TsyKIebAlAqHtnZr67UwfhH1hnK93UzeYTe4W/3Ng3RYVj7/b77wC/vmW18VWtk
X-Gm-Gg: AZFdTZfbrTMA+QZW38gMGrehrexKiW6U5T04IqxRXXP/uj7KCrIOeZSHNAMpd15/YMH
	63tzcPjjuS8FGYJKVSEIS0BtxGFdXD/S/xsJieyqcdpWD43OhTnmYrxitETxEwojltvsLee08e+
	MYAuChjTWWxdYiL9d6w+HX0ZWFo1o4Vn0ONMwFzl9ZRuqjMay/G8Ix9Nl0N9NriG+FSHsgNWOlf
	C2xA0NCE9eWfDw90tsDrwBruSrIqjG3RElGrUavoEyIihdq5+R0pmO7ehjcCueUYakH4oXvJpdq
	Y3l908fP3H0Uw6c5McYgIu7p0PmPjuHRMTJRuR0QM+Mm0ceUxbIKcJIn8MFHKfrWRXXMpR/uQjH
	YAM2cj4SzWWrzBoAa1HV+VW+q2XHSJbzlZFfs8Z3EzJjttv4w8dA8nw==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281805e9.10.1797809424802;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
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
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: BtIM0BPr8zhS2_Kt9weva5ncYtjeBTBeLmrDkFloDSk_1797809425
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-purgate-ID: tlsNG-ebf023/1797809429-53CC7B50-AB906881/35/111497
X-purgate-type: clean
X-purgate-size: 1965
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1


