Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDD5606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 10:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YsDjoSuE
Received: from list by lists.xenproject.org with outflank-mailman.1549582.1722907 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh2ii-0007HP-AR; Fri, 25 Dec 2026 10:40:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549582.1722907; Fri, 25 Dec 2026 10:40:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh2ii-0007HF-5E; Fri, 25 Dec 2026 10:40:20 +0000
Received: by outflank-mailman (input) for mailman id 1549582;
 Fri, 25 Dec 2026 10:40:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xh2ih-0007A8-GO
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 10:40:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh2ig-0042mc-Tp
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 11:40:18 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2e47cf-e002-0a2a0a5209dd-0a2a4509acb4-22
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 11:40:16 +0100
Received: from [220.197.31.3] (helo=m16.mail.163.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2e480e-be1a-0a2a45090019-dcc51f0392d6-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 11:40:16 +0100
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id
 _____wB376LXRy5ruHfCQw--.5990S2; 
 Fri, 25 Dec 2026 18:39:20 +0800 (CST)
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
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=e8
	QBOiZjK4fq4SATrbRYwHjtRyCNsm9VZgwixsoajGc=; b=YsDjoSuEtRWMBYCKcA
	RQwn47xkc7vK40QOnrdpvFii9IqEA3Mdodb59QcKFxf/qPhLCA/3GUyRyRgumv1d
	hsjctV3aGmJ8VYZUX0jFffjHXyrK792SFE/RjOCsUdl8uNTU4Klqh0Xv1HewLtqk
	0pzAGo94SA5M1+zhgRtwIy9R4=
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
	xen-devel@lists.xenproject.org
Subject: [PATCH net v4 1/2] net: bound IPv6 checksum extension-header walks
Date: Fri, 25 Dec 2026 10:39:19 +0000
Message-Id: <20261225103919.2552792-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wB376LXRy5ruHfCQw--.5990S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF15uF1DZrWxKFWxGryfJFb_yoW8Wr1rpa
	yUWr97Gr4DuF4fAFZ7Jr4kuw1Fkw4DJw13ZFs3K3WrKF9xKFnYgFW7tF4jyayaqrWrGryr
	WF1Yvr4F9FyDJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UX18PUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hhufGsuR9hi-gAA3+
X-purgate-ID: tlsNG-bad1c0/1798195216-3BCD7034-D5FC4CB7/0/0
X-purgate-type: clean
X-purgate-size: 1608
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A code review found that skb_checksum_setup_ipv6() did not bound its
extension-header walk. A nonlinear skb with a long chain can cause repeated
pull-tail work before the packet is rejected.

Keep the walk within IP6_MAX_EXT_HDRS_CNT. The existing -EPROTO path
rejects a chain that does not reach a transport header.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v4:
- Keep the done check in the bottom-of-loop guard and remove it from the
  while condition, as requested in review.

Tested: net/core/skbuff.o built; UML net_core KUnit passed all 33 tests.
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 31ed9d96c2683..3e54db30ffe2c 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6443,6 +6443,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 	u8 nexthdr;
 	unsigned int off;
 	unsigned int len;
+	int exthdr_cnt = 0;
 	bool fragment;
 	bool done;
 	__sum16 *csum;
@@ -6459,7 +6460,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 	nexthdr = ipv6_hdr(skb)->nexthdr;
 
 	len = sizeof(struct ipv6hdr) + ntohs(ipv6_hdr(skb)->payload_len);
-	while (off <= len && !done) {
+	while (off <= len) {
 		switch (nexthdr) {
 		case IPPROTO_DSTOPTS:
 		case IPPROTO_HOPOPTS:
@@ -6519,6 +6520,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 			done = true;
 			break;
 		}
+		if (done || unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			break;
 	}
 
 	err = -EPROTO;


