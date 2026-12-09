Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C189606A335
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uh7Zo8+Q
Received: from list by lists.xenproject.org with outflank-mailman.1519321.1707747 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGAB-0003D8-MA; Wed, 09 Dec 2026 11:48:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519321.1707747; Wed, 09 Dec 2026 11:48:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbGAB-0003D1-Ht; Wed, 09 Dec 2026 11:48:47 +0000
Received: by outflank-mailman (input) for mailman id 1519321;
 Wed, 09 Dec 2026 11:48:46 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbGAA-0003Cv-4V
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:48:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbGA8-0023m6-RF
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 12:48:44 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b194019-8faa-0a2a0a5109dd-0a2a45089b58-8
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:48:44 +0100
Received: from [209.85.218.48] (helo=mail-ej1-f48.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b19401c-f659-0a2a45080019-d155da30cd27-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:48:44 +0100
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c55410acdb0so98750966b.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 03:48:44 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597bc9061sm71837766b.18.2026.12.09.03.48.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:48:43 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796816924; x=1797421724; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lmdq78JSIrl4ohBDYg7pD7qc2S6eEmCTN1FBFNsCIV8=;
        b=uh7Zo8+QtyB86FxR9CDt50ogwzYUpZS6DvuUhV1EoucIJF2DCoqhL6sGjoZRp/2u+1
         tva+569REmt4SdGRf3YV/1OB5K8lQnZGcL/ikJ1hK34pv5TiwxGpQZENZ8XOJdVN5rBU
         D+ktX1eWEySkIhpci2qLqRyOqn9vAtb1/XV0xLwiitOTn1jmC4c+iD/NzKTLCR7JYS6/
         +C53SBdeZMmySzApzMm1ooTbEpz0EWBjwgF+Gpp2IUQMNv4ZApP5zQYMcOCvKNurlMqW
         ryJZ8hpg0W0JmXsMNgeUo4M649KQG8ds7Dkeh+1MPQOGDAJPVs/UesWi88xvP9eHwMm0
         JdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816924; x=1797421724;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmdq78JSIrl4ohBDYg7pD7qc2S6eEmCTN1FBFNsCIV8=;
        b=uKvmaGjYQ48ktpZB3RKFMd6UKC5qCBvzDVqn3x0FrPlxUc25Tn6AEc9NnN0L6se/SH
         tCf2lKAf1qmNNacraN1JlDZ4e8FG+8xST8lk8ydWh2BOcSHwXFGJ9l8WtKKZ/Xna3OrK
         r2yX9MudG4qVf0x+YKDb1KxT3riUyvNitmscPcMCOMtH43nmt418EVUGN1KaQRhcSQch
         TwegXZfN9dWI/pXKntC4rQjUvOmElg0dIR4ljjX5RT67mTEc5aS39bFs2c8CHgesmECU
         crB+KGfra7KMJcXDvMmMMhG9Rz82cLDFEt6cI6fPQFIsKti3SU+rulAIaG/WxAacTzOc
         +TUw==
X-Gm-Message-State: AB4q+uE+DcCOHFVNY6lr8cyD10WavaWRJ4gwXmbmpD24llZJaElMYcJw
	IhhlH/l89Sps214tjFk6MK5zMs1wWTv7+YXhNAur+7XyMtyLZ6ZtKXoHBCO+iQ==
X-Gm-Gg: AZFdTZefFUHWrSibucBYnSiy0OZ4X3I02v7XZqKhF1Ol8cRWmWJWhXq9JgMgzGIY+XL
	InX0NgA+Yx/Q2wQo1LSU77YN/ZRhx6quNEERayuY+Ujxx5rpjry7+gco3W2NYqEYaCrxXr11AhH
	Kh8ZTBfJYZoN0u8DWv+ggdPL/ZC/ZHnNozd8r8Bp/mAiRJi8SCL0ke5npCBakI7keDVz6s9LrHH
	JnFU4xfbXEz4ThhKl5VtxwU911YPtEmk06zUMzfjMVXaggLscgnERoXR3Z1cvS4IcpK3mlwwoda
	uRt6paUL0ctsZA4VIucEmkimMl4SzXLcpH0Us0BykySnp9nNyRFLsZPjjkNNBeabhbg0wVITAms
	jvkbUP1QNR9aKFitOBJt/YiqzoQnm3PrCHEFyZxwUCP6I9bBY/lYfSs8qWdHdbOGd6X7hR8ZFiX
	VoujmH3gXjy/mDOV17SvYEl89JEaK20pZJ94nmbcRU6jEtgAsRxNtG5AWnrdZdNIkyT25IHpnnJ
	er2KzIaTfp5oGrvooHlFOXmGXaHb1a9FND4Qvqp9r9/NyAIrm4YyR0EohHhioJ/2e7tUQppF9M4
	3EgpgdkogwDnwXC5qJhL0fMdI6rBvxrv4MNuWJ80qWqREW2+TrgLT62wlH8Q6f1ucfGNRw==
X-Received: by 2002:a17:906:c10d:b0:c55:8c17:378a with SMTP id a640c23a62f3a-c559598e5bemr189164266b.2.1796816923985;
        Wed, 09 Dec 2026 03:48:43 -0800 (PST)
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
Subject: [PATCH] xen/riscv: drop unused GPR accessor macros from riscv_encoding.h
Date: Wed,  9 Dec 2026 12:48:40 +0100
Message-ID: <20261209114840.95280-1-oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796816924-CED4087B-943D7104/10/73395122804
X-purgate-type: spam
X-purgate-size: 2686
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

REG_PTR() and the GET_RS1(), GET_RS2(), GET_RS1S(), GET_RS2S(),
GET_RS2C(), GET_SP() and SET_RD() accessors built on top of it came in
with the rest of <asm/riscv_encoding.h> in commit aa492912a64c
("xen/riscv: add <asm/riscv_encoding.h header"), but have never had a
user.

They locate a saved GPR by adding a byte offset to the start of struct
cpu_user_regs, i.e. they silently rely on x0..x31 sitting at offset 0
of that structure. Rather than keep that assumption in sync with the
structure's layout for macros nobody uses, drop them, together with
REG_OFFSET(), REG_MASK, SHIFT_RIGHT(), LOG_REGBYTES and REGBYTES, which
only served to implement REG_PTR().

No functional change.

Reported-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
 xen/arch/riscv/include/asm/riscv_encoding.h | 27 ---------------------
 1 file changed, 27 deletions(-)

diff --git a/xen/arch/riscv/include/asm/riscv_encoding.h b/xen/arch/riscv/include/asm/riscv_encoding.h
index 481ee2813b0e..0475a01b983b 100644
--- a/xen/arch/riscv/include/asm/riscv_encoding.h
+++ b/xen/arch/riscv/include/asm/riscv_encoding.h
@@ -862,13 +862,6 @@
 #define INSN_LEN(insn) \
 	(INSN_IS_16BIT(insn) ? 2 : (INSN_IS_32BIT(insn) ? 4 : 0))
 
-#if __riscv_xlen == 64
-#define LOG_REGBYTES			3
-#else
-#define LOG_REGBYTES			2
-#endif
-#define REGBYTES			(1 << LOG_REGBYTES)
-
 #define SH_RD				7
 #define SH_RS1				15
 #define SH_RS2				20
@@ -894,27 +887,7 @@
 #define RVC_RS2S(insn)			(8 + RV_X(insn, SH_RS2C, 3))
 #define RVC_RS2(insn)			RV_X(insn, SH_RS2C, 5)
 
-#define SHIFT_RIGHT(x, y)		\
-	((y) < 0 ? ((x) << -(y)) : ((x) >> (y)))
-
-#define REG_MASK			\
-	((1 << (5 + LOG_REGBYTES)) - (1 << LOG_REGBYTES))
-
-#define REG_OFFSET(insn, pos)		\
-	(SHIFT_RIGHT((insn), (pos) - LOG_REGBYTES) & REG_MASK)
-
-#define REG_PTR(insn, pos, regs)	\
-	(unsigned long *)((unsigned long)(regs) + REG_OFFSET(insn, pos))
-
 #define GET_RM(insn)			(((insn) >> 12) & 7)
-
-#define GET_RS1(insn, regs)		(*REG_PTR(insn, SH_RS1, regs))
-#define GET_RS2(insn, regs)		(*REG_PTR(insn, SH_RS2, regs))
-#define GET_RS1S(insn, regs)		(*REG_PTR(RVC_RS1S(insn), 0, regs))
-#define GET_RS2S(insn, regs)		(*REG_PTR(RVC_RS2S(insn), 0, regs))
-#define GET_RS2C(insn, regs)		(*REG_PTR(insn, SH_RS2C, regs))
-#define GET_SP(regs)			(*REG_PTR(2, 0, regs))
-#define SET_RD(insn, regs, val)		(*REG_PTR(insn, SH_RD, regs) = (val))
 #define IMM_I(insn)			((int32_t)(insn) >> 20)
 #define IMM_S(insn)			(((int32_t)(insn) >> 25 << 5) | \
 					 (int32_t)(((insn) >> 7) & 0x1f))
-- 
2.56.1


