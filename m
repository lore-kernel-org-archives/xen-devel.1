Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5956606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ARLR43jw
Received: from list by lists.xenproject.org with outflank-mailman.1538023.1717226 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGij-00006b-Dy; Thu, 17 Dec 2026 19:00:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538023.1717226; Thu, 17 Dec 2026 19:00:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGij-00006S-9p; Thu, 17 Dec 2026 19:00:53 +0000
Received: by outflank-mailman (input) for mailman id 1538023;
 Thu, 17 Dec 2026 19:00:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <hfranco@baylibre.com>) id 1xeGih-0008WU-SM
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:00:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeGih-007NiA-9C
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:00:51 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b243148-e002-0a2a0a5209dd-0a2a450684bc-28
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:00:51 +0100
Received: from [74.125.82.176] (helo=mail-dy1-f176.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <hfranco@baylibre.com>)
 id 6b243161-195a-0a2a45060019-4a7d52b0ecb8-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:00:51 +0100
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-3874cf7625cso1510655eec.0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:00:50 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:29a:c8bd:6ad3:2053])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm19965356eec.15.2026.12.17.11.00.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 11:00:48 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="Cc:To:In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797534049; x=1798138849; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CpO1f5ulRHRexXGXnTFX2A8nWG4GkXOTxHm/H1sylqA=;
        b=ARLR43jwOGLfWYXkXWp/eqYusSs9cFSpIXylTQ8VVqlQO6KWKgS/FSsi9c/jcul7t+
         fTiYgoGRKquEkGYAHZthOO+634zIbOcjOnuydAt0ukOYTxFn1lccI2V2pRUVhEc6sXAG
         JXP7rUKbGqiI47ihsnXCVImwktlsN0XxxK/vD7do3tz3SXJYqBiIp70s5+XkmPbRTkfR
         eYfY5pAZr0vFm8fQrcUT64/oiiZh959DpsZxSsUJfFEJPGGRv7DNdSM//3mkKjqW+3cJ
         XpuhfX+E1LLNbrMfBD9OwRpyAkO5k3Ep3wgDEzgSmp295rvVxLJ78RBy/dkgh6dalhAr
         +mIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534049; x=1798138849;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CpO1f5ulRHRexXGXnTFX2A8nWG4GkXOTxHm/H1sylqA=;
        b=dGAucxSFTVH+1XEJ6w4+S+JGnBj3TRKvQ7sRJUr1lycOrGtcGk7tFA1Q+QMQv0hQ2W
         KKRjGpUsTzqBZ/iiAfjX1FnebkAMRTKik0p6qXNTkw6H5tiaXtFI93pM4OetzkCnY3Rd
         81uN4m5NM2M/Y7OrlDpoS9Sr8A5ScnBoWE3iLooPBwFSScK9vNqaikHUom77GduLnR3x
         iO9KNWoQh6dxhLzIj8LN/1i+fKh/Dj94U2K4HFc0h/aqxKCd5uI/e9T1MpRxrDTlqJHO
         XFqRfTcr47SU6cf3AWP0IZ01J2NuPGr843KLEOEKRid4vfCUGiR0IqXIYRPOwSUkpX0h
         eH/Q==
X-Gm-Message-State: AB4q+uGhG/kA1zoMXbOgAGoEV1hFVT11K4FSITvT6aP+e8ai/wn9tD6/
	TNRfZJudZmTYATlwo+trjuyUegMZhLbWhDM2sw8OxFWdwTpvJjai4iN79NQghUeQR0c=
X-Gm-Gg: AZFdTZeA+wEIMi5bMP9OK25gM+k3Mhr1o3vWKInBWgLAxrzqz5pDvYuu7zUVu1uW71R
	P0U7i4Qpz5zlGGnLPw01s/cG09L2w1rCo0cRMW8dqelw5MnAjyDIAus4gUpfLj2WJA+7E+zAlU9
	vDobTuqWDKgwiv8oVUqGpCj1PUwYqjlNRrfAaFrFFvaD3AGAjJAKPtECwG9VWdYwylosxlGEQJL
	m4qHNqwJmMcfo4ELRutMuduIxefNILpYROEyJID9VVwX1OIc5H6JREAEqR4cW0AVxpsVLq59f7U
	SifwEBTxnYv70nsNgNiwqN9ZODL1UjKS+90ultf+Zkzq2h4l1olQWCtRmB14NxvWs4pYZJ3OIA4
	Aing6hx4cxJ0uxivyQs5LYA4Qq+VCHzYpZUi/86I2sNQBizzOsuNkiSgDs1Lt3lHXIN6W1GzTRt
	FC5MD4C3AK6HOWD8WWS6opGmveNnKnWL7UHOisXr4cSWivoRjxzhXaRUh/1ddE2N43skgDCWfAI
	itjpyOJKXY8E+LoUgPM6BAthZNRq7QSQhL3ZNNn9gIjid1Rx1Ri6Kk/2yMwKmxOHhyOZ5rLQE2I
	QqE4Mx04rk0SPVqrERSUHJ1+OQ7rY36jG/phRBkCKN626SrT7doy4e5fj7W4wC+tKvy25pSsCJo
	5xi7i6AK+/fe+toZBXa9tA/MvAXJvyCu8
