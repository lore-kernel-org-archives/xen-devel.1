Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21778606A32C
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 01:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apfoi5+e
Received: from list by lists.xenproject.org with outflank-mailman.1513502.1705106 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZIN9-0005qq-N1; Fri, 04 Dec 2026 01:46:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513502.1705106; Fri, 04 Dec 2026 01:46:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZIN9-0005qj-Hb; Fri, 04 Dec 2026 01:46:03 +0000
Received: by outflank-mailman (input) for mailman id 1513502;
 Fri, 04 Dec 2026 01:46:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xZIN8-0005qW-Uq
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 01:46:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZIN8-00EFq1-Bn
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 02:46:02 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b121b28-bab6-0a2a0a5309dd-0a2a450bab64-44
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 02:46:02 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b121b56-b7e8-0a2a450b0019-ac6904fe83e8-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 02:45:59 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5628560E39;
 Fri,  4 Dec 2026 01:45:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05C11F000C2;
 Fri,  4 Dec 2026 01:45:55 +0000 (UTC)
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
	s=k20260515; t=1796348758;
	bh=Q++Hgaj6B1e/q+NrS2bhjXk4AtnpNBF8LwSM/3HgLCs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=apfoi5+erSZRZEU5XWlFjiGAzEWKshwnRtbxtcsKOqsBCXDKqfYJTIlxDArrAdDJ9
	 IM00mfs/MNgjAUo9QaSTN4A6TqaUk/VAK5fowusGJHgLJBwPB0AP/SNDS852gHt7v7
	 gAo5NFw6CKu77++DZPuWApR3FKgiIBo94UZtxftPnWx0DTmmMWFT3/nvJOn/Yf2FUx
	 3gCsZm7VL2mK9/ONZUCum7teqr9OoM6jd8E0jODgwe7wMlyB7rE6rYr8HP1Y+bPwHF
	 0Hl7EdXkTCGYo4EA27ALJiI3Oolswwgjr8X1fkeEtpWoSnjgm15I9p6KWKSMcrD8gw
	 a/P5wcNpHwEQA==
Date: Thu, 3 Dec 2026 17:45:54 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
cc: Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Jan Beulich <jbeulich@suse.com>, Juergen Gross <jgross@suse.com>, 
    Julien Grall <julien@xen.org>, Michal Orzel <michal.orzel@amd.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Grygorii Strashko <grygorii_strashko@epam.com>
Subject: Re: [PATCH v16 6/6] docs: arm: add SCI SCMI SMC multi-agent driver
 docs
In-Reply-To: <878q25hpa4.fsf@epam.com>
Message-ID: <131d0faa-6b4d-72c2-724b-4cba699a6d35@kernel.org>
References: <cover.1794839953.git.oleksii_moisieiev@epam.com> <b591454d5fe2a9bb031a021b73480bfb86b6f185.1794839953.git.oleksii_moisieiev@epam.com> <878q25hpa4.fsf@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-42698a/1796348759-1BED69EA-F5911BF5/0/0
X-purgate-type: clean
X-purgate-size: 809
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026, Volodymyr Babchuk wrote:
> Hi Oleksii,
> 
> Oleksii Moisieiev <Oleksii_Moisieiev@epam.com> writes:
> 
> > From: Grygorii Strashko <grygorii_strashko@epam.com>
> >
> > Add SCI SCMI SMC multi-agent driver documentation.
> > It includes a detailed description of the SCMI multi-agent driver.
> > This document explains the driver's functionality, configuration,
> > and the compilation process. The Xen SCMI multi-agent driver is
> > designed to provide SCMI access to system resources from different
> > domains.
> >
> > Signed-off-by: Grygorii Strashko <grygorii_strashko@epam.com>
> > Signed-off-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
> 
> Reviewed-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>


