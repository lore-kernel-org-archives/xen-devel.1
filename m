Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C1C606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=GPyqjMdE
Received: from list by lists.xenproject.org with outflank-mailman.1541971.1718636 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeuW8-0002Zn-SX; Sat, 19 Dec 2026 13:30:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541971.1718636; Sat, 19 Dec 2026 13:30:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeuW8-0002Ze-P1; Sat, 19 Dec 2026 13:30:32 +0000
Received: by outflank-mailman (input) for mailman id 1541971;
 Sat, 19 Dec 2026 13:30:31 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xeuW7-0002ZY-HH
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 13:30:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeuW6-00CpUh-M0
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 14:30:30 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b2686f5-e002-0a2a0a5209dd-0a2a450adb14-4
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 14:30:30 +0100
Received: from [136.175.108.1] (helo=mail-108-mta1.mxroute.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b2686f4-f2d2-0a2a450a0019-88af6c01ab0f-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 14:30:30 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta1.mxroute.com (ZoneMTA) with ESMTPSA id 1a28e7f17f6000b42b.006
 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 19 Dec 2026 13:30:23 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: 684a5aef320c56f10ea93e1459db17b178b0264b6935
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=ytBX7FaBgiH0rDIXeFeQqHsYFBuFhrmyX2eRkxGyORY=; b=GPyqjMdE+EhhXKYb70Zpg0XXrt
	1RydoxxHLgQf5ntKvzvK/4rhBIHkOxJi9MhtgF3Pd2GrHEBxfLpzwFz9avFttKNahjDXkygU9Knc0
	oxPtZ3gRFEq7KOHcJBcVJSMbqQXz/TriiviLVbMpXmUpMfh8ILmtBqB9oR6QXi76nDsI0d+r9oP0D
	mzJMsJCJ34icdk+JmXBxz47uUTCKdbaCYwmjOMA58f/mrnO1koCO7sB3mPO5qeDZZZZa14p1nzHPt
	8ZxsCLnqpNwMPZab2dZ7bfHV4+jfMuiPQfdcFJ0ocHdqThMTCblECUFHuyLeGawdgNItpLmX0//a5
	uLLbu7BQ==;
Message-ID: <6b5d5cee-c27e-4635-9083-5c836462ffdd@apertussolutions.com>
Date: Sat, 19 Dec 2026 08:30:14 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/14] XSM: convert remaining miscellaneous hooks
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
 <aac7d8fa-ef0d-4146-883f-deb9ec04a519@suse.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <aac7d8fa-ef0d-4146-883f-deb9ec04a519@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-4011c0/1797687030-538D5CFC-C6C06B09/0/0
X-purgate-type: clean
X-purgate-size: 680
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/17/26 4:58 AM, Jan Beulich wrote:
> Make the ones left also follow the standard scheme, i.e. taking
> xsm_default_t as first argument at call sites. This way they can be
> covered by the recently introduced hook machinery.
> 
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> Interestingly .show_irq_sid() is unused on Arm. Oddly there's no use of
> register_keyhandler() there at all. (IOW I think it would be wrong to make
> the hook x86-only.)

Perhaps you should start an alternate thread, if you haven't already, 
with Arm maintainers about their missing keyhandler?

> ---
> v2: New.
> 
Acked-by: Daniel P. Smith <dpsmith@apertussoluitons.com>

