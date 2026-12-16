Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF5F606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=google header.b=BrtTVxAF
Received: from list by lists.xenproject.org with outflank-mailman.1534997.1716118 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdu4G-0002nB-Ie; Wed, 16 Dec 2026 18:49:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534997.1716118; Wed, 16 Dec 2026 18:49:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdu4G-0002n4-EY; Wed, 16 Dec 2026 18:49:36 +0000
Received: by outflank-mailman (input) for mailman id 1534997;
 Wed, 16 Dec 2026 18:49:35 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper3@citrix.com>) id 1xdu4F-0002my-0E
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 18:49:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdu4E-00BCZC-5d
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 19:49:34 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b22dd1b-8faa-0a2a0a5109dd-0a2a4504cd9a-42
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 19:49:34 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper3@citrix.com>)
 id 6b22dd3d-b57f-0a2a45040019-d155dd29a58a-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 19:49:34 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso270748f8f.1
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:49:34 -0800 (PST)
Received: from localhost.localdomain (host-78-146-248-75.as13285.net.
 [78.146.248.75]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41d11dsm8946271f8f.44.2026.12.16.10.49.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 10:49:32 -0800 (PST)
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
        d=citrix.com; s=google; t=1797446973; x=1798051773; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVyOgz6mPUqp2dA+NojKBTixaQUunjrjRUmHdTt72hw=;
        b=BrtTVxAF0XNHUvzREv8dPc0K5CoMDCBT5LzJ76lpuikDXh3/Tx9XylD8xcnPkyWQyJ
         O0yKE4UjUxtFpiru2e/ZSQSR3NI81lYFglU9EFq3m8XWZtQYhfX0Jw+d9KL5H6Sv/qYE
         WKwtj3pHFg82bGqgV0jcLdJUlm5ZOi4WiTuYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446973; x=1798051773;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nVyOgz6mPUqp2dA+NojKBTixaQUunjrjRUmHdTt72hw=;
        b=qS/vd4J5QjZrPLwbbps1C4vf9hW41Xs2SH4Yw0gS2OTY8qRwQHvhL9CYVakWLqTzEE
         Nl9Sg7tJ0g6mvmHNw168k2CMptcn/XPHi0c2mGht402+uNk2UWEOzmyO7V5kab+XtCKo
         nIvjV9ZzYjUSDuOJMVvuoDXAsDVUtv6s7w1b4ucHvPtVPas2nIGY8aPeUYopKhAt2APm
         KfB+/uk9cGGjKo47tlmBUDgz1MLownQAjlNGRHtfzG9oyTwEyZPGrU257oX4HomYLAP+
         3j+cboOJ3rOc6FCysTW3V3MZtckNluSTAsFx3YD2YX8xiGg4SrH7hVjyjou93qGw9LEq
         bz/Q==
X-Gm-Message-State: AB4q+uEbjmYrbYfKJJ0UNrZobbti9lMR5xGihlp1PlMfM3WMtoWbNx6a
	IVA/eF2pYmMopz9SqZeMnc0IWp8K1vvXqY3nfOIETcmRSQNWio65wBUWbbEcY4Nk0hesd7APhvK
	iqJ1RzP8=
X-Gm-Gg: AZFdTZdZWn6+pkNnbDWmPmWyRM+rC6700uvqFd1xb1iSlcGejsL/TNPdQQpCsoLTz3N
	5Uv92YqnqvHLvKV+vEPTgI0rdC+s6dqGdpF6e3ZbzR+e+dkOLXf8CUpvlNRQImD2SIQXD5j96df
	ggcVdUkir6nhUf+kkCrsYwRPcJp0u6p6F2nf/l6sv7jCWQdkoZZ9BTSKBDf/1jj/DkfYeapcHxe
	REYY62NzUn/vnNpfXSE7A3AqH+QYxqPqa52TS1z8NqvG2pWQS602+pczHrXTJnWQe7IvUTde/1v
	Zo7JuqcnMZ7LqftuFphRW4OFxriQd5f3I68+3nH8eVO7vtVZ0yEdPVXoGuB8Y+wEpiUY6A+rMXM
	3TuxTr+RO0A0qjiQC2UWAZipkA60Or+P8gZWPp2PN+ugaBEKGRqONlOAEQ/w9+WmRQZ4GEt+qyr
	Vgvs6EJE1VRzUe6S4bDLM3kozBoaQHCH6bsWiIsN4FBnz3ab1ycr6lUbHOmAKz7Iys57E+zh7ZD
	2ljGCKF9HbYJ42/+OI/cmAqKRx7qTRfP03GDaN0plaetBeg5Vy7BqmZHDVHHna1+zOS/TBjpnqL
	Bv6cLBBMiUxUJ+OROwHS93iXTKIuK14MLnYt4rymBqK6qy/kvMcxttaZ9TZq1W6kuxlEoqtQiHl
	v6kOZolUb3KADZsgkisbUau1kxG93wgbPlkBa18/5DTpOpg==
X-Received: by 2002:a5d:658b:0:b0:49b:f7e8:6f3d with SMTP id ffacd0b85a97d-4eb8483b2cfmr1433700f8f.18.1797446973300;
        Wed, 16 Dec 2026 10:49:33 -0800 (PST)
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
Subject: [PATCH v2] xen/link: Merge .data.read_mostly section into .data
Date: Wed, 16 Dec 2026 18:49:31 +0000
Message-Id: <20261216184931.1827463-1-andrew.cooper3@citrix.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797446974-C3CC7B50-D7F4EE95/0/0
X-purgate-type: clean
X-purgate-size: 4045
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Microsoft UEFI Signing Requirements require all sections to be aligned per
the SectionAlignment attribute.

Xen.efi on x86 currently selects SectionAlignment=2M but does not honour this
for the .data.read_mostly section.  There's no good reason to have it separate
from .data, so merge it to avoid needing to pad to 2M.  Follow suit in the
other architectures.

Use an explicit ALIGN(SMP_CACHE_BYTES) in all architectures, as that's the
minimum separation required to make .data.read_mostly function as intended.
Some architectures do not have any objects in .data.page_aligned, so do not
gain minimum separation as a side effect.

No functional change.

Link: https://techcommunity.microsoft.com/blog/hardware-dev-center/updated-microsoft-uefi-signing-requirements/1062916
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
 * Rewrite everything.
---
 xen/arch/arm/xen.lds.S   | 8 ++++----
 xen/arch/ppc/xen.lds.S   | 8 ++++----
 xen/arch/riscv/xen.lds.S | 8 ++++----
 xen/arch/x86/xen.lds.S   | 6 +++---
 4 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/xen/arch/arm/xen.lds.S b/xen/arch/arm/xen.lds.S
index 9e92f51428f4..41613b16e0dd 100644
--- a/xen/arch/arm/xen.lds.S
+++ b/xen/arch/arm/xen.lds.S
@@ -86,12 +86,12 @@ SECTIONS
       __ro_after_init_end = .;
   } : text
 
