Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE198606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bwHMUzJv
Received: from list by lists.xenproject.org with outflank-mailman.1521072.1708616 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbatL-0000le-2F; Thu, 10 Dec 2026 09:56:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521072.1708616; Thu, 10 Dec 2026 09:56:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbatK-0000lX-VS; Thu, 10 Dec 2026 09:56:46 +0000
Received: by outflank-mailman (input) for mailman id 1521072;
 Thu, 10 Dec 2026 09:56:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbatJ-0000My-7s
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:56:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbatI-000lpx-Kl
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:56:44 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1a7737-e002-0a2a0a5209dd-0a2a450b865a-30
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:56:44 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1a775c-b7e8-0a2a450b0019-d155802cd0a1-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:56:44 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so15750295e9.2
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:56:44 -0800 (PST)
Received: from [127.0.1.1] (host-95-246-144-141.retail.telecomitalia.it.
 [95.246.144.141]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1be4dd2esm43305725e9.10.2026.12.10.01.56.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:56:43 -0800 (PST)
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
        d=baylibre.com; s=google; t=1796896604; x=1797501404; darn=lists.xenproject.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=59Nt0L4lmrCoY3F8tR6D3veQUR/4FlYbnRtqssd0Dzw=;
        b=bwHMUzJvbUBJTHFR8A6MYYLQkfGPB2HMhS9tCshSizfE0cbcz2H6pLoULg9dH273Wg
         TA7E4qVr1kzFE2WS+41axi9XUeM08dG0thpmaiH76hMi89xqIsPYcpdzaOJv9OwWnGof
         DGDsoHPwQGSc1FTyMqbG4nyz5EgiwaXVF7b4xsCUCwdd8YUefb2R5TsdXt+RxdtHF+EE
         8WPXPeEQ26mFcgG4ecv3LcEnJCNtG/TkmTEmicR9g83483I69kRqZmAs2oZGRNJhT/3C
         Fv1zAIPncu5+veJe91PKaPVgrzBO3q9BPgO1TXqf5qO8VqPz5nR5wjB6nqrTbNsTUFyd
         2j4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896604; x=1797501404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=59Nt0L4lmrCoY3F8tR6D3veQUR/4FlYbnRtqssd0Dzw=;
        b=jVJLnFOiTb6x9O3s3PMLUG3OAIJdXL5UGCyVqJydROiXKNXEfuBqltjLFVzwK4Fq+E
         Dy7iFgRSNpXI/fQiRKN6SDrFUsPWFQTtY0aWYP7IOQ1/1eo9g04uZT2kOTBt7O8cigAw
         16oU37o6mKvz6iIIYueVxSnHjb9IZAm5wznRklOkgH9Gf7DLUwGwOf6Ls2yn1crYziTr
         KVHS7UIItp5Re/qrC1dtbUqPnON2UMgwQ91CZsWouB/VGvHydfuBbpAM7/Rix1WBkEPA
         krq0NfMjuNowUUu2DLZ/YK6AHXlXyzxRo00ZMAqb8Wt++FW57/TZeML6SadONpeQg7zY
         GVCA==
X-Gm-Message-State: APuU4Z8gGFCJvBxo38H3iJm4LkfTBfO8WDCtqgGxEks4zmtL1y8zcXVZ
	PdeKs3KwBUdOKLC79A1qFbrqAG0W2kbFWMjPiao3gg1cDzMhd09RtR9B4kU+xS2rmNk=
X-Gm-Gg: AZFdTZdojFaeM2v6i2u3VNYEc3Aq9/hoEk/8Uf2B9ZkzkD0G1eIviZRM5+He4hkgpPT
	uYlc8ZDB7gsy2rNz6rwAIoQTUVWMtFK7qMBzVbH54+zH6Y826B+JmqzXyCwnjMhiTdzpYsM5FQq
	zfmGhxmvs1gQugrqsiEdJxZYi1O6HUCVpgri95mGZb1HY/WDjheEQreUmV+rmoCJbBEUuGjIDX4
	zrslsg+QUVUInyV2mKoKGdOWBAlhPF+zbS9a5cdzQhXFidTmXxTSc5VPlrvHCTkGJC+E6Dg0/Jp
	iIwY+stOno3N+LKnekUeQTzotDufFKJZ8sHCjPouvNwKIOzqFno2MQm/4ornPoLFUKCmk5SNKp3
	nwYiqGKkN2veFITcnJP9W3st5h95jGzqtm6rC5MyPyxqlsapdg1cMDBlcWLFjsEvwjmfKnYs0Fe
	1ZA6hRB4WjXhpfcst5rO5LUVKDwiMOoI+GmwJFiUp+rO+WTKh5E5z/jcC7jNv/GCjcZTyIHdHyM
	LAz9ULp0ODoADUSyxLj0Tvi1Spp0nJ+5jnfx8kUc33CXR9/h1hPM8xqNbNEA7xsRENEzIr/v4RT
	3OkWx5/bJj2s/767kRM9JCKUdIKxgKF/VZTfCHs2e0houElWU28LKy5IX1OOSVGjffdK8ieV87H
	aTw==
X-Received: by 2002:a05:600c:1989:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc0ed1bf00mr100430775e9.13.1796896604085;
        Thu, 10 Dec 2026 01:56:44 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 10:56:40 +0100
Subject: [PATCH 2/2] xen/riscv: let guests access the sstateen CSRs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-riscv-guest-stateen-v1-2-dba5e7374985@baylibre.com>
References: <20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com>
In-Reply-To: <20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com>
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.13.0
X-purgate-ID: tlsNG-42698a/1796896604-ABCD79EA-9D802E16/0/0
X-purgate-type: clean
X-purgate-size: 2931
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Guests are told about Smstateen in "riscv,isa" whenever the host has it,
yet bit 63 of the hstateen CSRs, which controls VS-mode access to the
matching sstateen CSR, is never set. Any guest access to sstateen0-3
hence raises a virtual instruction exception, delivered to the guest as
an illegal instruction one: the guest can't use the only CSRs the
extension provides it with.

Fixes: 282bbc3cabf9 ("xen/riscv: introduce guest riscv,isa string")
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 xen/arch/riscv/domain.c            | 28 ++++++++++++++++++++++++++++
 xen/arch/riscv/include/asm/setup.h |  1 +
 xen/arch/riscv/setup.c             |  2 ++
 3 files changed, 31 insertions(+)

diff --git a/xen/arch/riscv/domain.c b/xen/arch/riscv/domain.c
index cfce8e91fa..dac83eea64 100644
--- a/xen/arch/riscv/domain.c
+++ b/xen/arch/riscv/domain.c
@@ -84,6 +84,29 @@ void __init init_csr_masks(void)
 #undef INIT_RO_ONE_MASK
 }
 
