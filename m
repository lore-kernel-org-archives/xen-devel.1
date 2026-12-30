Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272BD606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=Hoc8xZAc
Received: from list by lists.xenproject.org with outflank-mailman.1552920.1724417 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj13y-0005PU-4T; Wed, 30 Dec 2026 21:18:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552920.1724417; Wed, 30 Dec 2026 21:18:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xj13y-0005PN-1Y; Wed, 30 Dec 2026 21:18:26 +0000
Received: by outflank-mailman (input) for mailman id 1552920;
 Wed, 30 Dec 2026 21:18:25 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xj13x-0005PG-7u
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 21:18:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xj13v-00E86N-RD
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 22:18:23 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b357509-2eae-0a2a0a5409dd-0a2a4508e0f4-36
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 22:18:23 +0100
Received: from [209.85.222.182] (helo=mail-qk1-f182.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b35751e-f659-0a2a45080019-d155deb6e98f-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 22:18:23 +0100
Received: by mail-qk1-f182.google.com with SMTP id
 af79cd13be357-94b098d8ce5so600949585a.3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:18:23 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9529c19192dsm2576379685a.33.2026.12.30.13.18.21
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 13:18:21 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798665502; x=1799270302; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vGP5wCKwTW29QS/UZX8XKCc08eJNzSgXnujnQn8MnDo=;
        b=Hoc8xZAcbx0qKgSLsyw6BZyx/qrqyJA3qZXhif/+6BLf1tbnpIz3vq7/djH5mDyvy6
         OD46Q24joNkCJM+4YxBdu9Zl9KJ9tMMn3ZSc7LvBo2MDXAjVmvNg1gbsuzLvKzmymky9
         sYX3xOeKet+icOkVvq1rPF6v4DJ8wvoKXQkJ2zyPPDbPuqHE/p5urZ0G0sxZFTgUneo6
         amhBdOGCYfytb4jPJbvv+hwOFYAMcpQx0i3/vEayk5GaHmQaIocWZU8D7oegDrgwDutQ
         8Rn1RGHQRwen3TZteyrdGWPxDFCg+Pvf26Tp7OXHhzreuBoeHVmc7bvloBT4KOXTmXr0
         6jPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665502; x=1799270302;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGP5wCKwTW29QS/UZX8XKCc08eJNzSgXnujnQn8MnDo=;
        b=v/wEgHGa5wwUrACpuKgtFNbFPAIMwy6LkHRTF9dpCNnMjaMw2Raae1pPUbxoQz08X5
         qqL/M8wl6lAXj7rPe+RjdPw1Wjg1mhHJcHdxiOmQUJEqTq/yt3jFs+Y5c9GsBhS96H0o
         sXXIoyw7bLNl9Aj08PfzZ9mzqUSQVdEtS54YP3kLmC4QJv1TNAac1BEJH1hsXSZf5Okr
         nSAQPQnYxHhJaZhhdViyyOqfE+j8+XlJNyX6dXhoi57Y6Yr/jrE8rSDcAznecAMcwJ5Z
         n9bOHz+H0790NKGylo2Yvj9voPhLbS+d0kO/KpgUYQuCEkyW325HOAoH0CMrx96Kp1cE
         /vzA==
X-Forwarded-Encrypted: i=1; AL+hErGD+IzK6OUi/5t+Nf8uQG8MFNzYEBJTh2tuyO395IcIn5YnxA0G7VwkEVyno1n/64SgGCksrwl7eT0=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHR74p78ejw6+6W7BEOtxVqBS6+45QcexNWlH4Gzn5lVaqgZTvT
	ZEdh1/QZiVVlANZ1Bm230qg1U3amsl1LCfDXZWFu+poRxbtm/HumE8OwbCmDjBb+iZ4=
X-Gm-Gg: AZFdTZegJSQDIUYB6u1upwV0fnpu5y1uUR1dGqFgTPUUGJRm15We9RHQp6zRKZejiwv
	OHciomxjXoifctUHcRvaKWLm4MZ7zbc2f/xryjPFMGw3+rlAOneT88wG/y5KhfXmgKzV2fZ87Fd
	SDmp7Anx3Fos4OuMWFB1XTP8hasV621n99bVsXZSSJ4OFWKn1pl4hKRwblgDB0y/XiszLI/6M3k
	ZZwCAC6jzVhNYT4iBfKJYIJRBJDjUoV7wrOitVD49uOHURcctmbi/oqst5uT1tFo5hUfiCreYfv
	HIgn7Ijx8FjvOEX1j/46FHkWsB59T9vJi+NGgqrgX5WpvRKQBueyW6IysxWltXlztASc/Xxn0T7
	SEotFvR2X9Eaj8+n6maTLCqYuNs71eDsnrDdEwZta4+ov3YAtcukX8BJsVIB/BSP/7k2eowCUTv
	3ZxH+3nyROfc0YPpf0KneVbGDo4qLpnRuhC4qjl1TA5Belcj6B2oGVbfShN3dpKXRYaQ0OCXI1f
	FGbLK2AzN47EqJ0226j5i9zZgET6EBPpzqpPCavzoIBKyIQMS5ZxTLxfmgL81tNVsYqaJYHrMiT
	uiITLCGsaS9T9MYxpA4x/IMRMRkkGtZfE1/9BL0uXKh7Q1kKy42mYgz3jb4eThBwhQlZDZMnxho
	KHdxHjX9wasChuR+cdhfokgaRmJwrmobGWg==
X-Received: by 2002:a05:620a:171f:b0:96d:d01b:9b8c with SMTP id af79cd13be357-96dd03ab39fmr19170685a.72.1798665501977;
        Wed, 30 Dec 2026 13:18:21 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] xen/gntdev: track which pages of a copy batch are written
