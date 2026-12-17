Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E1F606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYoaJcEU
Received: from list by lists.xenproject.org with outflank-mailman.1536408.1716556 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Gr-0002YW-K7; Thu, 17 Dec 2026 07:51:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536408.1716556; Thu, 17 Dec 2026 07:51:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Gr-0002YM-Ff; Thu, 17 Dec 2026 07:51:25 +0000
Received: by outflank-mailman (input) for mailman id 1536408;
 Thu, 17 Dec 2026 07:51:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xe6Gp-0002Ww-Lx
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 07:51:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6Gp-00HBfo-2c
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:51:23 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b239472-bab6-0a2a0a5309dd-0a2a450392d8-48
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 08:51:22 +0100
Received: from [209.85.215.173] (helo=mail-pg1-f173.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b239479-fae8-0a2a45030019-d155d7ade98f-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 08:51:22 +0100
Received: by mail-pg1-f173.google.com with SMTP id
 41be03b00d2f7-ce1bc747a59so425347a12.3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 23:51:22 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.5.58])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a56039sm64772075ad.27.2026.12.16.23.51.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:51:20 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493881; x=1798098681; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLaUU10rv0/RpIX1/plfGQ6QF+kodIjIe2etDyitLlU=;
        b=tYoaJcEUDha7SufV19Cr4VRJJ4nfz9tMbWQQzyR1p2Xh86TZvE0S9Ml5Z6x8SAGUGF
         f/bI+geCYDQNeMmfusshMyGh//4SzFjzTiIQ8cbfTfk3P4Vk1oUFKKAaR827LFwLptWw
         BVJ3wJB9xcxQTePLp1NoxbGQgP+ncYk6HbYGSjJAXAENJOAMvTP9UBfpGuGVL+hDjPn5
         ZneUJ9ysYPYKPftZsdSzNvrNBZ7ZPFVI/witzCe6V1SQS4nCj9fk+NHfFqUBp1Xgc2m1
         4ecsUc9ZL9Q7scGlegGbUBPdemi372kSy/co/z1FRBz/lGuaiFz6tVvnXzbHXPOrjFgj
         9Ezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493881; x=1798098681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLaUU10rv0/RpIX1/plfGQ6QF+kodIjIe2etDyitLlU=;
        b=VBugrDGlFOWElcgmDsIf9foALu0nlCjAgdS98tkd7Cgrsdyq/U0t3ek9Eprrgx/kN7
         NAcO28mISRs58sR7sVW7Jmj2cAt2g2KVZCK3wUZ0fkCPyfiHgTUnn2p/E6/eQ5rxnzkE
         2zPNkKBgI6mOnW8JJqbaBPGiyX5lizf/vwN7odUqI8k3/9djqXhm07S/jVjJtl4wWFFW
         POhWfWN9GprU14Fe4aG866NpzfqvlTuoNoXIKASMXjH6Foew+I6IHqxtVxFcwYyVLqsS
         t5dcVjhVhgXqVzBox4GBhYUGJWg2Xxl95xGX/zqzBu2Y1sKlcln5gwZc4nx62vRKaVZW
         v83w==
X-Gm-Message-State: AB4q+uFvQ6R7ESBio938nswP4Bdx2fc3FjccEj+9wOABdGyIJts/QyCv
	DuJu9F8gRYGilDcckL09PmrANREOTHtq1q1cPx+CxuZMZXtg4g2TUIYtgYS3H6tHVgk=
