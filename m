Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1557D606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=NL2uprBR
Received: from list by lists.xenproject.org with outflank-mailman.1512651.1704628 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ8o3-0003tt-N3; Thu, 03 Dec 2026 15:33:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512651.1704628; Thu, 03 Dec 2026 15:33:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ8o3-0003tm-KP; Thu, 03 Dec 2026 15:33:11 +0000
Received: by outflank-mailman (input) for mailman id 1512651;
 Thu, 03 Dec 2026 15:33:10 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xZ8o1-0003tg-SJ
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 15:33:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ8o1-00CdUS-7D
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 16:33:09 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b118bad-e002-0a2a0a5209dd-0a2a4503d7da-32
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 16:33:08 +0100
Received: from [136.175.108.8] (helo=mail-108-mta8.mxroute.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b118bb2-fae8-0a2a45030019-88af6c08965f-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 16:33:08 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta8.mxroute.com (ZoneMTA) with ESMTPSA id 1a23c89a1e7000d084.002
 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 15:33:02 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: ef1507c54a183dccb6d8e7336ccdf15239df024b4b0b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=D/7x72oEPb8AL++SkLjP+GC8BxU38nOiSr/kSdqNNWA=; b=NL2uprBRMkyma5iSRyylBw201A
	Xlavh6QJudRVAHgokvd8U8dUY+iE1ACs/fEtdSREFNF1VVXkhjG0HVO/XvcnHzmxqkHV0XRWNzjE+
	VQwJ9bYUynRB5XMEFTqkFisA9/Dh4vgXgis/hfMUS1D02qLj5Ftyq0aefB8deegLMX1Rxk01Oof/o
	N7uFqLyhJYaYuWfL+/dnOn32CF22SmaJO25Xu5eKC3xbfEElgdThIfrutTSRn8uoeETjZsc+FOVwK
	/YyEZwYYHW14HRRBTy0rZ6B5j5zma6azIz0ZWdrHeZ/yOt4wJq/Oo02LuV+0IplW8Yi8w2gG9PHRK
	jOXRqKCA==;
Message-ID: <933ca8e0-0ed1-45c7-b769-cde287498e7f@apertussolutions.com>
Date: Thu, 3 Dec 2026 10:32:54 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/14] XSM: pass just SBDF to xsm_{,un}map_domain_irq()
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <f72a1f61-b258-4f7d-b61a-6ba04cb11207@suse.com>
 <0fd69dde-2e96-4710-ad1b-374cd9806b24@apertussolutions.com>
 <2e749ae2-6044-498f-944c-9f40760d26f1@suse.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <2e749ae2-6044-498f-944c-9f40760d26f1@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-33051d/1796311988-6EACC4E9-69038CE5/0/0
X-purgate-type: clean
X-purgate-size: 2063
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/3/26 2:43 AM, Jan Beulich wrote:
> On 02.12.2026 20:46, Daniel P. Smith wrote:
>> On 8/17/26 4:54 AM, Jan Beulich wrote:
>>> That's what Flask needs, and by unifying the hooks flask_map_domain_msi()
>>> can then also serve both flask_{,un}map_domain_irq().
>>>
>>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>>> Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>
>>> ---
>>> How come Arm doesn't use xsm_unmap_domain_irq()?
>>>
>>> --- a/xen/arch/x86/irq.c
>>> +++ b/xen/arch/x86/irq.c
>>> @@ -2214,7 +2214,7 @@ int map_domain_pirq(
>>>            return 0;
>>>        }
>>>    
>>> -    ret = xsm_map_domain_irq(XSM_HOOK, d, irq, msi);
>>> +    ret = xsm_map_domain_irq(XSM_HOOK, d, irq, msi ? &msi->sbdf : NULL);
>>>        if ( ret )
>>>        {
>>>            dprintk(XENLOG_G_ERR, "dom%d: could not permit access to irq %d mapping to pirq %d\n",
>>> @@ -2442,7 +2442,7 @@ int unmap_domain_pirq(struct domain *d,
>>>         */
>>>        if ( !d->is_dying )
>>>            ret = xsm_unmap_domain_irq(XSM_HOOK, d, irq,
>>> -                                   msi_desc ? msi_desc->dev : NULL);
>>> +                                   msi_desc ? &msi_desc->dev->sbdf : NULL);
>>
>> I know I acked this, and confirmed that action this morning, but I was
>> thinking about it further would it hurt to make this:
>>
>>
>> msi_desc && msi_desc->dev ? &msi_desc->dev->sbdf : NULL);
> 
> "hurt" as in what exactly? Yes, we could extend it, but doing so would
> effectively add dead code (in [at least] Misra's terms).
I am uncertain how the addition of a likely true condition to a test 
would create dead code. But in terms of MISRA, would accessing a pointer 
that could potentially be NULL not be a violation of Directive 4.1, 
minimize run-time failures which explicitly calls out checks for pointer 
dereferencing? Currently, only the top level pointer is checked with the 
assumption that any future code, as current code paths have been 
validated, will not result in dev being NULL.

v/r,
dps

