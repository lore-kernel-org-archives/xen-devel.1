Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF05F606A6B1
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/MryiNW
Received: from list by lists.xenproject.org with outflank-mailman.1540721.1718176 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xedQR-0008HC-9S; Fri, 18 Dec 2026 19:15:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540721.1718176; Fri, 18 Dec 2026 19:15:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xedQR-0008H4-6Q; Fri, 18 Dec 2026 19:15:31 +0000
Received: by outflank-mailman (input) for mailman id 1540721;
 Fri, 18 Dec 2026 19:15:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xedQP-00084s-S9
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 19:15:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xedQP-005OGR-99
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 20:15:29 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b258646-8faa-0a2a0a5109dd-0a2a4507d3d4-10
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 20:15:29 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b258651-b4ea-0a2a45070019-d155802ff0cc-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 20:15:29 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so20793775e9.2
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 11:15:29 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net ([139.47.60.222])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c673sm20233319f8f.26.2026.12.18.11.15.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:15:28 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797621329; x=1798226129; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vRxAgUhXwimWnNZYsNTwoFEoQkh0SMOebbpJiA53208=;
        b=h/MryiNWboFTQS3tZfXtIxvF91MHM65IadyFzbgBijR19SFxFhxqhPswKhF4Y4z+u8
         A1uqmLV1oCjkR0ctssiGP45LzKAYsgkwidNFdhMp137jFn+0wG1kZCkBHzThQXadDtje
         ZKt+/AOOCE8NahHV002XsX+g+keBZgdjBLZtuqMnKN6AD/wqLUR0Jqspwdk8yrSiI1+Z
         JDXa/OQC5Dkn3nDVUg3eiN/dBe6lq2KYVkY2OgF5Ieuabl30ahdULn92rUPxuKOhFK8a
         24hkUyQb0rMjyOg2aNpCzJ6JzRbDJeQzk39RrfR8OUo3S7X8gslbjTAqccu+AjaE+hIs
         7GPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621329; x=1798226129;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRxAgUhXwimWnNZYsNTwoFEoQkh0SMOebbpJiA53208=;
        b=zy2zpHfvaGOnLrvzI0GsddBbfvrf7RI1rWt09aL/YFVZgrfx7AuCx8HAnkAJSJw/sa
         HarqtejKa5dVToTPr+0CmLfa9G+cWSbCyVXtl91nTmuoe4J8jyk4lu9OqO8gIN8jk4+J
         Ajy3s9S3c/btL6kcTJiBY8JqcxGbYbtjlbxkdnUrirWwgZc43SGeBV76zyiRk5Pk0gsu
         WwycCaJcua+FE0Vc5FCAfmW+BtNO6WA7WCXrzJsxQHTnsVzlgBUF3j5sgGCfHwx9UpLP
         15oVSlJWMTNAhFlrFZOa4BzAs0fGHcv70NHR4Ak3mRv0roLf5OOoceKhKQDUSj2QlFjM
         BHqg==
X-Gm-Message-State: AB4q+uF+eusvgvhEg7/omMtPdyVHZXRhlwMCyU1i17Co6UfLtB/hClYw
	sITYcycRjZ8mn+olAtcdA/G5oz8H3kw28MZQGeliNh7N1ZQ3lwCbfy4gmavdLg==
X-Gm-Gg: AZFdTZeNJgg3aJzzpHVH4O5gm9Jydv3hFkjcjxnM/zQXjJ6NS7GBHx1aMeyszX6L2dj
	eAbJ3lHsNMtJMWbHsi3YP+NKTe1cfmMSqIPRlKbgI/W94ngiZouMSgHy0hIdCVZF+zzkJ00TQdo
	ckAPmpyDA4R5ZCWZQgA3Chyqi8bxF6vpLWlaLCufgZ7mGfJ/pu1+K4fZmjjCjokjBGcCs1AqYII
	XUfa7CX0bliHPfHfWDczoWkhch0qv7Wo4/Nei8j4MNYKpyOa/2bg4lVbaYguqsT09fZuy89CCjb
	o7W/fyOeCRDblg3Vir6GWNyXwAOWbtIZEqSHU8vipfb+nxoU8fsLvjIPqpF+w7caVSm0PXcDfZu
	IOzDkG9MlBrKChCFQNrcqF8HWZNvw9KOn63XgsP/yFzPPuOs7xlV8A7r8RuKf+px5w+mPGdwBtA
	qIhmaet5TQp9epI71rI4GLY2JBBZKVNh9++thgi87a/NKwA8h81HjwvCz7oQqvQVuhY336MDqn3
	9OiUrSyVp3LeToG1XOl8rJQNp2w9Nc3gV4Vjr2t7UCA2vqBXzZsxrCAMg4YER6XndIyNGo2C0mU
	RffX3qpKmuDNv9pGTl7GNrvRKyVYs+XcaYK58YE6AoxRflej5ThE7alamrq5rO/JDfjsiifk4Q=
	=
X-Received: by 2002:a05:600d:82e7:b0:4bd:8377:c249 with SMTP id 5b1f17b1804b1-4bd9df4bc21mr126995895e9.3.1797621328646;
        Fri, 18 Dec 2026 11:15:28 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
Subject: [PATCH v2 1/2] xen/arm: p2m: add __p2m_free_entry() with a put argument
Date: Fri, 18 Dec 2026 20:15:18 +0100
Message-ID: <20261218191519.40322-2-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218191519.40322-1-gabi.qs.mail@gmail.com>
References: <20261218191519.40322-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1797621329-370DDAE4-07C93246/0/0
X-purgate-type: clean
X-purgate-size: 2744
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
2.56.1


