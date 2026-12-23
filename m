Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97D2606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCjhLaTY
Received: from list by lists.xenproject.org with outflank-mailman.1545894.1721000 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBYN-0001xG-JA; Wed, 23 Dec 2026 01:54:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545894.1721000; Wed, 23 Dec 2026 01:54:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBYN-0001x9-FS; Wed, 23 Dec 2026 01:54:07 +0000
Received: by outflank-mailman (input) for mailman id 1545894;
 Wed, 23 Dec 2026 01:54:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBYM-0001wn-OW
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:54:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBYL-005bSW-BY
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:54:05 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b295b-8faa-0a2a0a5109dd-0a2a4509a13a-16
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:54:05 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b29bc-be1a-0a2a45090019-ac6904fecf78-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 02:54:05 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 60F9F61874;
 Wed, 23 Dec 2026 01:54:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD1DF1F000DB;
 Wed, 23 Dec 2026 01:54:01 +0000 (UTC)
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
	s=k20260515; t=1797990843;
	bh=byS/QfFiJqX2kPH4AyO1KIlEUnKTPb1IHJ/YOxAa2Uc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YCjhLaTYrV5kzLIO9fRjYQKGy8KJblzavSrZEBz0LtYSC01xBCdj1APshvMo0sTip
	 tRHjS3HMtpxPi2+WJLY4Kmg0dH/IhnNEB1w53DvXF8rKC1UdVHDKx6F56Cvby2SMuQ
	 eJSq3ig5iPni0KPkAOhE2X+jxaIYgjW5mv1rfOerelAI1+wIVv7DxopZtNi9Q/leIG
	 cPkRT/h+n+UkSlc4Apii5+1ggT/k49wbAqV9hSEdiWhaQGT/qlQej41Kvl19wIZKCi
	 A2OBnWz0rCMHhjaRvnHgw9VAW2Zq9O/CLGrfgTmcqok4SJDmXq0mVt/cM81mF4Pour
	 3tFIk810pY62A==
Date: Tue, 22 Dec 2026 17:54:00 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
    Jiri Slaby <jirislaby@kernel.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-serial@vger.kernel.org, 
    linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hvc/xen: End foreign access to the ring page on
 disconnect
In-Reply-To: <20261222011206.1115572-2-oss.patchbox@gmail.com>
Message-ID: <ef2533c2-e234-c45a-cac6-7be550287f75@kernel.org>
References: <20261222011206.1115572-2-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-bad1c0/1797990845-BF8D1034-5D86A33A/0/0
X-purgate-type: clean
X-purgate-size: 665
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026, Yuho Choi wrote:
> xencons_disconnect_backend() puts the ring grant reference back on the
> free list with gnttab_free_grant_references() but never revokes it. The
> backend keeps access to the page after xencons_free() frees it, and a
> sysfs unbind frees the page while the backend still has it mapped.
> 
> Use gnttab_end_foreign_access(), which revokes the grant and, if the
> backend still maps the page, keeps a page reference until it unmaps.
> 
> Fixes: 02e19f9c7cac ("hvc_xen: implement multiconsole support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


