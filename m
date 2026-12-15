Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD24606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjprZiMR
Received: from list by lists.xenproject.org with outflank-mailman.1531162.1713726 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHU6-0001i6-HF; Tue, 15 Dec 2026 01:37:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531162.1713726; Tue, 15 Dec 2026 01:37:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHU6-0001hz-Dz; Tue, 15 Dec 2026 01:37:42 +0000
Received: by outflank-mailman (input) for mailman id 1531162;
 Tue, 15 Dec 2026 01:37:41 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHU5-0001hZ-Cr
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:37:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHU4-004NxT-HM
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:37:40 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209988-2eae-0a2a0a5409dd-0a2a4507ba14-38
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:37:40 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2099e3-b4ea-0a2a45070019-ac6904fe8e00-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:37:40 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0C9B2600ED;
 Tue, 15 Dec 2026 01:37:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6691F01565;
 Tue, 15 Dec 2026 01:37:37 +0000 (UTC)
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
	s=k20260515; t=1797298658;
	bh=RCbakfoyk5V2ghJAzzbNTWLcgVM6JHEJBzI73Oo+CXc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=JjprZiMRjASloEnJ4o/I7aDO9RG2cxiCWrxiSOBHB2j4gbjLmneaR1xytbAtC+spR
	 lLCItbUjyB1eEZXxUeJXvuXm0bzZ4y4JosVjSQtYgEA6UEDXTXKv0Ye7HCdJqIA6W1
	 9ec3Q0io6zUyVE8+EPTZxvAA6+Vy0MSEzs11bG7zq9DrMUKD9TU0ncclXwQvGn+uZu
	 jrFLc+M/x/Ms4Q10KDp9F4T9rDE4UnltN0OrLm9b3MSid+OiJ6OpQQLRyA3GhzDgKT
	 DbuZ0xgDGrguijf4v7mW+0qroTi6uTBA0+BvtshFE98DhJD5+fncYnCld2t3TBzimQ
	 fAxxiDGk9+UMQ==
Date: Mon, 14 Dec 2026 17:37:36 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Nicola Vetrini <nicola.vetrini@bugseng.com>, 
    Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH 03/21] eclair: update the Rule 16.4 enum deviation
In-Reply-To: <4652d5ba64c21ba250e1de0ea88b300340d94816.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <687cb346-3d71-7576-d022-9df09f190c1a@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <4652d5ba64c21ba250e1de0ea88b300340d94816.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1797298660-350CDAE4-12791B00/0/0
X-purgate-type: clean
X-purgate-size: 1774
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Dmytro Prokopchuk1 wrote:
> From: Nicola Vetrini <nicola.vetrini@bugseng.com>
> 
> ECLAIR 3.15.0 matches an enum switch condition with ref() rather
> than type(). Update the deliberate deviation so switches on
> enums still omit the default label.
> 
> Signed-off-by: Nicola Vetrini <nicola.vetrini@bugseng.com>
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
> ---
>  automation/eclair_analysis/ECLAIR/deviations.ecl | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/automation/eclair_analysis/ECLAIR/deviations.ecl b/automation/eclair_analysis/ECLAIR/deviations.ecl
> index 6f76d3c553..892d2a644a 100644
> --- a/automation/eclair_analysis/ECLAIR/deviations.ecl
> +++ b/automation/eclair_analysis/ECLAIR/deviations.ecl
> @@ -586,7 +586,7 @@ safe."
>  -doc_end
>  
>  -doc_begin="Switch statements having a controlling expression of enum type deliberately do not have a default case: gcc -Wall enables -Wswitch which warns (and breaks the build as we use -Werror) if one of the enum labels is missing from the switch."
> --config=MC3A2.R16.4,reports+={deliberate,'any_area(kind(context)&&^.* has no `default.*$&&stmt(node(switch_stmt)&&child(cond,skip(__non_syntactic_paren_stmts,type(canonical(enum_underlying_type(any())))))))'}
> +-config=MC3A2.R16.4,reports+={deliberate,"any_area(kind(context)&&^.* has no `default.*$&&stmt(node(switch_stmt)&&child(cond,skip(__non_syntactic_paren_stmts,ref(enum_underlying_type(any()))))))"}
>  -doc_end

I can't tell whether the new matcher covers the same switches as the old
one. I take you made sure to check before and after, especially as R16.4
is not a clean guideline?

If yes:

Acked-by: Stefano Stabellini <sstabellini@kernel.org>

