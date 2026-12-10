Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67269606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVrtGxLu
Received: from list by lists.xenproject.org with outflank-mailman.1520572.1708285 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbSGB-0007aD-3i; Thu, 10 Dec 2026 00:43:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520572.1708285; Thu, 10 Dec 2026 00:43:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbSGB-0007a3-0n; Thu, 10 Dec 2026 00:43:47 +0000
Received: by outflank-mailman (input) for mailman id 1520572;
 Thu, 10 Dec 2026 00:43:44 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbSG8-0007Z6-TR
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 00:43:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbSG8-001fcR-AS
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 01:43:44 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b19f5a0-e002-0a2a0a5209dd-0a2a4505a130-42
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:43:44 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b19f5be-4cb1-0a2a45050019-aceafc1f92c2-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:43:44 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 664B441614;
 Thu, 10 Dec 2026 00:43:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 284301F00A04;
 Thu, 10 Dec 2026 00:43:40 +0000 (UTC)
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
	s=k20260515; t=1796863422;
	bh=AK+uyvQmWnWElX00UNIi3uCsJKIAsnFWRwAImkVeg1g=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=PVrtGxLujgHnvMHMyO41kVJvLVRCUsNghbIpJv1syB+JQaNRMTY5FMJOX3AaQPW7e
	 aQwmwe6rKk7+SKg1a+ekl5gT5yEYLKt0fCLop3XxfJXNszD5Rk0XTcbitmi8V3ob8a
	 Q68XfHNqaYbW+ix9ois+y+uJVAG2gPxfeVBGgQNb+d7tjJH9w0CJDRGVNUqOGAOEsh
	 FOTcMi6bstjJsfCMDqaBwiiCsnfsbdD8vXPifnA0BLGCry+LBYnC2Uwc5Of/BmaBJV
	 mxhqpTuac8PRzuNtlBgbye3Nwrrnf8fochsy7W8qqN9a4ZNPD8MI6HtE/vOvjGYCek
	 wi4Byp8kiagIg==
Date: Wed, 9 Dec 2026 16:43:40 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykola Kvach <Mykola_Kvach@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 2/3] SUPPORT.md: document Arm64 host Suspend-to-RAM
 support
In-Reply-To: <c1b57c731a7dea8260b17f8522246513969941f1.1796719824.git.mykola_kvach@epam.com>
Message-ID: <12a20e7a-204f-8164-6f65-d0de30d4e167@kernel.org>
References: <cover.1796719824.git.mykola_kvach@epam.com> <c1b57c731a7dea8260b17f8522246513969941f1.1796719824.git.mykola_kvach@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c201ff/1796863424-F7ABF2A1-2BD94200/0/0
X-purgate-type: clean
X-purgate-size: 895
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026, Mykola Kvach wrote:
> Add an Experimental entry for Arm64 host Suspend-to-RAM under
> "Host hardware support". The feature uses PSCI SYSTEM_SUSPEND and is
> currently guarded by CONFIG_SYSTEM_SUSPEND under UNSUPPORTED.
> 
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  SUPPORT.md | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/SUPPORT.md b/SUPPORT.md
> index eb07332462..3176fb6cb4 100644
> --- a/SUPPORT.md
> +++ b/SUPPORT.md
> @@ -132,6 +132,12 @@ Arm64 domains can use Scalable Vector Extension (SVE/SVE2).
>  
>      Status: Tech Preview
>  
> +### ARM: Host Suspend-to-RAM
> +
> +Host suspend and resume to/from RAM on Arm64 via PSCI SYSTEM_SUSPEND.
> +
> +    Status, Arm64: Experimental
> +
>  ## Guest Type
>  
>  ### x86/PV
> -- 
> 2.53.0
> 

