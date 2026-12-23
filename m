Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824F8606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjGorRlU
Received: from list by lists.xenproject.org with outflank-mailman.1545909.1721027 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBhT-00055D-Pz; Wed, 23 Dec 2026 02:03:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545909.1721027; Wed, 23 Dec 2026 02:03:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgBhT-000556-ND; Wed, 23 Dec 2026 02:03:31 +0000
Received: by outflank-mailman (input) for mailman id 1545909;
 Wed, 23 Dec 2026 02:03:31 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xgBhT-00054y-1g
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:03:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgBhS-00AtxA-Eu
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:03:30 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2bde-bab6-0a2a0a5309dd-0a2a4501cb96-10
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:03:30 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2b2bf0-5bcc-0a2a45010019-aceafc1fbe8a-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:03:30 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2FE9442AAF;
 Wed, 23 Dec 2026 02:03:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE7D1F000D9;
 Wed, 23 Dec 2026 02:03:27 +0000 (UTC)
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
	s=k20260515; t=1797991408;
	bh=uMA4OulWxfkkYO406sRBWInhIcTMou4Q5ex2elORPnk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=GjGorRlUWUcW754vQdb3TAuLumvX5MUENUJ2oyWN7zhg7W0KnswTdW+t8XU1uq0PE
	 l0JCqElfNMSSj5/GvoEB8Jb6cHwFYA1X0gG1eKkEWIDU6u/D1A1MeZ9SMQGYg3Ey4H
	 XugfFXiAMWjRHfvTnSlUwpeF0se8hTCFNxJuVMMgejEmRDd9i47/fG97w4q2eb8jVP
	 zPVjyb5NsPMSmXXE3RX9bz/Uxe5Wsz+txnOtCoVg5YSt68/eAhBY3QWOQEjyyUHBdW
	 hjq9moTpSpaUe6zVvw6aS5OqEaxU3Y3jP92x+snW8NjPdCvNcH952B9glVxMsdiDk9
	 i0bSnhvUPRPAg==
Date: Tue, 22 Dec 2026 18:03:26 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
cc: Stefano Stabellini <sstabellini@kernel.org>, 
    Russell King <linux@armlinux.org.uk>, xen-devel@lists.xenproject.org, 
    linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] xen/arm: update reference to Xen DT binding
In-Reply-To: <20261218015903.54667-1-danielgabrielteodoro17@gmail.com>
Message-ID: <bcd2fadd-625c-5207-f988-2d8a7f28972c@kernel.org>
References: <20261218015903.54667-1-danielgabrielteodoro17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1797991410-BD0ED5FD-333DD0EE/0/0
X-purgate-type: clean
X-purgate-size: 1102
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Daniel Gabriel Teodoro wrote:
> Commit 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
> converted Documentation/devicetree/bindings/arm/xen.txt to xen.yaml,
> but missed updating the reference in a comment in
> arch/arm/xen/enlighten.c.
> 
> Point the comment at the new file.
> 
> Signed-off-by: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  arch/arm/xen/enlighten.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm/xen/enlighten.c b/arch/arm/xen/enlighten.c
> index 25a0ce3b45..0b7b7e3417 100644
> --- a/arch/arm/xen/enlighten.c
> +++ b/arch/arm/xen/enlighten.c
> @@ -251,7 +251,7 @@ static int __init fdt_find_hyper_node(unsigned long node, const char *uname,
>  }
>  
>  /*
> - * see Documentation/devicetree/bindings/arm/xen.txt for the
> + * see Documentation/devicetree/bindings/arm/xen.yaml for the
>   * documentation of the Xen Device Tree format.
>   */
>  void __init xen_early_init(void)
> -- 
> 2.56.1
> 

