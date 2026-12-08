Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72476606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IiYYFpv5
Received: from list by lists.xenproject.org with outflank-mailman.1517904.1706771 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaF-0000Yh-V3; Tue, 08 Dec 2026 06:21:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517904.1706771; Tue, 08 Dec 2026 06:21:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaF-0000Ya-Q0; Tue, 08 Dec 2026 06:21:51 +0000
Received: by outflank-mailman (input) for mailman id 1517904;
 Tue, 08 Dec 2026 03:44:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <songmuchun@bytedance.com>) id 1xam8F-0004cL-Lc
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:44:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xam8E-00Ai5x-Jz
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 04:44:46 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177cc0-2eae-0a2a0a5409dd-0a2a4509defe-44
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:44:46 +0100
Received: from [209.85.214.181] (helo=mail-pl1-f181.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177d2c-be1a-0a2a45090019-d155d6b5bc9c-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:44:45 +0100
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f037bc348dso30316825ad.0
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 19:44:45 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.44.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 19:44:43 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=bytedance.com header.i="@bytedance.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701484; x=1797306284; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xIOY1Vj5NNlLv+7E5+6FKq7wUc2wrqeXcxSk2wbPR/Y=;
        b=IiYYFpv5SaFm7y6hlzSeTNAUUpRT21TUQW4+thunkPfq61JXCAhRn2mc+5FHhwrCuS
         mJ6YJwmsAsbNSFQ9pd9p8hpSd2et3vr0vsnVOcRgQZbmy+nS0dX84v5SmneUBENGCmkf
         YVBdUyE2lz8SgYqJ7v/c6Mge+huRb7dzW4rGgT2vy+oR5K02g3+HK13w1r0OeWtIJ9d7
         82fO+KIB/JW7YIlH56lB8hnzbcdsZI3I0Tl/jHQI313+U6kXfJ5RFUfs2H6JNsjPTDMc
         YjIuDPz4qYV4G8uUJn6t03F+5ki9t4j+GYp4BjrSZgG1baifLzzFL3FyVT+mPjolPSeS
         owNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701484; x=1797306284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIOY1Vj5NNlLv+7E5+6FKq7wUc2wrqeXcxSk2wbPR/Y=;
        b=l2w8EEasGKO2FI8m4zIIFGTpaROz/RpF0F1FleYkKJ5N78kqoFuQe1f0s0hpeykndO
         07c/rTUqBm1C41ixqblr9WCpe+68ep2N3FA7y4vJgQUysEiAddZj4pUu9E/kImN9NbLq
         5yVSFTIu87k4Deixhf1ACJhznkZS0S695rBesUwzySdYDotP1O2vF/A+qCyBDDAzy9yO
         DMmzj8iCmPTOPHScVOj5A2Uic8DPHIpp3tXJ8gO0A2yl6ldmYe5Wnvo0KNCQp/CUCnAQ
         2zWr9ivmgpOlpbhzrL8XGLO57MoNiZJwRxKRT8rla6QNdNfG4+PtD3stVunvh4EIhXhF
         XSKg==
X-Forwarded-Encrypted: i=1; AL+hErHSeJm4u2rg62o1/wtOpr5flb+5aDscRSoJqmfnyiOs2iYmZT/K4VyVQMCRT3jO13ipvfrfgegxA+M=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFNfQeedfrdhsyewl/fDMeq6zL0l2Y/t7peAHG9qSoevHq6ECtM
	GUwC0RCw2Wt6wpogSgVhQ4MfagY8jmfBm9Tlix2XxBF1y9sLqrrDQME0v5tJnb/SHEs=
X-Gm-Gg: AZFdTZdjGvld9N7hRfz39I73aRMrXah9Xq2CxeSkniQ4fRRrUUSpVd6vkH5LMWSf3u9
	pvM4ltLYrXLRJ4AJkYtGh/bt5Ww6uGe6Y0/zu4Wx35VrJ/up+JHwNSzLx5t5gRMSvBJYUhAJnz5
	hJ/wKmINOAXkplNUBuBGoiOG7yBdTem5k9dx39cFkrccbEDJwHWAfvGnsALVh5n32Mb3yNJ/AS6
	GFwSNKMMqVCLBBKyPIzsLeLYnxEFTnciwoKbhsafhB3YQ5T+a9kanwiXIyUpz5l8hJVz8Ogf5UA
	Nl7m53lf04IC4lSCpMw3/R5Uy7VnbpK41J6rTrnCN6u0Ndemx/Y87JhkY2h0wSU5hqTHNcJjWwL
	cpdR2fdRcwp6OVfZNXaFtzr2B6MDIiPfyyWTr3hm+qtFO38EadtmtZZT1f5pxng/hc+w68p7rli
	3yAfbDrf8ONwh3ScWTgfkUIYSTvs77dPx+aANMgJrlmsipthZunFSxDmqRWGQavn62vZ42Ts1J0
	Eek/CnogkZ8lotASmOofdNABcqSgwtEZx6CmbwX0QQ+rJv1M+RW7HQ+Eaj8Gwrtw+/M1FMFeWpw
	jG3fXnTwJIcCgIR2c5j0eWoWIRABdUk56iPMUyCqNG2F7fwuptwDep+WjMBd4QCDHX8n7Q00
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b5e067ebfamr11483246a91.36.1796701483679;
        Mon, 07 Dec 2026 19:44:43 -0800 (PST)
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
Subject: [PATCH v4 0/4] mm: Track vmemmap optimization state in shared backing pages
Date: Tue,  8 Dec 2026 11:44:27 +0800
Message-ID: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1796701486-FDC6D034-2ED8CC8A/0/0
X-purgate-type: clean
X-purgate-size: 4250
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Folio-based vmemmap optimization currently requires HugeTLB to maintain
HPG_vmemmap_optimized separately from the vmemmap mapping.  The runtime
update is counterintuitive: when TLB flushing is deferred, the flag must
be set before remapping so that it is copied to the replacement head
page, then cleared if optimization fails.  Boot-time HugeTLB setup also
needs an explicit transfer from section metadata into the flag.

The same representation is useful to future shared-vmemmap users [1].
The FS-DAX prototype currently determines whether a metadata page still
uses shared backing by looking up its vmemmap PTE and comparing the mapped
backing page with the shared template.  A future revision can instead
test the common flag directly through the vmemmap address, avoiding
page-table identity as the state representation for shared metadata.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_test_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Patch 1 moves MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h, which lets
vmemmap-optimization.h include linux/mm.h.  Patch 2 makes
xen_page_foreign() reject compound pages, a prerequisite for reusing
PG_owner_priv_1.  Patch 3 introduces the generic state representation and
query.  Patch 4 switches HugeTLB to it and removes the private flag and
its explicit state updates.

[1] https://lore.kernel.org/20260903122128.12264-4-songmuchun@bytedance.com/
[2] https://lore.kernel.org/20261205121205.83068-1-songmuchun@bytedance.com/

v4:
- Patch 1: Collect Acked-by from David Hildenbrand
- Patch 2 is new.  It makes xen_page_foreign() reject compound pages,
  since PG_foreign aliases PG_owner_priv_1 (reported by sashiko-bot)
- Patch 3: Add the deferred TLB flush note to vmemmap_restore_folio()
  kernel-doc (suggested by sashiko-bot)

v3: https://lore.kernel.org/20261207060713.11094-1-songmuchun@bytedance.com/
- Patch 1: Drop the unused RISC-V vmemmap-optimization.h include and
  update the description (suggested by sashiko-bot)
- Patch 2: Replace PAGEFLAG() with page-only accessors to avoid exposing
  invalid folio accessors (suggested by sashiko-bot)
- Patch 2: Rename the common query to folio_test_vmemmap_optimized()
- Patch 3: Use the renamed folio_test_vmemmap_optimized() query

v2: https://lore.kernel.org/20261206081324.8274-1-songmuchun@bytedance.com/
- Patch 1 is new.  It moves MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h and
  drops the LoongArch include of vmemmap-optimization.h, fixing the
  circular include that broke the LoongArch build (reported by
  sashiko-bot and kernel test robot)
- Patch 2: Move PG_vmemmap_optimized to PG_owner_priv_1, since
  PG_owner_2 aliases PG_anon_exclusive on THP tail pages (reported by
  sashiko-bot)
- Patch 2: Document that folio_vmemmap_optimized() returns true only
  after the TLB flush has completed (suggested by sashiko-bot)
- Patch 3: No change.  The race between folio_vmemmap_optimized() and
  vmemmap_restore_folio() reported by sashiko-bot is fixed by [2].

v1: https://lore.kernel.org/20261204065009.1392156-1-songmuchun@bytedance.com/

Muchun Song (4):
  mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
  xen/grant-table: reject compound pages in xen_page_foreign
  mm/vmemmap-optimization: track optimization state in shared vmemmap
    pages
  mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized

 arch/loongarch/include/asm/pgtable.h |  1 -
 arch/riscv/mm/init.c                 |  1 -
 include/linux/hugetlb.h              |  3 --
 include/linux/mmzone.h               |  2 +
 include/linux/page-flags.h           |  3 ++
 include/linux/vmemmap-optimization.h | 21 ++++++-----
 include/xen/grant_table.h            |  2 +-
 mm/hugetlb.c                         | 15 +++-----
 mm/hugetlb_vmemmap.c                 | 55 +++++++++-------------------
 mm/memory-failure.c                  |  4 +-
 mm/sparse-vmemmap.c                  |  6 +++
 11 files changed, 48 insertions(+), 65 deletions(-)


base-commit: 322dd7b72d346339df1dbcb3fd48a9842b8fa2a0
-- 
2.54.0