X-Received: by 2002:a05:7300:d4c3:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-38a725856a1mr3712963eec.5.1797534048718;
        Thu, 17 Dec 2026 11:00:48 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Thu, 17 Dec 2026 16:00:15 -0300
Subject: [PATCH 2/2] xen/riscv: add SBI DBCN console write and report SBI
 v2.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-riscv-vsbi-v02-exts-v1-2-ddaedaee14dc@baylibre.com>
References: <20261217-riscv-vsbi-v02-exts-v1-0-ddaedaee14dc@baylibre.com>
In-Reply-To: <20261217-riscv-vsbi-v02-exts-v1-0-ddaedaee14dc@baylibre.com>
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Ronaldo Nunez <rnunez@baylibre.com>
X-Mailer: b4 0.14.2
X-purgate-ID: tlsNG-16d1c6/1797534051-F460277B-736221BE/0/0
X-purgate-type: clean
X-purgate-size: 9672
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux guests can use the SBI Debug Console (DBCN) extension instead of
the deprecated SBI v0.1 putchar call to write to the console.

Add the DBCN extension IDs and implement CONSOLE_WRITE and
CONSOLE_WRITE_BYTE. The write handler copies the guest buffer from guest
physical memory in chunks and feeds it to the vSBI console helper.
Console input is not supported, so CONSOLE_READ always succeeds with
zero bytes read.

Introduce copy_from_guest_phys() for the bulk write, and move
vsbi_print_char() from the legacy extension to the vSBI core so that
both the legacy putchar and DBCN can share it.

Report SBI v2.0 to guests, as Linux only probes DBCN when the SBI
specification version is at least 2.0. Without it, DBCN would never be
used and the guest would fall back to the v0.1 console calls.

Assisted-by: DeepSeek:v4.1-flash
Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
 xen/arch/riscv/guestcopy.c                |  7 ++++
 xen/arch/riscv/include/asm/guest_access.h |  3 ++
 xen/arch/riscv/include/asm/sbi.h          |  6 +++
 xen/arch/riscv/include/asm/vsbi.h         |  2 +
 xen/arch/riscv/vsbi/Makefile              |  1 +
 xen/arch/riscv/vsbi/base-extension.c      |  4 +-
 xen/arch/riscv/vsbi/core.c                | 22 ++++++++++
 xen/arch/riscv/vsbi/dbcn-extension.c      | 67 +++++++++++++++++++++++++++++++
 xen/arch/riscv/vsbi/legacy-extension.c    | 22 ----------
 9 files changed, 110 insertions(+), 24 deletions(-)

diff --git a/xen/arch/riscv/guestcopy.c b/xen/arch/riscv/guestcopy.c
index 8a89212e0bea11c476912bfd1db00fc31a4fb8f0..ef1b76024ff31a38b53060aee22b2a7b19a03531 100644
--- a/xen/arch/riscv/guestcopy.c
+++ b/xen/arch/riscv/guestcopy.c
@@ -114,3 +114,10 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
     return copy_guest(buf, gpa, len, GPA_INFO(d),
                       COPY_to_guest | COPY_gpa);
 }
+
+unsigned long copy_from_guest_phys(struct domain *d, void *buf, paddr_t gpa,
+                                   unsigned long len)
+{
+    return copy_guest(buf, gpa, len, GPA_INFO(d),
+                      COPY_from_guest | COPY_gpa);
+}
diff --git a/xen/arch/riscv/include/asm/guest_access.h b/xen/arch/riscv/include/asm/guest_access.h
index e94aa838a3e752382ce5a95b94737cb475f7dbdf..8d44272e616d5b8de2adf29d91aa362bf6a8b371 100644
--- a/xen/arch/riscv/include/asm/guest_access.h
+++ b/xen/arch/riscv/include/asm/guest_access.h
@@ -25,6 +25,9 @@ unsigned long raw_clear_guest(void *to, unsigned int len);
 unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
                                  unsigned long len);
 