X-Gm-Gg: AZFdTZcfyYY2OZCmyRl7qsgQafMFecE9AfiLnUM3yH0ycsZmooshv1LHnDqzVyxbR79
	yqk+gDVQGrFr2tsoenqDc52Cwc5KWHM3FUvlTBZhED3PShmqZWM0ZSnXVWcW6Qh7EStMciaUxQy
	mCCGHO8ui+e2aYKCWJZmZFCjEn19OHMZ4irEWHsn3jAbbcUIWOS2mfVUGgNWt2lB2wVLLH5+KhT
	0rxueatHalBm7S2/8sdgVSgrgIh8WpbFW/DJDTvrGfI+pQkM5wNikkEMe7zBlvTyA4eocS9wPqI
	yq1npi5pGZRM96j3cWif6exZHveFWQBSdSj7BGTV2gHC9zHNpt/NFon6cxXUH5vZ75lMjxencoo
	5jd6CqntFCyIHzJ5NRp5+PyGIIuhEKggBXar+sYBTEqPkVEJX49r+kRMuC+pwFd4fzBkhOTiFfI
	vjUpUpqHU/gIG0mjTFXZQu90byhb/zH9T5VC2UriTDUviXDvyWP1TFW1P6AbIwWNG58DMrRZpaS
	QjoKAbGy6C3hUqHFPD6rtOZe2158/+TUeMoqz0VA0CHu7SWQJPcX0vLGAInJjqVEZkXTyKyKU0S
	K9i1jeFaBwNBBs6qIRUiDTyezoZuDTUZ2Xbxtlr0szz8Sp8ejBIMLPRJracHFIzIvmHcgYnnxR1
	VMLOqECb52uA8duyTnqkeAxPrK8CXJtwoNTji2ISCvu9K4cs=
X-Received: by 2002:a17:903:2c8:b0:2ed:472:b9d6 with SMTP id d9443c01a7336-2f54889354bmr11181855ad.2.1797493880811;
        Wed, 16 Dec 2026 23:51:20 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: haseeb.ashraf@siemens.com,
	sstabellini@kernel.org,
	julien@xen.org,
	bertrand.marquis@arm.com,
	michal.orzel@amd.com,
	Volodymyr_Babchuk@epam.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	jbeulich@suse.com,
	roger@xenproject.org,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	dpsmith@apertussolutions.com
Subject: [XEN][PATCH v8 3/3] xen/memory: bulk-copy add_to_physmap batch entries
Date: Thu, 17 Dec 2026 12:50:36 +0500
Message-ID: <20261217075036.173978-4-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217075036.173978-1-haseebashraf091@gmail.com>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
 <20261217075036.173978-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1797493882-766FB4E9-8CCBBD1A/0/0
X-purgate-type: clean
X-purgate-size: 5599
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

xenmem_add_to_physmap_batch() copies two inputs and one result for every
entry. Copy a chunk at a time instead: stage the chunk inputs, process
its entries in order, then copy the results back in bulk.

The XENMEM_ATPB_CHUNK option controls the chunk size from 1 to 128. It
defaults to one, where the guest copies, processing and preemption
checks retain their original order. At 128 entries, the buffers use
2 KiB of stack.

Guest copies are costly when Xen runs nested: on Arm each one translates
the guest address with an AT instruction, which traps to the outer
hypervisor. In a nested test (Xen under KVM on AmpereOne), a 128-entry
call that maps 128 pages took 2067 us with a chunk of one entry and 128
us with 128 (medians of five runs of 1,000 calls).

With more than one entry per chunk, results are copied after the entries
are handled. EFAULT is not transactional, and partial-copy ordering and
overlapping-buffer behavior differ from the element-at-a-time
implementation.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
Changes in v8:
- Default the chunk size to one on all architectures, as the batching
  helps mostly the nested case and the corner cases differ (Jan Beulich).
- Share the space of errs[] with idxs[], which reduces the stack use at
  128 entries to 2 KiB (Jan Beulich).
- Increment i once in the loop, and drop the test for zero entries with
  its U suffix, which is not needed any more (Jan Beulich).
- Drop the INVALID_GFN check instead of keeping it in the loop:
  xenmem_add_to_physmap_one() fails such an entry on its own, with
  -EINVAL as the result of that entry (Jan Beulich).
- Drop Stefano Stabellini's Reviewed-by, as the patch changed.

Changes in v7:
- Correct the stack-use note: 2.5 KiB applied to both Arm32 and Arm64
  (Stefano Stabellini).
