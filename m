Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEBA606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xq43Yrg3
Received: from list by lists.xenproject.org with outflank-mailman.1544876.1720060 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxSy-0000Di-Mn; Tue, 22 Dec 2026 10:51:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544876.1720060; Tue, 22 Dec 2026 10:51:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxSy-0000Db-K1; Tue, 22 Dec 2026 10:51:36 +0000
Received: by outflank-mailman (input) for mailman id 1544876;
 Tue, 22 Dec 2026 08:57:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <mohammed.saad.alquraini@gmail.com>)
 id 1xfvgT-000779-84
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 08:57:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfvgS-0037OZ-Gx
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:57:24 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <mohammed.saad.alquraini@gmail.com>)
 id 6b2a3b5f-e002-0a2a0a5209dd-0a2a450abb40-46
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:57:24 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <mohammed.saad.alquraini@gmail.com>)
 id 6b2a3b74-f2d2-0a2a450a0019-d155802ec8e9-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:57:24 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso3582585e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:57:24 -0800 (PST)
Received: from MacBookPro.tailc5ff58.ts.net
 ([2001:16a4:13:60fb:f46a:92ce:2d9a:7e74])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102b098sm209992535e9.7.2026.12.22.00.57.18
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 22 Dec 2026 00:57:23 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929844; x=1798534644; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pp0+EK9qT+2x97VpWV+18OgYEVa59SzBods16eP9daY=;
        b=xq43Yrg3yQ+vxWTyILFRUmUVwl2oQeFidmCVFEpqprF3jLLZLBDg4wEj7xaoTh15HP
         gVrGa50A2VaFYvSG+wnUDdf4057CzfSZ1aKDelpWt0MMYncNXHI/kNuvMyyL9Ix6zIks
         UHyCRwuCJiY8+vUUP5J1Q/ttA+I3d4EHGzOsu0UeHlEAeAkhCpqJBXSR65ymEmF696TV
         Odfff5riM7xaxpOmGyTagL3HDTI579Wzw3KhnMGEraTFq/9ufsH8px8hFtH+uVTzUovz
         c9eL8kLJsbnJ/sG2d+5NC0EomCRKOBqOgw+OoatM5kzSudhxmgyE5l++NqV9/BQ+NRnL
         eGtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929844; x=1798534644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pp0+EK9qT+2x97VpWV+18OgYEVa59SzBods16eP9daY=;
        b=ZI4H+zsqJvrGxF4T70wdqtZEn8Yq0zWkBGqnFifBLDJx8g5/Mquw9JaeuCt184FJCO
         4Air1uKu9qPm6jAmLq1z528p6EfhtrrhnMKBk9Ut1vophqaEUiyndRIXMQ6ZoDjLsIhM
         upURDCFrQRFRG4MHXyk9L+s7tWMKJtqGEs4JtczjCfraOBQrpqf8di3TLyAKfYbODGMu
         ARocreZSPqzzclG6jhWy4l8qi7o/QB9T7Q8V5ETsytKql1M+YzKJPoSW0HqBFC/XFcPr
         QfOZHh+CMbNXK6OKVivjfAifPafMlF7aucSE/WKUdmG5rwU8a2ZFQws4OjyOHS+eCkM3
         Qotg==
X-Forwarded-Encrypted: i=1; AL+hErFpxEbXGJq8/zyIsU9USpK8fAYicmOPmROxRmx4/xjDqOa6t6pf45hB8Sdqued2xKph1jzCQVZvF34=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFnpP+MbAUtTy+3j5zNlgnwCU8faPRA304PB9SyTWWQbss40l+P
	aiWVAjwAf0ByIxGZGxjcGi4XwgYMaa/30jdySPnYbxIlZNEIJIcFX42I
