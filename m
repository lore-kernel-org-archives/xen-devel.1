Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41149606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUBGuiY9
Received: from list by lists.xenproject.org with outflank-mailman.1548229.1722370 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRn-0001C7-G9; Thu, 24 Dec 2026 16:13:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548229.1722370; Thu, 24 Dec 2026 16:13:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xglRn-0001Ai-A9; Thu, 24 Dec 2026 16:13:43 +0000
Received: by outflank-mailman (input) for mailman id 1548229;
 Thu, 24 Dec 2026 16:13:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xglRl-0001A0-JO
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:13:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xglRk-00Fwv8-Mg
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:13:40 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d449b-e002-0a2a0a5209dd-0a2a4504c51a-28
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:40 +0100
Received: from [209.85.218.52] (helo=mail-ej1-f52.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2d44b4-b57f-0a2a45040019-d155da34c13c-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:13:40 +0100
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so493476666b.3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 08:13:40 -0800 (PST)
Received: from fedora (user-109-243-65-71.play-internet.pl. [109.243.65.71])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6386e5sm443633666b.66.2026.12.24.08.13.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 08:13:39 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798128820; x=1798733620; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7Emt72ebaQWQQ214ZMar1IoQlGtV6RlILozz0kkdL0=;
        b=aUBGuiY9DylhyU/275jiP6VYWcs7KzVRgJ+99KNJHb4NzUb7kawyY+W644T5F1N4MI
         /1eAuJJm9IJxpCdlMv2wdeBtwuwFvPqepNluUFbj2ZKROcmlwCsO85vYFAbnCi5Tx6DX
         HQclk1TYztOgEN7T1WHS8H/VRWl1YmzckPOT66nDTXE4QnbH5IdEeKJF1iDacx3uzolr
         X59Pb2hmrzLUS0Q6BwWr781nbSJ8nP5aPLiifFAJYG7IBpN+seMagS4RSJOErmbpy2BQ
         yOD1gAXwqmO6kUhh60wAgZuRfLppwPP95p4Vl4C8/wf+8pfeHfqKFfsusGJQT/YWPavm
         M6lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128820; x=1798733620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7Emt72ebaQWQQ214ZMar1IoQlGtV6RlILozz0kkdL0=;
        b=CokyeZ1YoCMJ2ApAAfG+kHBhyngaFgdh4k5LCbXJID0eaGfEn+32QKk2rAe/3YpGf0
         fO9414pCdbG/TImgByEzFmccAYPkHlhw0/V3r8oCv5PisHiDilZYImnOSFYeOZe0E0ax
         yqCZXB0lSYkuXfyUABFlFRZQmMiyfARl4iRXnJURoKFO1VxEIlve+1E58EaqZ6O8RV29
         DWop9yZyya367bTuA+veM5oTLA9EIh6jahbh0YMWPmAZnruXBfZdCnTpM+MXruIdjLJg
         zztkJKHoutk5TMd4TbxWARHQbBewOT7gXb6tEI/vQfpy5vvVoDjUyBw1yRbmH70n1LaV
         VcCQ==
X-Gm-Message-State: AB4q+uFxUGMdP25Nt9iDpzJHyExWRR86MX7dNil3EsERiPvKtQ8LXFgq
	5Bligchh7mheHJtXYfWoxjKc9Ia8az4dj/UM95dtkwc8Y+2UZYvngftT+dbXeg==
X-Gm-Gg: AZFdTZdchdBNTeQwe9YWlMp3k1X0Op8IethtqXAuDdvYf5DP65EFPNmDOEoHraNqnLD
	e4rhYV6fyfEBCdqKYFz5SxMKHSstmQue/amz6JKrxRR6dk/IGOmuhs9f9wqGxvZzIlS5iDoRekN
	nD99eiRbE49vySzQ8fDtjAHWFPaIuaHQ5/hkIqcHb2+lMvyIMbMlH06r9+rCFcc48ldi5Fzdi41
	abvp50h7K5RinpEruX5PqHw4kxzBRQyngOLXLWi1KxTadVDSSRweNomDLCtt9PsjiSN1+RPcMlL
	pjmSpJ64SAuWr07IlAgR+QqrywowOEaRzSPZpCjrmDBvLsKXip04djqsTcwLleqjPDgi0U2BG12
	7izUtMUdRgmYtjPMZhmQzJFMN9LyAHmdFZv13zjFplLDRVxTBGW+a1Iyy9v30ZsKbCu6GB3RtBH
	ck2P1GrTzjN8GEtD5hsB7cBdDWOAh+nT14L9AngmOGQQuFZ0iaaEWq0lR6InNEcxeSeszYonBkO
	rl3zEB7UMhDqwPspd078oGJzUcjAzrzMvmYtSiKdaBv0rKDit/ghqLLnsjwWaPeXzy56JR+862J
	HjQKNWqjrHP9EDccakLjt1vYdxuDLqg3eTF1MjyVu4Zyz5Ji0pM5WwQTspB2bHX7oLMt4Tu4pRx
	w8E1iZBPmS/pwFQ==
X-Received: by 2002:a17:907:608d:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c59ea80eb73mr638973066b.29.1798128820124;
        Thu, 24 Dec 2026 08:13:40 -0800 (PST)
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
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v5 01/39] xen/riscv: don't advertise IDC structures in the vAPLIC DT node
Date: Thu, 24 Dec 2026 17:12:35 +0100
Message-ID: <cf3ceb7499c6a4ae9c606d3aa60d30a327c7c55b.1798106449.git.oleksii.kurochko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1798128820-C2AC8B50-B2253A1D/0/0
X-purgate-type: clean
X-purgate-size: 2945
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vaplic_make_domu_dt_node() sizes the reg property of the guest's APLIC
node as APLIC_SIZE(d->max_vcpus), i.e. with an IDC structure per vCPU.
IDC structures are used only in direct delivery mode, which vAPLIC in't
planned to be supported: it is to emulate MSI delivery mode only, so the
interrupt domain of a guest holds none, and the region the guest is told
about is larger than the one there is.

