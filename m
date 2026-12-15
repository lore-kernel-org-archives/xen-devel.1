Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BAB606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZSyHyve
Received: from list by lists.xenproject.org with outflank-mailman.1531168.1713735 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHVR-0002KI-Sd; Tue, 15 Dec 2026 01:39:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531168.1713735; Tue, 15 Dec 2026 01:39:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHVR-0002KB-P6; Tue, 15 Dec 2026 01:39:05 +0000
Received: by outflank-mailman (input) for mailman id 1531168;
 Tue, 15 Dec 2026 01:39:04 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHVQ-0002Jq-CN
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:39:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHVP-00GJ3A-Eb
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:39:03 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209989-8faa-0a2a0a5109dd-0a2a4503edc0-38
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:39:03 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209a36-fae8-0a2a45030019-ac6904fec7e4-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:39:03 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9DFCF60148;
 Tue, 15 Dec 2026 01:39:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807861F00936;
 Tue, 15 Dec 2026 01:39:00 +0000 (UTC)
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
	s=k20260515; t=1797298741;
	bh=g3VHZAB6WBUzW4R2Rj4gU556Yb9Z8+9ARKV6L7NeDFk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=bZSyHyveGsRNQyOw8zi1mXdOwNhyFZmhYtEgzqVnbxq7fshXX7O0ISMSXU5M0C+MT
	 9ityHxbXT1ofI8FZz0hiL3niddaTgI6ACciIzpc+QL7KgmqJJJcRO9WQJejVJbD7ip
	 i7N0SVCsDDZGR8qj6m19l0aa78wBbSnpkpqpdA+sLsIMeFvyoZ14U5hINUFf5OXH91
	 43LrxrjmGk8wP5tfXvpyPlx6xinfE2TJjrQ5YM1pUm9ntP5rCg0SR4l8bitkTYoXHH
	 eQJIHq+JxCb7zUK5JNvPBbMnOyXLyDppWi/4uMefjaH3WJCxXuAzf3m7ReMK4ENFkn
	 K5NjmRAlGtXbg==
Date: Mon, 14 Dec 2026 17:38:59 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Nicola Vetrini <nicola.vetrini@bugseng.com>, 
    Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH 04/21] eclair: update the Rule 20.7 deviation matchers
In-Reply-To: <0743798e5734c893d5255bc084f0941661df0d49.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <b47ce443-48c4-0a40-2c87-f372c464e73b@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <0743798e5734c893d5255bc084f0941661df0d49.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1797298743-7488A4E9-9EA8C220/0/0
X-purgate-type: clean
X-purgate-size: 2009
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
> Replace skip_to() and stmt_child() with skip(), is() and parent()
> so macro arguments used as subscripts, assignment targets,
> initializers and case labels stay covered.
> 
> Signed-off-by: Nicola Vetrini <nicola.vetrini@bugseng.com>
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
>  automation/eclair_analysis/ECLAIR/deviations.ecl | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/automation/eclair_analysis/ECLAIR/deviations.ecl b/automation/eclair_analysis/ECLAIR/deviations.ecl
> index 892d2a644a..28feae6d44 100644
> --- a/automation/eclair_analysis/ECLAIR/deviations.ecl
> +++ b/automation/eclair_analysis/ECLAIR/deviations.ecl
> @@ -643,10 +643,10 @@ in assignments; (5) as initializers, possibly designated, in initalizer lists;
>  -config=MC3A2.R20.7,expansion_context=
>  {safe, "context(__call_expr_arg_contexts)"},
>  {safe, "left_right(^[(,\\[]$,^[),\\]]$)"},
> -{safe, "context(skip_to(__expr_non_syntactic_contexts, stmt_child(node(array_subscript_expr), subscript)))"},
> -{safe, "context(skip_to(__expr_non_syntactic_contexts, stmt_child(operator(assign), lhs)))"},
> -{safe, "context(skip_to(__expr_non_syntactic_contexts, stmt_child(node(init_list_expr||designated_init_expr), init)))"},
> -{safe, "context(skip_to(__expr_non_syntactic_contexts, stmt_child(node(case_stmt), lower||upper)))"}
> +{safe, "context(skip(__expr_non_syntactic_contexts, is(subscript)&&parent(node(array_subscript_expr))))"},
> +{safe, "context(skip(__expr_non_syntactic_contexts, is(lhs)&&parent(stmt(operator(assign)))))"},
> +{safe, "context(skip(__expr_non_syntactic_contexts, is(init)&&parent(node(init_list_expr||designated_init_expr))))"},
> +{safe, "context(skip(__expr_non_syntactic_contexts, is(lower||upper)&&parent(node(case_stmt))))"}
>  -doc_end

