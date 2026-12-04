Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC102606A32C
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFwmuH1L
Received: from list by lists.xenproject.org with outflank-mailman.1514949.1705657 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZaF9-0004N7-RZ; Fri, 04 Dec 2026 20:50:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514949.1705657; Fri, 04 Dec 2026 20:50:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZaF9-0004Mz-Ls; Fri, 04 Dec 2026 20:50:59 +0000
Received: by outflank-mailman (input) for mailman id 1514949;
 Fri, 04 Dec 2026 20:50:58 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <freddy77@gmail.com>) id 1xZaF8-0003vH-Ap
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 20:50:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZaF7-00GVsz-O1
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 21:50:57 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b1327ac-bab6-0a2a0a5309dd-0a2a45038b1e-8
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 21:50:57 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <freddy77@gmail.com>)
 id 6b1327b1-fae8-0a2a45030019-d155dd29d545-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 21:50:57 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e47347279so956841f8f.1
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 12:50:57 -0800 (PST)
Received: from localhost.localdomain (89.246.200.146.dyn.plus.net.
 [146.200.246.89]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17426821asm6895228f8f.45.2026.12.04.12.50.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 12:50:56 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417457; x=1797022257; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bx7JExjlHmWBi3UsEnmgZl3+CHnn+oqwlrwFEx+aAG4=;
        b=KFwmuH1L9t9ITpTE4J3ss08V61zjhX4TVDNz581I5bz/WmkQQUBBG/iFkJrGR+dXJZ
         Eyy4R7OTlwwPGzmXUGb/Sjw65zclfh8/e0uKousx3dg+w6ZjlTnLQPET7XiBlh4YISFF
         0CK62rnUFaEjBN79f8B6lwHxfHxHa6FRZ+LvN3/x+IymvISnaGw0sfXOR22ETNsv+23W
         v2YTvqHRGkn6uZxKSKBJuQdR04+Hee7gsQJtubsJXTWGEgkr49hi7yTmVjCK8K5YVoPb
         qf50xmeiC4yPoiXC6nIjOLULH5KyOZjLHEOFXAivUpjxZFPckqW2f6frAR651KEn4kjP
         QjUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417457; x=1797022257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bx7JExjlHmWBi3UsEnmgZl3+CHnn+oqwlrwFEx+aAG4=;
        b=Kb9KcWsMGHf1AISItSMlE9JrRUgAcJQlFeiGSFmjeWXkMbjQOvDV63nyTmMnJkb3dU
         Fq0d4ctJu3e3eJWMkvRxWeZKU8XjPK3OUb8nWCiynm5pG86TGVXXGEU9Lyhk+GnADbYV
         O4PXWOhg31w/DdYXnqIO7VrKDLd9OySf3eYYhlMfWEzAWhf/+uvZs+i3kbxmgfNXTXtI
         Swg9e/JgkzmYLnUax2wlOCk2NZsx1l7B0q1r6oG+srmW6O1NFXFG8bT+DvfUzObJWYF8
         o/djwJQGAs2XyVb78REIXAcc8qhBRePkLQqe7EeDCHlt4WsPk6SJlAH6aPQgkZGBj+W4
         ybig==
X-Gm-Message-State: AB4q+uFtjJAFlj89h+b8Xw5Y/IFAkoS8NYTUKrf0zFixVHiUfmGvPUQh
	rauYskkuQEz1WYzeduU6BwcoqmlJlYNiFC7cH1EirKidgElUXg5EuYnTRJPaXeQr
X-Gm-Gg: AZFdTZcOl9LRp23Nrrk8F1wJinNb6aJ+J57LkEMFhrFq+elN6GUinjkhdt1+dTJKs6e
	IV1zrAKF2qA2y7f32NY0npOnxw1/pfZcNqKWetdKSHpiwM29SUsjzTPDRMLVhHQ17sBI6RZ/3zQ
	FLI9f4/TA2Qhxs1RexDqO7ZG3s9kCZNm4gWQ6ydl1Im1wwdt4T7spvZEDHQLGtvi4k9S7GynqTE
	t9+laBLkt/EYnovXWspUAwYUPLl/neIQ4rrjAMdiAQ+++qSD4o0S3pwKL87G9pf4XkKAomu/oX/
	/4Ir4Tb+SJ0T2Wh2GYDnoxDdU1BzURpycmsBqFOXGE3TJiAJ89raMwN2G4xNlKxVZ7gyDX6T1tU
	i0r+CEAjaawiinCFSHt8Rjud6cKtmtjCQ8RsjKbjg+BnFG1xT/NFidw6Awv/XwDB3THuA4M8tJ3
	O+i/FWDsv3zIEeYjXC8Mc5B3kVaW9rjEHvRfou/fSF6MKkcRPR+jMfCqQS6LPKzJUKKJK9gz6B1
	SQFh+juNAcG7IPUKNQYu9WGacKNmA0EMo5WfUIyN4HRhXnhOTV9wGj1jgmsMoAftuCaP4dz6O5i
	rQPlRnXg+m8wKiJbqJUos5aM7xyrJm2IIw//E9ZKBfn0pKDERgj+2teKB7up5GwtBA+Niys6IH+
	6vEZW9X5qKtsGM3H07A1CWLg=
X-Received: by 2002:a05:6000:4a01:b0:490:a481:7ac8 with SMTP id ffacd0b85a97d-4d1e8dbcc68mr5355864f8f.29.1796417457112;
        Fri, 04 Dec 2026 12:50:57 -0800 (PST)
Sender: Frediano Ziglio <frediano.ziglio@gmail.com>
From: Frediano Ziglio <freddy77@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Frediano Ziglio <freddy77@gmail.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 04/11] x86/boot: Reduce relocations in the trampoline
Date: Fri,  4 Dec 2026 20:50:37 +0000
Message-ID: <20261204205045.596093-5-freddy77@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204205045.596093-1-freddy77@gmail.com>
References: <20261204205045.596093-1-freddy77@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-33051d/1796417457-7468B4E9-4C707677/0/0
X-purgate-type: clean
X-purgate-size: 10083
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use code and data selectors based on the trampoline to avoid relocations
to simple symbols and for far jumps from 16 bits code to 32 bits code.
Avoid wakesym macro reusing bootsym one.

