Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11544606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArYn6uzD
Received: from list by lists.xenproject.org with outflank-mailman.1525074.1711134 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8VF-00021D-Ds; Fri, 11 Dec 2026 21:50:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525074.1711134; Fri, 11 Dec 2026 21:50:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8VF-000215-B2; Fri, 11 Dec 2026 21:50:09 +0000
Received: by outflank-mailman (input) for mailman id 1525074;
 Fri, 11 Dec 2026 21:50:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xc8VD-0001zP-Cl
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:50:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8VC-0085kq-Eb
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:50:06 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c7000-bab6-0a2a0a5309dd-0a2a45089d82-14
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:50:06 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c700d-f659-0a2a45080019-ac6904fed144-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:50:06 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9E83E612F1;
 Fri, 11 Dec 2026 21:50:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D29B1F01562;
 Fri, 11 Dec 2026 21:50:01 +0000 (UTC)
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
	s=k20260515; t=1797025804;
	bh=FGDR5rg24lBfRtjwguOfM9KnZr+h9tURxlwYGruNC3c=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ArYn6uzDVVZrQGR+bACf+iCUDVvx2/n6NAjw2QQ8TwbDpqtAngDfXoq4h7x/QEl3G
	 llrpzHKzB4/dN/PvO4ZKdTIupXOPYPloVd1fpFOlvYp75N6vKq2Mn8k+e9lat2p6hV
	 rOdA9gIUmISsHXlqkI0HEDlZgh8YbBqrRM7nMtCPPZFzOr1dLAXZ6EhvNsDSfanz5U
	 MDzO//bBgWuuw5CA0Cph14mYFV1hcFI/bNjkEVJ04SIc6okb9kWPUVelu/ma7NVzFj
	 28Ul6TYdyAv+kgS5hW/MWNhPYUBPj+LRzICCtksNHbch13TQTvYdBUTIVmCoaFazB6
	 rQk4XIv1sEcIw==
Date: Fri, 11 Dec 2026 13:49:59 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
cc: xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Alejandro Vallejo <alejandro.garciavallejo@amd.com>, 
    Zhang Zheng <zhangzheng@iscas.ac.cn>, Denis Mukhin <dmukhin@ford.com>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Hiago De Franco <hfranco@baylibre.com>
Subject: Re: [PATCH v4 1/7] MAINTAINERS: Add myself as CI reviewer
In-Reply-To: <1796982376.8631fc262581453bbf619ec5b2062170.1a2647f0851000607d@vates.tech>
Message-ID: <b07858f9-7008-31e5-f960-bac0045116c6@kernel.org>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech> <1796982376.8631fc262581453bbf619ec5b2062170.1a2647f0851000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797025806-DFED287B-A8F41700/0/0
X-purgate-type: clean
X-purgate-size: 927
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Baptiste Le Duc wrote:
> As discussed during the RISC-V weekly meeting, I would like to help with CI
> reviews, as I have been working on the CI more and more.
> 
> Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> Changes in v4:
> - New patch.
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e43f650be0..926f81e2be 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -300,6 +300,7 @@ F:	CHANGELOG.md
>  Continuous Integration (CI)
>  M:	Doug Goldstein <cardoe@cardoe.com>
>  M:	Stefano Stabellini <sstabellini@kernel.org>
> +R:	Baptiste Le Duc <baptiste.le-duc@vates.tech>
>  W:	https://gitlab.com/xen-project/xen
>  S:	Supported
>  F:	.gitlab-ci.yml
> 
> -- 
> 2.56.1
> 

