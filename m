Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0004F606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hacPV72I
Received: from list by lists.xenproject.org with outflank-mailman.1518584.1707325 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxDx-0006IH-97; Tue, 08 Dec 2026 15:35:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518584.1707325; Tue, 08 Dec 2026 15:35:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaxDx-0006IA-5q; Tue, 08 Dec 2026 15:35:25 +0000
Received: by outflank-mailman (input) for mailman id 1518584;
 Tue, 08 Dec 2026 15:35:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xaxDv-0006Hy-Uh
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:35:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaxDu-006B8L-Bi
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:35:22 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1823b8-8faa-0a2a0a5109dd-0a2a4509cb02-10
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:35:22 +0100
Received: from [209.85.208.52] (helo=mail-ed1-f52.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1823ba-be1a-0a2a45090019-d155d034a9c3-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:35:22 +0100
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6bc48670261so1748639a12.1
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 07:35:22 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573c3afbasm97210466b.48.2026.12.08.07.35.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:35:21 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744121; x=1797348921; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vDXgu1l+mGmk0xyo4TsQcGbPVUjsvWTdfioVVOJ+cWA=;
        b=hacPV72Iy8krb30V9QYyR5nfUmxUcyhsuGfpwH2QBi6Jk6GwN6jCSy4qVgDc+XpH9v
         WphIXl3GQqniFmUCRYb4kypwR2cOedPvyRwSrxOtT+Z0lzhbuBuchO5h7j2NUcLaQAHx
         wX9yfvQnwU6fhBk88xLOvEZykiXP/S0I8l7JdSJVtV3INOCzgoznDYnCQ9Lst8BAt7Pl
         Ad+0+K42BviFlXKa+Bf+JWrJJ5EWEaEOl5DkcRM5CzRWgvAcrg3b/+vHorQ6RXbu2PGw
         cxId1YcSfNL17abwnY/EYQv0frYhywC69Rxfchai8bxOPRXkin/2MwMQeNP4IFToRoQ3
         nvlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744121; x=1797348921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDXgu1l+mGmk0xyo4TsQcGbPVUjsvWTdfioVVOJ+cWA=;
        b=lxMZac3DDUfVTlrxwJWTsW8gMaSBFYMy42R1JoR5VvAylsJgnuNNrjUMne8nEOQ0hw
         5rQmFQzK9bbcOB/remVrXPJeHW5/UTo1DWQFJ2g5AF+xEi+M2akQtTfH2sR99wP/Q8hE
         wT0NC+O56177mPy77bak5BoVQDsH1nE/IGXFxkIzYMik/jLLAp6yUnyul2t9EWE91bh/
         DVmARxH3/5z8FWg4xE/zRYz0f52TOVfaj2G8e2xeonPPYTCeyro8pH+6Ae3+v1FK1r8Q
         YfwqKwOSgp9GCRwHgD4CJhF98h4oApOxqg39CKYWbsDu7Ywf63flZUh0nLZ5aOu0XHPY
         Mwqg==
X-Gm-Message-State: AB4q+uEOjwjTRpTCfoB+M2TTRwEQdP7QJi+zAOTA5k8R/aQitY0uRnFN
	xlc0ALjO8ELTmKDmgRa4O++sRti8nfqNhqrvdxCEzxY6JuDDPV8Ruh6oiaUkLQ==
X-Gm-Gg: AZFdTZebKOjwABx12XoPoiCeJaANxd5IlrHiYOhH46IbR+HsMk9cIqJP7bnLQIwOGC2
	AvTpZFyk5Kx2WnrE5fIKTndqss/yd79zvYq2f9ZoKpsXDuRQCQ57qRVDKGvP51ir8a2M1QDBHsT
	IhlJ9NJXfyQBTAVxFJ4Prdtv5oey1ZUXPyEGDXriB2K5u7CxjRYBbrnHlgrUcXLzlfLZylaPlgh
	3s3EObh9eEHJkJurjuun2qjjTJbvxqwNZSaiboor5FpKDlcSRXxtG8obUIZ0p8ZkDYhJD9/E/sR
	d8YRvMO3tIPexW3TjpwZBGN5aGUCYqEW7bffVZShVXCW+OLvgGeOT+2/gnrqUfvjaWEr5a/UM1c
	CUU23yiklGzIDZyoFrdVaJQ8asuVuPNG4ThC0hzIJhdzzk/8qYgZWYufmNMpKCRpydxtD1enXCz
	K+S8JDkZ7vCvjDPmrWdEhFRodYZwzC0kGNGxiIq93nglMu7RvR5aPyBcsiqI+VphDOHHKLhzvi9
	94LpXuuyb/K0uvRqHEbmG982crebSncs/uHYoVo2Dhw/JgwTfSXnBoRfZsjBVT9O8OnJzk0HY5u
	WTNNqGvXFVZnNSqcLKsfcddEo88KsBew14ORRfiviXtNkdWy8xlNRbbBJ7AgPDhy4zP1
X-Received: by 2002:a17:907:3d91:b0:c55:5121:cc36 with SMTP id a640c23a62f3a-c5576fa92a3mr217742166b.16.1796744121380;
        Tue, 08 Dec 2026 07:35:21 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Bruno Verachten <gounthar@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v2] xen/riscv: look up exception table entries by faulting address
