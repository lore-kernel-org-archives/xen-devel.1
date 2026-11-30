Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF0A606A330
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TL9JAphZ
Received: from list by lists.xenproject.org with outflank-mailman.1508043.1701076 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY4Vq-0000nL-28; Mon, 30 Nov 2026 16:45:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508043.1701076; Mon, 30 Nov 2026 16:45:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY4Vp-0000nE-UE; Mon, 30 Nov 2026 16:45:57 +0000
Received: by outflank-mailman (input) for mailman id 1508043;
 Mon, 30 Nov 2026 16:45:56 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xY4Vo-0000kV-PL
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 16:45:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY4Vo-009kJY-5T
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 17:45:56 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b0da82d-e002-0a2a0a5209dd-0a2a4503a9be-38
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 17:45:56 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b0da843-fae8-0a2a45030019-d1558031b962-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 17:45:56 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso102761945e9.3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 08:45:56 -0800 (PST)
Received: from ws-fedora.tail006fee.ts.net (cm-93-156-219-234.telecable.es.
 [93.156.219.234]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe75sm75312283f8f.24.2026.11.30.08.45.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:45:55 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796057155; x=1796661955; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4Y2xzmUr2LH4UFi7ndUnq3TcH4v1VO1rpLVpS5Ndgiw=;
        b=TL9JAphZfMShrAtiYALfyuz6268s9pViye7vLJ6MCWuD7oDcheWmQWdpLx6J5KqEwb
         OAaTeAlWPSfI8eTV+xAEWzSSmjfAf01dy2TPGugFHAkU6zAntQb++jUlh/1ug+YrV8X+
         hKPI4g8eVDzEP7wj+sk6pXX7jYEYPLV49QsdSmmAyEgwJF6jAwm0TmsSz9AMJI7wsuCB
         jprmC7y+iHnml9EjRUFeliqd6OhF9IEVGggldLJeIvVXENb1/eeZr96eI1VAgstNVXxZ
         J8RKWaTla8OHyo2cMcZLymnPkLOApKiGNi4NSaGmXp3tqCY3CWPoDky4qD+FhjziQGkO
         STjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057155; x=1796661955;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Y2xzmUr2LH4UFi7ndUnq3TcH4v1VO1rpLVpS5Ndgiw=;
        b=mAXlMKUWUf4bh7TZ/mqXRAd0JVqDI2QoQ95tt2RiII50XWSFslfhyxJWnrwz3RYIvv
         KfgLdgfBBwr89Ds0BdZIpBPXSx54FUZh9MpjZI3KDcRsBkyH7YmedQfTaKyffHlpx0fr
         rAxcub3wSiBwlD1iCalmQcf0Q98CRWcD4tMUsYDsap9agNBGWq9Y05WolcTrPwz/0SEJ
         9mleNlpSOT2xzirumOgA0r7HbIRHe+J9Rxg7aC+Af6fyzhKnSSMrjq/HWgZ8DzjCxHIF
         +oplAr57FH4XhVdljlde81+wJgkgIIOyXIMLBz1sVPFoja60lt+k48g8F1ZJJ+CqVUCc
         J2XA==
X-Gm-Message-State: APuU4Z+dHO0m+RP0r4PyGO1UurVUJlACTBqk6Q+gRL5OAm27BkHzvUJL
	kJMwwMUNSdDbsM+rSUJ0fx04PSpEviN7Wcz54z2YvUOe0UFsVPwG97ytFiEo9+FV
X-Gm-Gg: AZFdTZfDW4o5JItRwCbqIeaLJDg3Jb7oMUPmcOAt4mFukeMlq6U9GedB94TwL1Cnthl
	DzsbSNm/Ue2ojwPpxvDWp3WQx1bp+D3Er+9xvJHT/ycHLP3I/qp+hbw7iw+oXpeJ0adBV/OteLW
	S5xj4Vyz2JEmWaYGnVRXTNW8xHVPT2HpT9aRBIRJQxY76KvtbBU9CNin2csm5Mhym5pqE+tT/0H
	AwEZnpcmZLHO130rmRXGBufdmBKG47tn25ZNA0qGSSJguvzCl2cbHToFEbWuDT96OK4pECbMxWI
	PWptfJj0UneEf/uhXsdoo5ClkHL4ysZFD7/dJJiSJCejxkZeHvnEaxFPDeD5HdYYzCsPf4meI5o
	gDfhdHD69wfEVcIOkwIfXxThftxcasrjOXApW8BWSMzOjCKlJlBqCB9Q7VdmxQnX+VESo7lrGB0
	IH56FlbJNhgJhJThPd4NC5zcR2bqirAPrlf2Gj/BnxBbiTRf0p51gYmU9j6B4SeNxH5t0VQXCev
	Ned+zbCxdMKRkvMlkP5BDGrJxgkXfHbEZor7OxZW94cAGX98va11aX8dFfyoqspWj8bYKxDzqVf
	NmfME7P4XMKGNlNBnGMgsPTf7vp5E/wfpunLIiHrxtse6ODKUMclK0WIdD4HKbI6r2erR7Ueos2
	KVF0g81aNBSPRxOiFvJtuzCLLD15LqcRX
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id 5b1f17b1804b1-4bb88812b1cmr671267475e9.24.1796057155396;
        Mon, 30 Nov 2026 08:45:55 -0800 (PST)
From: =?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Luca Fancellu <luca.fancellu@arm.com>,
	=?UTF-8?q?Gabriel=20Quint=C3=A1ns=20Souto?= <gabi.qs.mail@gmail.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 3/3] xen/arm: p2m: support level 1 puts if the superpage cannot be split
