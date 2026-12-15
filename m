Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B10606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 03:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=xCfg5bea
Received: from list by lists.xenproject.org with outflank-mailman.1531289.1713816 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdJJN-0000oi-8t; Tue, 15 Dec 2026 03:34:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531289.1713816; Tue, 15 Dec 2026 03:34:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdJJN-0000ob-4W; Tue, 15 Dec 2026 03:34:45 +0000
Received: by outflank-mailman (input) for mailman id 1531289;
 Tue, 15 Dec 2026 03:34:43 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xdJJL-0000oT-Ox
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 03:34:43 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xdJJL-0000000GNbO-1uDL;
 Tue, 15 Dec 2026 03:34:43 +0000
Received: from [199.36.244.205] (helo=[10.8.27.212])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xdJJL-0000000DiQI-0kmt;
 Tue, 15 Dec 2026 03:34:43 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=xen.org;
	s=20200302mail; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=j93wUqB+75F4WtKken0ie/bJfemjpGJKE+TVc/3W/nI=; b=xCfg5beaaoeR/cKmG7PM3Mpc9e
	P+v9cvYs3vk1V8y+JvvVN4LRenc4LoVnUdi0i/ldqgBNbl21da0vMAUlm4fYKtOEl3IehjWyGj37A
	G4/mHZpIv5P0N5NUOAAt5BzsW3sLp3dYMU2gdM+iuqUzG+fvGQT6V0SdFDkIw3oJg3Jk=;
Message-ID: <ec33e372-3f6a-4d15-8d4b-1d3d29dd94e2@xen.org>
Date: Mon, 14 Dec 2026 19:34:41 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] SUPPORT.md: document Arm64 host Suspend-to-RAM
 support
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261214230142.177925-1-mykola_kvach@epam.com>
 <20261214230142.177925-3-mykola_kvach@epam.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261214230142.177925-3-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 14/12/2026 15:02, Mykola Kvach wrote:
> Add an Experimental entry for Arm64 host Suspend-to-RAM under
> "Host hardware support". The feature uses PSCI SYSTEM_SUSPEND and is
> currently guarded by CONFIG_SYSTEM_SUSPEND under UNSUPPORTED.
> 
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> Acked-by: Stefano Stabellini <sstabellini@kernel.org>
> ---
> Changes in v2:
> - No change; add Acked-by from Stefano Stabellini.
> ---
>   SUPPORT.md | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/SUPPORT.md b/SUPPORT.md
> index b090533912..735282951e 100644
> --- a/SUPPORT.md
> +++ b/SUPPORT.md
> @@ -132,6 +132,12 @@ Arm64 domains can use Scalable Vector Extension (SVE/SVE2).
>   
>       Status: Tech Preview
>   
> +### ARM: Host Suspend-to-RAM

AFAIK suspend-to-RAM is also supported for x86. I would expect it will 
be supported by RISC-V at some point in the future. I think it would be 
better if the section name is generic and then we state the support for 
both x86 and Arm64 (I assume both should be supported).


Cheers,

-- 
Julien Grall


