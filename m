Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01495606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cO+zscCb
Received: from list by lists.xenproject.org with outflank-mailman.1546233.1721202 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGcU-0002AM-MO; Wed, 23 Dec 2026 07:18:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546233.1721202; Wed, 23 Dec 2026 07:18:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGcU-0002AB-GL; Wed, 23 Dec 2026 07:18:42 +0000
Received: by outflank-mailman (input) for mailman id 1546233;
 Wed, 23 Dec 2026 07:18:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xuanqiang.luo@linux.dev>) id 1xgGcS-0002A5-L1
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 07:18:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgGcS-00BWqC-1V
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:18:40 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xuanqiang.luo@linux.dev>)
 id 6b2b75cb-e002-0a2a0a5209dd-0a2a4502d746-14
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:18:39 +0100
Received: from [91.218.175.218] (helo=mta0.migadu.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xuanqiang.luo@linux.dev>)
 id 6b2b75cf-4900-0a2a45020019-5bdaafdaa156-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:18:39 +0100
Received: by smtp.migadu.com with ESMTPS id 0c54d3a56e8c49c4;
 Wed, 23 Dec 2026 07:18:38 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=key1 header.d=linux.dev header.i="@linux.dev" header.h="From:To:Subject:Date:Message-ID:MIME-Version:Content-Type"
X-Envelope-To: xen-devel@lists.xenproject.org
DKIM-Signature: a=rsa-sha256; bh=go2MTwSQCNYyKaKRczF1797uSFJEFvfskrtsNr18Yik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010319; v=1; x=1798615119;
 b=cO+zscCbT6axtfjqx+dasXl5saE7GZE4w2XzTrhugAoNezMFxO7NkeZMuvuhz1FTAcLiQKIF
 0lLDS911Y8Ex7H037xtz3yDXclvJhqEK7d7qALfRBCSJz9zso18jcRhNdhIFQW/cn1Gpq+v8mt9
 l6MNZOOzci5NEwm/huld1tzU=
X-Envelope-To: xen-devel@lists.xenproject.org
X-Mizu-Trace-ID: 0c54d3a56e8c49c4
X-Migadu-Flow: FLOW_OUT
Message-ID: <4a25e8be-0e3e-408e-b581-841431e33011@linux.dev>
Date: Wed, 23 Dec 2026 16:18:31 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 0/2] net: bound IPv6 checksum extension-header
 walks
To: Shawn Shao <shawnq1@163.com>, netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com, luoxuanqiang@kylinos.cn,
 xen-devel@lists.xenproject.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
References: <20261223070348.728093-1-shawnq1@163.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261223070348.728093-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1798010319-F07856C6-9B0215A6/0/0
X-purgate-type: clean
X-purgate-size: 979
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/23 at 16:03 Shawn Shao wrote:
> A Xen guest TX packet with checksum setup reaches
> skb_checksum_setup_ipv6() before receive-side IPv6 parsing applies its
> extension-header limit. Bound this walk and add KUnit coverage for the exact
> limit, one over the limit, and a long nonlinear packet.
> 
> Patch 1 keeps the existing -EPROTO failure path and removes the redundant
> done || condition requested in review. Patch 2 retains the KUnit tests for
> the 12/13-header boundary and the nonlinear case.
> 
> A code review identified the unbounded checksum walk. UML net_core KUnit
> runs the production helper directly and passed all 22 cases.
> 
> Tested: UML net_core KUnit passed all 22 tests, including the new limit and nonlinear-skb cases.
> 

Looks like our emails crossed on v2, so please check my replies on v2
as well and wait 24h+ before posting v4:

https://docs.kernel.org/process/maintainer-netdev.html#resending-after-review

Thanks!

