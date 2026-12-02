Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBE0606A681
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=iiF1urua
Received: from list by lists.xenproject.org with outflank-mailman.1510996.1703506 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqJG-00006Y-To; Wed, 02 Dec 2026 19:48:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510996.1703506; Wed, 02 Dec 2026 19:48:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqJG-00006P-Np; Wed, 02 Dec 2026 19:48:10 +0000
Received: by outflank-mailman (input) for mailman id 1510996;
 Wed, 02 Dec 2026 19:48:09 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xYqJF-00006H-1E
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 19:48:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYqJD-00CVd5-UZ
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 20:48:07 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1075e8-bab6-0a2a0a5309dd-0a2a4501b982-16
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 20:48:07 +0100
Received: from [136.175.108.58] (helo=mail-108-mta58.mxroute.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1075f6-5bcc-0a2a45010019-88af6c3aae8d-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 20:48:07 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta58.mxroute.com (ZoneMTA) with ESMTPSA id 1a2384cb650000d084.002
 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 19:48:01 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: 6b42898e039aecb597c1983d5b32c55fb74c894fac87
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=roxQULCaIyiX+dr0XPeEQumTnyYE0V9pBQ1Gh8Rae34=; b=iiF1uruaZ1Zq2Y9eAExszvB043
	m5axTI0Enw0nU/x2pm2wUdmdn6f3AvOKcVe6FNP+yPSeJC6PIwQ2vSERGKXJ70WFVn/PsSSfTzEtU
	3WP43itQfOkcmWcvvA9QhF4KO9zX7KtcZAc9uftfcU/SHUhinWkj4BCNR50UaWtVbMqDmQy7c+gBe
	+sbKBgmvmgYUj9MaG3KDeABPpE5V8WDqPheiKA/N89yUAWf2edzoFu3Rc5Ktqj9t5LhdwSUTg4Se3
	qFb8Fg14oA0eKhNLtEnR2evvG03A4ZtyfRmAWijmmeAdDWqLlgIMGQAxtDOqq451EAbzSc9SjbNp1
	u+LcAYFA==;
Message-ID: <dd46ae00-055a-4177-93a7-a2acef773d06@apertussolutions.com>
Date: Wed, 2 Dec 2026 14:47:53 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/14] x86: type-correct last parameter of
 map_domain_pirq()
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <3c118229-c591-4f5a-afe5-7a2e95fbbdac@suse.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <3c118229-c591-4f5a-afe5-7a2e95fbbdac@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-d62444/1796240887-BD6EE5FD-4F0CB66A/0/0
X-purgate-type: clean
X-purgate-size: 542
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/17/26 4:54 AM, Jan Beulich wrote:
> This was meant to allow for non-MSI data to be passed if necessary, but
> the way XSM/Flask uses the (propagated) argument that's not going to work
> anyway without further adjustments. As no secondary use has surfaced in
> many years, switch to using the correct type.
> 
> Leave XSM alone, as that'll be changed subsequently anyway (to then also
> no longer use plain void).
> 
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> 
Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>

