Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CBD606A33D
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=byyN4niy
Received: from list by lists.xenproject.org with outflank-mailman.1546204.1721174 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGOz-0006jZ-39; Wed, 23 Dec 2026 07:04:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546204.1721174; Wed, 23 Dec 2026 07:04:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGOy-0006jQ-VE; Wed, 23 Dec 2026 07:04:44 +0000
Received: by outflank-mailman (input) for mailman id 1546204;
 Wed, 23 Dec 2026 07:04:44 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xgGOy-0006j0-Dj
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 07:04:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgGOx-001BrK-Qo
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:04:43 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2b727e-8faa-0a2a0a5109dd-0a2a450ad6e8-40
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:04:41 +0100
Received: from [220.197.31.3] (helo=m16.mail.163.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2b7287-f2d2-0a2a450a0019-dcc51f03b56e-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:04:41 +0100
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id
 _____wD31CFrcitr2ofZQg--.49025S2; 
 Wed, 23 Dec 2026 15:04:12 +0800 (CST)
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
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=C5
	cHYfGpp4QxVC5SFuFmRzC5ZxF7tI4h3lZnL1LWf58=; b=byyN4niyfzuJ9oTKWZ
	o5kd6pcEKFQmZlGK4dTJ08pyLtzRKdv1aZSA9BqGApNo8KHVkp87GId2nPfzXMZF
	yXzC0gcapjG8r2lQT0Z5eOW+KGpxFK9BsGVAz3V8xtvGfqVDLtF3loW4oFWrIV2/
	DxgVd2Cdyd1HcVvWYW027QY/Y=
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com,
	luoxuanqiang@kylinos.cn,
	xen-devel@lists.xenproject.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v3 2/2] net: test IPv6 checksum extension-header limit
Date: Wed, 23 Dec 2026 07:04:11 +0000
Message-Id: <20261223070411.728165-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223070348.728093-1-shawnq1@163.com>
References: <20261223070348.728093-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD31CFrcitr2ofZQg--.49025S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF4DZFy7tr1kXry7JF43Wrg_yoWrtw47pF
	4UCFyYgrs8JF4IvryfJFs5ZF43Kw4kGFsxu3y3WwsYy3Z3XFn5tF9FyrWUtan5t395u3ya
	9FZ5tF15Wr1kJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UNmRbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Qxda2srcmznWwAA3p
X-purgate-ID: tlsNG-4011c0/1798009481-59FDECFC-7D5E8AAB/0/0
X-purgate-type: clean
X-purgate-size: 4702
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add KUnit coverage for the IPv6 extension-header limit in
skb_checksum_setup(). Verify that a chain at the configured limit succeeds,
a chain one header over the limit returns -EPROTO, and a long nonlinear
chain is rejected without walking the entire packet.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---

Tested: UML net_core KUnit passed all 22 tests, including the two new cases.

 net/core/net_test.c | 119 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/net/core/net_test.c b/net/core/net_test.c
index 47f5dc0fa5cf6..ee9bfc25ce78d 100644
--- a/net/core/net_test.c
+++ b/net/core/net_test.c
@@ -4,9 +4,124 @@
 
 /* GSO */
 
+#include <linux/ipv6.h>
 #include <linux/skbuff.h>
+#include <linux/udp.h>
+#include <linux/vmalloc.h>
+#include <net/ipv6.h>
 #include <net/gso.h>
 