This also remove the need to pass the relative position of the
relocation (second argument of bootsym_rel) keeping normal parameter
separation.

Signed-off-by: Frediano Ziglio <freddy77@gmail.com>
---
 xen/arch/x86/boot/head.S       |  6 +++--
 xen/arch/x86/boot/trampoline.S | 31 +++++++++++++++---------
 xen/arch/x86/boot/wakeup.S     | 43 ++++++++++++++++++++--------------
 3 files changed, 49 insertions(+), 31 deletions(-)

diff --git a/xen/arch/x86/boot/head.S b/xen/arch/x86/boot/head.S
index 77e5a86a1d..0e1388ac1f 100644
--- a/xen/arch/x86/boot/head.S
+++ b/xen/arch/x86/boot/head.S
@@ -31,6 +31,8 @@
 #define BOOT_DS          0x0018
 #define BOOT_PSEUDORM_CS 0x0020
 #define BOOT_PSEUDORM_DS 0x0028
+#define BOOT_CS32_TRAMP  0x0030
+#define BOOT_DS_TRAMP    0x0038
 
 #define MB2_HT(name)      (MULTIBOOT2_HEADER_TAG_##name)
 #define MB2_TT(name)      (MULTIBOOT2_TAG_TYPE_##name)
@@ -699,8 +701,8 @@ trampoline_setup:
         /* Switch to low-memory stack which lives at the end of trampoline region. */
         mov     sym_esi(trampoline_phys), %edi
         lea     TRAMPOLINE_SIZE(%edi), %esp
-        lea     trampoline_boot_cpu_entry-trampoline_start(%edi),%eax
-        pushl   $BOOT_CS32
+        mov     $(trampoline_boot_cpu_entry-trampoline_start), %eax
+        pushl   $BOOT_CS32_TRAMP
         push    %eax
 
         /* Copy bootstrap trampoline to low memory, below 1MB. */
diff --git a/xen/arch/x86/boot/trampoline.S b/xen/arch/x86/boot/trampoline.S
index 0be6fe0006..c34ca9beae 100644
--- a/xen/arch/x86/boot/trampoline.S
+++ b/xen/arch/x86/boot/trampoline.S
@@ -16,7 +16,7 @@
  * not guaranteed to persist.
  */
 
-/* NB. bootsym() is only usable in real mode, or via BOOT_PSEUDORM_DS. */
+/* NB. bootsym() is usable in real mode, via BOOT_PSEUDORM_DS or via BOOT_DS_TRAMP. */
 #undef bootsym
 #define bootsym(s) ((s)-trampoline_start)
 
@@ -55,14 +55,13 @@ GLOBAL(entry_SIPI16)
         mov     $X86_CR0_PE, %ebx         # EBX != 0 indicates we are an AP
         mov     %ebx, %cr0                # Alias with CR0.PE for brevity
 
-        ljmpl   $BOOT_CS32,$bootsym_rel(trampoline_protmode_entry,6)
+        ljmp    $BOOT_CS32_TRAMP, $bootsym(trampoline_protmode_entry)
 
         .code32
 trampoline_protmode_entry:
         /* Set up a few descriptors: on entry only CS is guaranteed good. */
