Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D6B606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MT7xCEVM
Received: from list by lists.xenproject.org with outflank-mailman.1523094.1710020 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbpOr-0004Ke-TC; Fri, 11 Dec 2026 01:26:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523094.1710020; Fri, 11 Dec 2026 01:26:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbpOr-0004KU-PT; Fri, 11 Dec 2026 01:26:17 +0000
Received: by outflank-mailman (input) for mailman id 1523094;
 Fri, 11 Dec 2026 01:26:16 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbpOq-0004Js-CX
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 01:26:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbpOp-007RrY-Pr
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 02:26:15 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b50ee-2eae-0a2a0a5409dd-0a2a4507afba-18
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 02:26:15 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b5136-b4ea-0a2a45070019-aceafc1f8ea6-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 02:26:15 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 01BD44085E;
 Fri, 11 Dec 2026 01:26:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4AA1F0092B;
 Fri, 11 Dec 2026 01:26:13 +0000 (UTC)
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
	s=k20260515; t=1796952373;
	bh=94ljvwHbOHRe+OuJvSshSjyrAiNifgXJcq7e3jaAauM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=MT7xCEVMgm5CeFbIwYCRDIP+RpC2rt7UUUFJwIiPqPr48C2THEPze9GFlY4zL14dx
	 t/V+liPpVi6fv0QvowlRoa3j3xjNinMwrjJN6mWh6IXny1TbXj5SRo85VERBassghE
	 XB04R3fkbZoE16KM4rBv4ectixlMe6pAy9Rl9283H9QzcXOCZ0d+zzSDZJWqHLTuUm
	 pIthB05Ob0Ohoi2xeaxQWLLUMaZNpu9TYa5I3Etyyp9VoX0ezC5ctkrAWCqrUgu4pt
	 yLRXY2x826ipG1e4myfWqW5pziMWJ3xer2F8cfa3jdin9x9wZGno5WtUTBZm163YEe
	 mQXto+9KHtt+A==
Date: Thu, 10 Dec 2026 17:26:12 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stewart Hildebrand <stewart.hildebrand@amd.com>, 
    Jason Andryuk <jason.andryuk@amd.com>
Subject: Re: [PATCH v5 2/5] vpci: use a local variable for the BAR rangeset
In-Reply-To: <120db6e2975ba145cebfee8ac71d7e0c678ca621.1795603723.git.mykyta_poturai@epam.com>
Message-ID: <f529e185-3341-9543-c749-98907e1bae0f@kernel.org>
References: <cover.1795603723.git.mykyta_poturai@epam.com> <120db6e2975ba145cebfee8ac71d7e0c678ca621.1795603723.git.mykyta_poturai@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1796952375-A74D3AE4-1A6BD4E4/0/0
X-purgate-type: clean
X-purgate-size: 603
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026, Mykyta Poturai wrote:
> From: Mykyta Poturai <Mykyta_Poturai@epam.com>
> 
> In the BAR (un)mapping paths latch the rangeset of the BAR being
> processed into a local variable, instead of dereferencing struct
> vpci_bar on every use. Preparatory work for moving the rangesets out
> of struct vpci_bar.
> 
> No functional change.
> 
> Signed-off-by: Stewart Hildebrand <stewart.hildebrand@amd.com>
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
> Reviewed-by: Jason Andryuk <jason.andryuk@amd.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