+#if IS_ENABLED(CONFIG_IPV6)
+#define NET_TEST_IPV6_EXT_HDR_LEN 8
+
+static struct sk_buff *net_test_ipv6_checksum_skb(unsigned int nr_ext,
+						  unsigned int linear_len)
+{
+	struct ipv6_opt_hdr *exthdr;
+	struct ipv6hdr *ip6h;
+	struct sk_buff *skb;
+	struct udphdr *uh;
+	unsigned int len, off, frag_nr = 0;
+	u8 *packet;
+
+	len = sizeof(*ip6h) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN + sizeof(*uh);
+	if (linear_len > len)
+		return NULL;
+
+	packet = kvzalloc(len, GFP_KERNEL);
+	if (!packet)
+		return NULL;
+
+	ip6h = (struct ipv6hdr *)packet;
+	ip6h->version = 6;
+	ip6h->payload_len = htons(len - sizeof(*ip6h));
+	ip6h->nexthdr = nr_ext ? NEXTHDR_DEST : IPPROTO_UDP;
+	for (off = 0; off < nr_ext; off++) {
+		exthdr = (struct ipv6_opt_hdr *)(packet + sizeof(*ip6h) +
+						 off * NET_TEST_IPV6_EXT_HDR_LEN);
+		exthdr->nexthdr = off + 1 == nr_ext ? IPPROTO_UDP : NEXTHDR_DEST;
+	}
+
+	uh = (struct udphdr *)(packet + len - sizeof(*uh));
+	uh->len = htons(sizeof(*uh));
+
+	skb = alloc_skb(linear_len, GFP_KERNEL);
+	if (!skb)
+		goto out_free_packet;
+
+	skb_put_data(skb, packet, linear_len);
+	for (off = linear_len; off < len; ) {
+		unsigned int frag_len = min_t(unsigned int, PAGE_SIZE, len - off);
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
+	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT, len);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = skb_checksum_setup(skb, false);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, skb_transport_offset(skb),
+			(unsigned int)(sizeof(struct ipv6hdr) +
+			IP6_MAX_EXT_HDRS_CNT * NET_TEST_IPV6_EXT_HDR_LEN));
+	kfree_skb(skb);
+
+	skb = net_test_ipv6_checksum_skb(IP6_MAX_EXT_HDRS_CNT + 1,
+					 sizeof(struct ipv6hdr) +
+					 (IP6_MAX_EXT_HDRS_CNT + 1) *
+					 NET_TEST_IPV6_EXT_HDR_LEN +
+					 sizeof(struct udphdr));
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	err = skb_checksum_setup(skb, false);
+	KUNIT_EXPECT_EQ(test, err, -EPROTO);
+	kfree_skb(skb);
+}
+
+static void skb_checksum_setup_ipv6_long_nonlinear_test(struct kunit *test)
+{
+	const unsigned int nr_ext = 8184;
+	unsigned int len;
+	struct sk_buff *skb;
+
+	len = sizeof(struct ipv6hdr) + nr_ext * NET_TEST_IPV6_EXT_HDR_LEN +
+	      sizeof(struct udphdr);
+	skb = net_test_ipv6_checksum_skb(nr_ext, 128);
+	KUNIT_ASSERT_NOT_NULL(test, skb);
+	KUNIT_EXPECT_EQ(test, skb->len, len);
+	KUNIT_EXPECT_TRUE(test, skb_is_nonlinear(skb));
+	KUNIT_EXPECT_EQ(test, skb_checksum_setup(skb, false), -EPROTO);
+	kfree_skb(skb);
+}
+#endif
+
 static const char hdr[] = "abcdefgh";
 #define GSO_TEST_SIZE 1000
 
@@ -1775,6 +1890,10 @@ static void alloc_skb_with_frags_test_tail(struct kunit *test)
 
 static struct kunit_case net_test_cases[] = {
 	KUNIT_CASE(alloc_skb_with_frags_test_tail),
+#if IS_ENABLED(CONFIG_IPV6)
+	KUNIT_CASE(skb_checksum_setup_ipv6_ext_hdr_limit_test),
+	KUNIT_CASE(skb_checksum_setup_ipv6_long_nonlinear_test),
+#endif
 	KUNIT_CASE_PARAM(gso_test_func, gso_test_gen_params),
 	KUNIT_CASE_PARAM(ip_tunnel_flags_test_run,
 			 ip_tunnel_flags_test_gen_params),


