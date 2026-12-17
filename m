Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE9E606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPxJJFQF
Received: from list by lists.xenproject.org with outflank-mailman.1538455.1717611 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeIR8-0004PQ-4z; Thu, 17 Dec 2026 20:50:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538455.1717611; Thu, 17 Dec 2026 20:50:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeIR8-0004PJ-2H; Thu, 17 Dec 2026 20:50:50 +0000
Received: by outflank-mailman (input) for mailman id 1538455;
 Thu, 17 Dec 2026 20:50:48 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oss.patchbox@gmail.com>) id 1xeIR6-0004Ox-Cl
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:50:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeIR5-00FPOk-Aj
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 21:50:47 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b244b18-8faa-0a2a0a5109dd-0a2a450984a2-34
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 21:50:47 +0100
Received: from [209.85.161.54] (helo=mail-oo1-f54.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b244b26-be1a-0a2a45090019-d155a136d86d-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 21:50:47 +0100
Received: by mail-oo1-f54.google.com with SMTP id
 006d021491bc7-6d290b10a35so521686eaf.2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 12:50:46 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86618ab6da5sm6624773a34.0.2026.12.17.12.50.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:50:44 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797540645; x=1798145445; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0NU7N2OF5oFA9YNOWUjkmOLlctQ5PWfW1/MJ78WLiE=;
        b=NPxJJFQFU3/R2uhz+XQwZJbVo1mL9vmRM1fufLE68ksSV97lCApvwDLy5MExGUc4y7
         PiQ7txVZ5MlPunrlZAflfO0rBfnYYcURjR+oaaUiGKFV+AFrPlaz8rbHLpUvkoXfmU8K
         vROOcg+rAIq9Z9PsrElD9c/FKSXkRIr7hegapqNfh93NKAZj1r/22pg5BdDyorNK+Cdk
         Wdow9rFWo/R/GulogTGlzZ4fBvtkMCcRuubUgLn/PAOiFTRkCU7JAORYMTzgcPtHttWM
         z6QQCJW2pACUK/tWAJZqnryKHsY9tcijl1+SyciAJGiR2l26ETvOoMU1IFMEunthX6DN
         pM0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540645; x=1798145445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0NU7N2OF5oFA9YNOWUjkmOLlctQ5PWfW1/MJ78WLiE=;
        b=wKdlNzfUil7jQn2m1lZz1BuSYhbBn4v3ojR1JpFRi3W7qkZA4HxgL/EI1bbV8n5cMd
         cLfItkmawRDH8nOwPza3mzH1QTYtih6XUeBuwZWEHxBLR502qkC7w/zVBWfr6wPtoLRy
         ImIc48WwQoK5WOzL50JtPnoKUfEMXqBmGgY15smWytOJXfU8oj81F0+X1HedDQefsm8S
         LXC6XTvWqn9JYP8zHbdAvMjUzhX2TXjZIlf6UcEWzRbs36YFeWqjnfYyQNUFyhDTDyCu
         6r6KwNA60HjpPM6fAlvFkSgSn8CMH7F3KkQzBoSxAoio72kpKBYtg13f9NpwzoiPjBeH
         xUAA==
X-Forwarded-Encrypted: i=1; AL+hErH5XLVlxA8TQnF28zvxWSr59B6SMrOFVubYM3+yvnLKbvOiALLZS8SUGvNFXaSejhEqEqgRsaEkZbo=@lists.xenproject.org
X-Gm-Message-State: AB4q+uE0iHQzTdUIyjcNDqyb1EXJ4LgUw5WUUfzeYtUOpAJ/0I69Dqf3
	P/0q/9XNavNR5iO1gZd3mPeh1kp7OTVqTZ+K86pXTGeiA9Ut9FDfKhYW
X-Gm-Gg: AZFdTZdwgq7RWTzGeeYJD/t3VHcbLCLvH1cpIKQWZyG3U1ZtShZeBaSW59bDQk0F0td
	05YBUbO/4u4m6WuRp5sxDPtQfn8gXHFYxzVIboLyxLQAf9uqULi8S3YieYyBAgPreSz8J4RRqmL
	CssUd36AmynA13HKhUA08nwkVlAY1RGaDR3/v8gLS6MC59zD7KN184UtV1B6jYfAF7lZtscNYLa
	u7syyYUCN2BnXC3B8k5dAEgVTaQStYeWSUHSAB5x9xWcLqy60pb07UunGeRVKNqRhSEOWtOMYFS
	YbRJdbeC3hxdSyBVpYrLly7v9c6n5z8RgTbvgSSnGQ3WGnHmRyBLA38nGvR9hmKbuWAFHtEE4ak
	iT6KzB/DsQYu5JGTQj0GzQdkjE49eiWjn2RGUnLux7XGfOQ+9kpb+hDR0pZ0W97O9lQUFNMd7S+
	lRTZ+Zdv8rw4KCzubLy7E43j5briFHUHDi2GZMgtaT7yaoLj7ziA2xP5A+Un5EMtCTgSFXiC6qF
	b6Qb8DWnlD6meHGz2YXTYtUPPVjyfPpKyfL8tY8QyHvtKaMUYYo5aq9QqH/hZve7Zb3W94Z/Ftp
	Owv7kXohavaqZERwiKaUprV32UrwBtaWbP6IjAC0uLyc0OUav3mw1JTxhJibdOQi7PVVtTJ7GEf
	1shFIB44R807nAUuUA2CiQFN7KsHvddpKwd2+AXhTEr5R6um8FCdT7ljvCgXitz9KPELhtqEKn4
	3gFp4IbAHNsJ1O
X-Received: by 2002:a05:6820:1386:b0:71b:78f0:73b6 with SMTP id 006d021491bc7-725d9183cb0mr2545414eaf.48.1797540645198;
        Thu, 17 Dec 2026 12:50:45 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: jgross@suse.com,
	sstabellini@kernel.org
Cc: oleksandr_tyshchenko@epam.com,
	oleksandr_andrushchenko@epam.com,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/front-pgdir-shbuf: allocate the page directory with alloc_pages_exact()
Date: Thu, 17 Dec 2026 20:44:51 +0000
Message-ID: <20261217205040.1285857-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1797540647-BFAD0034-4DFBB150/0/0
X-purgate-type: clean
X-purgate-size: 3271
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The page directory is granted to the backend but allocated with
kcalloc(). If the backend still maps it at free time,
gnttab_end_foreign_access() defers the grant and takes a page reference
to keep the memory, but get_page() refuses slab and large kmalloc pages
with a warning, so kfree() returns memory the backend can still write.

Use alloc_pages_exact()/free_pages_exact() as grant_table.h requires,
like commit 5cadd4bb1d7f ("xen/9p: use alloc/free_pages_exact()") did
for 9p.

Fixes: b3383974fee2 ("xen: Introduce shared buffer helpers for page directory...")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to help write and run this test.

Tested on xen/tip for-linus-7.5a (8ad9434335a2) in a KASAN and DEBUG_VM
guest running as an HVM domU under QEMU's KVM-based Xen emulation. A test
module calls xen_front_pgdir_shbuf_alloc() and then unmap + free, as
dbuf_free() in xen_drm_front.c does, and a test-only hook in grant-table.c
makes ending access to the directory refs fail for 3 s, as if the backend
still had them mapped. With a one-page directory (kmalloc-4k), without
this patch:

  WARNING: include/linux/mm.h:2318 at gnttab_end_foreign_access+0x6e3/0x9d0, CPU#0: insmod/78
   xen_front_pgdir_shbuf_free+0xd0/0x180

With 2100 buffer pages the directory takes three pages (large kmalloc).
kfree() gives them back to the page allocator while they are still
granted, and when the backend unmaps, the deferred put_page() hits a
free page:

  WARNING: include/linux/mm.h:2320 at gnttab_end_foreign_access+0x6ec/0x9d0, CPU#0: insmod/77
  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:1990!
  RIP: 0010:gnttab_handle_deferred+0x3f5/0x5a0

With this patch both cases are clean, 3 of 3 each: the directory pages
keep a reference until the backend unmaps them. W=1 is clean.

 drivers/xen/xen-front-pgdir-shbuf.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/xen/xen-front-pgdir-shbuf.c b/drivers/xen/xen-front-pgdir-shbuf.c
index 428187edf85d..3326d016274f 100644
--- a/drivers/xen/xen-front-pgdir-shbuf.c
+++ b/drivers/xen/xen-front-pgdir-shbuf.c
@@ -123,6 +123,8 @@ int xen_front_pgdir_shbuf_unmap(struct xen_front_pgdir_shbuf *buf)
 }
 EXPORT_SYMBOL_GPL(xen_front_pgdir_shbuf_unmap);
 
