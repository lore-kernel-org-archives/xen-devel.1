Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF515606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=gCfCqgFK
Received: from list by lists.xenproject.org with outflank-mailman.1511030.1703541 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqa6-0004q6-UF; Wed, 02 Dec 2026 20:05:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511030.1703541; Wed, 02 Dec 2026 20:05:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqa6-0004pz-Qx; Wed, 02 Dec 2026 20:05:34 +0000
Received: by outflank-mailman (input) for mailman id 1511030;
 Wed, 02 Dec 2026 20:05:34 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xYqa6-0004pt-3H
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 20:05:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYqa5-00CSW6-0h
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 21:05:33 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b107a05-e002-0a2a0a5209dd-0a2a4504bd06-10
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 21:05:32 +0100
Received: from [136.175.108.209] (helo=mail-108-mta209.mxroute.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b107a0a-b57f-0a2a45040019-88af6cd1aa47-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 21:05:32 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta209.mxroute.com (ZoneMTA) with ESMTPSA id
 1a2385cae2a000d084.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 20:05:27 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: 2b8b055219a24c7793144c0d85721be1b53c0bce6b94
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=bj6N+XwfKZtgLKoyoPNkoAHu9pKg9SD0lgqha7+edCc=; b=gCfCqgFKlJs8I4Fl56gOH2Cif8
	luoy7DYm6n0pZieJuddDyt3eW7ZUOxeCu7KYm2SeiVAlL+Uh4nmgy1SiT0SFFRMyq2IvhHf+cm3Gg
	OUIBy283HBKDaliB2QudJfyPymgMOeLAQ2KB3ofJE8sPdsH9d0Wkt8vC8T/9YtLwfGDkmywbCUekS
	6n7PvL0odFd1tc4DhXXFOImQ0M4935yixSFW/T+T1uFHw/yRbNlkAZQygQcyl/ol1LYsC8Pj5LAeP
	GVYANXgV4g90lroMh46TleENCzLliPnqVVPF6bsBROzr1subchN0MsSlUVPIzZ9NOf5+knpgr4mJ4
	YaN1AN/Q==;
Message-ID: <5bb9f584-b31c-49a2-a2e6-4178a8fcf37c@apertussolutions.com>
Date: Wed, 2 Dec 2026 15:05:18 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 11/14] XSM: convert remaining event channel hooks
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <ada7e383-560a-4168-8d39-b6622ab804d7@suse.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <ada7e383-560a-4168-8d39-b6622ab804d7@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-ebf023/1796241932-C14D3B50-B8E422A4/0/0
X-purgate-type: clean
X-purgate-size: 528
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/17/26 4:56 AM, Jan Beulich wrote:
> Make them follow the standard scheme, i.e. taking xsm_default_t as first
> argument at call sites. This way they can be covered by the recently
> introduced hook machinery.
> 
> While there, uniformly convert struct evtchn chn[] notation to pointer
> form, as the (nicer) array representation is harder to make usable with
> the hooks.h logic.
> 
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> v2: New.
> 
Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>

