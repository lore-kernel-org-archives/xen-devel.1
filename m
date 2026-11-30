Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A397F606A32C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvorSdOA
Received: from list by lists.xenproject.org with outflank-mailman.1508041.1701058 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY4Vm-0000MW-Lf; Mon, 30 Nov 2026 16:45:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508041.1701058; Mon, 30 Nov 2026 16:45:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY4Vm-0000MO-G4; Mon, 30 Nov 2026 16:45:54 +0000
Received: by outflank-mailman (input) for mailman id 1508041;
 Mon, 30 Nov 2026 16:45:54 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xY4Vm-0000MI-6y
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 16:45:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY4Vl-003Iv1-Bw
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 17:45:53 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b0da82a-bab6-0a2a0a5309dd-0a2a4505e810-36
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 17:45:53 +0100
Received: from [209.85.221.52] (helo=mail-wr1-f52.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b0da841-4cb1-0a2a45050019-d155dd34d873-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 17:45:53 +0100
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so6393061f8f.2
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 08:45:53 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net (cm-93-156-219-234.telecable.es.
 [93.156.219.234]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe75sm75312283f8f.24.2026.11.30.08.45.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:45:52 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057153; x=1796661953; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TGG29ACQd5LH+/eVt6AVsdBysT29r453WUKJzUJbLcE=;
        b=BvorSdOASPFx8m0hJ+cfDUAchSRh8kxr490Zf+wWUlovS34js8lxKZLKtwE6XbErFm
         hJWjeUrLhnuLoUkI9hG/gqU4W8vH/4NgK/RvaIfU6nYNUygabkZj0NTqmgc+ge9zfRWu
         jHDyza9UO3od6M9TLi9WTqxSpBlY3k8pHxUrj8EbzAJQNHAaZAAiofpO+AF03039c5BP
         Vk+Xbhzrd6o6UI3LpREj9e8Vczmh+oG2gIv3SPKh3R3Tuoc6WjHLD7PbWbLIuDMMFLCM
         jdkkDuAvX2OrR3yTzBNbiGq7lUBGI21PTETsbFBIs3uwmq/JA+dvDTUHOSz5q3DtBgpg
         9mew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057153; x=1796661953;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGG29ACQd5LH+/eVt6AVsdBysT29r453WUKJzUJbLcE=;
        b=F2SMnkNTo229SfnSvDrGh+NM/0Afl6BcVFE3oINGsh4H7mn8mVgL6y074OCpCIm8zD
         qtLO69K7JgcDXtTRYiSTwEXD1aeOjw2xkdIhXVUUd8fkEu/JNW7gMqruiSTYAe6y/BVT
         k6keNFtXgeGDFJn7PAyAlzhrq16D1suqUJWuEjE/sul6WYIHuD9KjIA89Y6N4FA536TV
         rtJJ6SnwHLrQRCMM3V41/KQ10s3rn2wzryc3KZBeD05/9m+skht5sZD8tUED23EAIdvU
         f7lKUhz1qXO0tBTwAOyVZV1iaD0DLB9TvTwRq+3lsmaC1qLaPBVzrIYLGghXPv8XEzAw
         IUyA==
X-Gm-Message-State: APuU4Z//WKdn+lliX1a9XaClq6YXZ9YWBKUagjy+ZogoOgUya+MIOSHz
	bRqTv5mYcsDDc3Oc3HKfz1siQ0vqPIDz/2fHfsPu/o+kAz9DBpEIIZ9RTSjEYtsY
X-Gm-Gg: AZFdTZckzqzOE2+8atiWmXsiu68JMdYp7nxoaQtCdbmUDahBT8oRVbEWoUVX/WN+4Pf
	WqWyS7YkX74ZOqFfOvmPTjNYr5t2dqNzKThwb4oJaabh6MeJPZ8P2ZcmcQ6XZD7724AKvVbnjDr
	czIchI6/c+qGSHqiSEjg7utiS2p404G/Ih43vfJ5JZSpK4sc4hVSr7ddPICWv8712YVbP1w7WDb
	pQiHIM2+lZ0U9o9Owi9aWIIIXR0qi6E9pxRwPniVBktsHA4IjIG+72Uq1ijZCl590zGEqfSAKQz
	lnkouGNjBnAVCx1w5dkP4ZLfA80j74iULfKVj0iNMsYmYopU+oMv3Ql9VVJzYNBgQI7Uj7PZiBe
	5MONno0NqitH5KPOEEnj3yJ57xDiQMtPThSOQg7FOA3xe4dEKo5hshyWmQv5Y7TYi3tkagGRUB9
	gpkC7eT4CwEigOwoj1jnZXNfZ6KjMvfcyeiEZ/x0B8clPWa8yrNmyMstZaDPzunx2e82/mJ9EIK
	tm5D2Yi0Elo2JHyHP6N+woRUc7iLG/Y0oWTWWj7PSI6MSEAYao0r/dxQaCDYeixLFJGJMjVqvjb
	gKBZeMMLD9KDy1MW69YT0ZfMxWOnBKy8XlFKBW2/U83468FxwJwy7DVwXF5fwCj+xJhdnjjkJiS
	WAgwpQ0D1DOViHjbVwqXYfhvP6JOYZOMZ
X-Received: by 2002:a05:6000:18a5:b0:48a:f0cd:8712 with SMTP id ffacd0b85a97d-4abb7f3e149mr64318009f8f.50.1796057152517;
        Mon, 30 Nov 2026 08:45:52 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 1/3] xen/arm: p2m: add __p2m_free_entry() with a put argument
Date: Mon, 30 Nov 2026 17:43:22 +0100
Message-ID: <20261130164324.47726-2-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130164324.47726-1-gabi.qs.mail@gmail.com>
References: <20261130164324.47726-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1796057153-F50A22A1-06FBE04E/0/0
X-purgate-type: clean
X-purgate-size: 2744
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If an error occurs while shattering a superpage, we only need
to free the sub-tree allocated for the split. The superpage is still
in place, so p2m_put_page() will be called when it is removed, and
calling it before would drop the references twice, which can free
pages that are still mapped.

Fixes: 3e2121ce479b ("xen/p2m: put reference for level 2 superpage")
Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
 xen/arch/arm/mmu/p2m.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
index 53d2893..bc6d196 100644
--- a/xen/arch/arm/mmu/p2m.c
+++ b/xen/arch/arm/mmu/p2m.c
@@ -810,9 +810,13 @@ static void p2m_put_page(const lpae_t pte, unsigned int level)
         return p2m_put_l3_page(mfn, pte.p2m.type);
 }
 
