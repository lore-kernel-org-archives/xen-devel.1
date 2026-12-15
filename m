Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4A2606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnAmCHmi
Received: from list by lists.xenproject.org with outflank-mailman.1531157.1713716 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHR5-0001Db-4U; Tue, 15 Dec 2026 01:34:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531157.1713716; Tue, 15 Dec 2026 01:34:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdHR5-0001DU-1Q; Tue, 15 Dec 2026 01:34:35 +0000
Received: by outflank-mailman (input) for mailman id 1531157;
 Tue, 15 Dec 2026 01:34:33 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xdHR3-0001DN-TQ
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:34:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdHR3-008hbo-AW
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:34:33 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2098d5-e002-0a2a0a5209dd-0a2a4504b96c-28
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:34:33 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b209928-b57f-0a2a45040019-ac6904fee2c4-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:34:33 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C198260E4E;
 Tue, 15 Dec 2026 01:34:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9350B1F01564;
 Tue, 15 Dec 2026 01:34:30 +0000 (UTC)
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
	s=k20260515; t=1797298471;
	bh=gn0U1a986uOgbcL78EUEa8vmGTqT8fOePpbSjPXKsNg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=HnAmCHmi5Z86fIUKZSwXpZ05H77e4ynkXtlpx2Xj2oYS3asgWP03eDKWxHV1ayaLS
	 ukgu3K9SuM4l4EyNjlV/LMHx+7zbt59h+boPHc8qRwZKmqrBREGv+dK6kwk2jN+U3y
	 QcVAFD01CFhboa81uQRhmxb/hs/iYldsKSV+j2Acy1/ksPjRc6s0PNDLP6uzIQ5lmL
	 I8porHgWScfd8otOi7JNfjrdo/bWpE14iUmH/IOK4D8ATA0X6GAOvHTqr55gBBZfzB
	 9wfZBlyGFRdZ0ELkoENA3L5i6YvpA8xu+M/KKuZ5mE7IJ2PvF9dQxvelPdQ/2dzH31
	 GBFWqs7fz2/PQ==
Date: Mon, 14 Dec 2026 17:34:29 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Nicola Vetrini <nicola.vetrini@bugseng.com>, 
    Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH 02/21] eclair: drop redundant mem* configurations
In-Reply-To: <fbf41167425f41152778330218cd7926ca9a456a.1797276215.git.dmytro_prokopchuk1@epam.com>
Message-ID: <ad261f7d-7c1c-7b89-7571-3605e5052d0b@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com> <fbf41167425f41152778330218cd7926ca9a456a.1797276215.git.dmytro_prokopchuk1@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797298473-C2CCFB50-001DACB8/0/0
X-purgate-type: clean
X-purgate-size: 2209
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
> Drop the MC3A2.R21.14, R21.15 and R21.16 settings that mapped the
> mem* macros onto the Standard Library checks. ECLAIR 3.15.0 does
> not need them.

Why 3.15.0 doesn't need them?

Did you check that the three rules still report on mem* calls with
3.15.0? They aren't clean guidelines, so CI wouldn't notice if they
went quiet.

Also, if patch 1 moves to the end, this patch must move with it.


> Signed-off-by: Nicola Vetrini <nicola.vetrini@bugseng.com>
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
> ---
>  automation/eclair_analysis/ECLAIR/analysis.ecl | 17 -----------------
>  1 file changed, 17 deletions(-)
> 
> diff --git a/automation/eclair_analysis/ECLAIR/analysis.ecl b/automation/eclair_analysis/ECLAIR/analysis.ecl
> index 6d51cb15a8..4130ebc154 100644
> --- a/automation/eclair_analysis/ECLAIR/analysis.ecl
> +++ b/automation/eclair_analysis/ECLAIR/analysis.ecl
> @@ -17,23 +17,6 @@ setq(analysis_kind,getenv("ANALYSIS_KIND"))
>  
>  -enable=B.EXPLAIN
>  
> --doc_begin="These configurations serve the purpose of recognizing the 'mem*' macros as
> -their Standard Library equivalents."
> -
> --config=MC3A2.R21.14,call_select+=
> -{"macro(^memcmp$)&&any_arg(1..2, skip(__non_syntactic_paren_cast_stmts, node(string_literal)))",
> - "any()", violation, "%{__callslct_any_base_fmt()}", {{arg, "%{__callslct_arg_fmt()}"}}}
> -
> --config=MC3A2.R21.15,call_args+=
> -{"macro(^mem(cmp|move|cpy)$)", {1, 2}, "unqual_pointee_compatible",
> - "%{__argscmpr_culprit_fmt()}", "%{__argscmpr_evidence_fmt()}"}
> -
> --config=MC3A2.R21.16,call_select+=
> -{"macro(^memcmp$)&&any_arg(1..2, skip(__non_syntactic_paren_stmts, type(canonical(__memcmp_pte_types))))",
> - "any()", violation, "%{__callslct_any_base_fmt()}", {{arg,"%{__callslct_arg_type_fmt()}"}}}
> -
> --doc_end
> -
>  -doc_begin="Do not analyze intermediate linking artifacts, as they do not differ from their final
>  counterparts for the purposes of MISRA C static analysis."
>  -file_tag+={xen_efi_tmp, "^xen/\\.xen\\.efi\\.([01]|alt\\..*)$"}
> -- 
> 2.43.0
> 

