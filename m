Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60981606A333
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMdQV73R
Received: from list by lists.xenproject.org with outflank-mailman.1545728.1720766 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgA00-00008Z-46; Wed, 23 Dec 2026 00:14:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545728.1720766; Wed, 23 Dec 2026 00:14:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgA00-00008R-1W; Wed, 23 Dec 2026 00:14:32 +0000
Received: by outflank-mailman (input) for mailman id 1545728;
 Wed, 23 Dec 2026 00:14:30 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg9zy-00008L-8U
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:14:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9zx-00Agzx-KA
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 01:14:29 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1265-8faa-0a2a0a5109dd-0a2a450896de-0
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:14:29 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b1263-f659-0a2a45080019-aceafc1f95d6-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 01:14:29 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 592C142D72;
 Wed, 23 Dec 2026 00:14:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E74A1F000DA;
 Wed, 23 Dec 2026 00:14:25 +0000 (UTC)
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
	s=k20260515; t=1797984867;
	bh=vZNXzrV6RZ9AnYokowRlTLRo9p7+6ViGuCcF+Wes68w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=QMdQV73Rjrky3LwlSaGjImluAo9wcQl6Emoh/rnS18f/BRjWoTDa0zxv3Jf0NIi8q
	 CJjtOIbDHkMDUg/05tK8t6ob7QCBD9B8l3QR5CBoS6SU645alSPT440/Ru+OkW95O1
	 uRkwcVeiGDKjxXgbUNKRSLH21X5hlO17mQ5hZ2L/jnXz3XVfnTf4+F2bHEfjweJ7ki
	 H43Dbf0/c3eSOcLurzxIprP0NPycIDrU0NmSNF0TA2/LKg5oPJJHNA9B5imLruVj2V
	 2sHnWbEcss9VvElK3sTJ3MeVlHvPN4cP954DALIoRtdyUpYkN41TC7v4DnMDRk2aXV
	 R1RtHT0TRAKtA==
Date: Tue, 22 Dec 2026 16:14:25 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Hirokazu Takahashi <taka@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v4 14/30] xen/arm: Introduce dom0_nodes boot command
 option
In-Reply-To: <20261221112107.338468-15-taka@valinux.co.jp>
Message-ID: <0310e252-1a07-3750-d92c-c21a7553dafe@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp> <20261221112107.338468-15-taka@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797984869-D5B4987B-95F0F0A3/0/0
X-purgate-type: clean
X-purgate-size: 2720
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
> Allow ARM Xen to accept the 'dom0_nodes' command line option.
> The syntax and format of the parameters are identical to the x86
> implementation. The logic that actually functions based on this
> argument will be provided in a follow-up patch.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
>  xen/arch/arm/domain_build.c | 45 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 45 insertions(+)
> 
> diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
> index 0c46a1b4d8..e14cf4562e 100644
> --- a/xen/arch/arm/domain_build.c
> +++ b/xen/arch/arm/domain_build.c
> @@ -2,6 +2,7 @@
>  #include <xen/init.h>
>  #include <xen/bootinfo.h>
>  #include <xen/compile.h>
> +#include <xen/ctype.h>
>  #include <xen/domain-layout.h>
>  #include <xen/dom0less-build.h>
>  #include <xen/fdt-domain-build.h>
> @@ -9,6 +10,7 @@
>  #include <xen/lib.h>
>  #include <xen/llc-coloring.h>
>  #include <xen/mm.h>
> +#include <xen/nodemask.h>
>  #include <xen/param.h>
>  #include <xen/domain_page.h>
>  #include <xen/sched.h>
> @@ -67,6 +69,49 @@ static int __init parse_dom0_mem(const char *s)
>  }
>  custom_param("dom0_mem", parse_dom0_mem);
>  
> +static nodemask_t __initdata dom0_nodes;
> +bool __initdata dom0_affinity_relaxed;
> +
> +#ifdef CONFIG_NUMA

With CONFIG_NUMA off (arm64 defconfig), dom0_nodes is defined but its
only user is compiled out, so -Werror fails with "defined but not used".


> +static int __init cf_check parse_dom0_nodes(const char *s)
> +{
> +    const char *ss;
> +    int rc = 0;
> +
> +    do
> +    {
> +        ss = strchr(s, ',');
> +        if ( !ss )
> +            ss = strchr(s, '\0');
> +
> +        if ( isdigit(*s) )
> +        {
> +            const char *endp;
> +            unsigned int nid = simple_strtoul(s, &endp, 0);

simple_strtoul() returns unsigned long


> +
> +            if ( endp != ss )
> +                rc = -EINVAL;
> +            else if ( nid >= MAX_NUMNODES )
> +                rc = -E2BIG;
> +            else
> +                node_set(nid, dom0_nodes);
> +        }
> +        else if ( !cmdline_strcmp(s, "relaxed") )
> +            dom0_affinity_relaxed = true;
> +        else if ( !cmdline_strcmp(s, "strict") )
> +            dom0_affinity_relaxed = false;
> +        else
> +            rc = -EINVAL;
> +
> +        s = ss + 1;
> +    } while ( *ss );
> +
> +    return rc;
> +}
> +custom_param("dom0_nodes", parse_dom0_nodes);
> +#endif /* CONFIG_NUMA */
> +
>  int __init parse_arch_dom0_param(const char *s, const char *e)
>  {
>      long long val;
> -- 
> 2.43.0
> 

