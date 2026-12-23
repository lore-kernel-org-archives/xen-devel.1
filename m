Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF222606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJxwG7Xr
Received: from list by lists.xenproject.org with outflank-mailman.1545805.1720864 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAgc-0003P4-EP; Wed, 23 Dec 2026 00:58:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545805.1720864; Wed, 23 Dec 2026 00:58:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgAgc-0003Ox-Bp; Wed, 23 Dec 2026 00:58:34 +0000
Received: by outflank-mailman (input) for mailman id 1545805;
 Wed, 23 Dec 2026 00:58:33 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgAgb-0003Oo-0M
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:58:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgAga-008U1p-De
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:58:32 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1c4f-bab6-0a2a0a5309dd-0a2a45038f9a-30
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:58:32 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1cb7-fae8-0a2a45030019-ac6904feb7d6-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:58:32 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C0B7760D2C;
 Wed, 23 Dec 2026 00:58:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392B81F000D9;
 Wed, 23 Dec 2026 00:58:29 +0000 (UTC)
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
	s=k20260515; t=1797987510;
	bh=cWu4/cZSp3RgyJvk2bv45YwE0k9hD5XhuYvskjeG2Q8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=VJxwG7XrDzX+WMr34ySBOnNR8G55CeRMZ3V0IK71oRxcS59J8nMyAeJP/wXXurwl9
	 sHOMGtZO/pgDQrhcsO0Q+JoGtdvytrVEYnN8TeA0VgZz5KGyPYH+C1YMm7zwLBZtOl
	 iTOrbAUTObaUfyJIdmfCoYhSCsWgHJwYEQ9X0f7bKm64snOWPB9jJ7pwl9m0tBjEHM
	 QiC1MiRYATVCdzCr3Dj5ZyxjxkjISK3OeHhrhlGfk+0fGX4ONg+wlY595zAftrDl/m
	 MWdaTGRWn1pnC7lT/RgqHBtJGLyzHbnVCfFvhwSzrNyxHPucFkvQq07C5LhnZoBycl
	 HwdfAHyMBv9kQ==
Date: Tue, 22 Dec 2026 16:58:28 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 25/30] docs/arm: Support numa and dom0_nodes boot
 options
In-Reply-To: <20261221112107.338468-26-taka@valinux.co.jp>
Message-ID: <c8e0ad3d-b0f5-0819-0ab0-f77b1da7117a@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-26-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1797987512-74E874E9-A65582C8/0/0
X-purgate-type: clean
X-purgate-size: 2119
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> The numa_nodes command line option is now supported on ARM Xen.
> Its usage is almost identical to x86 Xen. The key difference is that
> while x86 uses ACPI PXM values to specify nodes, ARM uses the
> values defined in the device tree (numa-node-id).
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
>  docs/misc/xen-command-line.pandoc | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/docs/misc/xen-command-line.pandoc b/docs/misc/xen-command-line.pandoc
> index f14a989fe8..26399dff93 100644
> --- a/docs/misc/xen-command-line.pandoc
> +++ b/docs/misc/xen-command-line.pandoc
> @@ -1064,7 +1064,7 @@ Practices](https://wiki.xen.org/wiki/Xen_Best_Practices#Xen_dom0_dedicated_memor
>  
>  This option doesn't have effect if pv-shim mode is enabled.
>  
> -### dom0_nodes (x86)
> +### dom0_nodes (x86, arm)
>  
>  > `= List of [ <integer> | relaxed | strict ]`
>  
> @@ -1073,7 +1073,8 @@ This option doesn't have effect if pv-shim mode is enabled.
>  Specify the NUMA nodes to place Dom0 on. Defaults for vCPU-s created
>  and memory assigned to Dom0 will be adjusted to match the node
>  restrictions set up here. Note that the values to be specified here are
> -ACPI PXM ones, not Xen internal node numbers. `relaxed` sets up vCPU
> +ACPI PXM ones when using ACPI (on x86 and Arm), and Device Tree node
> +numbers when booting with Device Tree on Arm. `relaxed` sets up vCPU
>  affinities to prefer but be not limited to the specified node(s).

I think we should say that on arm the defaults for vCPUs and memory of
Dom0 do not depend on this option; it only selects where Dom0's vCPUs
run and its memory comes from.


>  ### dom0_vcpus_pin
> @@ -2044,7 +2045,7 @@ This option is ignored in **pv-shim** mode.
>  ### nr_irqs (x86)
>  > `= <integer>`
>  
> -### numa (x86)
> +### numa (x86, arm)
>  > `= on | off | fake=<integer> | noacpi`
>  
>  > Default: `on`

I think we should say that fake=<integer> and noacpi are only supported
on x86.


> -- 
> 2.43.0
> 

