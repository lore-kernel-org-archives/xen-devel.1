Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C321E606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=fW0GDV3u
Received: from list by lists.xenproject.org with outflank-mailman.1524261.1710841 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc5Pa-0005Ia-5i; Fri, 11 Dec 2026 18:32:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524261.1710841; Fri, 11 Dec 2026 18:32:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc5Pa-0005IT-2q; Fri, 11 Dec 2026 18:32:06 +0000
Received: by outflank-mailman (input) for mailman id 1524261;
 Fri, 11 Dec 2026 15:57:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <pointerliu@126.com>) id 1xc2zx-0001cz-RU
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 15:57:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc2zx-005dLG-13
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:57:29 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <pointerliu@126.com>)
 id 6b1c1d5a-8faa-0a2a0a5109dd-0a2a450ce4a2-14
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:57:26 +0100
Received: from [117.135.210.8] (helo=m16.mail.126.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <pointerliu@126.com>)
 id 6b1c1d63-f479-0a2a450c0019-7587d208ab16-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 16:57:25 +0100
Received: from pbo.. (unknown [])
 by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id
 _____wDnT_lHHRxr8n3_Eg--.43859S2; 
 Fri, 11 Dec 2026 23:56:55 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=s110527 header.d=126.com header.i="@126.com" header.h="From:To:Subject:Date:Message-Id:MIME-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=/h
	jqbONs702e+OFj8a+ji9MxS/jW6F8y21eDTg2BWe4=; b=fW0GDV3uXWZZOhMR7v
	hRULIc3RRKJnDlGxFdppby2C95s2IgF8T2QKAdFoIztjRZ/vvihXAF3Br49/tLit
	2/xG49R2L+hhzPl0WMR/oBo3rlKo67EmnBI89/ksoMW08jmM4kQok0vzw+qSKWyS
	l45oXO1XW5RMNfQZ5baHtiTsg=
From: Zizhen Liu <pointerliu@126.com>
To: Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Jonathan Lemon <jonathan.lemon@gmail.com>,
	xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] xen-netback: set SKBFL_SHARED_FRAG in xenvif_skb_zerocopy_prepare()
Date: Fri, 11 Dec 2026 23:56:52 +0800
Message-Id: <20261211155652.4156412-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnT_lHHRxr8n3_Eg--.43859S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr48WFy5JrWxtF4xCw1ftFb_yoW8KFy8pr
	WUKas0vr4DJF1Ik3WUAF4Y9F4fXFZ8KrW3ur9av3WfZrsFqrn29ry8KryYyFs3ArZ5CrWI
	q34Yqa42vFn8uaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pisa97UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqwc6wWscHUdS2gAA3y
X-purgate-ID: tlsNG-d25034/1797004646-77CD3A5B-F5D35C4B/0/0
X-purgate-type: clean
X-purgate-size: 2298
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xenvif_skb_zerocopy_prepare() currently sets only SKBFL_ZEROCOPY_ENABLE
in skb_shinfo(skb)->flags, omitting SKBFL_SHARED_FRAG (unlike every
other zerocopy producer in the kernel which sets SKBFL_ZEROCOPY_FRAG).

Netback TX fragments are grant-mapped DomU pages that remain writable by
the guest while in flight in Dom0. Because skb_has_shared_frag(skb)
returns false, software checksum paths such as skb_checksum_help() and
skb_crc32c_csum_help() skip linearizing the skb before computing the L4
checksum over guest-mutable pages, allowing concurrent guest mutations
to produce frames with mismatched checksums on egress.

Set SKBFL_ZEROCOPY_FRAG (SKBFL_ZEROCOPY_ENABLE | SKBFL_SHARED_FRAG) so
software checksum helpers linearize the skb first, while hardware
checksum offload and skb_orphan_frags_rx() behavior remain unchanged.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified on v7.3-rc7
(8,839/10,000 checksum mismatches under concurrent DomU mutation before
the fix vs 0/10,000 after).

Fixes: 06b4feb37e64 ("net: group skb_shinfo zerocopy related bits together.")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 drivers/net/xen-netback/interface.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/xen-netback/interface.c b/drivers/net/xen-netback/interface.c
index b233834ec6cc..a7b6e39d8c0f 100644
--- a/drivers/net/xen-netback/interface.c
+++ b/drivers/net/xen-netback/interface.c
@@ -44,15 +44,15 @@
 /* Number of bytes allowed on the internal guest Rx queue. */
 #define XENVIF_RX_QUEUE_BYTES (XEN_NETIF_RX_RING_SIZE/2 * PAGE_SIZE)
 
-/* This function is used to set SKBFL_ZEROCOPY_ENABLE as well as
+/* This function is used to set SKBFL_ZEROCOPY_FRAG as well as
  * increasing the inflight counter. We need to increase the inflight
  * counter because core driver calls into xenvif_zerocopy_callback
  * which calls xenvif_skb_zerocopy_complete.
  */
 void xenvif_skb_zerocopy_prepare(struct xenvif_queue *queue,
 				 struct sk_buff *skb)
 {
-	skb_shinfo(skb)->flags |= SKBFL_ZEROCOPY_ENABLE;
+	skb_shinfo(skb)->flags |= SKBFL_ZEROCOPY_FRAG;
 	atomic_inc(&queue->inflight_packets);
 }
 
-- 
2.43.0


