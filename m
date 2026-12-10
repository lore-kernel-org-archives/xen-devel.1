Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CE1606A33E
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=xU9IxYSC
Received: from list by lists.xenproject.org with outflank-mailman.1522657.1709773 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbij7-0000ET-Kq; Thu, 10 Dec 2026 18:18:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522657.1709773; Thu, 10 Dec 2026 18:18:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbij7-0000EC-HS; Thu, 10 Dec 2026 18:18:45 +0000
Received: by outflank-mailman (input) for mailman id 1522657;
 Thu, 10 Dec 2026 18:18:44 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xbij6-0000E6-9n
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:18:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbij5-006jp7-Ms
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 19:18:43 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1aecde-e002-0a2a0a5209dd-0a2a4505a2fc-32
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:18:43 +0100
Received: from [136.175.108.38] (helo=mail-108-mta38.mxroute.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1aed02-4cb1-0a2a45050019-88af6c268ab3-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:18:43 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta38.mxroute.com (ZoneMTA) with ESMTPSA id 1a2612dbda8000d084.004
 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 10 Dec 2026 18:18:37 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: 8a243819588f7a73ce99ad8cd589b53b3e0ceb130f41
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=mqGEbKyVjBRS4hlFi+eIVEGOKLxR0gYgGl8ltzGZBIU=; b=xU9IxYSCoDQyk+SxHU9JquZw7T
	2Q6O/yUudSmX+90/Goajf+ibP6wEsqiCWBZr68BFFnsVzvcuPMGv4QwT9OaCiaHrv/QP9p+UIt8IR
	pKxMJzar/B8i/ojrsv/awgpyj/sggyNxydYdkAaGMRgf+Eb/KyRy/VS5vV7om6OeB5aBMEWSvZjRw
	0+LyCCAIcMzqfZOAb0MXWq6zBtKjRqcmAGGdn3j2kyuGWEpS/XhYcLlcHDYHO3MZcWSPKIYEA5abf
	hBhPR2+I1+E85sgHZQ0tLgNLgEjtV2ZU1c4afLVLCnq4KTKoC4H03iylm6QnkHnXrOd76bAiAk26z
	ZHx8cAHA==;
Message-ID: <2c00f84a-c7fa-4851-a61e-8bbc1470406a@apertussolutions.com>
Date: Thu, 10 Dec 2026 13:18:30 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/14] XSM: convert remaining domain-related hooks
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <d8d26338-810c-473d-91c5-0202b6dcac76@suse.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <d8d26338-810c-473d-91c5-0202b6dcac76@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-c201ff/1796926723-2551A2A1-98F94ED5/0/0
X-purgate-type: clean
X-purgate-size: 525
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/17/26 4:57 AM, Jan Beulich wrote:
> Make them follow the standard scheme, i.e. taking xsm_default_t as first
> argument at call sites. This way they can be covered by the recently
> introduced hook machinery.
>
> While there,
> - rename flask_domain_{alloc,free}_security() to fit the corresponding
>    hook names,
> - add const to .security_domaininfo()'s first parameter.
>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> v2: New.


Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>


