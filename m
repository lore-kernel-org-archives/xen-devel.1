Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB839606A31D
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 01:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVEf9Bxt
Received: from list by lists.xenproject.org with outflank-mailman.1525442.1711465 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBi2-0000wU-Vn; Sat, 12 Dec 2026 01:15:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525442.1711465; Sat, 12 Dec 2026 01:15:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcBi2-0000wN-Sf; Sat, 12 Dec 2026 01:15:34 +0000
Received: by outflank-mailman (input) for mailman id 1525442;
 Sat, 12 Dec 2026 01:15:32 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcBi0-0000vh-SZ
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:15:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcBi0-0006nW-9G
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 02:15:32 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c9ff1-e002-0a2a0a5209dd-0a2a4502bc98-28
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:15:32 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1ca033-4900-0a2a45020019-ac6904fea4a8-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:15:32 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9945A6192B;
 Sat, 12 Dec 2026 01:15:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30EC31F00936;
 Sat, 12 Dec 2026 01:15:28 +0000 (UTC)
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
	s=k20260515; t=1797038130;
	bh=RmWYN4IuhUguIOfTIknb1Sj+nj6HNASnrzWmg3W/xxk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=XVEf9Bxtul+IHLdHXS5yyWA5ZWEzxct1qX6dB0frCY3WQj/KHhp7fzycHk8MRQcc5
	 39oPpRlktYQjyyeduHihUCE6zH951CaXnMmh523QLLYRHVhLOUN+25X9xTQG5XTmsr
	 cFPDzbRb0Rs7xfrC3RWZeAJNtb+OMjkIipmRWpsLZZcDwQM9fN41js/JAIqJXjMioZ
	 KQWCwriKsIf8gZE2K4CzFQOCGBN4zbeUCRUsIyus+DsHF/quf3lXzwdskzp57uss8X
	 dahuZPjxFvTR4W97/yBwDSEWQOcoSoh6Bu86o1vaUM3CVve9p4ITA5hsjlFDqY7vAr
	 cgtIFFq5Soxqw==
Date: Fri, 11 Dec 2026 17:15:27 -0800 (PST)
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
Subject: Re: [PATCH v3 2/2] xen/riscv: don't expose Smstateen to guests
In-Reply-To: <20261211-riscv-guest-stateen-v3-2-d75649d5b54d@baylibre.com>
Message-ID: <0b10c7ee-503f-f6eb-0847-a9a833d463ad@kernel.org>
References: <20261211-riscv-guest-stateen-v3-0-d75649d5b54d@baylibre.com> <20261211-riscv-guest-stateen-v3-2-d75649d5b54d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-720697/1797038132-325946C6-4E91B0BD/0/0
X-purgate-type: clean
X-purgate-size: 661
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Carlo Caione wrote:
> Guests are told about Smstateen in "riscv,isa" whenever the host has it,
> yet Xen never sets hstateen0-3.SE, so any guest access to sstateen0-3
> raises a virtual instruction exception, delivered to the guest as an
> illegal instruction one. Nothing these CSRs could enable for a guest's
> user mode (Zfinx, Zcmt, custom state) is supported for guests either.
> 
> Fixes: 282bbc3cabf9 ("xen/riscv: introduce guest riscv,isa string")
> Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


