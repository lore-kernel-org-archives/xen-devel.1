Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1441606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FxEy/88l
Received: from list by lists.xenproject.org with outflank-mailman.1539985.1717931 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeW0W-0000aV-3h; Fri, 18 Dec 2026 11:20:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539985.1717931; Fri, 18 Dec 2026 11:20:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeW0W-0000aO-16; Fri, 18 Dec 2026 11:20:16 +0000
Received: by outflank-mailman (input) for mailman id 1539985;
 Fri, 18 Dec 2026 11:15:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xuanqiang.luo@linux.dev>) id 1xeVvb-0006sr-5r
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 11:15:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeVvZ-00Bwf4-Om
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 12:15:09 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xuanqiang.luo@linux.dev>)
 id 6b2515b2-bab6-0a2a0a5309dd-0a2a4502a6f2-48
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:15:09 +0100
Received: from [91.218.175.5] (helo=mta0.migadu.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xuanqiang.luo@linux.dev>)
 id 6b2515bc-4900-0a2a45020019-5bdaaf05f94c-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:15:08 +0100
Received: by smtp.migadu.com with ESMTPS id ca1c6df9cc4c95fe;
 Fri, 18 Dec 2026 11:15:07 +0000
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
DKIM-Signature: a=rsa-sha256; bh=yfmtTJ59DhEiAd2J6/7q6VWx1MesN+CDhHYg8PzFnJA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797592508; v=1; x=1798197308;
 b=FxEy/88lcVcqHNQJKWMOU13GMxGlh5s4ARsTwIe5AD9rq+uCjVz1MNvXrClq4K3deYyPlOZU
 D7xTEAkBDGnSWtRF+/LRQ8rzSSPxPefQOS9HEx3MHzMkdprFojw2nv5XfYrtCZxASw0TpO2huzM
 3FGAI1nfRP/61yjCt5Ae6j3w=
X-Envelope-To: xen-devel@lists.xenproject.org
X-Mizu-Trace-ID: ca1c6df9cc4c95fe
X-Migadu-Flow: FLOW_OUT
Message-ID: <27d13cdd-191d-4832-95fb-1e02b14d5f53@linux.dev>
Date: Fri, 18 Dec 2026 20:14:57 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: bound IPv6 extension-header parsing in checksum
 setup
To: Shawn Shao <shawnq1@163.com>, netdev@vger.kernel.org
Cc: wei.liu@kernel.org, paul@xen.org, xen-devel@lists.xenproject.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org
References: <20261218074242.141103-1-shawnq1@163.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261218074242.141103-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1797592509-325946C6-9B1FA7CA/0/0
X-purgate-type: clean
X-purgate-size: 3239
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/18 at 16:42 Shawn Shao wrote:
> Code review found that Xen netback calls skb_checksum_setup() for a guest
> TX request marked XEN_NETTXF_csum_blank before passing it to
> netif_receive_skb(). The IPv6 helper walks the complete extension-header
> chain, unlike the receive-side IPv6 parser, which stops after
> IP6_MAX_EXT_HDRS_CNT headers.
> This lets a guest force unnecessary parsing work in netback for each packet.
> 
> A guest can submit a 65,514-byte Ethernet frame containing 8,184 eight-byte
> Destination Options headers. A KUnit test confirmed that the unmodified
> helper reaches the UDP header after scanning the whole chain.

14 + 40 + 8184 * 8 + 8 = 65534 bytes, not 65514.
On nonlinear skbs from xen-netback (XEN_NETBACK_TX_COPY_LEN = 128), this
also triggers thousands of __pskb_pull_tail() calls.

> Bound the walk to IP6_MAX_EXT_HDRS_CNT and return -EPROTO before processing
> an over-limit header. The 12-header control and long-chain KUnit tests pass
> with the fix. The KUnit test calls the helper directly; no live Xen
> guest/backend test or separate networking selftest was run.
> 
> KUnit reproducer, kernel config, and baseline/fixed logs:
> https://gist.github.com/shaos26/1515a6843dc587c0e96d9ce00574e3c5

Since you already have a KUnit test, please consider adding it to
net/core/net_test.c as a second patch in the series.

> Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> 
> ---
> 
>  net/core/skbuff.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..f01c4b31daaea 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -75,6 +75,7 @@
>  #include <net/gso.h>
>  #include <net/hotdata.h>
>  #include <net/ip6_checksum.h>
> +#include <net/ipv6.h>
>  #include <net/xfrm.h>
>  #include <net/mpls.h>
>  #include <net/mptcp.h>
> @@ -6085,6 +6086,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
>  	u8 nexthdr;
>  	unsigned int off;
>  	unsigned int len;
> +	int exthdr_cnt = 0;
>  	bool fragment;
>  	bool done;
>  	__sum16 *csum;
> @@ -6102,6 +6104,12 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
>  
>  	len = sizeof(struct ipv6hdr) + ntohs(ipv6_hdr(skb)->payload_len);
>  	while (off <= len && !done) {
> +		if (nexthdr != NEXTHDR_NONE && ipv6_ext_hdr(nexthdr) &&
> +		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT)) {
> +			err = -EPROTO;
> +			goto out;
> +		}
> +
>  		switch (nexthdr) {

ipv6_ext_hdr() is out-of-line, so this adds a function call on the fast path
for every normal IPv6 packet, even though the switch right below already
matches those exact five headers (and NEXTHDR_NONE is rejected later anyway).

Check the limit after the switch instead, like ip6_protocol_deliver_rcu()
does, reusing the existing !done -> -EPROTO path:

    while (off <= len) {
        switch (nexthdr) {
        ...
        default:
            done = true;
            break;
        }
        if (done || unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
            break;
    }

Thanks.

