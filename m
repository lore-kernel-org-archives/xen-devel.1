Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7635606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=Cq7IGoH1
Received: from list by lists.xenproject.org with outflank-mailman.1511023.1703531 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqXN-0004Hy-Gc; Wed, 02 Dec 2026 20:02:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511023.1703531; Wed, 02 Dec 2026 20:02:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqXN-0004Hr-Di; Wed, 02 Dec 2026 20:02:45 +0000
Received: by outflank-mailman (input) for mailman id 1511023;
 Wed, 02 Dec 2026 20:02:44 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xYqXM-0004HT-I0
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 20:02:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYqXL-00HCyi-9I
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 21:02:43 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b107950-e002-0a2a0a5209dd-0a2a4507d5d0-16
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 21:02:42 +0100
Received: from [136.175.108.245] (helo=mail-108-mta245.mxroute.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b107961-b4ea-0a2a45070019-88af6cf59c15-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 21:02:42 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta245.mxroute.com (ZoneMTA) with ESMTPSA id
 1a2385a215e000d084.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 20:02:40 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: 00bf2bbccd337c146e085837e559267c0a4d2cafc677
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=7U368Dbis7QmeJeV6P4JREJhGzsu+vHKEIuJ/9ETE7k=; b=Cq7IGoH1ewDzj8YX06IfLKRxsn
	MuyHikdr237Snt1LC3DaRlQVom0ECp3Hm0o+gDo0mUolvjyK+x17q4jWARSUjuot+f+J112EPqNzG
	ENwtvQlW4D6psrUpMtKwt5ZVZYFMNAgOi7vDSWDZYPLcMH/ShcbE8d6UpWF/pMEm1a6r6foWeNJ/4
	p91yJmJX9pNfEIX5t765s8fmYWL1b3NOvi2efdC7paq43GfM6nnHq42KPozflZS2DLLVUBgAwh4wl
	UuEliC0zMhyFE72pnDajPTSSHRitGyQ4CD00oK+LuLAKH4NI9s3yQRCnnCZORUhlglleMgEwYZQCE
	UCLUH/TQ==;
Message-ID: <719f6b06-704e-41c5-8173-67eb125e8b4c@apertussolutions.com>
Date: Wed, 2 Dec 2026 15:02:31 -0500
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
X-purgate-ID: tlsNG-ef75cf/1796241762-A48C9AE4-0B35AF06/0/0
X-purgate-type: clean
X-purgate-size: 692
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
Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>

