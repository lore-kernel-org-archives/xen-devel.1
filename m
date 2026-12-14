Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73445606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U4tEC3as
Received: from list by lists.xenproject.org with outflank-mailman.1529933.1712714 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4py-0006is-ST; Mon, 14 Dec 2026 12:07:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529933.1712714; Mon, 14 Dec 2026 12:07:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd4py-0006il-Pa; Mon, 14 Dec 2026 12:07:26 +0000
Received: by outflank-mailman (input) for mailman id 1529933;
 Mon, 14 Dec 2026 12:07:25 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xd4pw-0006ie-Tl
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:07:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd4pw-00HDGs-AN
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:07:24 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1fdbef-2eae-0a2a0a5409dd-0a2a4504819e-38
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:07:23 +0100
Received: from [52.101.46.29]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1fdbf8-b57f-0a2a45040019-34652e1dedbb-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:07:23 +0100
Received: from MN2PR05CA0039.namprd05.prod.outlook.com (2603:10b6:208:236::8)
 by BL3PR12MB6620.namprd12.prod.outlook.com (2603:10b6:208:38f::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 12:07:09 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:208:236:cafe::77) by MN2PR05CA0039.outlook.office365.com
 (2603:10b6:208:236::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 12:07:09 +0000
Received: from satlexmb09.amd.com (165.204.84.17) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 12:07:09 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 06:07:09 -0600
Received: from [192.168.31.141] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 06:07:07 -0600
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RmeHcpHD0rB6rydyO1bVui+CYUSatzjzYHzT9fv13IjyMmevi94HVSw4CHY2+Ygxt8Jj83T6wf6sTIygxo9R+5ApcEvve3jdXJ0rk/L0yCUHhEAdSrd+2fY6enmMZ9FwSqBYsaHmFPuefOpx676fGLBa72tWGn8WeWczUw6MO2UxWPjh8uFEfgGACTd0zJD8FDd834F8hHkfEEpHQA3M4uJeW1wSdVDWJEPvqZzUQj7/sejjIhCVSFyIA41Lfm173yLtRdEkPp1CsTliblkP0rpEydaQ0+SNKh3Togjr0MkgH4IG4aX76LaKvbX3xEdrsB0AwKSomMugG/d/Ex1MEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t1V48TS6zOym4iJ4YVk2zcPRReP1fRHm3w0FFXW9TLE=;
 b=cAeECMYFhXO7a7qPD2kDnnaeYAt9M4vQU0ZCQeqxousVghlXfSWXyUvzUNtf0kocF11N6xTwD261D02xJBFrDhfRvk9sP5yJX4CQdBSmtgP9+FiDwdlKyGXSqD3AK7Appf5tlDzr6zfcgInU1Ie28eh3xoBwvA7YKhvvzKiu59vcSdx//Ko+Z6DOv2bA2+GTcIeMm8kEyhZrkRBSXPPdRgtPGWeylPcroJrDTCh+v3zOq6gIGCpCpkdzkpK96cFKlYCxoRzmL/MKRKgH/aHdimT/5mGZUsklINYMmHjtcnQiPqCSYyozJGNLot82tOFoE+jTtpkydHHkQd8OCb/jsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=valinux.co.jp smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t1V48TS6zOym4iJ4YVk2zcPRReP1fRHm3w0FFXW9TLE=;
 b=U4tEC3as6e/7/6mryBqTr4agfBmcWWf5ym23P7jQ/7uHjpj6lxS73/k1YkKIIMfU8kJBUSvmJmUlaESBn6w19yuTqiDch2gApEXl6gbzWmCKBOocgFnOaccHYf1lMTlj8gnDf+75XuthA5+LzBD7sLcjL5J1stG+hsOqAc2/qq8=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Message-ID: <07741b87-b805-4c45-8196-74afeabe5e77@amd.com>
Date: Mon, 14 Dec 2026 13:07:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/arm: Set MDCR_EL2.HPMN for domains with vPMU
 enabled
To: Daisuke Nishimura <nishimura@valinux.co.jp>,
	<xen-devel@lists.xenproject.org>
CC: Leonid Komarianskyi <leonid_komarianskyi@epam.com>, Volodymyr Babchuk
	<volodymyr_babchuk@epam.com>, Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>
References: <20261214150030.000023eb@valinux.co.jp>
 <20261214073829.2760644-1-nishimura@valinux.co.jp>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261214073829.2760644-1-nishimura@valinux.co.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|BL3PR12MB6620:EE_
X-MS-Office365-Filtering-Correlation-Id: d5d176ef-902e-47bd-19c1-08df59dac777
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|36860700016|82310400026|10067099003|6133799003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|11063799006|4143699003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	q7qLmoCLe5RjTkegtM3TsHOuyd2jKxKIPvv+ow1L5fpSlvklprG+33xkkqWNFF4YxelsLmSvbxDu0aREN2tCgnmBkrlsOKR67xo2tz5zmgMJ0NITeSKXjKLYPw5yDtWnKjBc8OSymmR03Ka0nFMxPrj62qOvaVAY6WSe8EEF01/XS1K47pSfpi0QsY35QI+DNOJU7jTYMaxLS1I3Z8k11Z58x8EYLxNWGYrCoVEQUKCH09IIqdqOrmgru6I/MsYgd+1LCGjutu5Zrjd3J2eul93DhqrTIDQEVE6Ow92naTDJFVIyfifCdWI99DgCgyfqdiKxdXZwAFQn0yL0fLiVCrRWXo3V6y3QVAjVPd5cZzQcTHaiTsJFH1S2q5dDFw0JXK5xaxqGCFINXBORnOpMZ+kY6w3ASDA2fNTLp1cyhs1iYtlturEbaNSTqSK1HYaRbbMFGXwYrrpahm+dDjbaGPxA93PumgaLe0xcxhetoKLm26Y0+h19FbkIQFEa0HWhhehq46wJlxvVNWTX/4csDYJy/fwoSPKiQ75wn13Jd29XR559qrVDItzH7BLv1KbGyjh4Z1JiSF1wQ4sozK3jeYNm5DB011fYDvTrC+XvZXHBeXTcHJV8OU0JawGEkAY7Ijt0PlDNKLk1uiZkLV7pulvGss7s1Le5nS0vlNuckfZeHUIF76CvASak+AZ4chchBy7f6atu+JPlgpsYbZjb8Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(36860700016)(82310400026)(10067099003)(6133799003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EvgeKIWFJyWg+O/PB2n6BqXwWi9ZtN0yxUD0SbJZdh0Nw30ScNFyjCfS3seercuf6+BsFLwl2gSXc7grgsIWdAZeJcwA90MzgnICBzX0jhllQypcvmET9Wb8Zv9FN7M3FuOHQ52M/YNqcPV/m90cryMgb/gRWOV51Bbba8FaBxuTM8t4hu8zeng070eGsMWjBnEdwNmJAV0T/HNB7JU7CjnM/JAOAOpndYEE8kdvKm7HDNjHlWYOYTiLseE7UnqR3Rv65gBocyF8FVCBeb3EtZe6SLA2F9LQ/C4gUHjs6uAN4KuD3+RWT0F+Mr19HQfo/NYEAvVX07QSK0q38YOSlP3TgnzIw/GA3GA6CmgtJPVCeBhWx++kMd0cB21ueO/lJBo65uf0UsAXi8IGtBSBwgiY4GMUyHDduBeSvcQLVi7rMcc3uc3a4cvjXl1rO77W
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:07:09.3668
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d5d176ef-902e-47bd-19c1-08df59dac777
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6620
X-purgate-ID: tlsNG-ebf023/1797250043-512DCB50-551FA8E7/0/0
X-purgate-type: clean
X-purgate-size: 3976
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14-Dec-26 08:38, Daisuke Nishimura wrote:
> From: Leonid Komarianskyi <leonid_komarianskyi@epam.com>
> 
> According to arm documentation
> "When EL2 is implemented and enabled for the current
>  Security state, reads of this field from EL1
>  and EL0 return the value of MDCR_EL2.HPMN."
> 
> This field is PMCR_EL0.N.
> 
> To be able to use PMU counters from guest domain, the
> counters should be read from pmcr_el0 register and saved
It's not the counters but the counters number.

> to mdcr_el2.

Please also mention the failure effect i.e. a guest using vPMU sees no counters.

> 
> Fixes: dbb948110a0e ("xen: Expose the PMU to the guests")
> Signed-off-by: Leonid Komarianskyi <leonid_komarianskyi@epam.com>
> Signed-off-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>
> Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
> Signed-off-by: Daisuke Nishimura <nishimura@valinux.co.jp>
> ---
> (cherry picked from commit 8711910a8f xen-troops, originally)
> changes in v2:
> - Simplified to read PMCR_EL0.N once on the boot CPU and drop the
>   per-CPU minimum tracking, as suggested by Stefano. This also avoids
>   PMCR_EL0 accesses on CPUs without PMU.
> - Renamed to name MDCR_EL2.HPMN explicitly; added Fixes: tag.
> ---
>  xen/arch/arm/domain.c                 | 2 ++
>  xen/arch/arm/include/asm/cpregs.h     | 1 +
>  xen/arch/arm/include/asm/cpufeature.h | 3 +++
>  xen/arch/arm/include/asm/processor.h  | 4 ++++
>  xen/arch/arm/setup.c                  | 5 +++++
>  5 files changed, 15 insertions(+)
> 
> diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
> index 4c34f616e9..589dd48002 100644
> --- a/xen/arch/arm/domain.c
> +++ b/xen/arch/arm/domain.c
> @@ -503,6 +503,8 @@ int arch_vcpu_create(struct vcpu *v)
>      v->arch.mdcr_el2 = HDCR_TDRA | HDCR_TDOSA | HDCR_TDA;
>      if ( !is_vpmu_domain(v->domain) )
>          v->arch.mdcr_el2 |= HDCR_TPM | HDCR_TPMCR;
> +    else
> +        v->arch.mdcr_el2 |= pmu_num_cntrs; /* MDCR_EL2.HPMN, bits [4:0] */
>  
>      if ( (rc = vcpu_vgic_init(v)) != 0 )
>          goto fail;
> diff --git a/xen/arch/arm/include/asm/cpregs.h b/xen/arch/arm/include/asm/cpregs.h
> index 7e559253d7..0c534be5bc 100644
> --- a/xen/arch/arm/include/asm/cpregs.h
> +++ b/xen/arch/arm/include/asm/cpregs.h
> @@ -480,6 +480,7 @@
>  #define MIDR_EL1                MIDR
>  #define MPIDR_EL1               MPIDR
>  #define PAR_EL1                 PAR
> +#define PMCR_EL0                PMCR
>  #define SCTLR_EL1               SCTLR
>  #define SCTLR_EL2               HSCTLR
>  #define TCR_EL1                 TTBCR
> diff --git a/xen/arch/arm/include/asm/cpufeature.h b/xen/arch/arm/include/asm/cpufeature.h
> index 1c5c6e022b..3fa535a8d0 100644
> --- a/xen/arch/arm/include/asm/cpufeature.h
> +++ b/xen/arch/arm/include/asm/cpufeature.h
> @@ -466,6 +466,9 @@ struct cpuinfo_arm {
>  
>  extern struct cpuinfo_arm system_cpuinfo;
>  
> +/* Number of PMU event counters (PMCR_EL0.N) of the boot CPU. */
> +extern unsigned int pmu_num_cntrs;
> +
>  extern void identify_cpu(struct cpuinfo_arm *c);
>  
>  #ifdef CONFIG_ARM_64
> diff --git a/xen/arch/arm/include/asm/processor.h b/xen/arch/arm/include/asm/processor.h
> index fe4125cd75..e5582f6678 100644
> --- a/xen/arch/arm/include/asm/processor.h
> +++ b/xen/arch/arm/include/asm/processor.h
> @@ -446,6 +446,10 @@
>  #define HDCR_TPM        (_AC(1,U)<<6)           /* Trap Performance Monitors accesses */
>  #define HDCR_TPMCR      (_AC(1,U)<<5)           /* Trap PMCR accesses */
>  
> +/* PMCR_EL0/PMCR Number of event counters field, bits [15:11] */
> +#define PMCR_N_SHIFT    11
> +#define PMCR_N_MASK     0x1F
If you define the mask like (_AC(0x1f,U) << 11), you can drop
PMCR_N_SHIFT and use MASK_EXTR(READ_SYSREG(PMCR_EL0), PMCR_N_MASK) which reads
more clearly and avoids extra macros.

With that:
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal

