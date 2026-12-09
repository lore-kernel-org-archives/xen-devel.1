Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6757D606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkaAub0B
Received: from list by lists.xenproject.org with outflank-mailman.1519322.1707757 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGAI-0003Qt-1f; Wed, 09 Dec 2026 11:48:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519322.1707757; Wed, 09 Dec 2026 11:48:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGAH-0003Qi-TQ; Wed, 09 Dec 2026 11:48:53 +0000
Received: by outflank-mailman (input) for mailman id 1519322;
 Wed, 09 Dec 2026 11:48:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbGAG-0003Px-15
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:48:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbGAF-00FdI1-66
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 12:48:51 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b19401a-2eae-0a2a0a5409dd-0a2a45079fa2-22
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:48:51 +0100
Received: from [209.85.218.49] (helo=mail-ej1-f49.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b194023-b4ea-0a2a45070019-d155da31b003-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:48:51 +0100
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c5587af3de8so130134266b.2
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 03:48:51 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666410aesm611069a12.14.2026.12.09.03.48.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:48:50 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796816930; x=1797421730; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWca340e16upGc2zM6vronY6/LD8hbwaf49WJ/Hi/I0=;
        b=dkaAub0BtYEvCOly1E+9y9t9hc2q/cv66QPw/KlnLskRY/eM/4bxyrAUfsGrexNcUY
         U0NYb9I56oqJPRBHjRai2vcx6eiP4B1a1xREnVPQ9yJ0Ovixcf34YMtwIZb80/FuJPRV
         c7p0OdJCY4tN6JvcWKgPTC8bbBpBULSG45GfEI0ej6kb71svdybnLz9mZ1bHlK/X2EE3
         5GrKc6WLupH7sKivaIarivX19hH/DZYsJAQozmroDOdRI0gH7VTcgyGPgqfHnOBMWR6a
         LEgR+RkmBDgD84Gu8+HKtHP15VLHbr4MCvqAVNiHBaKCoQnstT+HTeeOImRM/s19+xFJ
         q51g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816930; x=1797421730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWca340e16upGc2zM6vronY6/LD8hbwaf49WJ/Hi/I0=;
        b=MHI6BwErZR4Z9Zdx3LlM8Y0hvZVz7gjdAl4Jgo22rco+q6GrU8F1Os8QQOUB17Udb2
         xcr00Zp+bJcRg5V2K4NBWY2+usD3g8Z/OOlJUYSRwl665Hqltua034L/pTlEYS3Y3eVq
         NBb81/+6MAb4C31LbgUkWLIkWbywDFhgdfa5NnFTNaen1U2dtwnthzExRQQWQbdMJ8vT
         PQpIgYFXOBXM3cqO4pSegodMloSU/WtiLRaXv+ksQqssfchw+95bt6DUYgzZNnzdbJPT
         yx3JdKNHFS9NAM+LXf/AxGL43dHx0QQhTH4HGNpN5AC3DOkh9HE3vCtkw/fOJCr5rXId
         UwIA==
X-Gm-Message-State: AB4q+uGVxrqf3susYfov5eULMNUFV1kgGVYJn8eK2WYHzot4afX3SI5j
	1OHIvxvArPHHDpHMQgrt1q4jQNcTNheCFFtcIDIqFs4fhApKqZW+4MXnrdPVBQ==
X-Gm-Gg: AZFdTZcPp5kxZPO6QFkP5YlCxfBqCmDCqC6DXlJETU3yqORTaa199iTX67FzII/ZxxS
	uguKJwjCu2X5QBp11/2XFdRYiXOrk+PvvySIjLgBhO8jWFoSD8Vn7S8IwU0EKFIxzqdie3qiBdA
	8/E5E/1YXiSrSdDZdll1BrR81DLUC1B4WMnxXCJqpFgG4+Z1xauj/iGXVL6Xjy/diC8UuRcifOU
	15wIreox6h6qPUccTsI+omi6ineR2U0YYt3xmAZ2rBvP3Eun+l6JF41kBAWatqelohZbY/5XIBe
	ntEJGjzDzId8Z2oU2UZ1eR1kI1PB3jr8bQkBfE/s2OvC3M9vAper+LokWdkZUhNKtpl0HMe/eqP
	wnF8/wfV2iy2lCpMhGJrHQ1jVrfrR1m7vfisR2yZn49S6Ap1R2bbeT5WehhtAeoj0xU3hsG/akO
	ezsMGQ2x3a61X5r146oba+iWZu1uaKED3qbzgJZWu2kELxY0+FiP0OFLX2vmeC9vlnnhjzLF6Fu
	fPTGbEaw/FygpQj9mCw8cwbkc6ZBKNFutIsdjcFEAJVusXYHFtOdpWzCpRs1dQ7Z0isJSzMl+Bp
	5l9F5JmY2HVEyLOgrKu4xYZOfSpMsFf+f06mgQEk/69eNROvRvR1mcx+yB5bW8bJU2LP
X-Received: by 2002:a17:906:1710:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c5596606a44mr153329766b.39.1796816930569;
        Wed, 09 Dec 2026 03:48:50 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH] xen/riscv: drop the assembler flavour of ASM_EXTABLE()
Date: Wed,  9 Dec 2026 12:48:47 +0100
Message-ID: <20261209114847.95344-1-oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1796816931-A7AD0AE4-7D3C4D42/10/73395122804
X-purgate-type: spam
X-purgate-size: 1605
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

<asm/extable.h> provides ASM_EXTABLE() and the asm_extable assembler
macro for use from assembly files, but no assembly file includes the
header, neither directly nor through another header, and neither has
had a user since its introduction in commit a651dabf873d ("xen/riscv:
add exception table support").

Drop the __ASSEMBLER__ part of the header, leaving the C one only.

No functional change.

Reported-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
 xen/arch/riscv/include/asm/extable.h | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/xen/arch/riscv/include/asm/extable.h b/xen/arch/riscv/include/asm/extable.h
index 0209b2f3bfa5..2a77a6330f83 100644
--- a/xen/arch/riscv/include/asm/extable.h
+++ b/xen/arch/riscv/include/asm/extable.h
@@ -3,21 +3,6 @@
 #ifndef RISCV_EXTABLE_H
 #define RISCV_EXTABLE_H
 
-#ifdef __ASSEMBLER__
-
-#define ASM_EXTABLE(insn, fixup) \
-    .pushsection .ex_table, "a"; \
-    .balign     4;               \
-    .word       (insn) - .;      \
-    .word       (fixup) - .;     \
-    .popsection
-
-.macro asm_extable, insn, fixup
-    ASM_EXTABLE(\insn, \fixup)
-.endm
-
-#else /* __ASSEMBLER__ */
-
 #include <xen/stringify.h>
 #include <xen/types.h>
 
@@ -53,6 +38,4 @@ extern struct exception_table_entry __stop___ex_table[];
 void sort_exception_tables(void);
 bool fixup_exception(struct cpu_user_regs *regs);
 
-#endif /* __ASSEMBLY__ */
-
 #endif /* RISCV_EXTABLE_H */
-- 
2.56.1


