Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DC5606A325
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 01:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FY/8vm63
Received: from list by lists.xenproject.org with outflank-mailman.1525519.1711492 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcCE8-0000DW-ME; Sat, 12 Dec 2026 01:48:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525519.1711492; Sat, 12 Dec 2026 01:48:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcCE8-0000DN-IY; Sat, 12 Dec 2026 01:48:44 +0000
Received: by outflank-mailman (input) for mailman id 1525519;
 Sat, 12 Dec 2026 01:48:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xcCE7-0000DD-L1
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 01:48:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcCE7-008GON-1t
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 02:48:43 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1ca71e-2eae-0a2a0a5409dd-0a2a4503b212-42
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:48:43 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1ca7f9-fae8-0a2a45030019-aceafc1f8a50-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 02:48:42 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C568440C7;
 Sat, 12 Dec 2026 01:48:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D56F1F00936;
 Sat, 12 Dec 2026 01:48:38 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040120;
	bh=xZzHAGRGnVec9bW0dC7u5pSZUYjmMzek7QWxUBnIeUU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=FY/8vm63dvNK+6ecPONGr2QxGcug/QhNCpUCw9Pxj2MLRMc+4oMHV1t41Pwy52gtq
	 Je8LUs6gz4f6cQh88MZRYe+hiKg7iv33cvdepvX1s69+ne7OdPE0f2l+P1WR4gBh1I
	 5c4o/hEw+/vyYei7TPaD0njr5bEllxBV9ZkqHfawrV3Ckw0ExKWS/do/8Gi2yIR7hU
	 xM5WVYJQvFiCFzqYZjMiJ/x4Vx15Yqex85M2XtGqZxWXJQrEPcUZPRjZXpTM8DXeet
	 3sVFO98msfAeEGeutJXii/IoqZjQ0sClD/+ueMIBYq2ZwfXP7JyxmOh5eDvWc3wtGq
	 36TIuOGYcHlJA==
Date: Fri, 11 Dec 2026 17:48:37 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Daisuke Nishimura <nishimura@valinux.co.jp>
cc: xen-devel@lists.xenproject.org, 
    Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Michal Orzel <michal.orzel@amd.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Leonid Komarianskyi <leonid_komarianskyi@epam.com>
Subject: Re: [PATCH 2/2] xen/domain: Save PMU counters to mdcr_el2
In-Reply-To: <20261110143142.000049a1@valinux.co.jp>
Message-ID: <3e6de0ee-bf65-a4a7-17aa-b5eab683ff39@kernel.org>
References: <20261110140828.00001529@valinux.co.jp> <20261110143142.000049a1@valinux.co.jp>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-33051d/1797040123-75C804E9-B097D818/0/0
X-purgate-type: clean
X-purgate-size: 3682
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The change is Arm only (xen/arch/arm/domain.c), so the prefix should
be xen/arm, something like:

xen/arm: Set MDCR_EL2.HPMN for domains with vPMU enabled

> According to arm documentation
> "When EL2 is implemented and enabled for the current
>  Security state, reads of this field from EL1
>  and EL0 return the value of MDCR_EL2.HPMN."

Please say which field this is (PMCR_EL0.N).

> To be able to use PMU counters from guest domain, the
> counters should be read from pmcr_el0 register and saved
> to mdcr_el2.

This is a bug fix, so it also wants:

Fixes: dbb948110a0e ("xen: Expose the PMU to the guests")

What do you think of the below so that we don't need patch #1?


diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
index 4c34f616e9a7..589dd480028d 100644
--- a/xen/arch/arm/domain.c
+++ b/xen/arch/arm/domain.c
@@ -503,6 +503,8 @@ int arch_vcpu_create(struct vcpu *v)
     v->arch.mdcr_el2 = HDCR_TDRA | HDCR_TDOSA | HDCR_TDA;
     if ( !is_vpmu_domain(v->domain) )
         v->arch.mdcr_el2 |= HDCR_TPM | HDCR_TPMCR;
+    else
+        v->arch.mdcr_el2 |= pmu_num_cntrs; /* MDCR_EL2.HPMN, bits [4:0] */
 
     if ( (rc = vcpu_vgic_init(v)) != 0 )
         goto fail;
diff --git a/xen/arch/arm/include/asm/cpregs.h b/xen/arch/arm/include/asm/cpregs.h
index 7e559253d77d..0c534be5bc38 100644
--- a/xen/arch/arm/include/asm/cpregs.h
+++ b/xen/arch/arm/include/asm/cpregs.h
@@ -480,6 +480,7 @@
 #define MIDR_EL1                MIDR
 #define MPIDR_EL1               MPIDR
 #define PAR_EL1                 PAR
+#define PMCR_EL0                PMCR
 #define SCTLR_EL1               SCTLR
 #define SCTLR_EL2               HSCTLR
 #define TCR_EL1                 TTBCR
diff --git a/xen/arch/arm/include/asm/cpufeature.h b/xen/arch/arm/include/asm/cpufeature.h
index 1c5c6e022b80..3fa535a8d036 100644
--- a/xen/arch/arm/include/asm/cpufeature.h
+++ b/xen/arch/arm/include/asm/cpufeature.h
@@ -466,6 +466,9 @@ struct cpuinfo_arm {
 
 extern struct cpuinfo_arm system_cpuinfo;
 
+/* Number of PMU event counters (PMCR_EL0.N) of the boot CPU. */
+extern unsigned int pmu_num_cntrs;
+
 extern void identify_cpu(struct cpuinfo_arm *c);
 
 #ifdef CONFIG_ARM_64
diff --git a/xen/arch/arm/include/asm/processor.h b/xen/arch/arm/include/asm/processor.h
index fe4125cd75be..c439dfa248b8 100644
--- a/xen/arch/arm/include/asm/processor.h
+++ b/xen/arch/arm/include/asm/processor.h
@@ -446,6 +446,10 @@
 #define HDCR_TPM        (_AC(1,U)<<6)           /* Trap Performance Monitors accesses */
 #define HDCR_TPMCR      (_AC(1,U)<<5)           /* Trap PMCR accesses */
 
+/* PMCR_EL0/PMCR Number of event counters field, bits [15:11] */
+#define PMCR_N_SHIFT       11
+#define PMCR_N_MASK        0x1F
+
 #define HSR_EC_SHIFT                26
 
 #define HSR_EC_UNKNOWN              0x00
diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
index c1aa06bd3191..318bbbabd6d7 100644
--- a/xen/arch/arm/setup.c
+++ b/xen/arch/arm/setup.c
@@ -59,6 +59,9 @@
  */
 struct cpuinfo_arm __read_mostly system_cpuinfo;
 
+/* Number of PMU event counters (PMCR_EL0.N) of the boot CPU. */
+unsigned int __ro_after_init pmu_num_cntrs;
+
 #ifdef CONFIG_ACPI
 bool __read_mostly acpi_disabled;
 #endif
@@ -435,6 +438,8 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
 
     /* This should be done in a vpmu driver but we do not have one yet. */
     vpmu_is_available = cpu_has_pmu;
+    if ( vpmu_is_available )
+        pmu_num_cntrs = (READ_SYSREG(PMCR_EL0) >> PMCR_N_SHIFT) & PMCR_N_MASK;
 
     /*
      * The IOMMU subsystem must be initialized before P2M as we need

