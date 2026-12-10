Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D020606A68F
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=yKK37zQ7
Received: from list by lists.xenproject.org with outflank-mailman.1522623.1709756 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiao-0007Tz-J8; Thu, 10 Dec 2026 18:10:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522623.1709756; Thu, 10 Dec 2026 18:10:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbiao-0007Ts-FR; Thu, 10 Dec 2026 18:10:10 +0000
Received: by outflank-mailman (input) for mailman id 1522623;
 Thu, 10 Dec 2026 18:10:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xbiam-0007Tm-Vl
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:10:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbiam-00Dv2s-93
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 19:10:08 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1aeafb-2eae-0a2a0a5409dd-0a2a45058060-20
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:10:08 +0100
Received: from [136.175.108.251] (helo=mail-108-mta251.mxroute.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1aeafe-4cb1-0a2a45050019-88af6cfbafbb-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 19:10:07 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta251.mxroute.com (ZoneMTA) with ESMTPSA id
 1a26125f00b000d084.003 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 10 Dec 2026 18:10:05 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date"
X-Zone-Loop: 55f627edb8b300cd796bcb65f17bd8abf232b945929f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:To:Subject:MIME-Version:Date:Sender:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=R6P23BGbt/0yy39Ki8ligIee7VZdSjvuOjUue4OpBzQ=; b=yKK37zQ7g0mRTeSvBB/P3qrCjk
	Ru2mhNux/xioOrmkBBm2uqY4V7p5Iy7Ow8YZZ1Q5uzp6NGm66xweG8ZnO1Euz7XV88h3L5hvPJpcz
	H5f3v4raXYtv6ckoHDcvAZ5BwNlMugPx/cFv0Kn+CCqVw+E92iADZ3qApOdVkDEa5XnVGzxPxXTD4
	9B9cQL2etgkXU3+n4ArkuXV0auSeyLjiqmSC+L15XR4unQZAT4gLGODAm2JeG6wluPQnwKxnXIXY1
	Dt1fRKFwUcuqRBs/w9DCrNJzk/yV4txAh/aJRt8cupqFC9lOCUsB2cyrqCO114haqm3Tc3DD6n9aF
	/BJ/lJmA==;
Message-ID: <3084d288-3964-4fcf-ab02-8314fb914693@apertussolutions.com>
Date: Thu, 10 Dec 2026 13:09:59 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Xen 4.22.1: CONFIG_LIVEPATCH=n with CONFIG_XSM=y crash
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>,
 James Dingwall <james-xen@dingwall.me.uk>, xen-devel@lists.xenproject.org
References: <axHLiID9QfpHFKlS@dingwall.me.uk>
 <1796333333.8631fc262581453bbf619ec5b2062170.1a23dcf6b21000c7df@vates.tech>
 <24694473-dbab-4bc2-b7b6-c0452b1cb791@citrix.com>
 <60b2261b-abe9-4d01-8e22-639ebe14aead@gmail.com>
 <0748335b-3a95-4970-89a2-519781e4588c@citrix.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <0748335b-3a95-4970-89a2-519781e4588c@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-c201ff/1796926208-251182A1-A2132718/0/0
X-purgate-type: clean
X-purgate-size: 1745
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 1:03 PM, Andrew Cooper wrote:
> On 10/12/2026 6:01 pm, dpsmith.dev wrote:
>> On 12/3/26 4:50 PM, Andrew Cooper wrote:
>>>
>>>
>>> To explain this for more than the 5s I did to Teddy, I agree with
>>> Teddy's analysis that the "g" is probably the cause of this bug, with
>>> the compiler deciding to manifest it as "r".
>>>
>>> The reason why the constraint is here is to tell the compiler that this
>>> asm block references func.  This matters for optimisation when trying to
>>> figure out whether func ends up ultimately referenced or not.
>>>
>>> But in this case I'm pretty sure it provides no information beyond the
>>> [addr] "i" (&(func)) constraint, because that is a captured pointer
>>> which means func must be considered referenced too.  Hence why I think
>>> it's safe to delete the constraint.
>>>
>>> I am intrigued as to why your compiler tried to manifest the "g"
>>> constraint in a register, but it is a valid transformation of the asm()
>>> statement as given.
>> Just stumbled onto this looking for another thread, as I wasn't
>> copied. I ran into this with 4.21 and implemented a quick fix. AI
>> analysis claims this was an issue specifically for GCC15, which seems
>> plausible as I was in the middle of upreving OpenXT to build on new
>> distros and was not the only GCC15 issue I ran into.
>>
>> Will there be a bug fix coming that can be back-ported to 4.12?
> 
> https://xenbits.xen.org/gitweb/?p=xen.git;a=commitdiff;h=2bf7118ea80ad18452a3d56dec2a12204eedb98c
> 
> Current top of staging, as it happens.
> 
> The bug is latent before 4.21.  Prior to that, the macro was in a
> different header, but backporting shouldn't be hard.
> 
Perfect, thanks!

v/r,
dps

