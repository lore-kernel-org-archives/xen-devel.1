Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D875606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=baZuAnro
Received: from list by lists.xenproject.org with outflank-mailman.1546216.1721191 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGS9-0008MU-Ma; Wed, 23 Dec 2026 07:08:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546216.1721191; Wed, 23 Dec 2026 07:08:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGS9-0008MN-Im; Wed, 23 Dec 2026 07:08:01 +0000
Received: by outflank-mailman (input) for mailman id 1546216;
 Wed, 23 Dec 2026 07:08:00 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xuanqiang.luo@linux.dev>) id 1xgGS8-0008MH-Nx
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 07:08:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgGS8-009uEL-3b
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:08:00 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xuanqiang.luo@linux.dev>)
 id 6b2b733a-2eae-0a2a0a5409dd-0a2a4509a384-6
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:08:00 +0100
Received: from [95.215.58.130] (helo=mta1.migadu.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xuanqiang.luo@linux.dev>)
 id 6b2b734f-be1a-0a2a45090019-5fd73a82463c-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:07:59 +0100
Received: by smtp.migadu.com with ESMTPS id 55a87a65bdf14982;
 Wed, 23 Dec 2026 07:07:59 +0000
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
DKIM-Signature: a=rsa-sha256; bh=naPsR3VRo1WiYL64i90v8NvAiHak8HQoSU0sGQ5XZhs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798009679; v=1; x=1798614479;
 b=baZuAnroc9VhnRQa2dhpLpqQEPmNXXt2In9/vJhaKxX7dM9jgMLXelEXLsExwFrJIKjtagny
 ow0SoPvKAk+BsM4hSHSp3cjtC0pjDn8CtoQeqrZku0BeunVwHYBFGatmsVlrnkbJyIxIucVBeVd
 VYaApb0tmLMxiHDmFzBirCiI=
X-Envelope-To: xen-devel@lists.xenproject.org
X-Mizu-Trace-ID: 55a87a65bdf14982
X-Migadu-Flow: FLOW_OUT
Message-ID: <42a6a1ca-5188-4042-8a76-158156980d30@linux.dev>
Date: Wed, 23 Dec 2026 16:07:50 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 2/2] net: add KUnit tests for IPv6 checksum header
 limit
To: shaos <shawnq1@163.com>, netdev@vger.kernel.org
Cc: Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Wei Liu <wei.liu@kernel.org>,
 Paul Durrant <paul@xen.org>, xen-devel@lists.xenproject.org,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
References: <20261222111553.216693-1-shawnq1@163.com>
 <20261222111608.216721-1-shawnq1@163.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261222111608.216721-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1798009679-3ACDF034-EE7CEAD9/0/0
X-purgate-type: clean
X-purgate-size: 2258
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/22 at 20:16 shaos wrote:
> From: Shawn Shao <shawnq1@163.com>
> 
> Add KUnit coverage for skb_checksum_setup() with IPv6 extension-header
> chains. Cover the configured limit, a chain one header over the limit,
> and a long nonlinear skb with 8,184 Destination Options headers.
> 
> The longest IPv6 packet is 65,520 bytes before its Ethernet header and
> 65,534 bytes as an Ethernet frame, within Xen's 65,535-byte TX limit.
> 
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Tested: UML net_core KUnit passed all 22 cases, including both new tests.
> 
>  net/core/net_test.c |  119 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 119 insertions(+)
> 
> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 47f5dc0fa5cf6..ee9bfc25ce78d 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -4,9 +4,124 @@
>  
>  /* GSO */
>  
> +#include <linux/ipv6.h>
>  #include <linux/skbuff.h>
> +#include <linux/udp.h>
> +#include <linux/vmalloc.h>

Not needed, kvzalloc()/kvfree() come from <linux/slab.h> (via skbuff.h).

> +#include <net/ipv6.h>
>  #include <net/gso.h>
>  
> +#if IS_ENABLED(CONFIG_IPV6)

Is this #if needed? skb_checksum_setup_ipv6() and IP6_MAX_EXT_HDRS_CNT
are built unconditionally even with CONFIG_IPV6=n.

> +#define NET_TEST_IPV6_EXT_HDR_LEN 8
> +

[...]

> +static void skb_checksum_setup_ipv6_long_nonlinear_test(struct kunit *test)
> +{
> +	const unsigned int nr_ext = 8184;
> +	unsigned int len;
> +	struct sk_buff *skb;
> +
> +	len = sizeof(struct ipv6hdr) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
> +	      sizeof(struct udphdr);
> +	skb = net_test_ipv6_checksum_skb(nr_ext, 128);
> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	KUNIT_EXPECT_EQ(test, skb->len, len);
> +	KUNIT_EXPECT_TRUE(test, skb_is_nonlinear(skb));
> +	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
> +	kfree_skb(skb);

Consider also checking skb_headlen(skb) after skb_checksum_setup()
(e.g. <= sizeof(struct ipv6hdr) + (IP6_MAX_EXT_HDRS_CNT + 1) *
NET_TEST_IPV6_EXT_HDR_LEN) to verify the walk stopped early without
linearizing the 64KB chain.

Also please wrap the three >80-column lines flagged by checkpatch.

Thanks!