+unsigned long copy_from_guest_phys(struct domain *d, void *buf, paddr_t gpa,
+                                   unsigned long len);
+
 #endif /* RISCV_GUEST_ACCESS_H */
 /*
  * Local variables:
diff --git a/xen/arch/riscv/include/asm/sbi.h b/xen/arch/riscv/include/asm/sbi.h
index 5b56c6b072839e51f812c6fc143cd5f16b03af02..921019ae59f99d8ae94a3bf3c2833cf1c1c3d01f 100644
--- a/xen/arch/riscv/include/asm/sbi.h
+++ b/xen/arch/riscv/include/asm/sbi.h
@@ -31,6 +31,7 @@
 #define SBI_EXT_RFENCE                  0x52464E43
 #define SBI_EXT_SRST                    0x53525354
 #define SBI_EXT_TIME                    0x54494D45
+#define SBI_EXT_DBCN                    0x4442434E
 
 /* SBI function IDs for BASE extension */
 #define SBI_EXT_BASE_GET_SPEC_VERSION   0x0
@@ -62,6 +63,11 @@
 /* SBI function IDs for TIME extension */
 #define SBI_EXT_TIME_SET_TIMER          0x0
 
+/* SBI function IDs for DBCN extension */
+#define SBI_EXT_DBCN_CONSOLE_WRITE      0x0
+#define SBI_EXT_DBCN_CONSOLE_READ       0x1
+#define SBI_EXT_DBCN_CONSOLE_WRITE_BYTE 0x2
+
 #define SBI_SPEC_VERSION_MAJOR_MASK     0x7f000000
 #define SBI_SPEC_VERSION_MINOR_MASK     0x00ffffff
 
diff --git a/xen/arch/riscv/include/asm/vsbi.h b/xen/arch/riscv/include/asm/vsbi.h
index c39dfbbe3b557eeb0d84ca793ca424b2e1391c27..034fe0e1fa74745072f66bac00c3968329763655 100644
--- a/xen/arch/riscv/include/asm/vsbi.h
+++ b/xen/arch/riscv/include/asm/vsbi.h
@@ -28,4 +28,6 @@ const struct vsbi_ext *vsbi_find_extension(unsigned long eid);
 
 void check_vsbi_ext_ranges(void);
 
+void vsbi_print_char(char c);
+
 #endif /* RISCV_VSBI_H */
diff --git a/xen/arch/riscv/vsbi/Makefile b/xen/arch/riscv/vsbi/Makefile
index 31ff8e86d1a20500b9321c826c1e48c0f84cde84..1bfeab0f20ab386ca44a0b3b2da377ac89f56542 100644
--- a/xen/arch/riscv/vsbi/Makefile
+++ b/xen/arch/riscv/vsbi/Makefile
@@ -1,4 +1,5 @@
 obj-y += base-extension.o
 obj-y += core.o
+obj-y += dbcn-extension.o
 obj-y += legacy-extension.o
 obj-y += time-extension.o
diff --git a/xen/arch/riscv/vsbi/base-extension.c b/xen/arch/riscv/vsbi/base-extension.c
index 41a95ae188ddcdef589fa3f4c312fcf4ca8c71dd..e55b101112fed481084ed259065732bcf558b884 100644
--- a/xen/arch/riscv/vsbi/base-extension.c
+++ b/xen/arch/riscv/vsbi/base-extension.c
@@ -10,8 +10,8 @@
 #include <asm/vsbi.h>
 
 /* Xen-controlled SBI version reported to guests */
-#define XEN_SBI_VER_MAJOR 0
-#define XEN_SBI_VER_MINOR 2
+#define XEN_SBI_VER_MAJOR 2
+#define XEN_SBI_VER_MINOR 0
 
 static int vsbi_base_ecall_handler(unsigned long eid, unsigned long fid,
                                    struct cpu_user_regs *regs)
diff --git a/xen/arch/riscv/vsbi/core.c b/xen/arch/riscv/vsbi/core.c
index 943f73a776f2e79366059ce78eb0d3bf540609e6..a5572d13752acbee51ea3b69fc9c6f6cb29108eb 100644
--- a/xen/arch/riscv/vsbi/core.c
+++ b/xen/arch/riscv/vsbi/core.c
@@ -1,5 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0-only */
 
+#include <xen/console.h>
 #include <xen/sched.h>
 
 #include <asm/processor.h>
@@ -55,3 +56,24 @@ void vsbi_handle_ecall(struct cpu_user_regs *regs)
     regs->sepc += 4;
     regs->a0 = ret;
 }
