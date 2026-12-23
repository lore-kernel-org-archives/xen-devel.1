Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAC8606A689
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZgfSDwsV
Received: from list by lists.xenproject.org with outflank-mailman.1546201.1721166 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGOo-0006Os-Uf; Wed, 23 Dec 2026 07:04:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546201.1721166; Wed, 23 Dec 2026 07:04:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGOo-0006Oh-O6; Wed, 23 Dec 2026 07:04:34 +0000
Received: by outflank-mailman (input) for mailman id 1546201;
 Wed, 23 Dec 2026 07:04:33 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xgGOn-0006OC-Ea
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 07:04:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgGOm-009CoE-Rj
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:04:32 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2b727e-2eae-0a2a0a5409dd-0a2a4505bdf2-2
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:04:32 +0100
Received: from [117.135.210.3] (helo=m16.mail.163.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2b727d-4cb1-0a2a45050019-7587d203db0c-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:04:31 +0100
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id
 _____wD3n+Jdcitr6XCkQA--.48868S2; 
 Wed, 23 Dec 2026 15:03:59 +0800 (CST)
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
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=r7
	HPhgYf/TS7m4+KbhSQOxqRXVa1hDNElfdo5mQByBA=; b=ZgfSDwsVPANRgH1qyw
	vTE0iAyD/qXyTdbffLlhwyabpLTpe05uPSxsbsoRYvOwssX9JIZS4FL4rfkngozR
	QKtLlViFw+Ycjb86oSlsn/ZWy/3/Uu3DXfCWojxXZ3ic8kzeOovNTP9lcxakh91M
	a6VlLJL5Tap63cyz9n/IqcKfc=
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
Subject: [PATCH net v3 1/2] net: bound IPv6 checksum extension-header walks
Date: Wed, 23 Dec 2026 07:03:57 +0000
Message-Id: <20261223070357.728128-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223070348.728093-1-shawnq1@163.com>
References: <20261223070348.728093-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n+Jdcitr6XCkQA--.48868S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF43tr13Wr4fJw15Ar43ZFb_yoW8Ww4fpw
	4kWry7KrWDXF1xCas7J3WkZr1rCrs5Ja13XF4fK3WrtFZxKrn8CFZrKF1jkFW7KrWrCa4f
	Ww4YyryY9a4DJa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UNAw3UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R9ZZ2srcl-lqQAA3x
X-purgate-ID: tlsNG-c201ff/1798009471-F66B52A1-743CA3A6/0/0
X-purgate-type: clean
X-purgate-size: 1711
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

skb_checksum_setup_ipv6() follows extension headers until it finds a
transport header, but does not apply the IPv6 extension-header count limit.
Xen netback invokes this helper for guest TX checksum requests before the
receive-side parser runs. A long nonlinear chain can therefore cause repeated
pull-tail work before the request is rejected elsewhere.

Stop the walk at IP6_MAX_EXT_HDRS_CNT. The existing -EPROTO path rejects a
chain that has not reached a transport header. The KUnit patch verifies the
limit and the first over-limit case.

A code review found the unbounded walk; KUnit exercises the production helper
with linear and nonlinear packets.

Fixes: 3744b0964d52 ("ipv6: Implement limits on extension header parsing")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v3:
- Drop the redundant done || condition as requested; the loop condition already stops after done is set.

Tested: Full x86_64 bzImage build. UML net_core KUnit passed the exact-limit, one-over-limit, and long nonlinear cases.

 net/core/skbuff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..2918be1090d70 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6085,6 +6085,7 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 	u8 nexthdr;
 	unsigned int off;
 	unsigned int len;
+	int exthdr_cnt = 0;
 	bool fragment;
 	bool done;
 	__sum16 *csum;
@@ -6161,6 +6162,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *skb, bool recalculate)
 			done = true;
 			break;
 		}
+		if (unlikely(exthdr_cnt++ >= IP6_MAX_EXT_HDRS_CNT))
+			break;
 	}
 
 	err = -EPROTO;


