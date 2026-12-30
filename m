Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAA6606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W4dKiUfb
Received: from list by lists.xenproject.org with outflank-mailman.1552807.1724284 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizMe-0007bs-QD; Wed, 30 Dec 2026 19:29:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552807.1724284; Wed, 30 Dec 2026 19:29:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizMe-0007a0-M8; Wed, 30 Dec 2026 19:29:36 +0000
Received: by outflank-mailman (input) for mailman id 1552807;
 Wed, 30 Dec 2026 19:22:00 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <31Vk1awcKCb40mppiqfksskpi.gsq1ir-hizippmwxw.1irtvsnigx.svk@flex--willemb.bounces.google.com>)
 id 1xizFH-0006Rz-Vi
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 19:22:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizFH-00Dx5w-53
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:21:59 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <31Vk1awcKCb40mppiqfksskpi.gsq1ir-hizippmwxw.1irtvsnigx.svk@flex--willemb.bounces.google.com>)
 id 6b3559a7-2eae-0a2a0a5409dd-0a2a450aa7fa-38
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:21:59 +0100
Received: from [209.85.222.198] (helo=mail-qk1-f198.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <31Vk1awcKCb40mppiqfksskpi.gsq1ir-hizippmwxw.1irtvsnigx.svk@flex--willemb.bounces.google.com>)
 id 6b3559d6-f2d2-0a2a450a0019-d155dec6dc77-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:21:58 +0100
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-954738da39bso985332985a.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:21:58 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=google.com header.i="@google.com" header.h="Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:In-Reply-To:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798658517; x=1799263317; darn=lists.xenproject.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SO+qSqmla8nVNbDZdmrCyxVMRQOUq03XRHgImoxOIPU=;
        b=W4dKiUfbmzH3UsQFeFliod1ypBkyfLGVisrcKYQf44Y2hrzS+OuPyyyGaH/3M3MdGd
         QyWDRrpSoS5Zf9776gMvMrRXGfXQzdXuk0ifFTXNBI45fmM2Kj1s+D9yjYYY9CKnT29W
         5FbjaPZBB2RBqvP+2z0M4luFfwHBc2jopP0yRMwr5DuL+dk2KfqJXQrN5T87wn0SMTfZ
         IgfUybl2uPPas7X2ZZEDelXG85vxYDojdwDDiZEbjcBHzUysKYvZeNh0zVdBEnif6gVE
         rs0pf+g37CddrEA9Gy47hKLWKVHDWSmyLnzZHyE5KpmYA5DZTuIHl83F/6MLGieeaWBl
         82iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658517; x=1799263317;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SO+qSqmla8nVNbDZdmrCyxVMRQOUq03XRHgImoxOIPU=;
        b=pCV3WAcwE2xUCBJXD83NYDJiBpdZ8ew2ak4gMQB71qDIYCvsLxHptQcEYl7QH8qAPx
         77xN31OSMCImh/rfIb+icQx08JMcsaKxoniZKoBhjvEJ3lvfP6IEyv4HBcJDLNhrroo4
         zT5JBVK9JRYAeLmmz2C/x34ZTsXEWX1ojDz60aiKDrP0zhpmJOIVfOs87i03i08StBKp
         KNWDZwV0rhmPZeaWL6KQToJ71SQmuV0a5c3ISpM/OHBPOgDc/vl/sjeBFK702H4oG8Hh
         fWq9KWcwhxEBTAvfmrB31jcCuoBpolXa+dBkQmyVRomc9pcLUbJOXUsBh/XOiXsSC7Sh
         Mbww==
X-Forwarded-Encrypted: i=1; AL+hErFrJQliE9FSgzrL3MCsGne18K6Uf0vjxxfNmHjwtgKoaycLj94SHQU4rArpF0nU0OMEXy9BUiSaWTI=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGMfcy1H4Js8gn2jLnWqOtGlbBPrrhm7JOE0jvEE4vHOMnpK7Se
	GvWcJmO4YN1kDzaQ3km2D33JIjNgL0DqNolwX07wb0+vAtQwRqnaCknClLRNbhPV9dAPyYL5JaV
	suezlXwrfXg==
X-Received: from qkbj25.prod.google.com ([2002:a05:620a:5239:b0:949:75e8:9e97])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2946:b0:951:66e2:4ab5
 with SMTP id af79cd13be357-9562983ebf7mr5109702385a.3.1798658517212; Wed, 30
 Dec 2026 11:21:57 -0800 (PST)
