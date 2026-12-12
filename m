Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773F9606A31D
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 01:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xk58iTNn
Received: from list by lists.xenproject.org with outflank-mailman.1525439.1711456 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBhn-0000ff-OF; Sat, 12 Dec 2026 01:15:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525439.1711456; Sat, 12 Dec 2026 01:15:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBhn-0000fY-L4; Sat, 12 Dec 2026 01:15:19 +0000
Received: by outflank-mailman (input) for mailman id 1525439;
 Sat, 12 Dec 2026 01:15:18 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcBhm-0000fS-DY
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:15:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcBhl-006c8D-Mo
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 02:15:17 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9fc1-8faa-0a2a0a5109dd-0a2a450c88e8-16
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:15:17 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1ca024-f479-0a2a450c0019-aceafc1fc244-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:15:17 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6F61F402A4;
 Sat, 12 Dec 2026 01:15:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5031F01564;
 Sat, 12 Dec 2026 01:15:13 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038115;
	bh=NSnBZL/75N4u0npA1IX/ZhEnPCqpMwTQJlFuFE6GKVg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Xk58iTNnmbcs7uUKrShvYFku6lzs1NboQD5uOx5/HDnMreVcs0oIREPFFc9Tbnezz
	 qC5qqBHinj+I4VGbSGwkUyYzIpsBWplI2unfOOQAjD0IFZekZPS79rVOwPERtohZyv
	 2Po1YyKLzwcXvbu/QI1YzUfGYKYu+orNe/JjA1JHWJNy3qK2e6Gf8cupJSkXQSSJz2
	 BnE8I6jt5h1MY/3Jdk80nxtCT4VYmDB4t26FJe4AxvwWX9SuwJ5tn3/A6t9b9zekeU
	 TU/mZ4FYZu5aIizdJt7WQiqZDN1aBuMHZzbu/MqH2fhX3a4ZD3Z29blgy4+CZzq3Ip
	 0Xz9ZZHizzyZg==
Date: Fri, 11 Dec 2026 17:15:12 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
cc: xen-devel@lists.xenproject.org, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Subject: Re: [PATCH v3 1/2] xen/riscv: panic if hstateen0 isn't accessible
In-Reply-To: <20261211-riscv-guest-stateen-v3-1-d75649d5b54d@baylibre.com>
Message-ID: <bea0ec2b-bb7a-ef7b-39f8-03186d9c619d@kernel.org>
References: <20261211-riscv-guest-stateen-v3-0-d75649d5b54d@baylibre.com> <20261211-riscv-guest-stateen-v3-1-d75649d5b54d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797038117-51339A5B-8259563A/0/0
X-purgate-type: clean
X-purgate-size: 764
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Carlo Caione wrote:
> "riscv,isa" describes the hardware, not what M-mode has delegated. If
> firmware leaves mstateen0.SE0 clear, any access to hstateen0 from
> HS-mode raises an illegal instruction exception, and Xen crashes during
> boot in init_csr_masks(), the first place to touch the register, with
> no hint at the cause.
> 
> Xen can't work around it either: the other hstateen0 bits keep applying
> to guests, with a value Xen can neither read nor set.
> 
> Fixes: 8149f72c0cbf ("xen/riscv: detect and store supported hypervisor CSR bits at boot")
> Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>