X-Gm-Gg: AZFdTZcZU5UzSAWAJYb+aYjk5Hsw/fiVIOAWkpRevBIBbEVIxpX9L86iG/JvAvUCcyk
	MWWUrr0KEYTmKqC8gI9KD1WLuWHnJJo0ce8RwPVlvN2meeBQggt3gysyJ4MaWRQ/SDtbREiK+xE
	NJN9FEMCd9hbMXWQPjT6eC7YjMSkI+7V5byYWdv7ZIF5We18W6y3o/gBf+Fo3+JyWSoTGyRkh1t
	+681plv3u0uWu0lTJ7J57r8Uxse4fDxuifAhtBMgCfrIA+VsXxYQQwK1cOBPdsLwL2kfX1JTyCO
	zF9rEg52xmmI42BalC3atfl6MvgHUB6LylJ4zvAEkdPlnNvHXkZJzAr//8Q6XmSHNUb6AB9+K6w
	/ykaboY2Unv0rTfMD64N4aIQpSKITmBuDeoM3Hb2D9xR2lgtEaZ08ZLwzqfjLVX0jiSreGQMKSQ
	Z0LSKTVa8UOVU4po+keKOTrZ6ECBYNpsI3YNshtX/PESDGapysZnQ+/aANPCTl6DQI/dXShX16r
	ABX0g7WcWJBIW/yN/DIjKsn9F9tFHnK5wyVefT8jypKaWmM3Niuo7jMDb3J7LPjPQmh6oO9JtNm
	cV81J9Feessoz24i/DkUqKhAjY5znuHZy6eT+c+XaK1oHYUeX0y2dBsvPamJ3mdPyu1UuVCck4i
	Pomwq48WtsnowakxWtetC5qCkRVHAmRJIRQ==
X-Received: by 2002:a05:600c:e41a:b0:4bd:c354:3892 with SMTP id 5b1f17b1804b1-4bdcf85bb6fmr21524885e9.2.1797929843743;
        Tue, 22 Dec 2026 00:57:23 -0800 (PST)
From: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	v9fs@lists.linux.dev,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>,
	stable@kernel.org
Subject: [PATCH 1/2] 9p/xen: don't read the ring order back from the shared page
Date: Tue, 22 Dec 2026 11:57:12 +0300
Message-ID: <20261222085713.34698-1-mohammed.saad.alquraini@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1797929844-50CCBCFC-D233ECE9/0/0
X-purgate-type: clean
X-purgate-size: 2809
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xen_9pfs_front_alloc_dataring() publishes the data ring order to the
backend in the shared intf page, and the frontend reads it back from
there: XEN_9PFS_RING_SIZE() uses it to size and mask the in and out
rings, and xen_9pfs_front_free() uses it to bound the grant revocation
loop and to size the free of the data pages. The intf page is granted
to the backend with write access, so a malicious or buggy backend can
change the order after the rings have been allocated.

With a larger order, p9_xen_request() can write and p9_xen_response()
can read past the end of the data pages, at offsets the backend can
choose through the ring indexes in the same page. At teardown,
xen_9pfs_front_free() can read and write past the end of the intf page,
and free_pages_exact() frees pages beyond the end of the allocation.

Keep a private copy of the order in struct xen_9pfs_dataring and use it
instead.

Fixes: 36f9967531da ("9p/xen: increase XEN_9PFS_RING_ORDER")
Cc: stable@kernel.org
Signed-off-by: Mohammed Alquraini <mohammed.saad.alquraini@gmail.com>
---
 net/9p/trans_xen.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 690d941236b6..9c02aab53584 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -22,7 +22,7 @@
 
 #define XEN_9PFS_NUM_RINGS 2
 #define XEN_9PFS_RING_ORDER 9
-#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE(ring->intf->ring_order)
+#define XEN_9PFS_RING_SIZE(ring)  XEN_FLEX_RING_SIZE((ring)->ring_order)
 
 struct xen_9pfs_header {
 	uint32_t size;
@@ -38,6 +38,8 @@ struct xen_9pfs_dataring {
 
 	struct xen_9pfs_data_intf *intf;
 	grant_ref_t ref;
+	/* intf->ring_order is backend-writable */
+	unsigned int ring_order;
 	int evtchn;
 	int irq;
 	/* protect a ring from concurrent accesses */
@@ -299,7 +301,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 		cancel_work_sync(&ring->work);
 
 		if (ring->data.in) {
-			for (j = 0; j < (1 << ring->intf->ring_order); j++) {
+			for (j = 0; j < (1 << ring->ring_order); j++) {
 				grant_ref_t ref;
 
 				ref = ring->intf->ref[j];
@@ -307,7 +309,7 @@ static void xen_9pfs_front_free(struct xen_9pfs_front_priv *priv)
 				ring->intf->ref[j] = INVALID_GRANT_REF;
 			}
 			free_pages_exact(ring->data.in,
-					 1UL << (ring->intf->ring_order +
+					 1UL << (ring->ring_order +
 						 XEN_PAGE_SHIFT));
 			ring->data.in = NULL;
 			ring->data.out = NULL;
@@ -380,6 +382,7 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 		ring->intf->ref[i] = ret;
 	}
 	ring->intf->ring_order = order;
+	ring->ring_order = order;
 	ring->data.in = bytes;
 	ring->data.out = bytes + XEN_FLEX_RING_SIZE(order);
 
-- 
2.50.1 (Apple Git-155)


