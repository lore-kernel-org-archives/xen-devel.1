Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5C5606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=jgdojSft
Received: from list by lists.xenproject.org with outflank-mailman.1517908.1706782 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaG-0000k8-H1; Tue, 08 Dec 2026 06:21:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517908.1706782; Tue, 08 Dec 2026 06:21:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaoaG-0000iv-BU; Tue, 08 Dec 2026 06:21:52 +0000
Received: by outflank-mailman (input) for mailman id 1517908;
 Tue, 08 Dec 2026 03:44:59 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <songmuchun@bytedance.com>) id 1xam8R-0004eQ-5F
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 03:44:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xam8P-00C78E-IG
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 04:44:57 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177cdb-bab6-0a2a0a5309dd-0a2a4503b0de-46
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:44:57 +0100
Received: from [209.85.215.170] (helo=mail-pg1-f170.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <songmuchun@bytedance.com>)
 id 6b177d37-fae8-0a2a45030019-d155d7aaf1fa-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 04:44:57 +0100
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce14f644f55so742497a12.3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 19:44:56 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.44.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 19:44:54 -0800 (PST)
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
        d=bytedance.com; s=google; t=1796701495; x=1797306295; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbBFr5TqkvEpSXQPmRSabjONa3JlEUgHUDBLY7ewFb4=;
        b=jgdojSftx0ZUT5hZ9iAuForDjiPdlUmz0941u2prNEWKogiJZFXzy1NdlTwsMa8Zl2
         mOJa03dPVxmHOvG/xXxcLqHU+OIhsqvVB/R7gSK0kkGn8RJyzVRh+UeqLMYTfuhpZSo0
         8/bpuKv7iaeYleL0HgWFBByUUPq4naAc/fvzjz496PPERBCU+e60MHidvjZkIhbdA/8i
         134Eln+/NqtfODv0vaLVbMHJmGChbdNX3lzuop4IKQgm6u86jqwicp8g0gxDji3Hat6A
         easWYWce2qyWyyucddw8cfdHN/smR+NBE/vWwW4/tsoHvEbuoJ54iLt97xhbxpz201AF
         ulGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701495; x=1797306295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbBFr5TqkvEpSXQPmRSabjONa3JlEUgHUDBLY7ewFb4=;
        b=eyxuHHvBBJjdl+YM5PJOAw5ASIwYeZzEZ4b5tAa0MmoVXt5fgp6gYQvb629gNT93rW
         dqtr3/YOB+C7CRe1U0r8g32DJScrX1n8kplwvoowviUaVlo5kABbV1VlrKrxLdoHJTHC
         lg4zG/XQgF42XmUS8OxGDKxgvJqX00Xl81MBcnXb3gvL34M5xB3saggTLBm9awiYdIp8
         Uby74kSJwU+P8T89uTMFkfOY2ntfdwuvL4M3iOGqkTmHihDsKUMOro65hjQ61CBYYV7E
         v1BqjJpwXKcTsBuPxkLzrAtnnPjrxgUGS2AqFoeTB2BD0ja6XXd/ySkvzTYFdkpIevHE
         omZw==
X-Forwarded-Encrypted: i=1; AL+hErG508haBmGpvdIl95aws1OjdnsMQ4zxHMqy4wmpQmj/0ygiEJByt4MiqGwMtF/UOi7f3fIoXMJk5TE=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFjR/G6dTahLtxy4tsxuDuUiH6uyuewl6Zwq6nMl9sW49f8Do5N
	2s2XcsedHxOapuepbYJaLKUxTpLA+iu6ygFoOWLpK3SZmHuMr+jWu6X/n9S4uNuigv0=
X-Gm-Gg: AZFdTZf1zleGtyuau3o+geDSiqc+ngtnwtR89Ce2C9s0d+j/kdUH1TpZuMzOcZoj6mv
	7kuvU08Pd7GAttsVIsGInU3wDDltc0QHjeHN0eWV+bhYygeZiYxuOlwgxSxDNOu0Xa7nYeEmy2y
	H1R/eAYhYftEln/Ns/gC2M0Ku31ZL1zQx4VrDSyyGXOwqIRhe/IskJpkJI1oZQUAx7J8gM2jZHQ
	0Fynzn3VFnmvA2es8X9f56KA3B12n6T7J7+paC9mt2s/5sxHjMj/VhvOasqPZEHFjQ64XQxfSyd
	AufW/19jJTl0TLYkztfnMImj/UiW1wa2CASMa7OwifmnYBdcNMu+OYlbQq+Oj5/YY5b2L+jQVh8
	+fWmXwVpAEcKSNpKpBQwibNg8QaIxvBHwFWRgOf0vTfcagpAmvSgAkjHatMgUPb8KYPMIF3TdG2
	0rzVRFsqmf8J3LEKWIBWxOXVZ8gC88ep99QzXLttHncZBngegpkeoP8+zFHQGsCpBoewFrRRY/L
	31TIxEwhIGopdbN7c0uGj+S2IcaCv6QJg6hIKv//RtCQDyGO8C/yBbJy1O2aBJbNkpcjkfF1OR4
	YzdvAbzfZDExvIgxjPzjbg1k+qdDkMK2y8/awJXnyFsoQpwa2Rk=
X-Received: by 2002:a17:90b:48:b0:3a4:b30b:b501 with SMTP id 98e67ed59e1d1-3b5e054cedemr11842367a91.9.1796701495205;
        Mon, 07 Dec 2026 19:44:55 -0800 (PST)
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
Subject: [PATCH v4 2/4] xen/grant-table: reject compound pages in xen_page_foreign
Date: Tue,  8 Dec 2026 11:44:29 +0800
Message-ID: <20261208034431.2106799-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208034431.2106799-1-songmuchun@bytedance.com>
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1796701497-76CF84E9-F04043E5/0/0
X-purgate-type: clean
X-purgate-size: 1059
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PG_foreign is only meaningful for non-compound pages, but its test
accessor reads the aliased owner bit without enforcing that constraint.

Make xen_page_foreign() reject compound pages before interpreting
page->private as grant metadata. Genuine grant-mapped foreign pages are
base pages, so this preserves valid uses and allows PG_owner_priv_1 to be
reused safely for compound-page state.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v4:
- New patch
---
 include/xen/grant_table.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/xen/grant_table.h b/include/xen/grant_table.h
index a33a60a2ea72..828bdd32cba9 100644
--- a/include/xen/grant_table.h
+++ b/include/xen/grant_table.h
@@ -294,7 +294,7 @@ struct xen_page_foreign {
 
 static inline struct xen_page_foreign *xen_page_foreign(struct page *page)
 {
-	if (!PageForeign(page))
+	if (PageCompound(page) || !PageForeign(page))
 		return NULL;
 #if BITS_PER_LONG < 64
 	return (struct xen_page_foreign *)page->private;
-- 
2.54.0