Date: Mon, 30 Nov 2026 17:43:24 +0100
Message-ID: <20261130164324.47726-4-gabi.qs.mail@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130164324.47726-1-gabi.qs.mail@gmail.com>
References: <20261130164324.47726-1-gabi.qs.mail@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1796057156-6CADC4E9-9E95FBFE/0/0
X-purgate-type: clean
X-purgate-size: 3004
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the P2M pool is exhausted while trying to split a level 1
superpage, p2m_put_page() does not perform put for that level. This
causes the references not to be dropped and the pages to never be
freed, meaning destroying the owner never completes in that case.

Add support for level 1 puts by reusing the original
p2m_put_l2_superpage(), making it generic for superpage mappings.

Signed-off-by: Gabriel Quintáns Souto <gabi.qs.mail@gmail.com>
---
 xen/arch/arm/mmu/p2m.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/xen/arch/arm/mmu/p2m.c b/xen/arch/arm/mmu/p2m.c
index e7a27db..4da5c58 100644
--- a/xen/arch/arm/mmu/p2m.c
+++ b/xen/arch/arm/mmu/p2m.c
@@ -768,11 +768,16 @@ static void p2m_put_l3_page(mfn_t mfn, p2m_type_t type)
         page_set_xenheap_gfn(mfn_to_page(mfn), INVALID_GFN);
 }
 
-/* Put any references on the superpage referenced by mfn. */
-static void p2m_put_l2_superpage(mfn_t mfn, p2m_type_t type)
+/*
+ * Put any references on the superpage referenced by mfn. For a level 1
+ * superpage this can't be preempted, so relinquish_p2m_mapping() shatters
+ * it first when it can.
+ */
+static void p2m_put_superpage(mfn_t mfn, p2m_type_t type,
+                              unsigned int level)
 {
     struct page_info *pg;
-    unsigned int i;
+    unsigned long i;
 
     /*
      * TODO: Handle other p2m types, but be aware that any changes to handle
@@ -786,7 +791,7 @@ static void p2m_put_l2_superpage(mfn_t mfn, p2m_type_t type)
 
     pg = mfn_to_page(mfn);
 
-    for ( i = 0; i < XEN_PT_LPAE_ENTRIES; i++, pg++ )
+    for ( i = 0; i < 1UL << XEN_PT_LEVEL_ORDER(level); i++, pg++ )
         p2m_put_foreign_page(pg);
 }
 
@@ -797,15 +802,8 @@ static void p2m_put_page(const lpae_t pte, unsigned int level)
 
     ASSERT(p2m_is_valid(pte));
 
-    /*
-     * TODO: Currently we don't handle level 1 super-page, Xen is not
-     * preemptible and therefore some work is needed to handle such
-     * superpages, for which at some point Xen might end up freeing memory
-     * and therefore for such a big mapping it could end up in a very long
-     * operation.
-     */
-    if ( level == 2 )
-        return p2m_put_l2_superpage(mfn, pte.p2m.type);
+    if ( level == 1 || level == 2 )
+        return p2m_put_superpage(mfn, pte.p2m.type, level);
     else if ( level == 3 )
         return p2m_put_l3_page(mfn, pte.p2m.type);
 }
@@ -1633,6 +1631,8 @@ int relinquish_p2m_mapping(struct domain *d)
                 /*
                  * Shattering the foreign superpage needs a page from the P2M
                  * pool. If none is left, remove the whole superpage at once.
+                 * This can't be preempted, but should only happen when the
+                 * pool is exhausted.
                  */
                 order = XEN_PT_LEVEL_ORDER(1);
                 rc = __p2m_set_entry(p2m, start, order, INVALID_MFN,
-- 
2.56.0


