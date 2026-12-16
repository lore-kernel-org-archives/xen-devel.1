Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8679D606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=Zvg3VqIU
Received: from list by lists.xenproject.org with outflank-mailman.1534955.1716090 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdtpD-0006zc-Sj; Wed, 16 Dec 2026 18:34:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534955.1716090; Wed, 16 Dec 2026 18:34:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdtpD-0006zV-Py; Wed, 16 Dec 2026 18:34:03 +0000
Received: by outflank-mailman (input) for mailman id 1534955;
 Wed, 16 Dec 2026 18:34:02 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xdtpC-0006zP-Qp
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 18:34:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdtpB-002Gfa-S1
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 19:34:01 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b22d978-e002-0a2a0a5209dd-0a2a4501a56c-18
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 19:34:01 +0100
Received: from [209.85.128.54] (helo=mail-wm1-f54.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b22d999-5bcc-0a2a45010019-d1558036ecc2-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 19:34:01 +0100
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso20557885e9.0
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:34:01 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm138368775e9.3.2026.12.16.10.34.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 10:34:00 -0800 (PST)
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
        d=citrix.com; s=google; t=1797446041; x=1798050841; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ECJnWFJym3F4UbnAtwS9m9yZNjjTjhb0VDMPKwjRvLQ=;
        b=Zvg3VqIU1nGQJgZTB0VfgBoGCu3UhrecHYZJmDacDUHTgYZRKKyuEsfNwWv5uafocr
         Q6BmZa833MZHge3PIL2gsdnsTBixrm+nKNgv2oKsy+PdPRy4nXRB++gk2sMvME9jDvuU
         nD71X9J18HLveqQnhombPfvLB0P+MGQ8NFtp4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446041; x=1798050841;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ECJnWFJym3F4UbnAtwS9m9yZNjjTjhb0VDMPKwjRvLQ=;
        b=oF9GLyAfpBmj7Uxvs3VRlwQ/1aOQ+g5Vo/zFwEGjRG7lGbzVBE7I8aRW0gHoYZ/O89
         uioqbu/ZAHMhxbbtd3KkKq0wK+fkIvUhPKfIIPjwSKeuem+TK4drxY2IFy0vtV91rgZ3
         bQTBybI0geLp5EJUmFImng6OVqHfN3G+Ul3UJjCiiJoOQtERSh4OJlVDFrij9qOio+aB
         2SKLBOSHx1+gCpFDSXNGShJYo7TqXKGqn4lQotyq1mTxyoyiMvF4uBwT91AN2ye+cAcv
         cleX33hzupoHACh+yjVRkS82zBNhUuBLgLSbCVQUXpWjXKPZV9lfdeP8pDYDZTS+gDci
         Sx7g==
X-Gm-Message-State: AB4q+uF2k5F/q7oO1+s089p0YvgBegOKCBXjIZhMHvwvstoeXM9UEwZd
	YL+qWpqwm4iWvY3mpUDjv2Bd7g0bOa2amA2L/9Go8eaAdSDx+BTGABVOTNxNkG6xo0ZipTGydJu
	P14dncW8=
X-Gm-Gg: AZFdTZdVAOVGBJyDuPejeb3XnddVTnTBCVFkE/QYmS5hSAFvXnn+9TN76GxYI56oR87
	MbpG1Cw4CRNJXfLI29KAsMBS5BkKLMLa/sKP82DSfK+ZCZL1cc/AxFGRiD1xuxkPZ1l+M1VnFA3
	gGSBZ46i+gdOWW3fio/lSEPIBCR60SuByd8reIiFbr+kVqRp02k3mVT20LMfXMYC/mADXhL7EY1
	0kkeSJJU502hbMQofvPDZiNugeNzjBMb/2oVuzJYzVBXdsE/8u+0TDEovFPAmm23PWMpZdcdAeY
	MzPmE7/LTem8+nLi6rVmrAFA1zYfbHwcgfLbxTfRO9CGyYoEgqq0XQIQ//JHs5epYfO6ctQ2YMR
	cI1l30ZKBleYFmM4wMLwghb/jE9+LdmnH8QFOdcYeloAX9ZYj3p3XtgYhXkoOWLK0DnWBauN2Aw
	TNxhyioGwQhemGBq4Fc1Q8R5TWKwJhYGMzU880rRCf57CMS4ih28Vwhx8lgZu8dE2oKNQVJr7Oq
	6rBnR3sX339JC6o5I6E79K/86UnvxkkfKrsUACO9Fuk+55LD4iSRK/1TmsXGTEQOLf9DR3sRtg0
	+QTsdIN7YDMkE19ZXAvSGD06RgOZcsBhPl5/2VhMwGq9QtUeKgVMh3afwyyQ+9nW2tsbTFzyO29
	ST/bRnbw/0AVGD/kX/gW1125O
X-Received: by 2002:a05:600c:83c5:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bd936bc4eamr63998435e9.13.1797446041010;
        Wed, 16 Dec 2026 10:34:01 -0800 (PST)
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
	Timothy Pearson <tpearson@raptorengineering.com>
Subject: [PATCH v2] xen/link: Move SCHEDULER_ARRAY into .data.ro_after_init
Date: Wed, 16 Dec 2026 18:33:58 +0000
Message-Id: <20261216183358.1823129-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1797446041-BD2EC5FD-00B49655/0/0
X-purgate-type: clean
X-purgate-size: 3161
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These pointers are only written by scheduler_init(), and read therafter.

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

v2:
 * Move into ro_after_init rather than rodata
---
 xen/arch/arm/xen.lds.S   | 2 +-
 xen/arch/ppc/xen.lds.S   | 2 +-
 xen/arch/riscv/xen.lds.S | 2 +-
 xen/arch/x86/xen.lds.S   | 3 +--
 4 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/xen/arch/arm/xen.lds.S b/xen/arch/arm/xen.lds.S
index 1fc2ea21cdd0..9e92f51428f4 100644
--- a/xen/arch/arm/xen.lds.S
+++ b/xen/arch/arm/xen.lds.S
@@ -81,6 +81,7 @@ SECTIONS
   .data.ro_after_init : {
       __ro_after_init_start = .;
       *(.data.ro_after_init)
+      SCHEDULER_ARRAY
       . = ALIGN(PAGE_SIZE);
       __ro_after_init_end = .;
   } : text
@@ -93,7 +94,6 @@ SECTIONS
   .data : {                    /* Data */
        *(.data.page_aligned)
 
-       SCHEDULER_ARRAY
        HYPFS_PARAM
 
        *(.data .data.*)
diff --git a/xen/arch/ppc/xen.lds.S b/xen/arch/ppc/xen.lds.S
index 193ec2b3736e..57750515076d 100644
--- a/xen/arch/ppc/xen.lds.S
+++ b/xen/arch/ppc/xen.lds.S
@@ -72,6 +72,7 @@ SECTIONS
     DECL_SECTION(.data.ro_after_init) {
         __ro_after_init_start = .;
         *(.data.ro_after_init)
+        SCHEDULER_ARRAY
         . = ALIGN(PAGE_SIZE);
         __ro_after_init_end = .;
     } :text
@@ -84,7 +85,6 @@ SECTIONS
     DECL_SECTION(.data) {                    /* Data */
         *(.data.page_aligned)
 
-        SCHEDULER_ARRAY
         HYPFS_PARAM
 
         *(.data .data.*)
diff --git a/xen/arch/riscv/xen.lds.S b/xen/arch/riscv/xen.lds.S
index a2352d126b0c..bb5702394c7f 100644
--- a/xen/arch/riscv/xen.lds.S
+++ b/xen/arch/riscv/xen.lds.S
@@ -78,6 +78,7 @@ SECTIONS
         *(.data.ro_after_init)
 
         EX_TABLE
+        SCHEDULER_ARRAY
 
         . = ALIGN(PAGE_SIZE);
         __ro_after_init_end = .;
@@ -91,7 +92,6 @@ SECTIONS
     .data : {                    /* Data */
         *(.data.page_aligned)
 
-        SCHEDULER_ARRAY
         HYPFS_PARAM
 
         *(.sdata .sdata.*)
diff --git a/xen/arch/x86/xen.lds.S b/xen/arch/x86/xen.lds.S
index e25863f3312b..c19ccb3eeae4 100644
--- a/xen/arch/x86/xen.lds.S
+++ b/xen/arch/x86/xen.lds.S
@@ -117,6 +117,7 @@ SECTIONS
        *(.data.ro_after_init)
 
        EX_TABLE
+       SCHEDULER_ARRAY
 
        . = ALIGN(PAGE_SIZE);
        __ro_after_init_end = .;
@@ -311,8 +312,6 @@ SECTIONS
   . = ALIGN(SMP_CACHE_BYTES);
   DECL_SECTION(.data.read_mostly) {
        *(.data.read_mostly)
-
-       SCHEDULER_ARRAY
        HYPFS_PARAM
   } PHDR(text)
 
-- 
2.39.5


