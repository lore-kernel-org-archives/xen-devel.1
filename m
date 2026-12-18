Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538C5606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LB5SxaCL
Received: from list by lists.xenproject.org with outflank-mailman.1539522.1717805 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeShK-00042k-F3; Fri, 18 Dec 2026 07:48:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539522.1717805; Fri, 18 Dec 2026 07:48:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeShK-00042d-C3; Fri, 18 Dec 2026 07:48:14 +0000
Received: by outflank-mailman (input) for mailman id 1539522;
 Fri, 18 Dec 2026 07:43:09 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xeScO-0002b6-SP
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 07:43:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeScN-00Dnz4-Cn
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 08:43:08 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b24e408-8faa-0a2a0a5109dd-0a2a450cb48a-0
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 08:43:04 +0100
Received: from [117.135.210.3] (helo=m16.mail.163.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b24e406-f479-0a2a450c0019-7587d2039d16-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 08:43:03 +0100
Received: from shaos.localdomain (unknown [])
 by gzsmtp4 (Coremail) with SMTP id PygvCgBXcX7z4yRrJ6g1Mg--.18224S2;
 Fri, 18 Dec 2026 15:42:43 +0800 (CST)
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
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ca
	kRLORMUDM1v0Frjey6BbvkNyARi20j0A3/xJHJv1w=; b=LB5SxaCL0JOZ2FKKGW
	1VEmBJFZqnWW4RELVCbzlk7RIUJFPxiSGZNV47qg0snCXJP9ATvxzGXq3d5sGV8s
	MIRr4lwwg4OsGxUkS9BDaobT07gh5SUORCwRSYyUTgLKNCEQlPWJCujMGhZS2VQb
	Xlben3JR3EZ92aS12TveUh0Qk=
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: wei.liu@kernel.org,
	paul@xen.org,
	xen-devel@lists.xenproject.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net] net: bound IPv6 extension-header parsing in checksum setup
Date: Fri, 18 Dec 2026 07:42:42 +0000
Message-Id: <20261218074242.141103-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgBXcX7z4yRrJ6g1Mg--.18224S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1DKFWxZFy8Zr4xuF43trb_yoW8tF18pa
	yDAFWfKr4DCF1ayF1kKr1v9F93Kws3GasxWF4xKa4Fyr98Kr15KFWfKr4UAa1xKrWku345
	Wr43Jr1Y9FWDZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jrVyxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxQaKGsk4-T7vQAA33
X-purgate-ID: tlsNG-d25034/1797579784-76CDBA5B-B76D59CD/0/0
X-purgate-type: clean
X-purgate-size: 2224
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Code review found that Xen netback calls skb_checksum_setup() for a guest
TX request marked XEN_NETTXF_csum_blank before passing it to
netif_receive_skb(). The IPv6 helper walks the complete extension-header
chain, unlike the receive-side IPv6 parser, which stops after
IP6_MAX_EXT_HDRS_CNT headers.
This lets a guest force unnecessary parsing work in netback for each packet.

A guest can submit a 65,514-byte Ethernet frame containing 8,184 eight-byte
Destination Options headers. A KUnit test confirmed that the unmodified
helper reaches the UDP header after scanning the whole chain.

Bound the walk to IP6_MAX_EXT_HDRS_CNT and return -EPROTO before processing
an over-limit header. The 12-header control and long-chain KUnit tests pass
with the fix. The KUnit test calls the helper directly; no live Xen
guest/backend test or separate networking selftest was run.

KUnit reproducer, kernel config, and baseline/fixed logs:
https://gist.github.com/shaos26/1515a6843dc587c0e96d9ce00574e3c5

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---

 net/core/skbuff.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..f01c4b31daaea 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -75,6 +75,7 @@
 #include <net/gso.h>
 #include <net/hotdata.h>
 #include <net/ip6_checksum.h>
+#include <net/ipv6.h>
 #include <net/xfrm.h>
 #include <net/mpls.h>
 #include <net/mptcp.h>
@@ -6085,6 +6086,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 	u8 nexthdr;
 	unsigned int off;
 	unsigned int len;
+	int exthdr_cnt = 0;
 	bool fragment;
 	bool done;
 	__sum16 *csum;
@@ -6102,6 +6104,12 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 
 	len = sizeof(struct ipv6hdr) + ntohs(ipv6_hdr(skb)->payload_len);
 	while (off <= len && !done) {
+		if (nexthdr != NEXTHDR_NONE && ipv6_ext_hdr(nexthdr) &&
+		    unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT)) {
+			err = -EPROTO;
+			goto out;
+		}
+
 		switch (nexthdr) {
 		case IPPROTO_DSTOPTS:
 		case IPPROTO_HOPOPTS:


