Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE61606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTaU5eez
Received: from list by lists.xenproject.org with outflank-mailman.1533403.1715296 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbqY-0004Sp-Ae; Tue, 15 Dec 2026 23:22:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533403.1715296; Tue, 15 Dec 2026 23:22:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdbqY-0004Si-6N; Tue, 15 Dec 2026 23:22:14 +0000
Received: by outflank-mailman (input) for mailman id 1533403;
 Tue, 15 Dec 2026 23:22:12 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdbqW-0004Rs-TW
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 23:22:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdbqW-0033Bc-AU
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:22:12 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21cb55-8faa-0a2a0a5109dd-0a2a4501b4fe-42
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:22:12 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b21cba2-5bcc-0a2a45010019-aceafc1fada2-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 00:22:12 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7CAE144244;
 Tue, 15 Dec 2026 23:22:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AE31F01564;
 Tue, 15 Dec 2026 23:22:09 +0000 (UTC)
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
	s=k20260515; t=1797376930;
	bh=VN9at50rM/fblg1KLlyghFyjx+2/yzstWSbIgvbPlfE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=QTaU5eezJkvuT4fPhk77eU7uimJ45YW0HT964G7TXTIfLDVmkvCimHbN73DtKA/1T
	 XOqyzAD7Sr6BhHWJ+COJ+kN8ZJp7Pbx9mplpjIr1Gnd83v78T2Y+kAiYj/Yhd6uIGV
	 pxtyuV8iTyPoh8iv84+ZOEcJAAfpPJPGyck/BIENB7CB3z7//LlxIHlDfFAa+t58QG
	 7x5QmlYOCoD3wKNKgSljDU+sZOv4s3vv036viu3VbhlCirRHXATuXOi+xIRw/MiCC7
	 Z2oAYs1hmdWQypJtYAqsR12CzgMTdkDZ3HFtnnZK58W01/iLRtr/QCG9WQjmzKd477
	 0Son3oIHUMB/Q==
Date: Tue, 15 Dec 2026 15:22:08 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Rahul Singh <rahul.singh@arm.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH 2/2] xen/arm: smmuv3: Avoid double iounmap() on probe
 failure
In-Reply-To: <20261214145336.2173339-3-oleksandr_tyshchenko@epam.com>
Message-ID: <bc838d1b-3a7e-e835-bc8b-cb607750265a@kernel.org>
References: <20261214145336.2173339-1-oleksandr_tyshchenko@epam.com> <20261214145336.2173339-3-oleksandr_tyshchenko@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797376932-4EB465FD-61453A66/0/0
X-purgate-type: clean
X-purgate-size: 523
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Oleksandr Tyshchenko wrote:
> When the SMMU register region is not larger than 64K, page1 is set to
> base. If probing fails afterwards, the error path calls iounmap() twice
> on the same mapping. The second call triggers a WARN in vm_free().
> Skip the page1 unmap when it aliases base.
> 
> Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
> Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

