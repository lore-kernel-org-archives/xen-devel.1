Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8888606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h+KSkkta
Received: from list by lists.xenproject.org with outflank-mailman.1517906.1706775 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaG-0000c3-5z; Tue, 08 Dec 2026 06:21:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517906.1706775; Tue, 08 Dec 2026 06:21:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaG-0000ao-1w; Tue, 08 Dec 2026 06:21:52 +0000
Received: by outflank-mailman (input) for mailman id 1517906;
 Tue, 08 Dec 2026 03:44:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <songmuchun@bytedance.com>) id 1xam8K-0004dt-Ii
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:44:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xam8J-00Ai5x-Vo
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 04:44:51 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177c99-2eae-0a2a0a5409dd-0a2a450283a4-38
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:44:51 +0100
Received: from [209.85.215.182] (helo=mail-pg1-f182.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177d31-4900-0a2a45020019-d155d7b6d05e-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:44:51 +0100
Received: by mail-pg1-f182.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso1654097a12.2
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 19:44:50 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.44.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 19:44:48 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=bytedance.com header.i="@bytedance.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701489; x=1797306289; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1LklCMQud0Ind+xYVINrq4C5Ox9h4FLTI3gq2XYNoZg=;
        b=h+KSkktaz8O5V43MkCgl86ooo3dmp7jeNCms4QsFCzZcO68jc6IkP9z/2UeKWobww4
         a1Nx2o3UxK0PTdYjK0VRfrRoJAvOltYVu5HeFTUjxkSpwehXFeWMEK5txqAa5ad5ParP
         g+87RM1rauA8Zx4VmzdDmqZfLTQ+XGOni6GNWTnCsA/OixYimQLOfXqxeTjRMxdaPwfc
         qe9Jwuuccz6s1nE6vI0MOfgwabLu/wxoCB4mZsLisr1IurOrDcgo3BQOAhSz4KBSrQix
         acvz1bNZW0bECw7p/nvkHqOsH82RbuP4wSahVS+zUBU7ryRd1lkOzaGqM9ZJ1/NpXurr
         z+5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701489; x=1797306289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1LklCMQud0Ind+xYVINrq4C5Ox9h4FLTI3gq2XYNoZg=;
        b=OSSzbKdLzgzRNXZSmCepsZixTSrFsYlDmy9aWOsVGcMGEnHoD8LAMem/EIpFUgV01m
         JZSU4C4adEYsH2gR1tuO9NWQXZDCahZUj8LErxhhPGvFH5NmxEY9Oq2AY2rX00RJN4Ry
         EzTw1fWaY1LF4EBx37qpCQzF9m2cZhLa2jHscckERbh5GZ5wm/0vEwPHOKJQKcw6+kth
         6RSdpxDGmaa8ppQbnTB3yMDVey98wQ47cOsQvDuROU+B26pbb1TO26RWTs4u65DvbZqx
         dgsd49QQlxEc27hjxL6ZE9L7uhF35haYWVrZmgdJ7hv9l5FrUF/79kp+qxUMpfOt+pOY
         ooTQ==
X-Forwarded-Encrypted: i=1; AL+hErEWzZhodL23FP7f6FsnnmybH2F4NtHBnMEPWeOujUFXNmK35ZwvBGBZSrAu9bRuJOlNJOeJTiO+oe8=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGHP0YwDUQrUblJ/8mHX4RuOGgLMxRR5DV+zZcI9PArOq2OFcsJ
	6FrRGi/9FODtblZSYsrSE0ENDJUKJnwVuUsLEWoUI+z79Xu+eTQXHKxbvRuKM7cUSYk=
X-Gm-Gg: AZFdTZfDfENHFZZxySk9XcCC+UybGT24y8BmNt77FWawPk4wh9ssR1fRU27sWRobN0k
	53W1PbzyXLgY72ObeUw0fzHd9NLAWFVpfm11yCdydBguRZANaxRdhO4U9oH770ib1kIqN82FThR
	FZkMPZUK+gEJM0/1XU8i5TEAOhGy0i9qwmnPB38zOwfLJ1qE4RitsbX7l6r2oG2eJHI8MY2HXNG
	3YAsVbTzrJGXS3AFZc5qZmwhy+bcqmcMMxyCF8Pmzm1qjKNZK7W9W1rdYR6TFlHDt2rlR6f4Ika
	+b13dIiE2tlAaivNk5rPPnTy67v0ZGXfcKjHgRc8gfdyORj6ZHLtTxFLUQDhwc5ArguzZPzs20F
	SYqx6B3TTayvt4OBkKCvLCKtlz6RF+TXcHlpBnOgmWGF2RQ4LErMl/Ia3CZI74v6nHFCAEZSylM
	h5lRjhC1QnRYyvKwjh5bhnLa7V6yUzL6HyE7QMWN+MtD0EEWvvjjxFBdcaAtvGS0miVJowe5hku
	lM9KCMcYuu4PY+mKHnS+K6Jt1Md1XC9ydo7j+EnO/rgNgjUnYQBeYsRHJagUhTPcBO9m5CBCECe
	AWhzt/eyD1cIkZufTx5wgl1SZaUaOfKyBew4t8udLXB6sr5bf40=
X-Received: by 2002:a17:90b:1d50:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3b5e064d953mr11684452a91.61.1796701489045;
        Mon, 07 Dec 2026 19:44:49 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org
Subject: [PATCH v4 1/4] mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
Date: Tue,  8 Dec 2026 11:44:28 +0800
Message-ID: <20261208034431.2106799-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208034431.2106799-1-songmuchun@bytedance.com>
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1796701491-F29966C6-23897456/0/0
X-purgate-type: clean
X-purgate-size: 3074
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mask-encoded compound_info requires every folio's struct page array to be
naturally aligned to the folio size.  Move MAX_FOLIO_VMEMMAP_ALIGN next to
MAX_FOLIO_NR_PAGES in mmzone.h and gate it on compound_info_has_mask() to
express this requirement directly.

LoongArch and RISC-V include vmemmap-optimization.h only for this macro.
Drop those now-unneeded includes.  This allows vmemmap-optimization.h to
include linux/mm.h in the next patch without creating a circular include on
LoongArch.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
---
v4:
- Collect Acked-by from David Hildenbrand

v3:
- Drop the unused RISC-V vmemmap-optimization.h include and update the
  description (suggested by sashiko-bot)

v2:
- New patch
---
 arch/loongarch/include/asm/pgtable.h | 1 -
 arch/riscv/mm/init.c                 | 1 -
 include/linux/mmzone.h               | 2 ++
 include/linux/vmemmap-optimization.h | 9 ---------
 4 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index f87603135131..cf29a4c8ac59 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -72,7 +72,6 @@
 
 #include <linux/mm_types.h>
 #include <linux/mmzone.h>
-#include <linux/vmemmap-optimization.h>
 #include <asm/fixmap.h>
 #include <asm/sparsemem.h>
 
diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index ba63d7cd5240..467ddb6601e0 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -27,7 +27,6 @@
 #include <linux/hugetlb.h>
 #include <linux/kfence.h>
 #include <linux/execmem.h>
-#include <linux/vmemmap-optimization.h>
 
 #include <asm/alternative.h>
 #include <asm/fixmap.h>
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index d65c75f46562..3ce98bb398da 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -95,6 +95,8 @@
 #endif
 
 #define MAX_FOLIO_NR_PAGES	(1UL << MAX_FOLIO_ORDER)
+#define MAX_FOLIO_VMEMMAP_ALIGN	\
+	(compound_info_has_mask() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
 
 enum migratetype {
 	MIGRATE_UNMOVABLE,
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 0ae8a96a0874..b77a3161419e 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -14,15 +14,6 @@
 #include <linux/mmdebug.h>
 #include <linux/mmzone.h>
 
-/*
- * HugeTLB Vmemmap Optimization (HVO) requires struct pages of the head page to
- * be naturally aligned with regard to the folio size.
- *
- * HVO which is only active if the size of struct page is a power of 2.
- */
-#define MAX_FOLIO_VMEMMAP_ALIGN					\
-	(vmemmap_optimization_supported() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
-
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
 #define VMEMMAP_OPTIMIZATION_SIZE		(VMEMMAP_OPTIMIZATION_PAGES * PAGE_SIZE)
-- 
2.54.0