Date: Tue,  8 Dec 2026 16:35:16 +0100
Message-ID: <20261208153516.392508-1-oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-bad1c0/1796744122-BF8D1034-938C9964/10/73395122804
X-purgate-type: spam
X-purgate-size: 3217
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bruno Verachten <gounthar@gmail.com>

fixup_exception() searched the exception table with a key built on its
own stack: key.insn = pc - &key.insn, the distance from the key.insn
field to pc. key.insn is an int32_t, so this only works while the stack
is within 2 GiB of Xen's text. Today that holds, as Xen runs on
cpu0_boot_stack, which is part of the Xen image, and the existing users
(csr_read_safe() and the A/D update probe) run at boot.

It stops holding once Xen runs on vCPU stacks: these are allocated with
vzalloc() in arch_vcpu_create() and sit in the VMAP area, far more than
2 GiB away from Xen's text. The distance is then truncated, the address
the key decodes to lands next to the stack rather than in Xen's text,
and bsearch() misses the entry, so a fault that is meant to be recovered
from reaches the BUG_ON() or do_unexpected_trap() in do_trap() and stops
Xen.

Pass the faulting address itself as the key, with a comparator that
takes it as such. The entries keep their relative encoding.

Fixes: a651dabf873d ("xen/riscv: add exception table support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bruno Verachten <gounthar@gmail.com>
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Changes in v2:
 - Use the kernel-doc form for the comment above cmp_ex_addr() and keep
   its first line within 80 columns.

I took the patch from [1] with some minimal changes which could be found
in discussion from [1].

[1] https://gitlab.com/xen-project/people/olkur/xen/-/merge_requests/39
---
---
 xen/arch/riscv/extable.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/xen/arch/riscv/extable.c b/xen/arch/riscv/extable.c
index 5b89c4278c65..916f6e33feef 100644
--- a/xen/arch/riscv/extable.c
+++ b/xen/arch/riscv/extable.c
@@ -42,6 +42,19 @@ static int cf_check cmp_ex(const void *a, const void *b)
     return (insn_a > insn_b) - (insn_a < insn_b);
 }
 
+/*
+ * cmp_ex_addr - bsearch() comparator finding an extable entry by address
+ * @pc_ptr: pointer to the faulting address
+ * @ex: exception table entry to compare it with
+ */
+static int cf_check cmp_ex_addr(const void *pc_ptr, const void *ex)
+{
+    const unsigned long pc = *(const unsigned long *)pc_ptr;
+    const unsigned long insn = ex_insn(ex);
+
+    return (pc > insn) - (pc < insn);
+}
+
 void init_or_livepatch sort_exception_table(struct exception_table_entry *start,
                                  const struct exception_table_entry *stop)
 {
@@ -64,15 +77,12 @@ bool fixup_exception(struct cpu_user_regs *regs)
     unsigned long pc = regs->sepc;
     const struct virtual_region *region = find_text_region(pc);
     const struct exception_table_entry *ex;
-    struct exception_table_entry key;
 
     if ( !region || !region->ex )
         return false;
 
-    key.insn = pc - (unsigned long)&key.insn;
-
-    ex = bsearch(&key, region->ex, region->ex_end - region->ex, sizeof(key),
-                 cmp_ex);
+    ex = bsearch(&pc, region->ex, region->ex_end - region->ex, sizeof(*ex),
+                 cmp_ex_addr);
 
     if ( !ex )
         return false;
-- 
2.56.1