- Add Stefano's Reviewed-by.

Changes in v6:
- Make the chunk size a Kconfig option, 128 on Arm and one elsewhere
  (Jan Beulich).

 xen/common/Kconfig  | 12 +++++++++++
 xen/common/memory.c | 50 +++++++++++++++++++++++++++++++--------------
 2 files changed, 47 insertions(+), 15 deletions(-)

diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index e687b59e8f..cecc65cb59 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -29,6 +29,18 @@ config DOM0LESS_BOOT
 config DOMAIN_BUILD_HELPERS
 	bool
 
+config XENMEM_ATPB_CHUNK
+	int "Add-to-physmap batch copy chunk size" if EXPERT
+	range 1 128
+	default 1
+	help
+	  Number of entries copied at a time by XENMEM_add_to_physmap_batch.
+	  A value of 1 retains the original per-entry copy and preemption
+	  order. Larger values can reduce guest-copy overhead, for example
+	  when Xen runs nested, by copying more entries at once, at the
+	  expense of increased stack usage. At 128 entries the buffers use
+	  2 KiB.
+
 config GRANT_TABLE
 	bool "Grant table support" if EXPERT
 	default y
diff --git a/xen/common/memory.c b/xen/common/memory.c
index 141a39b11a..45996fd294 100644
--- a/xen/common/memory.c
+++ b/xen/common/memory.c
@@ -1120,27 +1120,47 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
 
     while ( xatpb->size > extent )
     {
-        xen_ulong_t idx;
-        xen_pfn_t gpfn;
-        int rc;
-
-        if ( unlikely(__copy_from_guest_offset(&idx, xatpb->idxs,
-                                               extent, 1)) ||
-             unlikely(__copy_from_guest_offset(&gpfn, xatpb->gpfns,
-                                               extent, 1)) )
+        /*
+         * errs[i] is stored once idxs[i] has been used, and shares its space.
+         */
+        union {
+            xen_ulong_t idxs[CONFIG_XENMEM_ATPB_CHUNK];
+            int errs[CONFIG_XENMEM_ATPB_CHUNK];
+        } u;
+        xen_pfn_t gpfns[CONFIG_XENMEM_ATPB_CHUNK];
+        unsigned int n = min_t(unsigned int, xatpb->size - extent,
+                               CONFIG_XENMEM_ATPB_CHUNK);
+        unsigned int i;
+        bool preempt = false;
+
+        if ( unlikely(__copy_from_guest_offset(u.idxs, xatpb->idxs,
+                                               extent, n)) ||
+             unlikely(__copy_from_guest_offset(gpfns, xatpb->gpfns,
+                                               extent, n)) )
             return -EFAULT;
 
-        if ( gfn_eq(_gfn(gpfn), INVALID_GFN) )
-            return -EINVAL;
+        for ( i = 0; i < n; )
+        {
+            u.errs[i] = xenmem_add_to_physmap_one(d, xatpb->space, extra,
+                                                  u.idxs[i], _gfn(gpfns[i]));
+            i++;
 
-        rc = xenmem_add_to_physmap_one(d, xatpb->space, extra,
-                                       idx, _gfn(gpfn));
+            /* Check for continuation if it's not the last iteration. */
+            if ( i < n && hypercall_preempt_check() )
+            {
+                preempt = true;
+                break;
+            }
+        }
 
-        if ( unlikely(__copy_to_guest_offset(xatpb->errs, extent, &rc, 1)) )
+        /* i entries have a result. */
+        if ( unlikely(__copy_to_guest_offset(xatpb->errs, extent, u.errs, i)) )
             return -EFAULT;
 
-        /* Check for continuation if it's not the last iteration. */
-        if ( xatpb->size > ++extent && hypercall_preempt_check() )
+        extent += i;
+
+        if ( preempt ||
+             (xatpb->size > extent && hypercall_preempt_check()) )
             return extent;
     }
 
-- 
2.43.0


