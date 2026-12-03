Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A658C606A32C
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=OD2ToqNU
Received: from list by lists.xenproject.org with outflank-mailman.1512662.1704639 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ8ve-0005i1-EB; Thu, 03 Dec 2026 15:41:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512662.1704639; Thu, 03 Dec 2026 15:41:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ8ve-0005hu-Ar; Thu, 03 Dec 2026 15:41:02 +0000
Received: by outflank-mailman (input) for mailman id 1512662;
 Thu, 03 Dec 2026 15:41:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xZ8vc-0005ho-Ib
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 15:41:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ8vb-00Cznb-Fv
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:40:59 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b118d87-2eae-0a2a0a5409dd-0a2a450a8530-10
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 16:40:59 +0100
Received: from [136.175.108.64] (helo=mail-108-mta64.mxroute.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b118d89-f2d2-0a2a450a0019-88af6c40ab25-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 16:40:58 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta64.mxroute.com (ZoneMTA) with ESMTPSA id 1a23c90d966000d084.006
 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 15:40:55 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: ef9abedefbbcb580701dc70d499fe6232996a76168ba
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=khYGiq3PfdHFPZdi0YVOJABM7RpCNsDhkIBbjhr31Ms=; b=OD2ToqNUjRJPZ2KiZ5uim5RdTP
	HMpoUw7gsycAZzanbHSmqVXvyWEkocWi7U8/MwpLQ8kPrI+kozyABcmvZ3YcJWVPJMQgxoVJmU22A
	4alcg5p3C6kKDB+xK0FwkTeFO34tRuvBn0XUFKDmjwIzR62QJpsBGX5/PkPK3nHoVcwdCYQXypWE6
	W2XYr5RmfCVsvxny8taR86NFOhWqzsl8TY8TSjq3P6E5HLRHumozTK4udrhfHyaDUjeDmmdEm3tWR
	lG1BF4PcAkX0fQDOWBTESjZkD9mnbOJEueNzYyVNhZiR5PtCsX7dNBgVaBDAY5G+Bk0GTQx7aCkNc
	dR549WrA==;
Message-ID: <1be7cfa3-b666-4fa7-a0f5-5dc2644255f1@apertussolutions.com>
Date: Thu, 3 Dec 2026 10:40:47 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/14] XSM: fold xsm_{,un}bind_pt_irq() hooks
To: Jan Beulich <jbeulich@suse.com>
Cc: Julien Grall <julien@xen.org>, Stefano Stabellini
 <sstabellini@kernel.org>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <51370c2d-89dd-4c82-9cc6-53a560d1c9ac@suse.com>
 <719f6b06-704e-41c5-8173-67eb125e8b4c@apertussolutions.com>
 <fe5dc771-2838-425f-8e98-18044d920147@suse.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <fe5dc771-2838-425f-8e98-18044d920147@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-4011c0/1796312459-51EC2CFC-E29CCE23/0/0
X-purgate-type: clean
X-purgate-size: 1456
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 2:49 AM, Jan Beulich wrote:
> On 02.12.2026 21:02, Daniel P. Smith wrote:
>> On 8/17/26 4:56 AM, Jan Beulich wrote:
>>> Like other resource management hooks they are mainly different in "add
>>> resource" vs "remove resource". Hence like in other cases a single hook
>>> can easily serve both purposes, with minor tweaking of
>>> flask_bind_pt_irq(). While adjusting that function, also defer the setting
>>> of "dperm", which is only needed in the "map" case.
>>>
>>> Rename hook and functions to fit xsm_{io{mem,port},{p,}irq}_mapping().
>>>
>>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>>> ---
>>> v2: Fix inverted part of conditional in flask_bind_pt_irq(). Rename hook,
>>>       functions, and new parameter.
>> Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>
> 
> Thanks for the acks thus far, yet this one is a duplicate (as the list
> archives also show [1], so it's not just a mail program anomaly here).
> Was this possibly meant for another patch?

Your welcome.

Apologies for the noise. I recently had to move mail providers for 
customer compliance requirements. During that move this thread was lost 
(or placed somewhere search cannot seem to find). I used b4 to pull the 
mbox for the thread, and replied to the ones where there was either not 
an Ack, stopping at 12 as I have some small concerns I need to convince 
myself are either legitimate or not before I reply.

v/r,
dps

