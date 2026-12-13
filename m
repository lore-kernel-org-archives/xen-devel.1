Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727A6606A327
	for <xen-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfKhg4Fg
Received: from list by lists.xenproject.org with outflank-mailman.1528422.1712070 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xckMo-0002B7-QR; Sun, 13 Dec 2026 14:15:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1528422.1712070; Sun, 13 Dec 2026 14:15:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xckMo-0002B0-NT; Sun, 13 Dec 2026 14:15:58 +0000
Received: by outflank-mailman (input) for mailman id 1528422;
 Sun, 13 Dec 2026 14:15:57 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xckMn-00029o-2A
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 14:15:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xckMm-00C6yD-FJ
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 15:15:56 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b1ea854-2eae-0a2a0a5409dd-0a2a450cda58-42
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 15:15:56 +0100
Received: from [209.85.208.50] (helo=mail-ed1-f50.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b1ea89c-f479-0a2a450c0019-d155d032f0f7-3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 15:15:56 +0100
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6c413d329e7so875053a12.2
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 06:15:56 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.152])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c40db0ef8fsm1040406a12.21.2026.12.13.06.15.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 06:15:54 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797171356; x=1797776156; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7WzEBWPhneTE0rpraKneb7flyqGzlhytONXwDFR+6M=;
        b=gfKhg4FgQK+Vz3MiqZrj6Sis6hQmMlNJW5aolB3RO3EfSVGMTxVgOmPy5sXqF65WnB
         zc9BC558Jfl9AxWMVzc9mNmaIojJsY9CJTq7Vd8g/t/PuWdIRCxRUdna7NmNGamMtZaK
         94hHNk1w9g05MyB7mmbsC2KMS+eRYx+mcNSs88x+V20rg2pFtC4iNsNeU1xdwAOaOmx/
         zfUQT8F/f8sw6/IXVUJc1334kFhvqHfUH7VL47gOPsslZDlO4OrzYHQeMFCOj/FSfyex
         wnnMJERSSly3oyjxyfpG2buoeQk9ciIHpYNIFmEuRLBg+1VVGjuw2S/O/msIT7JIQY0R
         +vOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171356; x=1797776156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h7WzEBWPhneTE0rpraKneb7flyqGzlhytONXwDFR+6M=;
        b=wCmdY0SLc/STUo2YXGbyVmlVqFdsXfst/583NKwG6Dwtt6ouQ4Cqz+fe4aunHugYAB
         etur/60dV4haxiwa/PPEeyabIOHi2mpcJW1qTgH7rEQxJNfyLG9DXcm/ToBd6VxDyqUi
         r+dl8qiHYHcztHsrNnHsTV1ja89hzYx3uq22lT5rUA5bI02DnEfjqJl9raug9Q2gy4R3
         xy7JdsNP09q1RgNCMRmjvc2PJGQ2XDoFO62XfjR2spxwFWtuOufSk6NQdrNC+43Wq89h
         wKaG3LcWMUbRQ0/ShyeMjFPA7hmnjmu1slDRciFZhyxHgi2G83fYWyH2gYi7JGh/z322
         Cy1A==
X-Gm-Message-State: AB4q+uF79Zutc3/M40jT1srg0v7ASBj7qJKIozTv3AM2e/UE+rhlvB6a
	7w5D+EPgaufo5PqL8Ffx1DYg1Iayxe0juhpJxZ9L9DfundjKMv67UxOblVclhQ==