Date: Wed, 30 Dec 2026 16:18:17 -0500
Message-ID: <20261230211817.52087-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798665503-D654487B-C7C4BB28/0/0
X-purgate-type: clean
X-purgate-size: 4191
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A batch of grant copies has a single writeable flag, which is set for each
page that gets pinned. When the pages are unpinned, the value for the last
page is applied to all of them.

If a segment that copies to local memory is followed by one that copies
from local memory, the page that was written isn't marked dirty. Reclaim
can then drop it, and the copied data is lost without any error. This can
be seen with a clean page of a shared tmpfs mapping, or with MADV_FREE. In
the opposite order, a page that was only read is marked dirty.

Store the flag per page instead. It is then only read for pages that have
been pinned. The single flag was read even if there were none, and was
uninitialized if the first segment of a new batch was rejected.

Fixes: 779055842da5 ("xen/gntdev.c: Mark pages as dirty")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    This replaces "xen/gntdev: initialize the writeable flag of a copy batch"
    (20261230210101.51389-1-kavi@edera.dev), please ignore that one.
    
    Tested on f69035c81d74 as a PV dom0 under Edera's Xen 4.22 tree (in QEMU).
    Each IOCTL_GNTDEV_GRANT_COPY call copied from a grant to a local page and
    then from another local page to a grant. After MADV_PAGEOUT, the copied
    data was lost in 64 of 64 pages without this patch, and in none with it.
    This was the same for MADV_FREE and tmpfs pages. Pages that were only read
    are no longer marked dirty. UBSAN no longer reports an invalid load if the
    first segment is rejected.

 drivers/xen/gntdev.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 385ba47d0..e141ab846 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -64,7 +64,7 @@ struct gntdev_copy_batch {
 	s16 __user *status[GNTDEV_COPY_BATCH];
 	unsigned int nr_ops;
 	unsigned int nr_pages;
-	bool writeable;
+	bool writeable[GNTDEV_COPY_BATCH];
 	struct gntdev_copy_batch *next;
 };
 
@@ -809,17 +809,18 @@ static long gntdev_ioctl_notify(struct gntdev_priv *priv, void __user *u)
 }
 
 static int gntdev_get_page(struct gntdev_copy_batch *batch, void __user *virt,
-				unsigned long *gfn)
+			   bool writeable, unsigned long *gfn)
 {
 	unsigned long addr = (unsigned long)virt;
 	struct page *page;
 	unsigned long xen_pfn;
 	int ret;
 
-	ret = pin_user_pages_fast(addr, 1, batch->writeable ? FOLL_WRITE : 0, &page);
+	ret = pin_user_pages_fast(addr, 1, writeable ? FOLL_WRITE : 0, &page);
 	if (ret < 0)
 		return ret;
 
+	batch->writeable[batch->nr_pages] = writeable;
 	batch->pages[batch->nr_pages++] = page;
 
 	xen_pfn = page_to_xen_pfn(page) + XEN_PFN_DOWN(addr & ~PAGE_MASK);
@@ -830,9 +831,12 @@ static int gntdev_get_page(struct gntdev_copy_batch *batch, void __user *virt,
 
 static void gntdev_put_pages(struct gntdev_copy_batch *batch)
 {
-	unpin_user_pages_dirty_lock(batch->pages, batch->nr_pages, batch->writeable);
+	unsigned int i;
+
+	for (i = 0; i < batch->nr_pages; i++)
+		unpin_user_pages_dirty_lock(&batch->pages[i], 1,
+					    batch->writeable[i]);
 	batch->nr_pages = 0;
-	batch->writeable = false;
 }
 
 static int gntdev_copy(struct gntdev_copy_batch *batch)
@@ -921,9 +925,8 @@ static int gntdev_grant_copy_seg(struct gntdev_copy_batch *batch,
 			virt = seg->source.virt + copied;
 			off = (unsigned long)virt & ~XEN_PAGE_MASK;
 			len = min(len, (size_t)XEN_PAGE_SIZE - off);
-			batch->writeable = false;
 
-			ret = gntdev_get_page(batch, virt, &gfn);
+			ret = gntdev_get_page(batch, virt, false, &gfn);
 			if (ret < 0)
 				return ret;
 
@@ -941,9 +944,8 @@ static int gntdev_grant_copy_seg(struct gntdev_copy_batch *batch,
 			virt = seg->dest.virt + copied;
 			off = (unsigned long)virt & ~XEN_PAGE_MASK;
 			len = min(len, (size_t)XEN_PAGE_SIZE - off);
-			batch->writeable = true;
 
-			ret = gntdev_get_page(batch, virt, &gfn);
+			ret = gntdev_get_page(batch, virt, true, &gfn);
 			if (ret < 0)
 				return ret;
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)


