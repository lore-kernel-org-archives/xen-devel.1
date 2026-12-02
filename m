Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C62A606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=apertussolutions.com header.i=@apertussolutions.com header.a=rsa-sha256 header.s=x header.b=t9GyVt4c
Received: from list by lists.xenproject.org with outflank-mailman.1511005.1703515 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqMt-0001sQ-9X; Wed, 02 Dec 2026 19:51:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511005.1703515; Wed, 02 Dec 2026 19:51:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYqMt-0001sJ-64; Wed, 02 Dec 2026 19:51:55 +0000
Received: by outflank-mailman (input) for mailman id 1511005;
 Wed, 02 Dec 2026 19:51:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dpsmith@apertussolutions.com>) id 1xYqMs-0001sD-4n
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 19:51:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYqMr-00CWBI-HU
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 20:51:53 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1076bb-2eae-0a2a0a5409dd-0a2a4502b9a0-30
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 20:51:52 +0100
Received: from [136.175.108.49] (helo=mail-108-mta49.mxroute.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dpsmith@apertussolutions.com>)
 id 6b1076d6-4900-0a2a45020019-88af6c31a7d5-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 20:51:52 +0100
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta49.mxroute.com (ZoneMTA) with ESMTPSA id 1a23850345a000d084.002
 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 19:51:50 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=x header.d=apertussolutions.com header.i="@apertussolutions.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date"
X-Zone-Loop: 5d01f7d53b89b406f7d15be53a47ef35e19241828feb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=apertussolutions.com; s=x; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=f9YMsFcZo5BINLCwzobh1Cx8AeyS+ki8PgBMaHlMikc=; b=t9GyVt4c+M0qs035/T3BZu9fbW
	eFDUMc4qHzslnqIPv43oQun32PiriyzaRWDHVL5YmTFsNxaf6vAhfKanV/p2yGGoUZelrjr7hdwis
	40bd5sVi8cUyMiAXKd/vCSuVZklwSkXNMLafX6Vc+FsqQw+5B331KWJRrG/hiav/UnFae+sanVzSo
	h+OGXHf/JqFHmfueqizaK+wwo3dVULWxTlBH7swAdGOGX27zIx64TNURlH+9j7ET/kF2EZ+v0SeSd
	0JVQIGLGfpVV1/htJXeGZvf8RvTjYT/7cdjADlrMtCDGlB3ap0uQvL1LvpoTZWCSWLgjIL1YLKoq1
	rk1Q4Jeg==;
Message-ID: <39551443-4ead-4c4d-a879-97cb66669b40@apertussolutions.com>
Date: Wed, 2 Dec 2026 14:51:42 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/14] XSM: fold xsm_{,un}map_domain_irq() hooks
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <9fa10fe2-8bd6-4652-b3ff-0aa49005e411@suse.com>
Content-Language: en-US
From: "Daniel P. Smith" <dpsmith@apertussolutions.com>
In-Reply-To: <9fa10fe2-8bd6-4652-b3ff-0aa49005e411@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authenticated-Id: dpsmith@apertussolutions.com
X-purgate-ID: tlsNG-720697/1796241112-3399E6C6-62B77C94/0/0
X-purgate-type: clean
X-purgate-size: 707
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 8/17/26 4:55 AM, Jan Beulich wrote:
> Like other resource management hooks they are (now) mainly different in
> "add resource" vs "remove resource". Hence like in other cases a single
> hook can easily serve both purposes, with minor tweaking of
> flask_map_domain_irq(). While adjusting that function, also defer the
> setting of local variables only needed in the "map" case.
> 
> Rename hook and functions to fit xsm_{io{mem,port},pirq}_mapping().
> 
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> v2: Fix inverted part of conditional in flask_map_domain_irq(). Rename
>      hook, functions, and new parameter.
> 
Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>

