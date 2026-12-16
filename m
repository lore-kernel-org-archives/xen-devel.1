Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65ACB606A320
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=bJkJAcio
Received: from list by lists.xenproject.org with outflank-mailman.1535021.1716139 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdu9t-00057X-DA; Wed, 16 Dec 2026 18:55:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535021.1716139; Wed, 16 Dec 2026 18:55:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdu9t-00056h-9F; Wed, 16 Dec 2026 18:55:25 +0000
Received: by outflank-mailman (input) for mailman id 1535021;
 Wed, 16 Dec 2026 18:55:24 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xdu9s-00056Z-Lp
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 18:55:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdu9r-006GZ2-Rc
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 19:55:23 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b22de9b-2eae-0a2a0a5409dd-0a2a450ab450-0
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 19:55:23 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b22de9b-f2d2-0a2a450a0019-d155802bed69-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 19:55:23 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so23131275e9.1
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:55:23 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c7cesm7298944f8f.24.2026.12.16.10.55.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 10:55:22 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=citrix.com header.i="@citrix.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=citrix.com; s=google; t=1797447323; x=1798052123; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NMlOC4/pERZ17pIhzx/r6O1We4g4of36oo1eSrEIbeU=;
        b=bJkJAcioKVj7IHz/8qdJ4deCVUayxiNwIyssZ/jZG74y6ZXcR3s6S1DViweCh27fKy
         MObFjsVUHy4w3cmOLWaf8qnBJBnlU7KS16hD+G6mq4nS3kU/hYiW3CFKhQU6uL1kaCEX
         l9ll+wUjQ+U44Wd8qA2D5Le/NvO2Z9eYIpP/8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447323; x=1798052123;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NMlOC4/pERZ17pIhzx/r6O1We4g4of36oo1eSrEIbeU=;
        b=oYgxemldWXk+HvFZADBrkrN8uSetc7aFis+80WCtZQX0I39yV+yYe8fl6ZeL0pornn
         RRK+cR+tz0IfWiFRJIEGa5XyhQHDZPdnAO11tiPzcQNkrB6HvI8i5MOIa33dHxUqn1P9
         x8K9tXNuRy25TX9KkkPrLZoY9gHby9FZDRNe96pgp19suG/muJiaBEkgehM05effz5dc
         +1yldL/2F47e93vvrF3T1p7r3I3fo+YCvESfEzd6utZDSLRO8xhNCkDj484cPYcvrr/H
         0dmBUDXr3MP1vhi27sbQzG9e8SFOITtWzY70ZGGLkYi51GJ6mwmvvrbjY8rbz61c8XBZ
         2ltA==
X-Gm-Message-State: AB4q+uEzTYzFPR9VScydmkyq44shTMiH/QBEFbuxvoHJngrQPCmhHAGT
	XuxYcgSxEZUKJk8JpXEi4g8UcwOVhENR0L1/QxPzWMUp878wKUnRlTpyxR0hfDkAOuv2w2KdFGI
	plDB9KeE=
X-Gm-Gg: AZFdTZdIkrTo/j+EH3rvMKvDIOAks34c84YFtaWsqdBxRwwGg8dM58HptYmePEGKvy4
	/7eqFpG7f/bMj0ieDOA4k08Onvc1exMYBDoYPxFTYbF9kDPxvFdLiDKJkQYH90JBucWJIqoh71S
	P+93AYAanCG7BX/fqdt9mDibVD/gEw155l5FXUJUy6ux/9ALokRs2XHQLk1umWtNUF+0KBlexWY
	N/NUX0H8bvsr4WQwQnCDldJ3Xm7zZrHHnce+D4YtaUoX6Skv/HkuLXarPS2PyRs2Qmvuh6Qv+Rb
	GizdYYWSYsZejhRSLgh+CluYn5g3rtCMVyjGAmATRDkEwiFxe2ZsxLrJpClDy0keVeP1hp+NlSW
	ghsoJzuVQuA3gx5abheUBmi0PhQ4DzV+fSgsAyDn9+cKSgv6dKHXhb+D/17E6FrCnbpRc1XMDP6
	gK+3dwoV58Oef5MXYfZzOAtOJq53C0KwaKJ+1hFknQdwAn4v3UC5swYTrJ/wnCsVvPr/bEQJx07
	AJtHapwGdQ/9zVe6w4sNq25sD933+BmVrmlS+4L4R3/JaJ7n63kXj8fr1kJbyXYc7Tls8ShvHO0
	+HPYiTAXkRYtupwyjxJpRPlkc9bXBxE16y96HmBKanIFWAu4Z6OwEhDbakxCDnf6ZJIy3vdnj+L
	cG1X+wh2izjqlIbc62tnkZRLD
