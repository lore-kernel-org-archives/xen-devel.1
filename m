Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1928E606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNK/5l0g
Received: from list by lists.xenproject.org with outflank-mailman.1551243.1723115 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhj8D-0002Mw-UV; Sun, 27 Dec 2026 07:57:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551243.1723115; Sun, 27 Dec 2026 07:57:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhj8D-0002Mp-RN; Sun, 27 Dec 2026 07:57:29 +0000
Received: by outflank-mailman (input) for mailman id 1551243;
 Sun, 27 Dec 2026 07:57:28 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <netdev-bot+sashiko@kernel.org>) id 1xhj8C-0002Md-RS
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 07:57:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhj8B-001JlG-Lz
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 08:57:27 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <netdev-bot+sashiko@kernel.org>)
 id 6b30c4e7-e002-0a2a0a5209dd-0a2a4504dab2-0
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 08:57:27 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <netdev-bot+sashiko@kernel.org>)
 id 6b30c4e5-b57f-0a2a45040019-aceafc1fd4ac-3
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 08:57:27 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1A5EB40C5A;
 Sun, 27 Dec 2026 07:57:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619BF1F000DA;
 Sun, 27 Dec 2026 07:57:24 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Subject:From:To:Cc:Date:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798358245;
	bh=1fxE9lRFxMsP28gLrJDpQr5E2kGuc4o7r5vQD48eRlU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oNK/5l0gqWhbgncRTY3gOapcUhDcghfT1fW+wHr1TGPCpmXnX4q1qJG+EV2+ljo7C
	 Hinr4VBB2N3XP3WXZq/p6Orek6Cq26Hq4F2E2XbzKk2p41g6JpHRnugY7blG+EA3wN
	 IrPERygdLN+xIlPGJSPTAYyTE2D6+TLn3Ef7wS+BYoxgs4DpPe5OeISuaGC/K5Q+Yb
	 TKJr7cY+aH17+kudZuHJxovmudUnQEzJXcP5bFv/cKaALFsJVUujCh4pG7L1riCc4f
	 GJDwQRdjeilehf4xUwDGkcNyHlMaA5v7xp4N8L6h2C4Cov0v0e+NtiDb4ZLxB8eNPU
	 uQgWHcwJ5qJBQ==
Subject:
 Re: [PATCH net v3 1/2] net: bound IPv6 checksum extension-header walks
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: netdev@vger.kernel.org, chunjie.zhu@citrix.com, luoxuanqiang@kylinos.cn,
 xen-devel@lists.xenproject.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Sun, 27 Dec 2026 07:57:23 +0000
Message-ID: <179835824390.179043.6430140106524161429@kernel.org>
In-Reply-To: <20261223070357.728128-1-shawnq1@163.com>
References: <20261223070357.728128-1-shawnq1@163.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-purgate-ID: tlsNG-ebf023/1798358247-587C6B50-37C7D5D7/0/0
X-purgate-type: clean
X-purgate-size: 4638
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message presents the change to
  skb_checksum_setup_ipv6() (net/core/skbuff.c) as avoiding wasted pull…
- [Low] skb_checksum_setup_ipv6() (net/core/skbuff.c) checks the new
  limit after the switch has already processed the current header.

--

net: bound IPv6 checksum extension-header walks

This commit adds an extension header counter to skb_checksum_setup_ipv6()
and stops the walk once IP6_MAX_EXT_HDRS_CNT is exceeded. Chains that have
not reached a transport header by then are rejected through the existing
-EPROTO path.

> skb_checksum_setup_ipv6() follows extension headers until it finds a
> transport header, but does not apply the IPv6 extension-header count limit.
> Xen netback invokes this helper for guest TX checksum requests before the
> receive-side parser runs. A long nonlinear chain can therefore cause repeated
> pull-tail work before the request is rejected elsewhere.

[Severity: Low]
Is it accurate that these packets are always "rejected elsewhere"?

Before this patch, a CHECKSUM_PARTIAL or GSO IPv6 packet with 13 or more
extension headers followed by a valid TCP or UDP header could pass
skb_checksum_setup_ipv6() in net/core/skbuff.c. In
drivers/net/xen-netback/netback.c, xenvif_tx_submit() then handed it to
netif_receive_skb(), and it could be bridged or routed.

The forwarding path does not appear to reject such a chain. The only
extension header walk in ip6_forward() is in ip6_forward_proxy_check(), which
depends on proxy_ndp and does not drop over-limit chains.

With this patch the helper returns -EPROTO, and the packet is freed in the
driver:

drivers/net/xen-netback/netback.c:xenvif_tx_submit() {
    ...
		if (checksum_setup(queue, skb)) {
			netdev_dbg(queue->vif->dev,
				   "Can't setup checksum in net_tx_action\n");
    ...
			kfree_skb(skb);
			continue;
		}
    ...
}

The changelog also mentions only xen-netback. handle_incoming_queue() in
drivers/net/xen-netfront.c uses the same helper and gains the same drop,
counted in rx_errors:

drivers/net/xen-netfront.c:handle_incoming_queue() {
    ...
		if (checksum_setup(queue->info->netdev, skb)) {
			kfree_skb(skb);
			packets_dropped++;
			queue->info->netdev->stats.rx_errors++;
			continue;
		}
    ...
}

Could the commit message say that packets which were previously forwarded are
now dropped, and that xen-netfront is affected as well?

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c80..bbbd7e61712cc 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c

[ ... ]

> @@ -6476,6 +6477,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
>  			done = true;
>  			break;
>  		}
> +		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
> +			break;

[Severity: Low]
Should the 13th extension header be processed before the walk stops here?

The check in skb_checksum_setup_ipv6() (net/core/skbuff.c) runs after the
switch has already pulled, read and advanced past the current header. After
the 12th extension header, the test evaluates 11 >= 12 and the loop continues.

If the next header is also an extension header, it goes through
skb_maybe_pull_tail() and OPT_HDR() before the test evaluates 12 >= 12 and
breaks. On a nonlinear skb this can mean one more __pskb_pull_tail() for a
packet that is about to be rejected.

include/net/ipv6.h describes the constant as a limit on traversed headers:

/* Hard limit on traversed IPv6 extension headers */
#define IP6_MAX_EXT_HDRS_CNT		 12

and ipv6_skip_exthdr() checks the counter before reading each header:

net/ipv6/exthdrs_core.c:ipv6_skip_exthdr() {
    ...
		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
			return -1;
		hp = skb_header_pointer(skb, start, sizeof(_hdr), &_hdr);
    ...
}

The accept/reject threshold is still correct, so the effect is limited to one
extra header access per rejected packet.

Would it make sense to check the counter before each extension header is
pulled? A plain check at the top of the loop would wrongly reject a transport
header that directly follows 12 extension headers, so that case would still
need to be allowed.

>  	}
>  
>  	err = -EPROTO;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223070348.728093-1-shawnq1%40163.com

