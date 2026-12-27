Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FC8606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9flMRY5
Received: from list by lists.xenproject.org with outflank-mailman.1551244.1723120 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhj8E-0002P2-5O; Sun, 27 Dec 2026 07:57:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551244.1723120; Sun, 27 Dec 2026 07:57:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhj8E-0002Or-17; Sun, 27 Dec 2026 07:57:30 +0000
Received: by outflank-mailman (input) for mailman id 1551244;
 Sun, 27 Dec 2026 07:57:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <netdev-bot+sashiko@kernel.org>) id 1xhj8D-0002Me-2F
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 07:57:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhj8C-001JlG-FR
 for xen-devel@lists.xenproject.org; Sun, 27 Dec 2026 08:57:28 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <netdev-bot+sashiko@kernel.org>)
 id 6b30c487-e002-0a2a0a5209dd-0a2a450bdeea-24
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 08:57:28 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <netdev-bot+sashiko@kernel.org>)
 id 6b30c4e7-c87a-0a2a450b0019-ac6904feaeae-3
 for <xen-devel@lists.xenproject.org>; Sun, 27 Dec 2026 08:57:28 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 672B560106;
 Sun, 27 Dec 2026 07:57:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C4B61F000D9;
 Sun, 27 Dec 2026 07:57:25 +0000 (UTC)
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
	s=k20260515; t=1798358246;
	bh=x3SIJrQ9BVKoI8tx5OIpTczKpP/I1IgZ8mXmC0B75VU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Y9flMRY56+2+2f+wW3xg+zs5pGBEZS9aRjTAHSgUAp1l/6egFJlQ7ijhMniUdauRO
	 /K0qnLfV42xBAF964TqvDw3lrX+NSgtpPfZ+G8JbooQ4VGqHah5pbVaV9gfho+PdFB
	 JQWuGu/9vAID/1p3r8HiGs6bApDY4kZmPE75An9FLQSZlQ4EK0AynTAZJ2W7PHU1L0
	 S4QSeWaFdJPOBJlBgKmg1avAUigq+djxGzsB5/7seAAw5d2ndG4DSsiIo+KHjX68Ek
	 tQ8TqRrSynk+FbATBVT0OMYJi2AP4+nKisA4aZfXT75HFF7QIIpnxQ/E6PKpD4X7Aw
	 S55PR3rgvUEWw==
Subject: Re: [PATCH net v3 2/2] net: test IPv6 checksum extension-header limit
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: netdev@vger.kernel.org, chunjie.zhu@citrix.com, luoxuanqiang@kylinos.cn,
 xen-devel@lists.xenproject.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
Date: Sun, 27 Dec 2026 07:57:25 +0000
Message-ID: <179835824515.179043.15174801624743744289@kernel.org>
In-Reply-To: <20261223070411.728165-1-shawnq1@163.com>
References: <20261223070411.728165-1-shawnq1@163.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-purgate-ID: tlsNG-42698a/1798358248-F776564D-1289E38B/0/0
X-purgate-type: clean
X-purgate-size: 6301
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says the test verifies that "a long
  nonlinear chain is rejected without walking the entire packet".
- [Low] The submission notes say "UML net_core KUnit passed all 22 tests,
  including the two new cases", but a full run of the net_core suite in…
- [Low] The commit message has no blank line between the last sentence of
  the body ("chain is rejected without walking the entire packet.") and…
- [Low] The helper net_test_ipv6_checksum_skb(), both new tests and their
  KUNIT_CASE entries in net/core/net_test.c are compiled only under…

--

net: test IPv6 checksum extension-header limit

This commit adds two KUnit cases to net/core/net_test.c for the IPv6
extension-header limit in skb_checksum_setup(). They cover a chain at the
limit, a chain one header over it, and a long nonlinear chain.

