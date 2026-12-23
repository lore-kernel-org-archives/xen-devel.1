Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC73606A695
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GavYbXhe
Received: from list by lists.xenproject.org with outflank-mailman.1546211.1721184 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGPf-0007Px-BY; Wed, 23 Dec 2026 07:05:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546211.1721184; Wed, 23 Dec 2026 07:05:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGPf-0007Po-68; Wed, 23 Dec 2026 07:05:27 +0000
Received: by outflank-mailman (input) for mailman id 1546211;
 Wed, 23 Dec 2026 07:05:26 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xuanqiang.luo@linux.dev>) id 1xgGPd-0007PO-C2
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 07:05:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgGPc-00BUJD-Lc
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:05:24 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xuanqiang.luo@linux.dev>)
 id 6b2b72a5-bab6-0a2a0a5309dd-0a2a4505e40c-40
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:05:24 +0100
Received: from [95.215.58.96] (helo=mta1.migadu.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xuanqiang.luo@linux.dev>)
 id 6b2b72b3-4cb1-0a2a45050019-5fd73a6065fb-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:05:23 +0100
Received: by smtp.migadu.com with ESMTPS id bbb6092d618d1236;
 Wed, 23 Dec 2026 07:05:22 +0000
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
DKIM-Signature: a=rsa-sha256; bh=WT6D70D4gu9JobxSZrc73/VVMFSkZ8SS6THvOwXaCE8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798009523; v=1; x=1798614323;
 b=GavYbXhenKMF/UVJbdZ+F1Lkt24LxtW2BvS63BOjed1PMInu4XmpUJ1Y5mtna1DM3IVYaNED
 FZZI/+4LiuZlKyxbDKq5yAnbtqSkQ0t0UQtLqzC/IrQa11HPfIV1kuLQMG6okC3DwGvpx/JxI6/
 fWJk1eHBWj55u13rFaEF4pfc=
X-Envelope-To: xen-devel@lists.xenproject.org
X-Mizu-Trace-ID: bbb6092d618d1236
X-Migadu-Flow: FLOW_OUT
Message-ID: <dd073389-30c8-45d3-bb2f-fbb3ad6218f8@linux.dev>
Date: Wed, 23 Dec 2026 16:05:13 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/2] net: bound IPv6 checksum extension-header
 walks
To: chunjie.zhu@citrix.com, Shawn Shao <shawnq1@163.com>
Cc: netdev@vger.kernel.org, Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
 Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>,
 xen-devel@lists.xenproject.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>
References: <20261222111553.216693-1-shawnq1@163.com>
 <20261222111553.216693-2-shawnq1@163.com>
 <20261223032608.121059-1-chunjie.zhu@citrix.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261223032608.121059-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1798009524-F70B22A1-28CDFE25/0/0
X-purgate-type: clean
X-purgate-size: 982
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/23 at 12:26 chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> On Tue, Dec 22, 2026 at 11:15:53AM +0000, Shawn Shao wrote:
>> @@ -6161,6 +6163,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
>>  			done = true;
>>  			break;
>>  		}
>> +		if (done || unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
>> +			break;
>>  	}
> 
> Nit: "done ||" is not needed. When done is true the while loop ends
> anyway, so
> 
> 	if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
> 		break;
> 
> is enough.

Right, checking done twice is unnecessary. I'd rather keep "done ||"
here to avoid touching exthdr_cnt on the common 0-exthdr fast path,
and drop "&& !done" from while() instead:

	while (off <= len) {

Shawn, for v3 please also CC the missing recipients flagged by NIPA
(daniel@iogearbox.net, idosch@nvidia.com, justin.iurman@gmail.com,
and almasrymina@google.com for patch 2).

Thanks!

