Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEE0606A333
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 21:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ8+O/AZ
Received: from list by lists.xenproject.org with outflank-mailman.1547052.1722091 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgTpo-0000C2-3Z; Wed, 23 Dec 2026 21:25:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547052.1722091; Wed, 23 Dec 2026 21:25:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgTpo-0000Bv-0p; Wed, 23 Dec 2026 21:25:20 +0000
Received: by outflank-mailman (input) for mailman id 1547052;
 Wed, 23 Dec 2026 21:25:18 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <broonie@kernel.org>) id 1xgTpm-0000BW-Q2
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 21:25:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgTpm-009mO1-62
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 22:25:18 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <broonie@kernel.org>)
 id 6b2c3c1f-bab6-0a2a0a5309dd-0a2a45088ed8-24
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 22:25:18 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <broonie@kernel.org>)
 id 6b2c3c3d-f659-0a2a45080019-ac6904febdaa-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 22:25:17 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5F1BF605EC;
 Wed, 23 Dec 2026 21:25:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C211F000D9;
 Wed, 23 Dec 2026 21:25:15 +0000 (UTC)
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
 id 05F9F3C1C290; Wed, 23 Dec 2026 21:25:14 +0000 (GMT)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:Cc:Subject:References:In-Reply-To"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798061116;
	bh=pCgU5VAqTiPv3tUIXZ+H+VrkVOHt8gXRjkUkdvgUQ+U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OQ8+O/AZrcwlzqQTaWcnha6wQnXyQsizQ5HJXZhyqUdknDzJrpG93wrwxbzn5LPuu
	 HePdcRhDH3vVQh1pCX2jYLwUCOVS9I40qTBSuWxkzPLh4DgVgJsRR1nA2VVg+Co2UC
	 hJVNFsXwUBaygYXVMrkp8BTDwBFDIoc9Al9Vs7Ng50T3nUm7QYFrAIoInCYExf7/dj
	 aiAfA0yLYe4voIS9mHiO9WrH4sv3GquavtNFEqZLErBUPMj+Lhu1cb8U0Ho6RpuukE
	 rcB3JFlD9xzK2dbsRzyViiohZYLDNx/l9PFIwbdN/BVF535h+qCWLUsxzTWowKNNzy
	 7y9yTa6r3UDNw==
Date: Wed, 23 Dec 2026 21:25:13 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org,
	vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, mst@redhat.com,
	jasowangio@gmail.com, eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com, baohua@kernel.org,
	xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 10/10] spi: Fix driver matching for devices created via
 new_device
Message-ID: <ae7bf2fb-393b-4f87-8aa9-ce8ef20d4414@sirena.org.uk>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-11-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7+3q7n6qoHbFIFD9"
Content-Disposition: inline
In-Reply-To: <20261220231616.2142382-11-dakr@kernel.org>
X-Cookie: Phasers locked on target, Captain.
X-purgate-ID: tlsNG-c1860d/1798061118-D654487B-90A38B4A/0/0
X-purgate-type: clean
X-purgate-size: 799
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--7+3q7n6qoHbFIFD9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 12:15:54AM +0100, Danilo Krummrich wrote:
> Commit e0db3f62dbe6 ("spi: add new_device/delete_device sysfs interface")
> set both modalias and driver_override to the supplied driver name. This
> lets drivers like spidev bind even though their SPI ID table omits their
> own name.

Reviewed-by: Mark Brown <broonie@kernel.org>

--7+3q7n6qoHbFIFD9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayw8OQAKCRAv73Ows9A4
iY+OAQCC2vm2qBN03+3rm6gCKTRuFxoUPDiL5VpGxdBLKDr34wEA6Z/z/95WlB9D
1UJU9WrakMMF3OEBkgjDGGN7wWA2KAs=
=jVtL
-----END PGP SIGNATURE-----

--7+3q7n6qoHbFIFD9--

