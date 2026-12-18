Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1195606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLXdveF/
Received: from list by lists.xenproject.org with outflank-mailman.1541204.1718524 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehr4-0003HS-JZ; Fri, 18 Dec 2026 23:59:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541204.1718524; Fri, 18 Dec 2026 23:59:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xehr4-0003HL-FT; Fri, 18 Dec 2026 23:59:18 +0000
Received: by outflank-mailman (input) for mailman id 1541204;
 Fri, 18 Dec 2026 23:59:17 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xehr3-0003HA-DO
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 23:59:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xehr1-00GKzf-7b
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 00:59:15 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c859-8faa-0a2a0a5109dd-0a2a450cda1e-18
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:59:15 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b25c8d2-f479-0a2a450c0019-ac6904fe964c-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 00:59:15 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 74B2060DF4;
 Fri, 18 Dec 2026 23:59:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F46A1F000D9;
 Fri, 18 Dec 2026 23:59:12 +0000 (UTC)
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
	s=k20260515; t=1797638353;
	bh=kfxDF3CmOg2AgKvgVMb/h7hKUkAT5cV0JOsnRH0DzSw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NLXdveF/5xkjkRF3aHdJiA6zeeL+mhTQAryNu7JF65bmLP8aENXL3CCP7RqQ5hOq5
	 ckWEWC4r5FvtJbwpNE1KIukQG8TTxG2T4G6paBtCgLuYC7WkmA4pkTazFQpMQjxwLI
	 doKaostL3BAly1Xt7OnQmD9jHt8LkepKUAvRKW6L5rDR/QUKhZW6b6gd6y2iaDm1bN
	 fYA7qSxaCxQRJYey9RlDqdEfl4A8987tcNtv5kfq6/iIIIaHvUtAXHiH5TnYQXlvSS
	 yThom17lbUQuC9Jo3DZIqDsATDZ6fiAB/5nC89Zj5iQirMxAqhXfcvq5nSrwRWLd1i
	 gwkuKH/pXhWig==
Date: Fri, 18 Dec 2026 15:59:11 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v2 1/2] xen/arm: gic-v3: bound redistributor discovery
 by the mapped region
In-Reply-To: <20261218233308.336960-2-mykola_kvach@epam.com>
Message-ID: <080d78a7-5f6f-edd6-e27b-cf25668d2adb@kernel.org>
References: <20261218233308.336960-1-mykola_kvach@epam.com> <20261218233308.336960-2-mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d25034/1797638355-77CD3A5B-26BA48F8/0/0
X-purgate-type: clean
X-purgate-size: 1223
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Mykola Kvach wrote:
> Redistributor discovery relies on GICR_TYPER.Last to stop the walk.
> If firmware describes a shorter region, the next GICR_TYPER read can
> fall outside the mapping. This was found by code inspection and
> confirmed on Arm FVP: with two CPUs and a 128 KiB region, Last was
> clear on CPU0 and the read for CPU1 caused a Data Abort at EL2.
> 
> Require space for both the RD frame and the SGI frame used for local
> interrupt setup before probing each redistributor. If a DT or ACPI
> region is too short, report it and continue searching the remaining
> regions. If no match is found, the existing policy applies: Xen
> panics on the boot CPU and leaves a failing secondary CPU offline.
> 
> In preparation for reading the full 64-bit DT stride, keep the local
> stride 64-bit so it is not truncated on Arm32. A stride below 128 KiB
> (256 KiB when GICR_TYPER.VLPIS is set) could otherwise step into the
> current redistributor. Check the stride only when another probe is
> needed.
> 
> Fixes: bc183a0235e0 ("xen/arm: Add support for GIC v3")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