> Add KUnit coverage for the IPv6 extension-header limit in
> skb_checksum_setup(). Verify that a chain at the configured limit succeeds,
> a chain one header over the limit returns -EPROTO, and a long nonlinear
> chain is rejected without walking the entire packet.
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
This isn't a bug in the code, but could a blank line be added before the
Signed-off-by line in the commit message? It directly follows the last
sentence of the body, so git's trailer parsing treats it as part of that
paragraph and does not recognize it as a trailer.

> ---
> Tested: UML net_core KUnit passed all 22 tests, including the two new cases.

[Severity: Low]
Which base was this result taken from? A full run of the net_core suite in
this tree doesn't seem able to give a total of 22.

net_test_cases[] in net/core/net_test.c has at most 12 top-level cases. With
IPv6 enabled, which the two new cases need, it expands to at least 33 leaf
tests:

    gso_test_func parameters                 26
    ip_tunnel_flags_test_run parameters       3
    alloc_skb_with_frags_test_tail            1
    netmem_ref_test_page                      1
    new IPv6 cases                            2

11 of the GSO parameters came from commit 7d02a2b23764 ("net: test the skb
layouts skb_segment() refuses"). Without them the minimum would be 22, so
perhaps the run was on a base that lacks that commit?

Could the suite be re-run on the submitted base and that total reported, or
the tested base be stated?

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 80b41a2b6d7f8..107abc4c67a51 100644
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
> +#include <net/ipv6.h>
>  #include <net/gso.h>
>  
> +#if IS_ENABLED(CONFIG_IPV6)
> +#define NET_TEST_IPV6_EXT_HDR_LEN 8

[Severity: Low]
Is this CONFIG_IPV6 guard needed? It covers net_test_ipv6_checksum_skb() and
both new tests, and the KUNIT_CASE() entries in net_test_cases[] have the
same guard.

The code under test, skb_checksum_setup_ipv6() in net/core/skbuff.c, is built
unconditionally and is reached for ETH_P_IPV6 packets through
skb_checksum_setup():

	case htons(ETH_P_IPV6):
		err = skb_checksum_setup_ipv6(skb, recalculate);
		break;

With CONFIG_IPV6=n the header walk and its limit are still present, but the
tests are silently compiled out.

NEXTHDR_DEST and IP6_MAX_EXT_HDRS_CNT are defined in include/net/ipv6.h
outside any CONFIG_IPV6 conditional, so could the guard be dropped? This is
from reading the source only, a CONFIG_IPV6=n build without the guard was not
tried.

[ ... ]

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

[Severity: Medium]
Does skb_checksum_setup_ipv6_long_nonlinear_test() verify the "without
walking the entire packet" part of the commit message?

The skb length and layout are checked only before the call. After it, only
the -EPROTO return value is checked, and nothing looks at how far
skb_checksum_setup_ipv6() walked or how much it pulled into the linear area.

If the limit handling in skb_checksum_setup_ipv6() regressed so that it
walked and pulled all 8184 headers and then returned -EPROTO, wouldn't both
new tests still pass?

-EPROTO is also not specific to the limit. For example, skb_maybe_pull_tail()
can return it too:

	if (skb_headlen(skb) < len)
		return -EPROTO;

The walk depth is visible in skb_headlen(), because the loop pulls bytes for
each header:

	err = skb_maybe_pull_tail(skb,
				  off +
				  sizeof(struct ipv6_opt_hdr),
				  off +
				  sizeof(struct ipv6_opt_hdr));

With the limit in place the linear area should end at 138 bytes, while a full
walk would linearize almost all of the 65520 byte packet.

Could the test add a bound after the call, something like:

	KUNIT_EXPECT_LE(test, skb_headlen(skb),
			(unsigned int)(sizeof(struct ipv6hdr) +
			(IP6_MAX_EXT_HDRS_CNT + 1) *
			NET_TEST_IPV6_EXT_HDR_LEN));

ideally along with a nonlinear chain at the limit that must return 0?
Otherwise, could the commit message be narrowed to what is tested?

> +}
> +#endif

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223070348.728093-1-shawnq1%40163.com

