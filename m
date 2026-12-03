Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47B1606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXSShOj6
Received: from list by lists.xenproject.org with outflank-mailman.1511274.1703726 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuRv-0008SL-UK; Thu, 03 Dec 2026 00:13:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511274.1703726; Thu, 03 Dec 2026 00:13:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYuRv-0008SE-Rf; Thu, 03 Dec 2026 00:13:23 +0000
Received: by outflank-mailman (input) for mailman id 1511274;
 Thu, 03 Dec 2026 00:13:23 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xYuRu-0008S0-W5
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:13:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYuRu-0001Mz-Ca
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:13:22 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10b3ff-bab6-0a2a0a5309dd-0a2a45089af8-34
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:13:22 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b10b421-f659-0a2a45080019-ac6904febcba-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:13:22 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EC5C960D3E;
 Thu,  3 Dec 2026 00:13:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 221191F000C1;
 Thu,  3 Dec 2026 00:13:19 +0000 (UTC)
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
	s=k20260515; t=1796256800;
	bh=fgTz+BUHvDAc0ryrauaBuyPf8VPBsRbhu78gOkSkXaM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NXSShOj6GXAhdSCVIVVN75YEMU+InTKVCLfpISBsjTM2nVxUlR+7uFvrqy0eP6kJx
	 VMkHpNWdhUewdhziNAYQf+ynuGvKY0QkGDrSkaiwb5JNL+QOvQaY07iE72CokXWwTL
	 KuH3epLEFM08CkdqCVTwobMb1PJwsQ80ScI6+aFIWfD8jcOiUFXuhG9Lj8je/Y60t0
	 KUOfRIdaILcWnMVI96q/bhv5HGXfHAJyeDGB3YxdBNYJ6FbetDHtAP/XIG6Hr3XIit
	 lWmmZHpBSBgzLMHu/ewDlj0+qDliN8c9e4QT/ARfTrUuOdRMcgeWV8XlL2jJwppWEo
	 vrztmlEACQJAw==
Date: Wed, 2 Dec 2026 16:13:18 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Denis Mukhin <dmukhin@ford.com>
cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com, 
    anthony.perard@vates.tech, jbeulich@suse.com, julien@xen.org, 
    michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org, 
    dmukhin@xen.org
Subject: Re: [XTF PATCH v1 2/6] x86: introduce cpu_relax()
In-Reply-To: <20261111195109.1070169-3-dmukhin@ford.com>
Message-ID: <6bbc1c28-f881-c5bd-a12c-bd175d86105f@kernel.org>
References: <20261111195109.1070169-1-dmukhin@ford.com> <20261111195109.1070169-3-dmukhin@ford.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1796256802-D614687B-7393830C/0/0
X-purgate-type: clean
X-purgate-size: 794
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026, dmukhin@ford.com wrote:
> From: Denis Mukhin <dmukhin@ford.com>
> 
> Signed-off-by: Denis Mukhin <dmukhin@ford.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  arch/x86/include/arch/processor.h | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/arch/x86/include/arch/processor.h b/arch/x86/include/arch/processor.h
> index 9cf2fe08669f..9db352f18c7c 100644
> --- a/arch/x86/include/arch/processor.h
> +++ b/arch/x86/include/arch/processor.h
> @@ -190,6 +190,9 @@
>  #define X86_SEL_GDT       0
>  #define X86_SEL_LDT       X86_SEL_TI
>  
> +/* Pause for busy-wait loops. */
> +#define cpu_relax()       asm volatile ( "pause" ::: "memory" )
> +
>  #endif /* XTF_X86_PROCESSOR_H */
>  
>  /*
> -- 
> 2.56.0
> 