+
+void vsbi_print_char(char c)
+{
+    struct domain *currd = current->domain;
+    struct domain_console *cons = currd->console;
+
+    if ( !is_console_printable(c) )
+        return;
+
+    spin_lock(&cons->lock);
+    ASSERT(cons->idx < ARRAY_SIZE(cons->buf));
+    if ( c != '\n' )
+        cons->buf[cons->idx++] = c;
+    if ( (cons->idx == (ARRAY_SIZE(cons->buf) - 1)) || (c == '\n') )
+    {
+        cons->buf[cons->idx] = '\0';
+        guest_printk(currd, XENLOG_G_DEBUG "%s\n", cons->buf);
+        cons->idx = 0;
+    }
+    spin_unlock(&cons->lock);
+}
diff --git a/xen/arch/riscv/vsbi/dbcn-extension.c b/xen/arch/riscv/vsbi/dbcn-extension.c
new file mode 100644
index 0000000000000000000000000000000000000000..a00cf63cb85d63733c47e9b80f11e80e07a353bb
--- /dev/null
+++ b/xen/arch/riscv/vsbi/dbcn-extension.c
@@ -0,0 +1,67 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <xen/guest_access.h>
+#include <xen/lib.h>
+#include <xen/sched.h>
+
+#include <asm/current.h>
+#include <asm/guest_access.h>
+#include <asm/processor.h>
+#include <asm/sbi.h>
+#include <asm/vsbi.h>
+
+#define DBCN_CHUNK_SIZE 64
+
+static int dbcn_write(struct cpu_user_regs *regs)
+{
+    struct domain *d = current->domain;
+    unsigned long count = regs->a0;
+    paddr_t gpa = (paddr_t)regs->a1 | ((paddr_t)regs->a2 << 32);
+    unsigned long done = 0;
+    char buf[DBCN_CHUNK_SIZE];
+
+    while ( done < count )
+    {
+        unsigned long chunk = min(count - done, (unsigned long)sizeof(buf));
+
+        if ( copy_from_guest_phys(d, buf, gpa + done, chunk) != 0 )
+        {
+            regs->a1 = done;
+            return SBI_ERR_FAILURE;
+        }
+
+        for ( unsigned long i = 0; i < chunk; i++ )
+            vsbi_print_char(buf[i]);
+
+        done += chunk;
+    }
+
+    regs->a1 = done;
+
+    return SBI_SUCCESS;
+}
+
+static int vsbi_dbcn_ecall_handler(unsigned long eid, unsigned long fid,
+                                   struct cpu_user_regs *regs)
+{
+    ASSERT(eid == SBI_EXT_DBCN);
+
+    switch ( fid )
+    {
+    case SBI_EXT_DBCN_CONSOLE_WRITE:
+        return dbcn_write(regs);
+
+    case SBI_EXT_DBCN_CONSOLE_WRITE_BYTE:
+        vsbi_print_char(regs->a0);
+        return SBI_SUCCESS;
+
+    case SBI_EXT_DBCN_CONSOLE_READ:
+        regs->a1 = 0;
+        return SBI_SUCCESS;
+
+    default:
+        return SBI_ERR_NOT_SUPPORTED;
+    }
+}
+
+VSBI_EXT(dbcn, SBI_EXT_DBCN, SBI_EXT_DBCN, vsbi_dbcn_ecall_handler);
diff --git a/xen/arch/riscv/vsbi/legacy-extension.c b/xen/arch/riscv/vsbi/legacy-extension.c
index 090c23440cea497cb8f097d15c2053cd21797336..13980ee192346f2c031f39fdfe9f3386c94e9ae0 100644
--- a/xen/arch/riscv/vsbi/legacy-extension.c
+++ b/xen/arch/riscv/vsbi/legacy-extension.c
@@ -1,7 +1,6 @@
 
 /* SPDX-License-Identifier: GPL-2.0-only */
 
-#include <xen/console.h>
 #include <xen/lib.h>
 #include <xen/sched.h>
 
@@ -9,27 +8,6 @@
 #include <asm/vsbi.h>
 #include <asm/vtimer.h>
 
-static void vsbi_print_char(char c)
-{
-    struct domain *currd = current->domain;
-    struct domain_console *cons = currd->console;
-
-    if ( !is_console_printable(c) )
-        return;
-
-    spin_lock(&cons->lock);
-    ASSERT(cons->idx < ARRAY_SIZE(cons->buf));
-    if ( c != '\n' )
-        cons->buf[cons->idx++] = c;
-    if ( (cons->idx == (ARRAY_SIZE(cons->buf) - 1)) || (c == '\n') )
-    {
-        cons->buf[cons->idx] = '\0';
-        guest_printk(currd, XENLOG_G_DEBUG "%s\n", cons->buf);
-        cons->idx = 0;
-    }
-    spin_unlock(&cons->lock);
-}
-
 static int vsbi_legacy_ecall_handler(unsigned long eid, unsigned long fid,
                                      struct cpu_user_regs *regs)
 {

-- 
2.53.0


