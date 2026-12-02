Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69C2606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=Jh6Dq/I0
Received: from list by lists.xenproject.org with outflank-mailman.1511014.1703522 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqV8-0003gq-1x; Wed, 02 Dec 2026 20:00:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511014.1703522; Wed, 02 Dec 2026 20:00:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqV7-0003gi-VJ; Wed, 02 Dec 2026 20:00:25 +0000
Received: by outflank-mailman (input) for mailman id 1511014;
 Wed, 02 Dec 2026 20:00:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xYqV6-0003gc-BF
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 20:00:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYqV5-009n9m-Dh
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 21:00:23 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1078cd-2eae-0a2a0a5409dd-0a2a4501a62e-28
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 21:00:23 +0100
Received: from [136.175.108.176] (helo=mail-108-mta176.mxroute.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1078d5-5bcc-0a2a45010019-88af6cb09bd1-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 21:00:22 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta176.mxroute.com (ZoneMTA) with ESMTPSA id
 1a23857fa6e000d084.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 20:00:19 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: 18d3dfddb7de0bb923af4da586b011e4daed2510e259
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=q+dTC8FoEfXehV4If40j+7POwlQgDNmKWel0V2qH8RY=; b=Jh6Dq/I0N5Bz0WNUXLgMKiy+4z
	1JyeqHLqK6WlAgULZXtXKWsoxS9lVhjsT4ve+XAN1S0eObKhPuRaJFa6yPFZ/daJuEtVLzfoP+mwL
	4FIN4Z3CkgCo7PITk2+bI4MUfMYq4s6eHAJUYlA5mp3lQEZgVajYDbgaz1Mf1w3lzHV5MNdWZ+LLL
	EI9ZJUMrgfsrnCEwBIyQMsZ7Or/O7rAPaK2y7+iOXcf7A8ov9Iw9lRf53eqmJAnZ+8B/zWrsCakFa
	L1axeSTiP3AFAAZ0lhcPtiZ9Q44KG8vVVGyqPsz/CeucHfhhRjuiuOpFN+yzhZ5l6aOzYckxAL7eh
	amse4vGw==;
Message-ID: <0f729a14-0978-46cb-83c4-f20651fbaa0e@apertussolutions.com>
Date: Wed, 2 Dec 2026 15:00:08 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/14] XSM: fold xsm_{,un}bind_pt_irq() hooks
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Julien Grall <julien@xen.org>, Stefano Stabellini
 <sstabellini@kernel.org>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <51370c2d-89dd-4c82-9cc6-53a560d1c9ac@suse.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <51370c2d-89dd-4c82-9cc6-53a560d1c9ac@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-d62444/1796241623-4E35A5FD-968BC372/0/0
X-purgate-type: clean
X-purgate-size: 696
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/17/26 4:56 AM, Jan Beulich wrote:
> Like other resource management hooks they are mainly different in "add
> resource" vs "remove resource". Hence like in other cases a single hook
> can easily serve both purposes, with minor tweaking of
> flask_bind_pt_irq(). While adjusting that function, also defer the setting
> of "dperm", which is only needed in the "map" case.
> 
> Rename hook and functions to fit xsm_{io{mem,port},{p,}irq}_mapping().
> 
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> v2: Fix inverted part of conditional in flask_bind_pt_irq(). Rename hook,
>      functions, and new parameter.
> 
Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>

