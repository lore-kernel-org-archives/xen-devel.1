Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7DA606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 10:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LZMi8/vv
Received: from list by lists.xenproject.org with outflank-mailman.1549583.1722914 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh2ik-0007Wn-FS; Fri, 25 Dec 2026 10:40:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549583.1722914; Fri, 25 Dec 2026 10:40:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh2ik-0007Wg-CA; Fri, 25 Dec 2026 10:40:22 +0000
Received: by outflank-mailman (input) for mailman id 1549583;
 Fri, 25 Dec 2026 10:40:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xh2ij-0007WE-RU
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 10:40:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh2ij-007WuP-8f
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 11:40:21 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2e480f-2eae-0a2a0a5409dd-0a2a4502820c-4
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 11:40:20 +0100
Received: from [220.197.31.3] (helo=m16.mail.163.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2e4812-4900-0a2a45020019-dcc51f03d3d4-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 11:40:19 +0100
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id
 _____wD3ny_bRy5rgXrCQw--.36260S2; 
 Fri, 25 Dec 2026 18:39:24 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=s110527 header.d=163.com header.i="@163.com" header.h="From:To:Subject:Date:Message-Id:MIME-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=er
	za+VkHznRNiBFVY+tZnl2ANZMrFPJsA4pHz9CEGJ8=; b=LZMi8/vvDsE+qQUFXU
	40pCjpf6J/gF8c7FOLrRfzo7Ju1ob83OvY4/4Iemo7R7ozBkqGRyjzOuqckHs2GP
	tLn8AuBpZ83JdgeDBs9cIOYh/kybtx0ucCW09FU9vTs4QxN44CMOfcr//Nng4sxM
	WIR8ex2Jpxr2W7pmSHpZ3E50k=
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com,
	xuanqiang.luo@linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	xen-devel@lists.xenproject.org,
	daniel@iogearbox.net,
	idosch@nvidia.com,
	justin.iurman@gmail.com,
	almasrymina@google.com
Subject: [PATCH net v4 2/2] net: test IPv6 checksum extension-header limit
Date: Fri, 25 Dec 2026 10:39:23 +0000
Message-Id: <20261225103923.2552814-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3ny_bRy5rgXrCQw--.36260S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JrWfCryUKFW8WFyftFy7Wrg_yoW7WFy3pF
	4UCFyjqrs8Gr4vvrW8JFs3ZF43tw4DGFsakayakwsYyFnxXrn5tF9FyrWjqa1rJ395u3y3
	uF98tF15Wr4kA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UX18PUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R1vfWsuR91S-gAA3N
X-purgate-ID: tlsNG-720697/1798195220-F952D6C6-B03357D0/0/0
X-purgate-type: clean
X-purgate-size: 5292
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add KUnit coverage for skb_checksum_setup_ipv6() at the configured
12-header limit, one header beyond it, and a long nonlinear IPv6 chain.
Check that the long skb remains nonlinear and that skb_headlen() stays
bounded after the helper rejects the chain.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v4:
- Include the Ethernet header in the generated frame and check the exact
  65,534-byte frame size.
- Remove the CONFIG_IPV6 guards and assert that skb_headlen() stays bounded.

Tested: UML net_core KUnit passed all 33 tests.
diff --git a/net/core/net_test.c b/net/core/net_test.c
index 80b41a2b6d7f8..47669cca7f1ac 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -4,8 +4,136 @@
 
 /* GSO */
 
+#include <linux/highmem.h>
+#include <linux/if_ether.h>
+#include <linux/ipv6.h>
 #include <linux/skbuff.h>
+#include <linux/slab.h>
+#include <linux/udp.h>
 #include <net/gso.h>
+#include <net/ipv6.h>
+
+#define NET_TEST_IPV6_EXT_HDR_LEN 8
+
+static struct sk_buff *net_test_ipv6_checksum_skb(unsigned int nr_ext,
+						  unsigned int linear_len)
+{
+	struct ipv6_opt_hdr *exthdr;
+	struct ipv6hdr *ip6h;
+	struct ethhdr *eth;
+	struct sk_buff *skb;
+	struct udphdr *uh;
+	unsigned int net_len, frame_len, off, frag_nr = 0;
+	u8 *packet;
+
+	net_len = sizeof(*ip6h) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
+		  sizeof(*uh);
+	frame_len = ETH_HLEN + net_len;
+	if (linear_len > frame_len || linear_len < ETH_HLEN + sizeof(*ip6h))
+		return NULL;
+
+	packet = kvzalloc(frame_len, GFP_KERNEL);
+	if (!packet)
+		return NULL;
+
+	eth = (struct ethhdr *)packet;
+	eth->h_proto = htons(ETH_P_IPV6);
+	ip6h = (struct ipv6hdr *)(packet + ETH_HLEN);
+	ip6h->version = 6;
+	ip6h->payload_len = htons(net_len - sizeof(*ip6h));
+	ip6h->nexthdr = nr_ext ? NEXTHDR_DEST : IPPROTO_UDP;
+	for (off = 0; off < nr_ext; off++) {
+		exthdr = (struct ipv6_opt_hdr *)(packet + ETH_HLEN +
+						 sizeof(*ip6h) +
+						 off * NET_TEST_IPV6_EXT_HDR_LEN);
+		exthdr->nexthdr = off + 1 == nr_ext ? IPPROTO_UDP : NEXTHDR_DEST;
+	}
+
+	uh = (struct udphdr *)(packet + frame_len - sizeof(*uh));
+	uh->len = htons(sizeof(*uh));
+
+	skb = alloc_skb(linear_len, GFP_KERNEL);
+	if (!skb)
+		goto out_free_packet;
+
+	skb_put_data(skb, packet, linear_len);
+	for (off = linear_len; off < frame_len; ) {
+		unsigned int frag_len = min_t(unsigned int, PAGE_SIZE,
+					      frame_len - off);
+		struct page *page = alloc_page(GFP_KERNEL);
+		void *addr;
+
+		if (!page)
+			goto out_free_skb;
+		addr = kmap_local_page(page);
+		memcpy(addr, packet + off, frag_len);
+		kunmap_local(addr);
+		skb_add_rx_frag(skb, frag_nr++, page, 0, frag_len, PAGE_SIZE);
+		off += frag_len;
+	}
+
+	skb_pull(skb, ETH_HLEN);
+	skb_reset_network_header(skb);
+	skb->protocol = htons(ETH_P_IPV6);
+	kvfree(packet);
+	return skb;
+
+out_free_skb:
+	kfree_skb(skb);
+out_free_packet:
+	kvfree(packet);
+	return NULL;
+}
+
+static void skb_checksum_setup_ipv6_ext_hdr_limit_test(struct kunit *test)
+{
+	struct sk_buff *skb;
+	unsigned int len;
+	int err;
+
+	len = sizeof(struct ipv6hdr) +
+	      IP6_MAX_EXT_HDRS_CNT * NET_TEST_IPV6_EXT_HDR_LEN +
+	      sizeof(struct udphdr);
+	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT,
+					 ETH_HLEN + len);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = skb_checksum_setup(skb, false);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, skb_transport_offset(skb),
+			len - sizeof(struct udphdr));
+	kfree_skb(skb);
+
+	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT + 1,
+					 ETH_HLEN + len +
+					 NET_TEST_IPV6_EXT_HDR_LEN);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = skb_checksum_setup(skb, false);
+	KUNIT_EXPECT_EQ(test, err, -EPROTO);
+	kfree_skb(skb);
+}
+
+static void skb_checksum_setup_ipv6_long_nonlinear_test(struct kunit *test)
+{
+	const unsigned int nr_ext = 8184;
+	const unsigned int frame_len = ETH_HLEN + sizeof(struct ipv6hdr) +
+			nr_ext * NET_TEST_IPV6_EXT_HDR_LEN + sizeof(struct udphdr);
+	const unsigned int linear_len = ETH_HLEN + sizeof(struct ipv6hdr);
+	struct sk_buff *skb;
+	unsigned int linear_limit;
+
+	KUNIT_ASSERT_EQ(test, frame_len, 65534U);
+	skb = net_test_ipv6_checksum_skb(nr_ext, linear_len);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, skb->len, frame_len - ETH_HLEN);
+	KUNIT_EXPECT_TRUE(test, skb_is_nonlinear(skb));
+	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
+	linear_limit = sizeof(struct ipv6hdr) +
+		       (IP6_MAX_EXT_HDRS_CNT + 1) *
+		       NET_TEST_IPV6_EXT_HDR_LEN +
+		       sizeof(struct ipv6_opt_hdr);
+	KUNIT_EXPECT_LE(test, skb_headlen(skb), linear_limit);
+	kfree_skb(skb);
+}
 
 static const char hdr[] = "abcdefgh";
 #define GSO_TEST_SIZE 1000
@@ -1930,6 +2058,8 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 
 static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
+	KUNIT_CASE(skb_checksum_setup_ipv6_ext_hdr_limit_test),
+	KUNIT_CASE(skb_checksum_setup_ipv6_long_nonlinear_test),
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
 			 ip_tunnel_flags_test_gen_params),


