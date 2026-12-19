Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0266606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 14:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/qm8+jp
Received: from list by lists.xenproject.org with outflank-mailman.1542041.1718649 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xevG8-00011J-Eg; Sat, 19 Dec 2026 14:18:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542041.1718649; Sat, 19 Dec 2026 14:18:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xevG8-00011C-Ba; Sat, 19 Dec 2026 14:18:04 +0000
Received: by outflank-mailman (input) for mailman id 1542041;
 Sat, 19 Dec 2026 14:18:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xevG7-0000yy-NV
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 14:18:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xevG7-007R2s-4U
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 15:18:03 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2691fc-2eae-0a2a0a5409dd-0a2a4502ac3a-34
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 15:18:03 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b26921a-4900-0a2a45020019-d155802bacee-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 15:18:03 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so21625695e9.0
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 06:18:02 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e0354sm4073928f8f.41.2026.12.19.06.18.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:18:02 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797689882; x=1798294682; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLN9zmh6Q6oEtrCbFK+yDRM3Ha36981mldgDBf/2CKk=;
        b=g/qm8+jpZ1cAel/Mpl24thqWKs/XGSKFTo3PklHNvtK2WXBtXEoeH8xFE8PlO6qY1I
         u8eFhEiVo0JCn/Gll6O+2/Z7xKUxLa045glZ0B3x+G8PgScsCIl5ndFZJKrwSljGOj/9
         2jTvwfghpmKaQq1hSrNJQ3VLfgvdV4Es0O9f60y0x/o5RPfZVKKaYWVi9O/EVvPWwJm5
         ikYZ0JBFkDHOEdHcVE/RAHCQ3osET+n/AQZS6CADh5J7Esv1/ROeG7ux6bOq0IwR9i4E
         M4yfjUTDO2Klv//bqL78taPEiLgibxYDzi3vG94BSYZ3EBIPOC4v7ngkVU11/fIvSUT7
         qU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689882; x=1798294682;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLN9zmh6Q6oEtrCbFK+yDRM3Ha36981mldgDBf/2CKk=;
        b=E/PcBhMxukJYaPfVwP8CDuZ2YTD+R4HDTxgnhZwxu+KWJFR8J7GDDWbN4T7Q11osgX
         CEaWMdfY0t+fy+sPxGx1sSDyx6Cy/b+f8wv5lrD6eq4SOgxd2zCtl2oumZLTwXRX9pxG
         gUFd0wkD4yckyf4xlx1siqzWdD7c6aMxUZ10BpEmxP25NNDfhgvesp5FJdvqZijx67cd
         MQTxowW787yh8gjjMtqVDh40fDMfi5shAhGsUO9XEXTKWkbqAAUBc1uTKyTW7nHF2bm2
         xwBqr/Vvcq23l+kJEjRpT1HvISZ88Bm36WhDd58VwUgI0UNBNfa2cj2mFMl9KMw857wC
         f96Q==
X-Gm-Message-State: AB4q+uFGwsf//KhVIdzgUeOPXpvtbFYZgtlVER2kbC5jE0KsW4sU9qKK
	vQixvYxjKq+mCqdKIm9+gtXlWSiGvT3xLkSHTfVEp8tqp4zQW628YbNF4QJEhw==
X-Gm-Gg: AZFdTZft+u6oHd5n0lNcD5PmwBq0FjcGAdj+vt2SNSQcxDi1ltabEJl/30D9dQnvoL7
	CUr8SAl0EPANiQ4DXd6lNqL6sPz2xP48y26Zw57T5Wa1xxHGxWW/1p5+1KtgNuSpl6kx3OBtxfu
	GMk4yxqFoBsvowlhN9kgKd91FJ+IP1X6GKWdXk2akPyhLGYNR264y7lBXe6NU5w7Nt0a5XRSgCJ
	vrx3Pp/OBnezqb3/X6ljtO56vkK4Gy//zoUiNeZJ2xianc99FM6Ghr5cm4sYUmKzTdU6cGb+2Cp
	ustAGCxjpwlI38xIbxnjtZcbkXkjZKrijzw190RAxvbHSmGSmsIm5DaecAXeA7/gsjH+ctdYHOn
	ggCdruCOaiz9s1OpqFK4RSTVmtiRLi8D/BiU8Q86dl66Bf/PDevqWl/BcTzL32zqaxz1/QeDx5e
	Xu2+LmUKeLqdAcIkfjrVoPXzSA4V8SYt32ZQvJ3Vo3l5T0rqrhxvBsafLN9dZJmNGOFwtrt5I82
	InMNaAApzPOfRVDSjzKFKVoFArSfXXm8S5YmXeJYyppqgXkkoxS1dsMlSYIgD8xG6YBLzVNflLX
	dgzkcG1aSL88SgSSFbSAHyFAvVeYQH5a01q+0i22B8xt4lber7ieBEhOP+gOc2/wGg1zxCbOxg=
	=
X-Received: by 2002:a05:600c:198c:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdb2568cd6mr31102365e9.22.1797689882469;
        Sat, 19 Dec 2026 06:18:02 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
Subject: [PATCH v3 1/2] xen/arm: p2m: add a put argument to p2m_free_entry()
Date: Sat, 19 Dec 2026 15:16:24 +0100
Message-ID: <20261219141625.29763-2-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219141625.29763-1-gabi.qs.mail@gmail.com>
References: <20261219141625.29763-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-720697/1797689883-F91236C6-AC5428BD/0/0
X-purgate-type: clean
X-purgate-size: 2559
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
 xen/arch/arm/mmu/p2m.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
index 53d2893..bb14d83 100644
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
+static void p2m_free_entry(struct p2m_domain *p2m, lpae_t entry,
+                           unsigned int level, bool put)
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
+        p2m_free_entry(p2m, *(table + i), level + 1, put);
 
     unmap_domain_page(table);
 
@@ -1025,7 +1030,7 @@ static int __p2m_set_entry(struct p2m_domain *p2m,
             p2m->stats.mappings[level]++;
 
             /* Free the allocated sub-tree */
-            p2m_free_entry(p2m, split_pte, level);
+            p2m_free_entry(p2m, split_pte, level, false);
 
             rc = -ENOMEM;
             goto out;
@@ -1148,7 +1153,7 @@ static int __p2m_set_entry(struct p2m_domain *p2m,
      */
     if ( p2m_is_valid(orig_pte) &&
          !mfn_eq(lpae_get_mfn(*entry), lpae_get_mfn(orig_pte)) )
-        p2m_free_entry(p2m, orig_pte, level);
+        p2m_free_entry(p2m, orig_pte, level, true);
 
 out:
     unmap_domain_page(table);
-- 
2.56.1


