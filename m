Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3ABC606A31F
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 17:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bfnm0CNE
Received: from list by lists.xenproject.org with outflank-mailman.1555185.1725286 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xk2kR-0003sX-PH; Sat, 02 Jan 2027 17:18:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555185.1725286; Sat, 02 Jan 2027 17:18:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xk2kR-0003sO-LY; Sat, 02 Jan 2027 17:18:31 +0000
Received: by outflank-mailman (input) for mailman id 1555185;
 Sat, 02 Jan 2027 17:18:30 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xk2kP-0003rD-NK
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 17:18:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xk2kO-002JMb-Af
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 18:18:29 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b39311b-2eae-0a2a0a5409dd-0a2a4504b61c-26
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 18:18:25 +0100
Received: from [117.135.210.4] (helo=m16.mail.163.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b39315f-b57f-0a2a45040019-7587d204e604-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 18:18:25 +0100
Received: from shaos-yushu.wingtecher.com (unknown [])
 by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wDHf2BKMTlrU3soSw--.61227S2; 
 Sun, 03 Jan 2027 01:18:03 +0800 (CST)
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
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0F
	3XbfHdKmFnpKKR1UGHzy2q73C1TvBV/9XDwWCJEpg=; b=Bfnm0CNEYDAKsOltC2
	CHuHDbyQ9o3KeK3IA28CD/AYy9tIhqzSJN3F3pHi5G42qyefo+Z1U0p+fsY78vof
	heta2IcxwX0NgH6gnFKqHav5g3c0VS/FQNh689xs2xkqFUig+SeIae5675vfUI9K
	YZt0NyvyYF86HEdMJhCKa/owM=
From: Shawn Shao <shawnq1@163.com>
To: jgross@suse.com
Cc: sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com,
	xen-devel@lists.xenproject.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH] xen/scsiback: reject empty indirect scatterlists
Date: Sat,  2 Jan 2027 17:18:02 +0000
Message-Id: <20270102171802.991921-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDHf2BKMTlrU3soSw--.61227S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF43Aw15Cr1xXF4kXw45GFg_yoW8Ww1kpr
	WfKanIyrn8Wa1xAwnaya4vgFy5Can0yFWYkFy7Z3Wavrs7XFWfGry0ya4SvF1rAw18CF12
	yr4Dtr17Zr4UGaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jIbyZUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwuHlWs5MUsOLAAA3c
X-purgate-ID: tlsNG-ebf023/1798910305-514D3B50-FA3F3176/0/0
X-purgate-type: clean
X-purgate-size: 1670
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a guest supplies an indirect scatterlist, xen-scsiback maps each list
page and totals its descriptors. A page with a zero byte length passes the
alignment and bounds checks. If every indirect page is empty, the total
segment count remains zero, but the backend still calls `sg_init_table()`
with the zero-sized allocation. `kmalloc_objs(..., 0)` returns the non-NULL
`ZERO_SIZE_PTR`, so the allocation's NULL check does not stop the call. The
scatterlist marker setup then accesses `sgl[-1]` and faults in the backend
domain.

Reject an empty aggregate before allocating or initializing the scatterlist.
The caller's existing error path releases the mapped grant pages and reports
the request as failed.

Fixes: d9d660f6e562 ("xen-scsiback: Add Xen PV SCSI backend driver")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: `W=1` build of `drivers/xen/xen-scsiback.o`, exact zero-count source
        trace, `git apply --check`, strict checkpatch.
Reproduction material: https://gist.github.com/shaos26/6b0afb50b3e5c3e39534ea5b12e2686b

 drivers/xen/xen-scsiback.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/xen/xen-scsiback.c b/drivers/xen/xen-scsiback.c
index 4204b555c908..899912ffdea7 100644
--- a/drivers/xen/xen-scsiback.c
+++ b/drivers/xen/xen-scsiback.c
@@ -536,6 +536,10 @@ static int scsiback_gnttab_data_map(struct vscsiif_request *ring_req,
 				return -EINVAL;
 			nr_segments += n_segs;
 		}
+		if (!nr_segments) {
+			pr_debug("invalid empty sg list\n");
+			return -EINVAL;
+		}
 		if (nr_segments > SG_ALL) {
 			pr_debug("invalid nr_seg = %d\n", nr_segments);
 			return -EINVAL;