+/*
+ * Allow guests to access CSR_SSTATEEN1-3. M-mode may not have delegated the
+ * matching hstateen CSRs, hence the probing.
+ */
+void __init stateen_init_cpu(void)
+{
+    unsigned long tmp;
+
+    if ( !riscv_isa_extension_available(NULL, RISCV_ISA_EXT_smstateen) )
+        return;
+
+#define SET_SE(n) do { \
+        if ( csr_read_safe(CSR_HSTATEEN ## n, &tmp) ) \
+            csr_set(CSR_HSTATEEN ## n, SMSTATEEN_STATEN); \
+    } while (0)
+
+    SET_SE(1);
+    SET_SE(2);
+    SET_SE(3);
+
+#undef SET_SE
+}
+
 static void vcpu_csr_init(struct vcpu *v)
 {
     v->arch.hedeleg = HEDELEG_DEFAULT & csr_masks.hedeleg;
@@ -124,6 +147,11 @@ static void vcpu_csr_init(struct vcpu *v)
              */
             hstateen0 |= SMSTATEEN0_AIA | SMSTATEEN0_IMSIC | SMSTATEEN0_SVSLCT;
 
+        /* Allow guest to access CSR_SSTATEEN0 */
+        if ( riscv_isa_extension_available(v->domain->arch.isa,
+                                           RISCV_ISA_EXT_smstateen) )
+            hstateen0 |= SMSTATEEN_STATEN;
+
         v->arch.hstateen0 = (hstateen0 & csr_masks.hstateen0) |
                             csr_masks.ro_one.hstateen0;
     }
diff --git a/xen/arch/riscv/include/asm/setup.h b/xen/arch/riscv/include/asm/setup.h
index 8eee8a7463..7fa9fd9486 100644
--- a/xen/arch/riscv/include/asm/setup.h
+++ b/xen/arch/riscv/include/asm/setup.h
@@ -10,6 +10,7 @@ void setup_mm(void);
 void copy_from_paddr(void *dst, paddr_t paddr, unsigned long len);
 
 void init_csr_masks(void);
+void stateen_init_cpu(void);
 
 #endif /* RISCV_SETUP_H */
 
diff --git a/xen/arch/riscv/setup.c b/xen/arch/riscv/setup.c
index 05f93a74c9..5b75f6c5c0 100644
--- a/xen/arch/riscv/setup.c
+++ b/xen/arch/riscv/setup.c
@@ -149,6 +149,8 @@ void __init noreturn start_xen(unsigned long bootcpu_id,
 
     init_csr_masks();
 
+    stateen_init_cpu();
+
     preinit_xen_time();
 
     intc_preinit();

-- 
2.43.0


