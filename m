Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2F2606A333
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O4E4WlYe
Received: from list by lists.xenproject.org with outflank-mailman.1544957.1720097 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxrM-0004th-J6; Tue, 22 Dec 2026 11:16:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544957.1720097; Tue, 22 Dec 2026 11:16:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxrM-0004tZ-FU; Tue, 22 Dec 2026 11:16:48 +0000
Received: by outflank-mailman (input) for mailman id 1544957;
 Tue, 22 Dec 2026 11:16:47 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xfxrL-0004t5-AQ
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 11:16:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfxrK-003YNh-NX
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:16:46 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2a5c14-8faa-0a2a0a5109dd-0a2a4503db50-18
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:16:45 +0100
Received: from [117.135.210.5] (helo=m16.mail.163.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2a5c1b-fae8-0a2a45030019-7587d205edba-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:16:44 +0100
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wDnr2fpWyprT+JuQw--.59870S3; 
 Tue, 22 Dec 2026 19:15:54 +0800 (CST)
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
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=U4
	x2RC7GA4mDWFrIQdAtU6UYkCh663dVmCDFicUsGLk=; b=O4E4WlYed6eLBtkoTy
	iF0uPlp+HkDZD0BeXwm92g/+yarIzoh1Ohe1o6MEbNh4qzYo1nk1Gw/oMDbtjZ81
	wYfs2iU7RVe3rnbjTxEX+zn71+2Jr1DXNo+ofoPR8G/rzMfdtnq3SbMNz7QUz5i/
	LgBGd2eyuYJfi9S8CgFwj1qSw=
From: shaos <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>,
	xen-devel@lists.xenproject.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net v2 1/2] net: bound IPv6 checksum extension-header walks
Date: Tue, 22 Dec 2026 11:15:53 +0000
Message-Id: <20261222111553.216693-2-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222111553.216693-1-shawnq1@163.com>
References: <20261222111553.216693-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnr2fpWyprT+JuQw--.59870S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArWDXr1DZr4rAF15Gw1rZwb_yoW8tryrpa
	1DCFy7KrWDJF1xAFyktF40yr9Yvr4kGayaqFZ3K395tF9Igr15WFZ2qF1jkFW7KrZ5C343
	Wa1Yyr1Y9a98XaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRasjbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gp2hGsqW+pNzQAA36
X-purgate-ID: tlsNG-33051d/1797938205-6CEDA4E9-53221064/0/0
X-purgate-type: clean
X-purgate-size: 2217
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shawn Shao <shawnq1@163.com>

skb_checksum_setup_ipv6() follows IPv6 extension headers until it finds
a transport header. Unlike the receive-side IPv6 parser, this walk has no
extension-header count limit.

Code review found that Xen netback invokes skb_checksum_setup() for guest
TX requests marked XEN_NETTXF_csum_blank before netif_receive_skb(). A
guest can therefore submit an over-limit IPv6 chain that makes netback
walk the whole chain for checksum setup. On a nonlinear skb, pulling each
header can also trigger thousands of __pskb_pull_tail() calls.

Stop after IP6_MAX_EXT_HDRS_CNT extension headers. The existing error
path returns -EPROTO when the walk stops before finding a transport
header. KUnit tests confirm that 12 headers are accepted, 13 headers are
rejected, and a nonlinear skb with 8,184 headers is rejected with -EPROTO.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Count extension headers in skb_checksum_setup_ipv6() and use the
  existing -EPROTO path for an over-limit chain.
- Correct the maximum Ethernet frame length to 65,534 bytes.

Tested: KUnit accepts 12 extension headers and rejects 13; a nonlinear
packet with 8,184 Destination Options headers is rejected with -EPROTO.

 net/core/skbuff.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..d806415455949 100644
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
@@ -6161,6 +6163,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 			done = true;
 			break;
 		}
+		if (done || unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			break;
 	}
 
 	err = -EPROTO;