Date: Wed, 30 Dec 2026 14:21:56 -0500
In-Reply-To: <20261225103923.2552814-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261225103923.2552814-1-shawnq1@163.com>
Message-ID: <willemb.21610c70be538@google.com>
Subject: Re: [PATCH net v4 2/2] net: test IPv6 checksum extension-header limit
From: Willem de Bruijn <willemb@google.com>
To: Shawn Shao <shawnq1@163.com>, netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com, xuanqiang.luo@linux.dev, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, xen-devel@lists.xenproject.org, daniel@iogearbox.net, 
	idosch@nvidia.com, justin.iurman@gmail.com, almasrymina@google.com
Content-Type: text/plain; charset="utf-8"
X-purgate-ID: tlsNG-4011c0/1798658519-5A3DCCFC-4158BEF9/0/0
X-purgate-type: clean
X-purgate-size: 6109
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shawn Shao wrote:
> Add KUnit coverage for skb_checksum_setup_ipv6() at the configured
> 12-header limit, one header beyond it, and a long nonlinear IPv6 chain.
> Check that the long skb remains nonlinear and that skb_headlen() stays
> bounded after the helper rejects the chain.
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Changes in v4:
> - Include the Ethernet header in the generated frame and check the exact
>   65,534-byte frame size.
> - Remove the CONFIG_IPV6 guards and assert that skb_headlen() stays bounded.
> 
> Tested: UML net_core KUnit passed all 33 tests.
> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 80b41a2b6d7f8..47669cca7f1ac 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -4,8 +4,136 @@
>  
>  /* GSO */
>  
> +#include <linux/highmem.h>
> +#include <linux/if_ether.h>
> +#include <linux/ipv6.h>
>  #include <linux/skbuff.h>
> +#include <linux/slab.h>
> +#include <linux/udp.h>
>  #include <net/gso.h>
> +#include <net/ipv6.h>
> +
> +#define NET_TEST_IPV6_EXT_HDR_LEN 8
> +
> +static struct sk_buff *net_test_ipv6_checksum_skb(unsigned int nr_ext,
> +						  unsigned int linear_len)
> +{
> +	struct ipv6_opt_hdr *exthdr;
> +	struct ipv6hdr *ip6h;
> +	struct ethhdr *eth;
> +	struct sk_buff *skb;
> +	struct udphdr *uh;
> +	unsigned int net_len, frame_len, off, frag_nr = 0;
> +	u8 *packet;
> +
> +	net_len = sizeof(*ip6h) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
> +		  sizeof(*uh);
> +	frame_len = ETH_HLEN + net_len;
> +	if (linear_len > frame_len || linear_len < ETH_HLEN + sizeof(*ip6h))
> +		return NULL;
> +
> +	packet = kvzalloc(frame_len, GFP_KERNEL);
> +	if (!packet)
> +		return NULL;
> +
> +	eth = (struct ethhdr *)packet;
> +	eth->h_proto = htons(ETH_P_IPV6);
> +	ip6h = (struct ipv6hdr *)(packet + ETH_HLEN);
> +	ip6h->version = 6;
> +	ip6h->payload_len = htons(net_len - sizeof(*ip6h));
> +	ip6h->nexthdr = nr_ext ? NEXTHDR_DEST : IPPROTO_UDP;
> +	for (off = 0; off < nr_ext; off++) {
> +		exthdr = (struct ipv6_opt_hdr *)(packet + ETH_HLEN +
> +						 sizeof(*ip6h) +
> +						 off * NET_TEST_IPV6_EXT_HDR_LEN);
> +		exthdr->nexthdr = off + 1 == nr_ext ? IPPROTO_UDP : NEXTHDR_DEST;
> +	}
> +
> +	uh = (struct udphdr *)(packet + frame_len - sizeof(*uh));
> +	uh->len = htons(sizeof(*uh));
> +
> +	skb = alloc_skb(linear_len, GFP_KERNEL);
> +	if (!skb)
> +		goto out_free_packet;
> +
> +	skb_put_data(skb, packet, linear_len);
> +	for (off = linear_len; off < frame_len; ) {
> +		unsigned int frag_len = min_t(unsigned int, PAGE_SIZE,
> +					      frame_len - off);
> +		struct page *page = alloc_page(GFP_KERNEL);
> +		void *addr;
> +
> +		if (!page)
> +			goto out_free_skb;
> +		addr = kmap_local_page(page);
> +		memcpy(addr, packet + off, frag_len);
> +		kunmap_local(addr);

This is all more complex than needed

The frame can be allocated without optional fallback to vmalloc.

As a matter of fact, the frame does not need to be allocated at all,
as the skb linear and frags are allocated and can be filled in
directly.

The page allocation can just use alloc_page(GFP_KERNEL | __GFP_ZERO),
at which point page_address() is safe to use

> +		skb_add_rx_frag(skb, frag_nr++, page, 0, frag_len, PAGE_SIZE);
> +		off += frag_len;
> +	}
> +
> +	skb_pull(skb, ETH_HLEN);
> +	skb_reset_network_header(skb);
> +	skb->protocol = htons(ETH_P_IPV6);
> +	kvfree(packet);
> +	return skb;
> +
> +out_free_skb:
> +	kfree_skb(skb);
> +out_free_packet:
> +	kvfree(packet);
> +	return NULL;
> +}
> +
> +static void skb_checksum_setup_ipv6_ext_hdr_limit_test(struct kunit *test)
> +{
> +	struct sk_buff *skb;
> +	unsigned int len;
> +	int err;
> +
> +	len = sizeof(struct ipv6hdr) +
> +	      IP6_MAX_EXT_HDRS_CNT * NET_TEST_IPV6_EXT_HDR_LEN +
> +	      sizeof(struct udphdr);
> +	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT,
> +					 ETH_HLEN + len);
> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	err = skb_checksum_setup(skb, false);
> +	KUNIT_EXPECT_EQ(test, err, 0);
> +	KUNIT_EXPECT_EQ(test, skb_transport_offset(skb),
> +			len - sizeof(struct udphdr));
> +	kfree_skb(skb);
> +
> +	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT + 1,
> +					 ETH_HLEN + len +
> +					 NET_TEST_IPV6_EXT_HDR_LEN);