-  .data.read_mostly : {
-       *(.data.read_mostly)
-  } :text
-
   . = ALIGN(SMP_CACHE_BYTES);
   .data : {                    /* Data */
+       *(.data.read_mostly)
+
+       . = ALIGN(SMP_CACHE_BYTES);
+
        *(.data.page_aligned)
 
        HYPFS_PARAM
diff --git a/xen/arch/ppc/xen.lds.S b/xen/arch/ppc/xen.lds.S
index 57750515076d..424ac6493568 100644
--- a/xen/arch/ppc/xen.lds.S
+++ b/xen/arch/ppc/xen.lds.S
@@ -77,12 +77,12 @@ SECTIONS
         __ro_after_init_end = .;
     } :text
 
-    DECL_SECTION(.data.read_mostly) {
-        *(.data.read_mostly)
-    } :text
-
     . = ALIGN(PAGE_SIZE);
     DECL_SECTION(.data) {                    /* Data */
+        *(.data.read_mostly)
+
+        . = ALIGN(SMP_CACHE_BYTES);
+
         *(.data.page_aligned)
 
         HYPFS_PARAM
diff --git a/xen/arch/riscv/xen.lds.S b/xen/arch/riscv/xen.lds.S
index bb5702394c7f..a061b2ee8fbc 100644
--- a/xen/arch/riscv/xen.lds.S
+++ b/xen/arch/riscv/xen.lds.S
@@ -84,12 +84,12 @@ SECTIONS
         __ro_after_init_end = .;
     } : text
 
-    .data.read_mostly : {
-        *(.data.read_mostly)
-    } :text
-
     . = ALIGN(PAGE_SIZE);
     .data : {                    /* Data */
+        *(.data.read_mostly)
+
+        . = ALIGN(SMP_CACHE_BYTES);
+
         *(.data.page_aligned)
 
         HYPFS_PARAM
diff --git a/xen/arch/x86/xen.lds.S b/xen/arch/x86/xen.lds.S
index c19ccb3eeae4..038a08f0774d 100644
--- a/xen/arch/x86/xen.lds.S
+++ b/xen/arch/x86/xen.lds.S
@@ -310,12 +310,12 @@ SECTIONS
 
   __2M_rwdata_start = .;       /* Start of 2M superpages, mapped RW. */
   . = ALIGN(SMP_CACHE_BYTES);
-  DECL_SECTION(.data.read_mostly) {
+  DECL_SECTION(.data) {
        *(.data.read_mostly)
        HYPFS_PARAM
-  } PHDR(text)
 
-  DECL_SECTION(.data) {
+       . = ALIGN(SMP_CACHE_BYTES);
+
        *(.data.page_aligned)
        *(.data .data.*)
   } PHDR(text)

base-commit: eddb12dab726f027e32800f5774b6cfd81767073
prerequisite-patch-id: 70e391f6c7092b0d6459d42ef265b8f20066e25f
prerequisite-patch-id: 53e0986bc74bdbbc1202ce5f8d11f5e94e001a13
-- 
2.39.5


