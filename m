Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C7E606A31F
	for <xen-devel@archiver.kernel.org>; Sun, 27 Dec 2026 23:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=STwkQxxq
Received: from list by lists.xenproject.org with outflank-mailman.1551471.1723170 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhxfd-0002YS-4W; Sun, 27 Dec 2026 23:28:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551471.1723170; Sun, 27 Dec 2026 23:28:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhxfd-0002YK-1W; Sun, 27 Dec 2026 23:28:57 +0000
Received: by outflank-mailman (input) for mailman id 1551471;
 Sun, 27 Dec 2026 23:28:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ukleinek@baylibre.com>) id 1xhxfb-0002XS-AL
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 23:28:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhxfZ-004V6P-ST
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 00:28:54 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ukleinek@baylibre.com>)
 id 6b319ea0-8faa-0a2a0a5109dd-0a2a450cbb76-46
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 00:28:53 +0100
Received: from [209.85.221.53] (helo=mail-wr1-f53.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ukleinek@baylibre.com>)
 id 6b319f35-f479-0a2a450c0019-d155dd35b41f-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 00:28:53 +0100
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4f10ba7c9beso3581003f8f.0
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 15:28:53 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 15:28:51 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="In-Reply-To:Content-Disposition:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=STwkQxxqm965TGdBxl2B7SM9g9Aix1F2CHCBa43qfVPZ+RAP/IeYhXLvNtziWk2y3r
         04Kqz1ikOdzmdPH7h0/rXkxkcUTZAhA5vgFE+pPEh5OCQrpj9snbPXVkkDKsWbec6nQ7
         JRZ/CGhGMf3gPzxXWYtN9lELrG+gh19a2qCtUOAk63gZKYUwJ9ZEnFzb/FH46fPoymXz
         1fwcgitdtFhOMCoEM598E3m0cjqBsHyAp5LYzGqJEHs5OZ5XokNY7fRboAN5Qt1nTBbG
         tTxvunh/OpztASSANJIbqTkbBooB+/7VK2DI9bGMwHvxN1+5pvUOB7xsZ4gobDuqvIc7
         UVUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414132; x=1799018932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=t+aMNdvxqRbkYL+gQZv5Ktu3prLGU/KVHHFGZiZUPrNCtnukCx0DtxVJHxj+hmb73x
         v9D0gwPqk++0Mig93q3OTV9z8n14/JC4X9RthvMMLHe/274Vmo9kTyor2/xFaBWeVomR
         Frlh/MIoF8v8/sqr2YUSVE2KykhdNtpqsdPBf9fMLK4q4XCaLRjTBtoxDkutXgKpyV7G
         GUkSm/PxfPpYjv807uFSYCOoDMUW0H5Q+kUoQiDc1b2TZVR6jiR+JGACMMP00Khwkflp
         myNOD39AFXJSUVWgu/ewGRud5yGFIO+8ks7AA2dv8xhxihT44dRbZLkbew6UkvWlDBM5
         dAkA==
X-Forwarded-Encrypted: i=1; AL+hErFKuBNsoSShlq6goEkds/RyXCfCcTFZzWlr8Cp/ZkAddhaEG35Jl6V9Uv8CbSGEUGz/oRdeREWY6Gk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFIVSeVAgFCduQwSihIG6PS7swiTnORN7e1oneyz7ukZC8nW5iK
	pXSZhwzb1PyzuNWUGrdNB+PnfS5/qk22qmqqNVOhsFuknNW0QuCDXG7zhpa6umWlcvo=
X-Gm-Gg: AZFdTZe3lWWktXZW/W4GBMkGFoHYWl2DZSUvMq8hLhx/7k6laUshIJvRTzc/IXky4md
	zwfCGakGVaEOEmSL2KlMbW3pu+i3vHmneiKDJPAFk/zZ10RtffNuV6KLSTkgD5f3fDGPIAiTlhM
	Hhmqqr6t85r+9Ku8v78Qz2tM/55JElw77XNXEWqmLRvwzHbwXAbvq9A1r6OBDYh/y3Lvwlevegs
	4GCb1t88l+vYZINQaQoSbD/anCqD/kUUvC7MZMwbosmwBzepcLTDpV4o4jxd3vp2MgjFgtKOxfV
	a8h+1IoeoP5wbb2jkjrP4piPzZGSN3k+9ReLDHpUhRjxLubEgGz3u7eJcMXVFIbEbYn33n04UPV
	IXU4aCxrQ+eym854oVN/AMZaSc8FI5DoigoiA7Gy5zLhfHHWVTosVPFOFAQlbRLWP0HWiJKbUjd
	A3SflHcXH1XsCiCpcxnThQndQk+DQgwq7XoWyI3gG8KaVOT0BQ2TqoOmQkaM4A0SQwXuMYerJTy
	jIuZ82Skyuk7hRYv0MQvAsl78bJ8PwXk+mEFDkEuuX6+/w7Ls+h6vX+4Ok1b9iJHvuZdDWNVJz1
	vMmOpEDEVaa0ZGa2fSojKkI8Tp6f2iOVw9iKnIXA72JNRF+M8Ome+nRo
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
X-purgate-ID: tlsNG-d25034/1798414133-51B35A5B-EF9E5D1F/0/0
X-purgate-type: clean
X-purgate-size: 2014
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--