Please split this into two tests: one at the boundary condition,
and one 1 beyond it.

> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	err = skb_checksum_setup(skb, false);
> +	KUNIT_EXPECT_EQ(test, err, -EPROTO);
> +	kfree_skb(skb);
> +}
> +
> +static void skb_checksum_setup_ipv6_long_nonlinear_test(struct kunit *test)
> +{
> +	const unsigned int nr_ext = 8184;
> +	const unsigned int frame_len = ETH_HLEN + sizeof(struct ipv6hdr) +
> +			nr_ext * NET_TEST_IPV6_EXT_HDR_LEN + sizeof(struct udphdr);
> +	const unsigned int linear_len = ETH_HLEN + sizeof(struct ipv6hdr);
> +	struct sk_buff *skb;
> +	unsigned int linear_limit;
> +
> +	KUNIT_ASSERT_EQ(test, frame_len, 65534U);
> +	skb = net_test_ipv6_checksum_skb(nr_ext, linear_len);
> +	KUNIT_ASSERT_NOT_NULL(test, skb);
> +	KUNIT_EXPECT_EQ(test, skb->len, frame_len - ETH_HLEN);
> +	KUNIT_EXPECT_TRUE(test, skb_is_nonlinear(skb));
> +	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
> +	linear_limit = sizeof(struct ipv6hdr) +
> +		       (IP6_MAX_EXT_HDRS_CNT + 1) *
> +		       NET_TEST_IPV6_EXT_HDR_LEN +
> +		       sizeof(struct ipv6_opt_hdr);
> +	KUNIT_EXPECT_LE(test, skb_headlen(skb), linear_limit);
> +	kfree_skb(skb);
> +}
>  
>  static const char hdr[] = "abcdefgh";
>  #define GSO_TEST_SIZE 1000
> @@ -1930,6 +2058,8 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
>  
>  static struct kunit_case net_test_cases[] = {
>  	KUNIT_CASE(alloc_skb_with_frags_test_tail),
> +	KUNIT_CASE(skb_checksum_setup_ipv6_ext_hdr_limit_test),
> +	KUNIT_CASE(skb_checksum_setup_ipv6_long_nonlinear_test),
>  	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
>  	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
>  			 ip_tunnel_flags_test_gen_params),
> 