-        mov     $BOOT_DS,%eax
+        mov     $BOOT_DS_TRAMP, %eax
         mov     %eax,%ds
-        mov     %eax,%es
 
         /* Set up FPU. */
         fninit
@@ -73,12 +72,12 @@ trampoline_protmode_entry:
 
         /* Load pagetable base register. */
         mov     $abs_idle_pg_table, %eax
-        add     bootsym_rel(trampoline_xen_phys_start,4,%eax)
+        add     bootsym(trampoline_xen_phys_start), %eax
         mov     %eax,%cr3
 
         /* Adjust IA32_MISC_ENABLE if needed (for NX enabling below). */
-        mov     bootsym_rel(trampoline_misc_enable_off,4,%esi)
-        mov     bootsym_rel(trampoline_misc_enable_off+4,4,%edi)
+        mov     bootsym(trampoline_misc_enable_off), %esi
+        mov     bootsym(trampoline_misc_enable_off+4), %edi
         mov     %esi,%eax
         or      %edi,%eax
         jz      1f
@@ -99,7 +98,7 @@ trampoline_protmode_entry:
         /* Set up EFER (Extended Feature Enable Register). */
         movl    $MSR_EFER,%ecx
         rdmsr
-        or      bootsym_rel(trampoline_efer, 4, %eax)
+        or      bootsym(trampoline_efer), %eax
         wrmsr
 
         mov     $(X86_CR0_PG | X86_CR0_AM | X86_CR0_WP | X86_CR0_NE |\
@@ -107,6 +106,9 @@ trampoline_protmode_entry:
         mov     %eax,%cr0
 
         /* Now in compatibility mode. Long-jump into 64-bit mode. */
+        mov     $BOOT_DS, %eax
+        mov     %eax, %ds
+        mov     %eax, %es
         ljmp    $BOOT_CS64,$bootsym_rel(start64,6)
 
         .code64
@@ -133,12 +135,16 @@ gdt_48:
         .quad   0x00cf93000000ffff /* 0x0018: ring 0 data */
         .quad   0x00009b000000ffff /* 0x0020: real-mode code @ BOOT_TRAMPOLINE */
         .quad   0x000093000000ffff /* 0x0028: real-mode data @ BOOT_TRAMPOLINE */
+        .quad   0x00cf9b000000ffff /* 0x0030: ring 0 code, 32-bit mode @ BOOT_TRAMPOLINE */
+        .quad   0x00cf93000000ffff /* 0x0038: ring 0 data @ BOOT_TRAMPOLINE */
 .Ltrampoline_gdt_end:
 
         /* Relocations for trampoline Real Mode segments. */
         .pushsection .trampoline_rel, "a"
         .long   trampoline_gdt + BOOT_PSEUDORM_CS + 2 - .
         .long   trampoline_gdt + BOOT_PSEUDORM_DS + 2 - .
+        .long   trampoline_gdt + BOOT_DS_TRAMP+ 2 - .
+        .long   trampoline_gdt + BOOT_CS32_TRAMP + 2 - .
         .popsection
 
 GLOBAL(trampoline_misc_enable_off)
@@ -162,9 +168,12 @@ LABEL(trampoline_perm_end, 0)
         .code32
 trampoline_boot_cpu_entry:
         /* Switch to relocated trampoline GDT. */
-        lgdt    bootsym_rel(gdt_48, 4)
+        lgdt    %cs:bootsym(gdt_48)
+
+        mov     $BOOT_DS_TRAMP, %eax
+        mov     %eax, %ds
 
-        cmpb    $0,bootsym_rel(skip_realmode,5)
+        cmpb    $0, bootsym(skip_realmode)
         jnz     .Lskip_realmode
 
         /* Load pseudo-real-mode segments. */
@@ -236,7 +245,7 @@ trampoline_boot_cpu_entry:
         mov     %eax, %cr0
 
         /* Load proper protected-mode values into all segment registers. */
-        ljmpl   $BOOT_CS32,$bootsym_rel(1f,6)
+        ljmp    $BOOT_CS32_TRAMP, $bootsym(1f)
         .code32
 1:      mov     $BOOT_DS,%eax
         mov     %eax,%ds
diff --git a/xen/arch/x86/boot/wakeup.S b/xen/arch/x86/boot/wakeup.S
index fb9b3da205..6d24ab2bdd 100644
--- a/xen/arch/x86/boot/wakeup.S
+++ b/xen/arch/x86/boot/wakeup.S
@@ -7,8 +7,6 @@
         .equ    wakeup_stack, trampoline_start + PAGE_SIZE
         .local  wakeup_stack
 
-#define wakesym(sym) (sym - entry_S3)
-
 /*
  * acpi_sleep_prepare() programs the S3 wakeup vector to point here.
  *
@@ -24,20 +22,26 @@ ENTRY(entry_S3)
 
         # setup data segment
         movw    %cs, %ax
+        sub     $bootsym(entry_S3) / 16, %ax
         movw    %ax, %ds
         movw    %ax, %ss        # A stack required for BIOS call
-        movw    $wakesym(wakeup_stack), %sp
+        movw    $bootsym(wakeup_stack), %sp
 
         pushl   $0              # Kill dangerous flag early
         popfl
 
         # check magic number
-        movl    wakesym(real_magic), %eax
+        movl    bootsym(real_magic), %eax
         cmpl    $0x12345678, %eax
         jne     bogus_real_magic
 
+        push    %ds
+        push    $bootsym(1f)
+        lret
+1:
+
         # for acpi_sleep=s3_bios
-        testb   $1, wakesym(video_flags)
+        testb   $1, bootsym(video_flags)
         jz      1f
         mov     $0xc000, %ax
         mov     %ax, %fs
@@ -52,9 +56,9 @@ ENTRY(entry_S3)
         popfl
 
 1:      # for acpi_sleep=s3_mode
-        testb   $2, wakesym(video_flags)
+        testb   $2, bootsym(video_flags)
         jz      1f
-        movw    wakesym(video_mode), %ax
+        movw    bootsym(video_mode), %ax
         call    mode_setw
 
 1:      # Show some progress if VGA is resumed
@@ -62,13 +66,13 @@ ENTRY(entry_S3)
         movw    %ax, %fs
         movw    $0x0e00 + 'L', %fs:(0x10)
 
-        lidt    wakesym(idt_48)
-        lgdt    wakesym(gdt_48)
+        lidt    bootsym(idt_48)
+        lgdt    bootsym(gdt_48)
 
         mov     $X86_CR0_PE, %eax
         mov     %eax, %cr0
 
-        ljmpl   $BOOT_CS32, $bootsym_rel(wakeup_32, 6)
+        ljmp    $BOOT_CS32_TRAMP, $bootsym(wakeup_32)
 
 # Setting of user mode (AX=mode ID) => CF=success
 mode_setw:
@@ -110,15 +114,16 @@ GLOBAL(video_flags)
 
 wakeup_32:
         /* Set up segment registers and initial stack for protected mode */
-        mov     $BOOT_DS, %eax
+        mov     $BOOT_DS_TRAMP, %eax
         mov     %eax, %ds
+        mov     $BOOT_DS, %eax
         mov     %eax, %ss
         mov     $bootsym_rel(wakeup_stack, 4, %esp)
 
         # check saved magic again
         mov     $abs_saved_magic, %eax
-        add     bootsym_rel(trampoline_xen_phys_start, 4, %eax)
-        mov     (%eax), %eax
+        add     bootsym(trampoline_xen_phys_start), %eax
+        mov     %ss:(%eax), %eax
         cmp     $0x9abcdef0, %eax
         jne     bogus_saved_magic
         
@@ -130,12 +135,12 @@ wakeup_32:
 
         /* Load pagetable base register */
         mov     $abs_idle_pg_table, %eax
-        add     bootsym_rel(trampoline_xen_phys_start,4,%eax)
+        add     bootsym(trampoline_xen_phys_start), %eax
         mov     %eax,%cr3
 
         /* Reapply IA32_MISC_ENABLE modifications from early_init_intel(). */
-        mov     bootsym_rel(trampoline_misc_enable_off, 4, %esi)
-        mov     bootsym_rel(trampoline_misc_enable_off + 4, 4, %edi)
+        mov     bootsym(trampoline_misc_enable_off), %esi
+        mov     bootsym(trampoline_misc_enable_off + 4), %edi
         mov     %esi, %eax
         or      %edi, %eax
         jz      1f
@@ -156,7 +161,7 @@ wakeup_32:
         /* Set up EFER (Extended Feature Enable Register). */
         movl    $MSR_EFER,%ecx
         rdmsr
-        or      bootsym_rel(trampoline_efer, 4, %eax)
+        or      bootsym(trampoline_efer), %eax
         wrmsr
 
         wbinvd
@@ -168,10 +173,12 @@ wakeup_32:
 1:
 
         /* Now in compatibility mode. Long-jump to 64-bit mode */
+        mov     $BOOT_DS, %eax
+        mov     %eax, %ds
         ljmp    $BOOT_CS64, $bootsym_rel(wakeup_64,6)
 
 FUNC_LOCAL(bogus_saved_magic, 0)
-        movw    $0x0e00 + 'S', 0xb8014
+        movw    $0x0e00 + 'S', %ss:0xb8014
         jmp     bogus_saved_magic
 END(bogus_saved_magic)
 
-- 
2.43.0


