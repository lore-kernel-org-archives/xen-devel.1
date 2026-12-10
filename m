Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69011606A327
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1Xo8KhmK
Received: from list by lists.xenproject.org with outflank-mailman.1520555.1708260 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbSAn-0005Ib-1f; Thu, 10 Dec 2026 00:38:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520555.1708260; Thu, 10 Dec 2026 00:38:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbSAm-0005IU-UO; Thu, 10 Dec 2026 00:38:12 +0000
Received: by outflank-mailman (input) for mailman id 1520555;
 Thu, 10 Dec 2026 00:38:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stefano.stabellini@amd.com>) id 1xbSAl-0005IO-PO
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 00:38:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbSAl-00G5Cr-6C
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 01:38:11 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stefano.stabellini@amd.com>)
 id 6b19f472-bab6-0a2a0a5309dd-0a2a450ba01c-0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:38:10 +0100
Received: from [52.101.201.23]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stefano.stabellini@amd.com>)
 id 6b19f471-b7e8-0a2a450b0019-3465c917842d-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 01:38:10 +0100
Received: from DM6PR12CA0036.namprd12.prod.outlook.com (2603:10b6:5:1c0::18)
 by CH8PR12MB118260.namprd12.prod.outlook.com (2603:10b6:610:702::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 00:38:05 +0000
Received: from DM3PEPF000265B8.namprd04.prod.outlook.com
 (2603:10b6:5:1c0:cafe::a0) by DM6PR12CA0036.outlook.office365.com
 (2603:10b6:5:1c0::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 00:38:05 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 DM3PEPF000265B8.mail.protection.outlook.com (10.167.23.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 00:38:05 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 18:38:05 -0600
Received: from xsjstefanos-lx01 (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 18:38:04 -0600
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
 b=R2hldaewogL/0J2uFxMT0oxKpzZl0RzZvh1U/km/mGUfUsFWmf9hQRFCvxQUVVlzH8cmO+F86/YPZWZQLaOqOWgnH76KagAY2pIWd2JPbg6NhAFTtFzkALy6F3KNWRVqSkOFj0Y1TmCzwGI6liIkL9W1dVG2hj5JqpMyi825tn9aLssHLtawNsmXt7i+3SB4DCOwitf4ubLGgGnJMqYYNydDxzSgM2/V9ln0SjixrVq2h9DbWvgP+lBmd7EpGRi+kQxHTZajc+TMXbt9YT4klJO1ug49CXq1EtwIscOHYyDmHCDB2W4V0ljzDCwNhkdRsHmfcOqRPHcNhagw5spo6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QyIpLIn559RMuFxT+00FY4MaDaKWdzQ4m7loxCKquPA=;
 b=T6H0rDw0drXdT4zuKNbEBELza/+caxeH7kxQEww0c6qSIr4hC8dFXUeWwxR44wSXE8cQw6xNnbGpPGPunLLUipJ/Z+ewwlDLwxsBPi2WAxz6Pg1S2eQGckfWYr+SwfKXQO9+3Epmc9x4hw6F/2v6ZaW7KAwe7l0iZ4tJMxB2qhnfFEkBloE9A4w9cIuM4qd9/8aJQq7Iz18jFnaOqsYaAGwrI+AiJpoVqcpPvBmM0DLW7AKD3hNmfS+6ARc43J8oegJQgYmIjqUmPHktl6Ezufv7Vmj3ns5Q2u6WV4CFGTqMCkduZCcd8AO5dQuG/brumux41afwzUZf/OidE15MrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QyIpLIn559RMuFxT+00FY4MaDaKWdzQ4m7loxCKquPA=;
 b=1Xo8KhmKBPdOIVpIlN6KUg03Sot5O8Z+veaPgGVJV7WSUeZQmbGOHvaL0C7MMsHwN1+Sb1YitJtH7aaNZo4oZsIwvFR8GlOYns4XbZF7jw28sRar7ctrK6v/ZAkSyvJSxkBxAjJgjY3BX8UaqMil4vWVhbxIiNvD9ygg+Qb+ESE=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Date: Wed, 9 Dec 2026 16:38:03 -0800
From: Stefano Stabellini <stefano.stabellini@amd.com>
To: Andrii Shtompel <andrew2311@gmail.com>
CC: <xen-devel@lists.xenproject.org>, Volodymyr Babchuk
	<volodymyr_babchuk@epam.com>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Jens Wiklander <jenswi@kernel.org>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Michal Orzel
	<michal.orzel@amd.com>, Andrii Shtompel <andrii_shtompel@epam.com>
Subject: Re: [PATCH] xen/arm: optee: pass the RPMB probe capability to
 guests
In-Reply-To: <20261209170814.89205-1-andrew2311@gmail.com>
Message-ID: <5c214a9a-f3b4-0e81-3e60-71097044854e@amd.com>
References: <20261209170814.89205-1-andrew2311@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B8:EE_|CH8PR12MB118260:EE_
X-MS-Office365-Filtering-Correlation-Id: 291a6d92-88da-4312-f148-08df5655dade
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|11063799006|261009223027099003|6133799003|18002099003|22082099003|56012099006|10067099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	IuKkL+V1UcxsUm/PPontisdb77Un2PbnTaCrKtF7h9dY+D1JBbWbfivRmE7KjCOm3cTzq5E3ivJ6BJVGq2EShHv0kfdr46iTY2UMtN6cezDiEmmdM4lyBKRT9qenRb3jhxlYdbjf9JhERhRwEIf1PTRuUIl8cfYNg7IXT5/RFrI5jf7MfmeNMVaJj45EFPJYOKpFBIvjCqd0IAf2UxSD7Tlz6X2vdxMHWYB7SJplPy75rb4tZ4KsZQrXoCY9uHzQ4gFVb4LpPoOcS5XPqtzzhEoN8r1TI3ThvE/la12ZhEkVmrqsz+ChjVOR2uzoYL/fXlQ3fiUurHrIVzAeST6DhT5llXowhbpdVTan9w3sw1IMMr+rthUQYC1MNeLtdBOnCDeMPQypeg/V6Ro/d3j21xYcaFlvzk0tAtk1SYbcD/C9Nee/lABJCBkjpY2SKu7PO8IY2zhuJtcxHt+RpUk0S+DMv5sHzZ8r4PDSKGGztLlCahzylbuk4Qfgtlf5Vm4F8oe0Sav/hFbq/RntuzAedrSvlKu2xVXvNAWZfvEQM+RVdkNbkzF2sS9kkUJxH4PMhZ2Eyg5DaNjenuQ7rOzFZqAYbXEr/uuN9DeULNUD4oXhIYBcLKCF72WHio29CsgPDGvX7d2jWFqD0fAZqaGDC8Cjp4nreJjYX4974VOmkFH2npbtVjry7Oh+xwRs7GIfid4ZNjLOvYP5qz7LDmv+0g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Fw+KiIMUXe+Z3T/wjp66kxLKrMDVYDiYKfEQCbL7fwxZAabiAZySktBbCkSc+LOP39Uhtt6mFc2HLAbQFmzlDzVmElkW2DDHFRQcXceCob8VeOAv43C35rYKDmGdiMVTNiCF4dyPx0KZOpAxBM/7G7OwGGuTuqOxhAfB8tkKujw9nau31ZKyeXnMHoufCEGjfR8V5tvDjB+2y+jUrsXU9jK0WRhCfqC8EPSsf7F9jL92ioPDh6G87/xYNX+8JfXlx66pSkk+EvWytlhlMmgLxP6/5hsWM2eKJ22tpI9ejFbVTo9erQoNqXRLDLMrwFBnXIVsFIL6beTfn0Ogcd9ZaccBP0Cb27UfK0iI6l67FFP65c+f1Ba1Vf9HtbJh/p02dv75lHRDNcu/GxYG3vK1qJSjrSmEFbary/juMlSPXzTi5B9vhVAMHE1zY0BUWtae
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:38:05.3708
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 291a6d92-88da-4312-f148-08df5655dade
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265B8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB118260
X-purgate-ID: tlsNG-42698a/1796863090-ABAD09EA-DF8885FB/0/0
X-purgate-type: clean
X-purgate-size: 2180
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Andrii Shtompel wrote:
> From: Andrii Shtompel <andrii_shtompel@epam.com>
> 
> Pass OPTEE_SMC_SEC_CAP_RPMB_PROBE on to guests instead of filtering it
> out. The value is bit 7, as in OP-TEE's current optee_smc.h.
> 
> Linux routes OP-TEE's RPMB requests to its RPMB subsystem only when it
> sees this capability. Without it they go to tee-supplicant, which knows
> only eMMC, so OP-TEE cannot use a guest's virtio-rpmb device.
> 
> Signed-off-by: Andrii Shtompel <andrii_shtompel@epam.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
>  xen/arch/arm/include/asm/tee/optee_smc.h | 3 +++
>  xen/arch/arm/tee/optee.c                 | 3 ++-
>  2 files changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/arch/arm/include/asm/tee/optee_smc.h b/xen/arch/arm/include/asm/tee/optee_smc.h
> index 39c04eb5ad..21072ce417 100644
> --- a/xen/arch/arm/include/asm/tee/optee_smc.h
> +++ b/xen/arch/arm/include/asm/tee/optee_smc.h
> @@ -247,6 +247,9 @@
>  /* Secure world supports Shared Memory with a NULL reference */
>  #define OPTEE_SMC_SEC_CAP_MEMREF_NULL		(1 << 4)
>  
> +/* Secure world supports probing for RPMB device if needed */
> +#define OPTEE_SMC_SEC_CAP_RPMB_PROBE		(1 << 7)
> +
>  #define OPTEE_SMC_FUNCID_EXCHANGE_CAPABILITIES	9
>  #define OPTEE_SMC_EXCHANGE_CAPABILITIES \
>  	OPTEE_SMC_FAST_CALL_VAL(OPTEE_SMC_FUNCID_EXCHANGE_CAPABILITIES)
> diff --git a/xen/arch/arm/tee/optee.c b/xen/arch/arm/tee/optee.c
> index 5e94daee06..6e29074e8b 100644
> --- a/xen/arch/arm/tee/optee.c
> +++ b/xen/arch/arm/tee/optee.c
> @@ -97,7 +97,8 @@
>  #define OPTEE_KNOWN_SEC_CAPS (OPTEE_SMC_SEC_CAP_HAVE_RESERVED_SHM | \
>                                OPTEE_SMC_SEC_CAP_UNREGISTERED_SHM | \
>                                OPTEE_SMC_SEC_CAP_DYNAMIC_SHM | \
> -                              OPTEE_SMC_SEC_CAP_MEMREF_NULL)
> +                              OPTEE_SMC_SEC_CAP_MEMREF_NULL | \
> +                              OPTEE_SMC_SEC_CAP_RPMB_PROBE)
>  
>  enum optee_call_state {
>      OPTEE_CALL_NORMAL,
> 
> base-commit: b37d82af7690bc3e18b7f8d05315865317a9b322
> -- 
> 2.53.0
> 

