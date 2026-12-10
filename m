Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4076A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHMvxxsu
Received: from list by lists.xenproject.org with outflank-mailman.1520562.1708268 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbSFC-0006pb-Fx; Thu, 10 Dec 2026 00:42:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520562.1708268; Thu, 10 Dec 2026 00:42:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbSFC-0006pU-Cx; Thu, 10 Dec 2026 00:42:46 +0000
Received: by outflank-mailman (input) for mailman id 1520562;
 Thu, 10 Dec 2026 00:42:45 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbSFB-0006pO-Nv
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 00:42:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbSFA-003t3x-QX
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 01:42:44 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b19f57d-bab6-0a2a0a5309dd-0a2a4508cae8-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:42:44 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b19f583-f659-0a2a45080019-aceafc1f83be-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:42:44 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4D4844077C;
 Thu, 10 Dec 2026 00:42:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BA2A1F0092B;
 Thu, 10 Dec 2026 00:42:41 +0000 (UTC)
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
	s=k20260515; t=1796863362;
	bh=mI2gzVFAu5ZGA3GdbJsm1XC5pQRRVhDviXVNEIYFB1c=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=fHMvxxsuL8EcpUwiv2X/5M9GPrknxONYiAmndA48SxLs77SMUDiddZ+6CB8n+D+Ha
	 Zb/i2t/1Nv2N0N8WvpkABX95LWicZ1aITKgwTvwi+o1YNoZa/Aiw0K7w/kZFZDtcyM
	 Vj+Trv2/im5PiTydmrMwUnkoRCOWnbngT36S3h/La7NlKEFMA5gxv43G9DG7BHBzNi
	 TBgw1qI8/CcAR7yOTDgzVYqng8ux9YL7QA0JgmU3rJoqqfvxN57Ks4IHZ4UKy5PZtG
	 MIA+5PDLDINWfyhIMkXy0Yxeg3aN+L29bfLoE2zEhphu/dWWQYNk7IuC55r+JgwBlY
	 fH3bYfhDtB74Q==
Date: Wed, 9 Dec 2026 16:42:40 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Community Manager <community.manager@xenproject.org>
Subject: Re: [PATCH 1/3] CHANGELOG: add Arm Suspend-to-RAM entries
In-Reply-To: <40385c6c0ff043652a2603973489389f47ecf343.1796719824.git.mykola_kvach@epam.com>
Message-ID: <2737320a-7bed-e431-dca6-7a7cc5e4677d@kernel.org>
References: <cover.1796719824.git.mykola_kvach@epam.com> <40385c6c0ff043652a2603973489389f47ecf343.1796719824.git.mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1796863364-D755C87B-FF55C131/0/0
X-purgate-type: clean
X-purgate-size: 1195
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026, Mykola Kvach wrote:
> Document two additions on Arm:
> - Hardware-domain suspend and resume to/from RAM via vPSCI on MMU
>   systems.
> - Experimental host Suspend-to-RAM support on Arm64 (guarded by
>   CONFIG_SYSTEM_SUSPEND under UNSUPPORTED), including GICv2,
>   GICv3/eSPI/ITS, IPMMU-VMSA, and SMMUv3 suspend/resume.
> 
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>


Acked-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
>  CHANGELOG.md | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/CHANGELOG.md b/CHANGELOG.md
> index 8776bed88b..77e8daa85f 100644
> --- a/CHANGELOG.md
> +++ b/CHANGELOG.md
> @@ -19,6 +19,11 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
>  ### Added
>   - On Arm:
>     - R-Car Gen5 PCI host controller support.
> +   - Support for hardware-domain suspend and resume to/from RAM via vPSCI
> +     on MMU systems.
> +   - Experimental host Suspend-to-RAM support on Arm64 (guarded by
> +     CONFIG_SYSTEM_SUSPEND), including GICv2, GICv3/eSPI/ITS, IPMMU-VMSA,
> +     and SMMUv3 suspend/resume.
>  
>  ### Removed
>   - On Arm:
> -- 
> 2.53.0
> 