-/* Free lpae sub-tree behind an entry */
-static void p2m_free_entry(struct p2m_domain *p2m,
-                           lpae_t entry, unsigned int level)
+/*
+ * Free lpae sub-tree behind an entry. If put is false, the references
+ * on the leaf entries are kept, e.g. because they are copies of a
+ * superpage that is still in place.
+ */
+static void __p2m_free_entry(struct p2m_domain *p2m, lpae_t entry,
+                             unsigned int level, bool put)
 {
     unsigned int i;
     lpae_t *table;
@@ -839,14 +843,15 @@ static void p2m_free_entry(struct p2m_domain *p2m,
 
         p2m->stats.mappings[level]--;
 
-        p2m_put_page(entry, level);
+        if ( put )
+            p2m_put_page(entry, level);
 
         return;
     }
 
     table = map_domain_page(lpae_get_mfn(entry));
     for ( i = 0; i < XEN_PT_LPAE_ENTRIES; i++ )
-        p2m_free_entry(p2m, *(table + i), level + 1);
+        __p2m_free_entry(p2m, *(table + i), level + 1, put);
 
     unmap_domain_page(table);
 
@@ -867,6 +872,12 @@ static void p2m_free_entry(struct p2m_domain *p2m,
     p2m_free_page(p2m->domain, pg);
 }
 
+static void p2m_free_entry(struct p2m_domain *p2m,
+                           lpae_t entry, unsigned int level)
+{
+    __p2m_free_entry(p2m, entry, level, true);
+}
+
 static bool p2m_split_superpage(struct p2m_domain *p2m, lpae_t *entry,
                                 unsigned int level, unsigned int target,
                                 const unsigned int *offsets)
@@ -1025,7 +1036,7 @@ static int __p2m_set_entry(struct p2m_domain *p2m,
             p2m->stats.mappings[level]++;
 
             /* Free the allocated sub-tree */
-            p2m_free_entry(p2m, split_pte, level);
+            __p2m_free_entry(p2m, split_pte, level, false);
 
             rc = -ENOMEM;
             goto out;
-- 
2.56.0


