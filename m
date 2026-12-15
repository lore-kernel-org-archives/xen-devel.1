Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E11606A326
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHIU4KlG
Received: from list by lists.xenproject.org with outflank-mailman.1532321.1714530 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRNW-0003QS-Ao; Tue, 15 Dec 2026 12:11:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532321.1714530; Tue, 15 Dec 2026 12:11:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRNW-0003QL-6K; Tue, 15 Dec 2026 12:11:34 +0000
Received: by outflank-mailman (input) for mailman id 1532321;
 Tue, 15 Dec 2026 12:11:33 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xdRNV-0003Oy-3m
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 12:11:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRNU-001KPm-Gj
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 13:11:32 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b212e6c-2eae-0a2a0a5409dd-0a2a45019c40-30
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:11:32 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b212e74-5bcc-0a2a45010019-d155dd2ae04c-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:11:32 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so474391f8f.2
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 04:11:32 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.64.209])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc6b55sm3244554f8f.37.2026.12.15.04.11.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 04:11:28 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797336692; x=1797941492; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QlYr+rXfANkLA1SgD87nMC9HZmMKEf3WcQLZ88P5B5U=;
        b=SHIU4KlGbNxHiJizq7amdg55CpzC4T4Dq1AtqWOev9t3F2IJIWQZrVq945P2rgzAlb
         fQje7VXsz9vITvNCBBjKb/7p8aMYdtJXWBovAfQL7d22FcvUfouyQH3eiU/Xhj3/rzkz
         9b+PgOaInR2hWsIbklvLMNeR1Jqmfy3mQQxf/EmRiWQnyBRTwKA+OU4g9oDCM4ka4s4r
         DjexJ21TeZoGB1/OngBnd+RpsJfGGAfuGmj0hrnS2PjqHANUI5Tv6uD0+1kQca3tdUfo
         +SoKMPUvkVZopFoDCQfZMC+w6sB64UDHhbLUyTzHvI+kMrGzp/A+YpN/cnXZCvS29k5j
         K70A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336692; x=1797941492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QlYr+rXfANkLA1SgD87nMC9HZmMKEf3WcQLZ88P5B5U=;
        b=21h/HQ2zGHPNUstbvJu9V1kXa2y8TMAuykzB8LTR1j/9Hqt/GESdEY0yDmA7ufZDPd
         X5DxpUo6Pb49yHcDSHLsHq93lEXtZDPcUtzSpAh2HDa/dHuoMzofzPTMCbruXd8pVZan
         63OBdWXq+Wx8IssbBupG7KBmjRHcR+dzOPuiLHErZoSLLZl0Bf4FSncHwtL23PJjl/Oa
         1T+tAmpxNppm1VOub7/Uz8iXhaFFx5wSQ2KTXPgkS14CZlpgM2lbQdgSpeoLXthhoE+S
         UrKgfqvnLbFbqBC0ocAXz0aXWdJ1SqdZMHmSullxOO9cmdtpMMzBjc/ry0g0vLq0ZvxY
         atbg==
X-Gm-Message-State: AB4q+uHvbOhCxXm8UzMz6HsXP55WhlzOjiwTcWxm10osq416i9/kDG2Z
	bJC0zcjwbGRgKfyGHMiQSMvEn+vspJHbphB4CXWuq1KSYed4mtfvv9pbSXcuoA==
X-Gm-Gg: AZFdTZcBUTIHvHhT856KYd43fJICt8mPIWUcdtHZBzNCzmZLfjZPlD8jbgr+W7gh/nI
	4mloh1DNvSG0I1gqF9SxBMn7EA1r9UNYBbOvXZTSdbYxpdezMUv49o8L/UKHInrt6Y9s8RZOE5v
	GTN0c44/tOBY9HAoKGYUFvVpfYQ40y3psdIRjkle3ciDmI51f8bDzzrhGoOgeII9TO+bnbwbZGZ
	/F657AXw7SZ4J0iZfpqQ+HtC8FWPZF1TokuoDzszQXbPrZBiW289EZqkmeUIeAuzz6fCOOzFruG
	+8t7jtsWy73EeART2E1AhkJb0AbSzZv79nDgs68rEIPqibazRbnk3pT6Oi5BkMoAVIS3UfL4rGy
	cI0SbPiBXqzzWvwvn8NgZ8tzsDuZuxbLC/M4Dp5AUKPFf9FPy84pQ1smFFBBDe7Wq+9MJe14qCB
	FUddXL2MhIvn2Z1xeCyeUezrgHWgFbZYkrsLhJb+0pHJYanYiDKwTU7ZvaJ5CvpYiQIMyVFOcyR
	OL33AfaTPlQCgidKYnUz0X7SJFhRw3nKHG/6f59runzt1WswZ6sA9X7opAwJ1kl2dRvfWx4f2bY
	+vEq+/tFqYdhYuhgLGrfuZvB1+en9DxWTKatd6Sp6i4UkC8Q/WB9h3ydcXV2j1PiHv3FNzHzcJV
	dOSHoSaP8+jtUOyvh/iCUvQPR/cLjU/HKsKvgvLLNc+klTQ==