X-Received: by 2002:a05:600c:8b6f:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd936c3df2mr61260495e9.21.1797447323020;
        Wed, 16 Dec 2026 10:55:23 -0800 (PST)
From: Andrew Cooper <andrew.cooper3@citrix.com>
To: Xen-devel <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Timothy Pearson <tpearson@raptorengineering.com>,
	Ross Lagerwall <ross.lagerwall@citrix.com>
Subject: [PATCH v2] xen/link: Move HYPFS_PARAM into .data.read_mostly
Date: Wed, 16 Dec 2026 18:55:19 +0000
Message-Id: <20261216185519.1828868-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1797447323-53AD4CFC-82FA46A7/0/0
X-purgate-type: clean
X-purgate-size: 2793
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When introduced, HYPFS_PARAM was inserted direct into .data.read_mostly on
x86, but into .data on ARM.  ARM was then copied for RISC-V and PPC.

For ARM, RISC-V and PPC, move it back to live with the other read_mostly data.

No functional change.

Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
---
CC: Jan Beulich <jan@xenproject.org>
CC: Roger Pau Monné <roger@xenproject.org>
CC: Teddy Astie <teddy.astie@vates.tech>
CC: Stefano Stabellini <sstabellini@kernel.org>
CC: Julien Grall <julien@xen.org>
CC: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
CC: Bertrand Marquis <bertrand.marquis@arm.com>
CC: Michal Orzel <michal.orzel@amd.com>
CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>
CC: Baptiste Le Duc <baptiste.le-duc@vates.tech>
CC: Timothy Pearson <tpearson@raptorengineering.com>
CC: Ross Lagerwall <ross.lagerwall@citrix.com>

v2:
 * New, split out of other changes.
---
 xen/arch/arm/xen.lds.S   | 4 +---
 xen/arch/ppc/xen.lds.S   | 4 +---
 xen/arch/riscv/xen.lds.S | 4 +---
 3 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/xen/arch/arm/xen.lds.S b/xen/arch/arm/xen.lds.S
index 41613b16e0dd..f0d0ff1b3fbe 100644
--- a/xen/arch/arm/xen.lds.S
+++ b/xen/arch/arm/xen.lds.S
@@ -89,13 +89,11 @@ SECTIONS
   . = ALIGN(SMP_CACHE_BYTES);
   .data : {                    /* Data */
        *(.data.read_mostly)
+       HYPFS_PARAM
 
        . = ALIGN(SMP_CACHE_BYTES);
 
        *(.data.page_aligned)
-
-       HYPFS_PARAM
-
        *(.data .data.*)
   } :text
 
diff --git a/xen/arch/ppc/xen.lds.S b/xen/arch/ppc/xen.lds.S
index 424ac6493568..69496f099e04 100644
--- a/xen/arch/ppc/xen.lds.S
+++ b/xen/arch/ppc/xen.lds.S
@@ -80,13 +80,11 @@ SECTIONS
     . = ALIGN(PAGE_SIZE);
     DECL_SECTION(.data) {                    /* Data */
         *(.data.read_mostly)
+        HYPFS_PARAM
 
         . = ALIGN(SMP_CACHE_BYTES);
 
         *(.data.page_aligned)
-
-        HYPFS_PARAM
-
         *(.data .data.*)
     } :text
 
diff --git a/xen/arch/riscv/xen.lds.S b/xen/arch/riscv/xen.lds.S
index a061b2ee8fbc..0731c402929d 100644
--- a/xen/arch/riscv/xen.lds.S
+++ b/xen/arch/riscv/xen.lds.S
@@ -87,13 +87,11 @@ SECTIONS
     . = ALIGN(PAGE_SIZE);
     .data : {                    /* Data */
         *(.data.read_mostly)
+        HYPFS_PARAM
 
         . = ALIGN(SMP_CACHE_BYTES);
 
         *(.data.page_aligned)
-
-        HYPFS_PARAM
-
         *(.sdata .sdata.*)
         *(.data .data.*)
     } :text

base-commit: eddb12dab726f027e32800f5774b6cfd81767073
prerequisite-patch-id: 70e391f6c7092b0d6459d42ef265b8f20066e25f
prerequisite-patch-id: 53e0986bc74bdbbc1202ce5f8d11f5e94e001a13
prerequisite-patch-id: 80d13386180913d41e03f07c3b8eaf3f6395d44c
-- 
2.39.5


