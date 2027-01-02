Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869DB606A684
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 16:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mgADG8Kr
Received: from list by lists.xenproject.org with outflank-mailman.1555158.1725276 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xk1lq-0003fz-GQ; Sat, 02 Jan 2027 16:15:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555158.1725276; Sat, 02 Jan 2027 16:15:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xk1lq-0003fr-DC; Sat, 02 Jan 2027 16:15:54 +0000
Received: by outflank-mailman (input) for mailman id 1555158;
 Sat, 02 Jan 2027 16:15:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xk1lo-0003fS-GJ
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 16:15:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xk1lm-002pb7-Qa
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 17:15:51 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b392206-e002-0a2a0a5209dd-0a2a4509bfc8-40
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 17:15:47 +0100
Received: from [220.197.31.4] (helo=m16.mail.163.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b3922b0-be1a-0a2a45090019-dcc51f049784-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 17:15:46 +0100
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnbzeWIjlrnFPOUA--.50157S2; 
 Sun, 03 Jan 2027 00:15:18 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=s110527 header.d=163.com header.i="@163.com" header.h="From:To:Subject:Date:Message-Id:MIME-Version:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=n92sQhxaM1IXlUQ57Oiyyk0a5PPpUcbiGinjxmj9NYs=;
	b=mgADG8KrHVATKzXXui/01WbVcc81eEBy9yL0K6lr5IdKPZeof17dh9KDSQ76+Y
	sEoZ+vN96PcH+HBXbpVNZQjvSMtKjFt3tT/PbTnSLJZE1HdgTRHbvF3peIRV2aI8
	PLajDjrY2MjCsOXEvm7XHgCt1MaskHlSEifrcalZPqdog=
From: Shawn Shao <shawnq1@163.com>
To: willemb@google.com,
	netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	xen-devel@lists.xenproject.org
Subject: [PATCH net v5 1/1] net: test IPv6 checksum extension-header limit
Date: Sat,  2 Jan 2027 16:15:17 +0000
Message-Id: <20261231052805.6cea473fa82c4e82@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231052805.3323d1dbc6ad4919@163.com>
References: <20261231052805.3323d1dbc6ad4919@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
net: test IPv6 checksum extension-header limit
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnbzeWIjlrnFPOUA--.50157S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jr43JF1fCry3Wr18tr48Xrb_yoW7CrWfpF
	WUCF1qqrs8Gr4Iv34fJr48AF1ftw18GFsxGFWakws5AFnxXFn5tF92yrWUtan5trs5uaya
	93s8tF1fWw4DAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UubytUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RbW5Gs5IpZgzwAA3c
X-purgate-ID: tlsNG-bad1c0/1798906547-3AAD8034-AB95D2D7/0/0
X-purgate-type: clean
X-purgate-size: 5556
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add checksum-setup tests for an IPv6 extension-header chain at the parser
limit and one header beyond it. Build the skb data directly in its linear
area and page fragments, and include a long nonlinear case to exercise the
bounded walk when the packet spans fragments.

The exact-limit case checks the resulting transport offset. The one-over
case checks the protocol error, while the nonlinear case checks that a long
fragmented chain is rejected without pulling the entire packet.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v5:
- Fill skb linear data and page fragments directly, without allocating a
separate frame buffer.
- Split exact-limit and one-over-limit checks into separate KUnit cases.
- Keep the long nonlinear frame case separate from the exact boundary case.

Tested: UML net_core KUnit passed all 33 tests.

 net/core/net_test.c | 128 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 128 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6d7f8..986841edc0aa2 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -4,8 +4,134 @@
 
 /* GSO */
 
+#include <linux/ipv6.h>
+#include <linux/if_ether.h>
+#include <linux/minmax.h>
+#include <linux/mm.h>
 #include <linux/skbuff.h>
+#include <linux/udp.h>
 #include <net/gso.h>
+#include <net/ipv6.h>
+
+#define NET_TEST_IPV6_EXT_HDR_LEN 8
+#define NET_TEST_IPV6_MAX_PULL_LEN 256
+
+static struct sk_buff *net_test_ipv6_checksum_skb(unsigned int nr_ext,
+						  bool nonlinear)
+{
+	struct ethhdr *eth;
+	struct ipv6hdr *ip6h;
+	struct sk_buff *skb;
+	struct udphdr *uh;
+	unsigned int net_len, frame_len, frag_nr = 0, i;
+
+	net_len = sizeof(*ip6h) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
+		  sizeof(*uh);
+	frame_len = ETH_HLEN + net_len;
+	skb = alloc_skb(nonlinear ? ETH_HLEN + sizeof(*ip6h) : frame_len,
+			GFP_KERNEL);
+	if (!skb)
+		return NULL;
+
+	eth = skb_put_zero(skb, ETH_HLEN);
+	eth->h_proto = htons(ETH_P_IPV6);
+	ip6h = skb_put_zero(skb, sizeof(*ip6h));
+	ip6h->version = 6;
+	ip6h->payload_len = htons(net_len - sizeof(*ip6h));
+	ip6h->nexthdr = nr_ext ? NEXTHDR_DEST : IPPROTO_UDP;
+
+	if (!nonlinear) {
+		for (i = 0; i < nr_ext; i++) {
+			struct ipv6_opt_hdr *exthdr;
+
+			exthdr = skb_put_zero(skb, NET_TEST_IPV6_EXT_HDR_LEN);
+			exthdr->nexthdr = i + 1 == nr_ext ? IPPROTO_UDP :
+					      NEXTHDR_DEST;
+		}
+
+		uh = skb_put_zero(skb, sizeof(*uh));
+		uh->len = htons(sizeof(*uh));
+	} else {
+		for (i = 0; i < nr_ext; ) {
+			unsigned int count = min_t(unsigned int, 511, nr_ext - i);
+			unsigned int len = count * NET_TEST_IPV6_EXT_HDR_LEN;
+			struct ipv6_opt_hdr *exthdr;
+			struct page *page;
+			u8 *data;
+			unsigned int j;
+
+			page = alloc_page(GFP_KERNEL | __GFP_ZERO);
+			if (!page)
+				goto out_free_skb;
+
+			data = page_address(page);
+			for (j = 0; j < count; j++) {
+				exthdr = (struct ipv6_opt_hdr *)(data +
+						j * NET_TEST_IPV6_EXT_HDR_LEN);
+				exthdr->nexthdr = i + j + 1 == nr_ext ?
+						      IPPROTO_UDP : NEXTHDR_DEST;
+			}
+
+			if (i + count == nr_ext) {
+				uh = (struct udphdr *)(data + len);
+				uh->len = htons(sizeof(*uh));
+				len += sizeof(*uh);
+			}
+
+			skb_add_rx_frag(skb, frag_nr++, page, 0, len, PAGE_SIZE);
+			i += count;
+		}
+	}
+
+	skb_pull(skb, ETH_HLEN);
+	skb_reset_network_header(skb);
+	skb->protocol = htons(ETH_P_IPV6);
+	return skb;
+
+out_free_skb:
+	kfree_skb(skb);
+	return NULL;
+}
+
+static void skb_checksum_setup_ipv6_at_limit_test(struct kunit *test)
+{
+	struct sk_buff *skb;
+	unsigned int nr_ext = IP6_MAX_EXT_HDRS_CNT;
+	unsigned int transport_offset = sizeof(struct ipv6hdr) +
+					       nr_ext * NET_TEST_IPV6_EXT_HDR_LEN;
+	int err;
+
+	skb = net_test_ipv6_checksum_skb(nr_ext, false);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = skb_checksum_setup(skb, false);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, skb_transport_offset(skb), transport_offset);
+	kfree_skb(skb);
+}
+
+static void skb_checksum_setup_ipv6_over_limit_test(struct kunit *test)
+{
+	struct sk_buff *skb;
+	unsigned int nr_ext = IP6_MAX_EXT_HDRS_CNT + 1;
+	unsigned int frame_len = ETH_HLEN + sizeof(struct ipv6hdr) +
+			  nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
+			  sizeof(struct udphdr);
+
+	skb = net_test_ipv6_checksum_skb(nr_ext, false);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, skb->len, frame_len - ETH_HLEN);
+	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
+	kfree_skb(skb);
+
+	/* Keep a maximal IPv6 frame nonlinear while checking the same limit. */
+	skb = net_test_ipv6_checksum_skb(8184, true);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, skb->len, 65534 - ETH_HLEN);
+	KUNIT_EXPECT_TRUE(test, skb_is_nonlinear(skb));
+	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
+	KUNIT_EXPECT_LE(test, skb_headlen(skb), NET_TEST_IPV6_MAX_PULL_LEN);
+	kfree_skb(skb);
+}
 
 static const char hdr[] = "abcdefgh";
 #define GSO_TEST_SIZE 1000
@@ -1930,6 +2056,8 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 
 static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
+	KUNIT_CASE(skb_checksum_setup_ipv6_at_limit_test),
+	KUNIT_CASE(skb_checksum_setup_ipv6_over_limit_test),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
 			 ip_tunnel_flags_test_gen_params),