X-Received: by 2002:a05:6000:2c0a:b0:4e2:d53b:7d10 with SMTP id ffacd0b85a97d-4e55959b974mr13486760f8f.56.1797336689345;
        Tue, 15 Dec 2026 04:11:29 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: haseeb.ashraf@siemens.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	michal.orzel@amd.com,
	jbeulich@suse.com,
	julien@xen.org,
	roger@xenproject.org,
	sstabellini@kernel.org,
	bertrand.marquis@arm.com,
	Volodymyr_Babchuk@epam.com
Subject: [XEN][PATCH v7 2/2] xen/memory: bulk-copy add_to_physmap batch entries
Date: Tue, 15 Dec 2026 17:11:13 +0500
Message-ID: <107114242af652f11d9f6f3d23a6e4b91a140eaa.1797310505.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797310505.git.haseeb.ashraf@siemens.com>
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1797336692-BDAE85FD-4C7B681D/0/0
X-purgate-type: clean
X-purgate-size: 5116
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
defaults to 128 on Arm and one elsewhere; with one entry, the guest
copies, processing and preemption checks retain their original order. At
128 entries, the buffers use 2.5 KiB of stack on both 32-bit and 64-bit
Arm.

Guest copies are costly when Xen runs nested: on Arm each one translates
the guest address with an AT instruction, which traps to the outer
hypervisor. In a nested test (Xen under KVM on AmpereOne), a 128-entry
call that maps 128 pages took 2067 us with a chunk of one entry and
128 us with 128. See the cover letter.

With more than one entry per chunk, results are copied after the entries
are handled. EFAULT is not transactional, and partial-copy ordering and
overlapping-buffer behavior differ from the element-at-a-time
implementation.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
---
Changes in v7:
- Correct the stack-use note: 2.5 KiB applies to both Arm32 and Arm64
  (Stefano Stabellini).
- Add Stefano's Reviewed-by.

Changes in v6:
- Make the chunk size a Kconfig option, 128 on Arm and one elsewhere
  (Jan Beulich).

 xen/common/Kconfig  |   13 ++++++++++++
 xen/common/memory.c |   55 +++++++++++++++++++++++++++++++++++++--------------
 2 files changed, 53 insertions(+), 15 deletions(-)

diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index 4abc11edf5..5a2b7d1384 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -29,6 +29,19 @@ config DOM0LESS_BOOT
 config DOMAIN_BUILD_HELPERS
 	bool
 
+config XENMEM_ATPB_CHUNK
+	int "Add-to-physmap batch copy chunk size" if EXPERT
+	range 1 128
+	default 128 if ARM
+	default 1
+	help
+	  Number of entries copied at a time by XENMEM_add_to_physmap_batch.
+	  A value of 1 retains the original per-entry copy and preemption
+	  order. On Arm, larger values can reduce guest-copy overhead by
+	  copying more entries at once, at the expense of increased stack
+	  usage. At 128 entries the buffers use 2.5 KiB on both 32-bit and
+	  64-bit Arm.
+
 config GRANT_TABLE
 	bool "Grant table support" if EXPERT
 	default y
diff --git a/xen/common/memory.c b/xen/common/memory.c
index 671c791a3d..82fd4fb649 100644
--- a/xen/common/memory.c
+++ b/xen/common/memory.c
@@ -1133,27 +1133,52 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
 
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
+        xen_ulong_t idxs[CONFIG_XENMEM_ATPB_CHUNK];
+        xen_pfn_t gpfns[CONFIG_XENMEM_ATPB_CHUNK];
+        int errs[CONFIG_XENMEM_ATPB_CHUNK];
+        unsigned int n = min_t(unsigned int, xatpb->size - extent,
+                               CONFIG_XENMEM_ATPB_CHUNK);
+        unsigned int i;
+        bool preempt = false;
+        int rc = 0;
+
+        if ( unlikely(__copy_from_guest_offset(idxs, xatpb->idxs,
+                                               extent, n)) ||
+             unlikely(__copy_from_guest_offset(gpfns, xatpb->gpfns,
+                                               extent, n)) )
             return -EFAULT;
 
-        if ( gfn_eq(_gfn(gpfn), INVALID_GFN) )
-            return -EINVAL;
+        for ( i = 0; i < n; i++ )
+        {
+            if ( gfn_eq(_gfn(gpfns[i]), INVALID_GFN) )
+            {
+                rc = -EINVAL;
+                break;
+            }
+
+            errs[i] = xenmem_add_to_physmap_one(d, xatpb->space, extra,
+                                                idxs[i], _gfn(gpfns[i]));
 
-        rc = xenmem_add_to_physmap_one(d, xatpb->space, extra,
-                                       idx, _gfn(gpfn));
+            if ( i + 1 < n && hypercall_preempt_check() )
+            {
+                preempt = true;
+                i++;
+                break;
+            }
+        }
 
-        if ( unlikely(__copy_to_guest_offset(xatpb->errs, extent, &rc, 1)) )
+        /* i entries have a result. */
+        if ( (i != 0U) &&
+             unlikely(__copy_to_guest_offset(xatpb->errs, extent, errs, i)) )
             return -EFAULT;
 
-        /* Check for continuation if it's not the last iteration. */
-        if ( xatpb->size > ++extent && hypercall_preempt_check() )
+        extent += i;
+
+        if ( rc != 0 )
+            return rc;
+
+        if ( preempt ||
+             (xatpb->size > extent && hypercall_preempt_check()) )
             return extent;
     }
 
-- 
2.43.0


