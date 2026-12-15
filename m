Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF66F606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NN4//c6c
Received: from list by lists.xenproject.org with outflank-mailman.1531184.1713751 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHal-0004oh-Jh; Tue, 15 Dec 2026 01:44:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531184.1713751; Tue, 15 Dec 2026 01:44:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHal-0004oa-Gy; Tue, 15 Dec 2026 01:44:35 +0000
Received: by outflank-mailman (input) for mailman id 1531184;
 Tue, 15 Dec 2026 01:44:34 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHak-0004oR-E1
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:44:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHaj-00GJbB-Jt
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:44:33 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209b58-8faa-0a2a0a5109dd-0a2a450bc3c6-12
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:44:33 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209b80-b7e8-0a2a450b0019-ac6904fede2a-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:44:33 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8775960625;
 Tue, 15 Dec 2026 01:44:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67B461F00936;
 Tue, 15 Dec 2026 01:44:30 +0000 (UTC)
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
	s=k20260515; t=1797299071;
	bh=vP0nZx690ZBJHHddo/uHWTPbvOdIbiJAKWAuM9ixlC4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=NN4//c6cCMzyyR7ZoQLbunpJ5TT/VCHw7wIcH+tjXjFxUqJY/NOcMfecQRIm4Exc4
	 uD72cdaGhz52juwLAWp2zInhHpFh0+3VQ02j6bqd1p3xWJ+uAvuK7bVRQvV8HmJTsW
	 cNa1ipiZx7WryaHTxbPgNA36AQEOuFfHcsxJVv6QS8tBquJhOZO+Eus7OD2/bF0XAm
	 VfuMZ16waHm3scoRuNSNmaMHoMvtvtnWdQtZe3bPqfhHVY4HS/BlNUCs2QDLmUOCPt
	 DdXVbWpUaDMdaUwi/g7FVozIiMPR5JwjBfjJxerRN5zQWw6e2aWWR4FZMigQ1dVVhf
	 pC0AD1Smkoqtw==
Date: Mon, 14 Dec 2026 17:44:29 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Nicola Vetrini <nicola.vetrini@bugseng.com>, 
    Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH 06/21] eclair: adjust the Rule 20.7 parent matcher
In-Reply-To: <8b730ec5770a566b8acc04f13db30bb931edce92.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <861d78c1-5282-9977-2c8b-a8f01f5a3f8c@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <8b730ec5770a566b8acc04f13db30bb931edce92.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1797299073-A9CC79EA-0D38A06C/0/0
X-purgate-type: clean
X-purgate-size: 2149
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
> skip() must walk parent(__expr_non_syntactic_contexts) so the
> deviation still reaches subscripts, assignments, initializers
> and case labels.
> 
> Signed-off-by: Nicola Vetrini <nicola.vetrini@bugseng.com>
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

This patch fixes lines added by patch 4. It makes sense to fold it in
patch 4?


> ---
>  automation/eclair_analysis/ECLAIR/deviations.ecl | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/automation/eclair_analysis/ECLAIR/deviations.ecl b/automation/eclair_analysis/ECLAIR/deviations.ecl
> index 28feae6d44..401b67d119 100644
> --- a/automation/eclair_analysis/ECLAIR/deviations.ecl
> +++ b/automation/eclair_analysis/ECLAIR/deviations.ecl
> @@ -643,10 +643,10 @@ in assignments; (5) as initializers, possibly designated, in initalizer lists;
>  -config=MC3A2.R20.7,expansion_context=
>  {safe, "context(__call_expr_arg_contexts)"},
>  {safe, "left_right(^[(,\\[]$,^[),\\]]$)"},
> -{safe, "context(skip(__expr_non_syntactic_contexts, is(subscript)&&parent(node(array_subscript_expr))))"},
> -{safe, "context(skip(__expr_non_syntactic_contexts, is(lhs)&&parent(stmt(operator(assign)))))"},
> -{safe, "context(skip(__expr_non_syntactic_contexts, is(init)&&parent(node(init_list_expr||designated_init_expr))))"},
> -{safe, "context(skip(__expr_non_syntactic_contexts, is(lower||upper)&&parent(node(case_stmt))))"}
> +{safe, "context(skip(parent(__expr_non_syntactic_contexts), is(subscript)&&parent(node(array_subscript_expr))))"},
> +{safe, "context(skip(parent(__expr_non_syntactic_contexts), is(lhs)&&parent(stmt(operator(assign)))))"},
> +{safe, "context(skip(parent(__expr_non_syntactic_contexts), is(init)&&parent(node(init_list_expr||designated_init_expr))))"},
> +{safe, "context(skip(parent(__expr_non_syntactic_contexts), is(lower||upper)&&parent(node(case_stmt))))"}
>  -doc_end
>  
>  -doc_begin="Violations involving the __config_enabled macros cannot be fixed without
> -- 
> 2.43.0
> 