+static int get_num_pages_dir(struct xen_front_pgdir_shbuf *buf);
+
 /*
  * Free all the resources of the shared buffer.
  *
@@ -138,7 +140,9 @@ void xen_front_pgdir_shbuf_free(struct xen_front_pgdir_shbuf *buf)
 				gnttab_end_foreign_access(buf->grefs[i], NULL);
 	}
 	kfree(buf->grefs);
-	kfree(buf->directory);
+	if (buf->directory)
+		free_pages_exact(buf->directory,
+				 get_num_pages_dir(buf) * PAGE_SIZE);
 }
 EXPORT_SYMBOL_GPL(xen_front_pgdir_shbuf_free);
 
@@ -480,7 +484,8 @@ static int alloc_storage(struct xen_front_pgdir_shbuf *buf)
 	if (!buf->grefs)
 		return -ENOMEM;
 
-	buf->directory = kcalloc(get_num_pages_dir(buf), PAGE_SIZE, GFP_KERNEL);
+	buf->directory = alloc_pages_exact(get_num_pages_dir(buf) * PAGE_SIZE,
+					   GFP_KERNEL | __GFP_ZERO);
 	if (!buf->directory)
 		return -ENOMEM;
 

base-commit: 8ad9434335a28a826943eed95420f99b19d69f98
-- 
2.56.1