Advertise APLIC_SIZE(0), the domain control region alone, and rename
the parameter of APLIC_SIZE() to nr_idcs, as it is the number of IDC
structures rather than of CPUs. Drop the BUILD_BUG_ON() checking that
the size fits in a cell, as APLIC_SIZE(0) is a constant.

Fixes: 3ecc6da8d633 ("xen/riscv: create APLIC DT node for guest domains")
Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
---
Logically this patch depends on this series, as vAPLIC is only fully
introduced here, and it is only here that it becomes clear that vAPLIC
doesn't support direct mode. Considering the parts it touches, though,
it could probably be taken separately, faster than the vAPLIC
emulation code gets merged.
---
Changes in v5:
 - New patch.
---
---
 xen/arch/riscv/include/asm/aplic.h | 4 ++--
 xen/arch/riscv/vaplic.c            | 6 +-----
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/xen/arch/riscv/include/asm/aplic.h b/xen/arch/riscv/include/asm/aplic.h
index 9b89c36cfe50..d7aa2bf89277 100644
--- a/xen/arch/riscv/include/asm/aplic.h
+++ b/xen/arch/riscv/include/asm/aplic.h
@@ -94,8 +94,8 @@
 #define APLIC_MIN_SIZE                  0x4000
 #define APLIC_SIZE_ALIGN(x)             ROUNDUP(x, APLIC_MIN_SIZE)
 
-#define APLIC_SIZE(nr_cpus) \
-    (APLIC_MIN_SIZE + APLIC_SIZE_ALIGN(APLIC_IDC_SIZE * (nr_cpus)))
+#define APLIC_SIZE(nr_idcs) \
+    (APLIC_MIN_SIZE + APLIC_SIZE_ALIGN(APLIC_IDC_SIZE * (nr_idcs)))
 
 #define APLIC_xMSICFGADDR_PPN_SHIFT IMSIC_MMIO_PAGE_SHIFT
 
diff --git a/xen/arch/riscv/vaplic.c b/xen/arch/riscv/vaplic.c
index 6fbdc07805fd..317093a1f7f8 100644
--- a/xen/arch/riscv/vaplic.c
+++ b/xen/arch/riscv/vaplic.c
@@ -29,21 +29,17 @@ unsigned int __ro_after_init guest_aplic_num_sources;
 
 static int __init cf_check vaplic_make_domu_dt_node(struct kernel_info *kinfo)
 {
-    struct domain *d = kinfo->bd.d;
     int res;
     void *fdt = kinfo->fdt;
     unsigned int msi_parent_phandle;
     char vaplic_name[32];
-    unsigned int aplic_size = APLIC_SIZE(d->max_vcpus);
     const __be32 reg[] = {
         cpu_to_be32(GUEST_APLIC_S_BASE >> 32),
         cpu_to_be32(GUEST_APLIC_S_BASE),
         cpu_to_be32(0),
-        cpu_to_be32(aplic_size),
+        cpu_to_be32(APLIC_SIZE(0)),
     };
 
-    BUILD_BUG_ON(APLIC_SIZE(MAX_VIRT_CPUS) > UINT_MAX);
-
     res = snprintf(vaplic_name, ARRAY_SIZE(vaplic_name), "/soc/aplic@%lx",
                    GUEST_APLIC_S_BASE);
     if ( res >= sizeof(vaplic_name) )
-- 
2.56.1


