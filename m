Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E89606A320
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjqlvfV5
Received: from list by lists.xenproject.org with outflank-mailman.1548246.1722482 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS0-00040h-Kb; Thu, 24 Dec 2026 16:13:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548246.1722482; Thu, 24 Dec 2026 16:13:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglS0-0003xt-5N; Thu, 24 Dec 2026 16:13:56 +0000
Received: by outflank-mailman (input) for mailman id 1548246;
 Thu, 24 Dec 2026 16:13:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRy-0003YN-7S
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRx-00EYON-Ig
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:53 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b5-bab6-0a2a0a5309dd-0a2a450bc3b4-22
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:53 +0100
Received: from [209.85.218.54] (helo=mail-ej1-f54.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44c1-c87a-0a2a450b0019-d155da36e199-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:53 +0100
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c5990c7b0cdso421231266b.3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:53 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:52 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128833; x=1798733633; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJ5y4WLxoTYMJvtE77cwx657ZzwC9/vJ02VFYURMT9U=;
        b=zjqlvfV5nbjgj8gbTSk7p5kpGZvQ1UFi8vrtdMwbASPEJT4HJmqiJWJgDOBulubv1C
         0/jHcL2bCUdNdE9iMfqvdY9cgrJw8G/O0oPhks/XlDkoUejPBtC1KOF9e/FiuDKv2C4T
         sH5CA6fJUPm+wVxHBri16U7ZNnBdpzQ/Rs5cIYjYxLiRTrdbP9mJDpf/jC9xra3oT4OT
         j7HJwJm5T2Oxx8ELwOGb/WgeuEaQMgavKyJUF/PLwMnz+n87ZH7MzDe/4h0lGwlcS8UD
         C0kjXYjiQXro4Bp/OuKEyRd+xXdbJrthKfyltfFmYScSVjrscB9Hc5ufG1smsJPdm88H
         MCdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128833; x=1798733633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJ5y4WLxoTYMJvtE77cwx657ZzwC9/vJ02VFYURMT9U=;
        b=qy5/lRd1qz05wPfsmmNf1w5nSYGZQjPCw/wRXamAWtXPaFqerlhGotyG8mdIemOOnX
         rBds7vVZyAaaUGKGW/jonSz4QF0K2qzNE9DBxMHCxg4HQ0cF9G/gkvIiyk7nl7lxXbuk
         6Pk6HxZpOePhmiLary05TinXj8XjcQz0I2IXiiOc39gH+sIRPcwXvTGdi5kG5t7D8B3F
         d4o8OgiotQTLTe4G9b3eGF5QcK9H9Qqo4FNhyVQKAm/AoZEHuYajgNT0HoDGXIoCtfuA
         J2UgnO4rV2DpkZYf0GHZt9TDMpr1zmaOafNwEERC1Vlh2LYmg8BcPNksBwZMVBsFj4Zw
         qbJg==
X-Gm-Message-State: AB4q+uFH7QcXZBWD4rl1KORAdnmxVETM491G9fXJYNBgtenfHtTvFPM8
	Yvv6N2Sekh4tzPaR1lU6w0ohER3QzJS9lXKHT3tLaGaREva2+ZCi/5RWCH76RQ==
X-Gm-Gg: AZFdTZdjQuZnMJc0t1CJ1cYynmGdSs4sRJwbq2ANwGDHoQNSwj00B6RiuWd/tMwVIuG
	83ORsYvei2KNnp7AvsxpixOteabJzlIn1Ye1AO1KAaaNjgxvOhNkeoT/7abPvp29T/p6BARvMZA
	GoVAg7t94FBR3lMkByFXj4jyaA0388gLXLnUSf307h2U6M1a0FANefI6IaD+8SP4Ptz9sjxSR7P
	jLzdQpfrN76D+9APyvCNkF68/aF4x/tYuNVSEfZIW6sw+FjBsb14aqg4QEGsIdJvD8Sbh0VK/ww
	OMQlYHMKv1Wy1sLLw9lI7KSjFQP+II0WBuGYgitC7XMgAiGAALiX7/JeO8zSutASICXiDltlmT8
	3zOAvdVbcxaJAh7RReygscfbw+0bd/IGa5R6QDSki63IgVo7iZgG5zCNOzZj5wb3RAffTpou+oW
	H1ubVWNsoBBRUTt9w+3/pdA4k3d6jba/YqO984ulcg6/HDdUUIOMIhY5eitJh0vAVbkDgy2b9Ox
	s2cvcYZZpey07TlIi5N9JtBxe5+Jf7Fa3oRWeHpR5IWq/hTSY/efIHOrplN1u1Xi+tS5vBblgDU
	T615GXuup5AkOuq2KdsU05Zu+PAUkott/mnzRkNDFNXFXN0c4WL4FhxLYSg1rMpk7ZQRFz9IJNH
	don3g9Om/DWl6Lg==
X-Received: by 2002:a17:906:4788:b0:c52:7251:15ed with SMTP id a640c23a62f3a-c59ea8278d2mr642870266b.32.1798128832814;
        Thu, 24 Dec 2026 08:13:52 -0800 (PST)
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Jan Beulich <jbeulich@suse.com>
Subject: [PATCH v5 14/39] xen/riscv: detect Shtvala
Date: Thu, 24 Dec 2026 17:12:48 +0100
Message-ID: <799345b18107af9f6f2aa34c83151caf95460d3a.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1798128833-6750864D-9EC2EAB1/0/0
X-purgate-type: clean
X-purgate-size: 2272
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The H extension allows htval, on a guest-page fault, to be written with
either the faulting guest physical address or zero. The Shtvala extension
removes the ambiguity of this zero-write by guaranteeing that htval is
written with the faulting guest physical address in every circumstance
permitted by the ISA.

Not offered to guests: Shtvala describes htval, an HS-mode-only trap
register a VS-mode guest never touches, and the H extension it belongs to
is already hidden from guests. The guest-visible equivalent is a
separate extension, Shvstvala, covering vstval instead.

Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Acked-by: Jan Beulich <jbeulich@suse.com>
---
Changes in v5:
 - Nothing changed. Only rebase.
---
Changes in v4:
 - Add Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>.
 - Add Acked-by: Jan Beulich <jbeulich@suse.com>.
---
Changes in v3:
 - Update the commit message.
---
Changes in v2:
 - New patch.
---
---
 xen/arch/riscv/cpufeature.c             | 1 +
 xen/arch/riscv/include/asm/cpufeature.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
index 32a464d5723a..15314ae9f8e6 100644
--- a/xen/arch/riscv/cpufeature.c
+++ b/xen/arch/riscv/cpufeature.c
@@ -196,6 +196,7 @@ static const struct riscv_isa_ext_entry __initconstrel riscv_isa_ext[] = {
     RISCV_ISA_EXT_ENTRY(zba,            ANY),
     RISCV_ISA_EXT_ENTRY(zbb,            ANY),
     RISCV_ISA_EXT_ENTRY(zbs,            ANY),
+    RISCV_ISA_EXT_ENTRY(shtvala,        NONE),
     RISCV_ISA_EXT_ENTRY(smaia,          NONE),
     RISCV_ISA_EXT_ENTRY(smstateen,      NONE),
     RISCV_ISA_EXT_ENTRY(ssaia,          ANY),
diff --git a/xen/arch/riscv/include/asm/cpufeature.h b/xen/arch/riscv/include/asm/cpufeature.h
index d42189e8ebe7..f0f9b5ad72d2 100644
--- a/xen/arch/riscv/include/asm/cpufeature.h
+++ b/xen/arch/riscv/include/asm/cpufeature.h
@@ -36,6 +36,7 @@ enum riscv_isa_ext_id {
     RISCV_ISA_EXT_zba,
     RISCV_ISA_EXT_zbb,
     RISCV_ISA_EXT_zbs,
+    RISCV_ISA_EXT_shtvala,
     RISCV_ISA_EXT_smaia,
     RISCV_ISA_EXT_smstateen,
     RISCV_ISA_EXT_ssaia,
-- 
2.56.1