X-Gm-Gg: AZFdTZc+xxsGN0pNzo3umHA3081OW0OhNmhbJ+vHIzRs4YalmyXn7BWW3yFFHXteCUa
	ob5VCYgSzBe2Gdn4bF6Vhx5ZPjxAPubwRbTwP5h6nPFYzVUydv/UtpsFcjBbZrtmfwO9wFmvKzJ
	ZIr8uJdBj+fbIbmWQlWohY179DFpC4RYRgAVdxH1LckwWl1GncxtxRxAOD0nPq0e521WJUd7Ldt
	OhHTHW/7gqDEwIUySalhDAUCqHY39DWBZ6dAabOtBiKGjaHBmFHwHhtAnKP0d9Rv87Z49q8xF8A
	MlaSyAdfCX+3tul3P/cAyx2qrX6UDPygV85KKHXz0NKcNWgaeA47Uw8Tc1sveSrPGGgnw9+QEtN
	0Pu1YgdwN0xPGOfcRF4vmxCLwokdrKBXsvoTIqRwOset0QjrYKFgeWJlnCjdIhwJ9UPW7m0g+vb
	v6PmSLv8XVJZMVBWB3AOXCMKZsKaTEtJ52h+MJ/EErjAFsmBIXedWoN7KIbGV68EdmSVCC3H2Ay
	kQCbb4adjXhDou99SFURbQW2bTq17M9cNSy5pakoRG2wxl9nY+Ojnz8A9mzKyW9mCcyGIe9DFnB
	BliIg0/Ifi6MtCPAKTDzWiUNmfveiygvnM5nQ3SHKalJ8O7e75m3Rf4m7xUq5l8fiRa9+ApqOjE
	AucNlaSiq8pLMmjhzrLzp4ARAKLq2
X-Received: by 2002:a05:6402:4410:b0:6ba:4a8b:96ca with SMTP id 4fb4d7f45d1cf-6c3c56fb3a8mr1539509a12.8.1797171355352;
        Sun, 13 Dec 2026 06:15:55 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	michal.orzel@amd.com,
	jbeulich@suse.com,
	julien@xen.org,
	roger@xenproject.org,
	sstabellini@kernel.org,
	bertrand.marquis@arm.com,
	Volodymyr_Babchuk@epam.com
Subject: [XEN][PATCH v6 2/2] xen/memory: copy add_to_physmap batch entries in bulk
Date: Sun, 13 Dec 2026 19:15:37 +0500
Message-ID: <20261213141537.510757-3-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213141537.510757-1-haseebashraf091@gmail.com>
References: <cover.1795336377.git.haseebashraf091@gmail.com>
 <20261213141537.510757-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1797171356-028DDA5B-AEDA3A5D/0/0
X-purgate-type: clean
X-purgate-size: 5008
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

xenmem_add_to_physmap_batch() copies two inputs and one result for
every entry. Copy a chunk of entries at a time instead: stage the inputs
of the chunk, handle its entries in order, then copy their results back
in bulk.

The chunk size is the new XENMEM_ATPB_CHUNK option, from 1 to 128,
configurable with EXPERT. It defaults to 128 on Arm and to one
elsewhere; with one entry the guest copies, processing and preemption
checks keep their original order. At 128 entries the buffers use 2.5 KiB
of stack on Arm64.

Guest copies are costly when Xen runs nested: on Arm each one translates
the guest address with an AT instruction, which traps to the outer
hypervisor. In a nested test (Xen under KVM on AmpereOne), a 128-entry
call that maps 128 pages took 2067 us with a chunk of one entry and 128
us with 128. See the cover letter.

With more than one entry per chunk, the results are copied after the
entries are handled. EFAULT is not transactional, and the order of
partial copies and of overlapping buffers differs from the
element-at-a-time implementation.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
This patch is optional: it is independent of patch 1 and can be dropped
without affecting it.

Changes in v6:
- Make the chunk size a Kconfig option, 128 on Arm and one elsewhere
  (Jan Beulich).

 xen/common/Kconfig  | 12 ++++++++++
 xen/common/memory.c | 55 ++++++++++++++++++++++++++++++++-------------
 2 files changed, 52 insertions(+), 15 deletions(-)

diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index 4abc11edf5..e4273877f0 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -29,6 +29,18 @@ config DOM0LESS_BOOT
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
+	  usage. At 128 entries the buffers use 2.5 KiB on 64-bit Xen.
+
 config GRANT_TABLE
 	bool "Grant table support" if EXPERT
 	default y
diff --git a/xen/common/memory.c b/xen/common/memory.c
index f586648eb9..f2081c6858 100644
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


