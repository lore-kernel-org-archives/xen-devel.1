Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7235D606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rr265yEM
Received: from list by lists.xenproject.org with outflank-mailman.1523373.1710174 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbuw1-0008Gt-V0; Fri, 11 Dec 2026 07:20:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523373.1710174; Fri, 11 Dec 2026 07:20:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbuw1-0008Gm-SS; Fri, 11 Dec 2026 07:20:53 +0000
Received: by outflank-mailman (input) for mailman id 1523373;
 Fri, 11 Dec 2026 07:20:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xbuw0-0008Ge-Mz
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 07:20:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbuvz-005P4S-Sh
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 08:20:51 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1ba441-e002-0a2a0a5209dd-0a2a450c94be-36
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:20:51 +0100
Received: from [52.101.57.43]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1ba452-f479-0a2a450c0019-3465392b4c4d-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:20:51 +0100
Received: from CYZPR17CA0017.namprd17.prod.outlook.com (2603:10b6:930:8c::11)
 by CY5PR12MB6156.namprd12.prod.outlook.com (2603:10b6:930:24::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 07:20:46 +0000
Received: from CY4PEPF000392D9.namprd03.prod.outlook.com
 (2603:10b6:930:8c:cafe::52) by CYZPR17CA0017.outlook.office365.com
 (2603:10b6:930:8c::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 07:20:46 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY4PEPF000392D9.mail.protection.outlook.com (10.167.247.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 07:20:46 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 01:20:46 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 01:20:46 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 01:20:44 -0600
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
 b=D/iWOIKbZdXBoFJxeg4nztqBdjOOr/adDxF5DRgAFhYAo71VGUcjrKvqLTUuNmccmJ7JXPe/vwU7J1coE9zbqxtjxZ9CNY0s9A2iU83u84T8IyzvJovyF55ZvweVfaILFAYwEu2SKYZ0AhT5/98LblvXY+Ay+4KEsh2wrlUqV2YH3RUKY5RZuQpSTO7jDg8jrfpOh+PdsSLTS8SpnDJNYDE7dOYfkKPckhrIEmMPPO96qrHuqKcmF8H6RxMF2W1D3comqbxuy/mMSLmRQ50A/e9i6CUIwjlTaBzN4gMgsBTPYpBK0MWGAUIXSrq3ALqj7Ldq70Xtn1jOqlQmjmyAjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=63yYF9XXRiGy/KBZ1hPb+aiOzKojeWCEnRMqFwlxl88=;
 b=OCq123wdPc5thC3WE/Kgh0YoeUw2qlPoBkR4wjcebafHz/9MFkxbloth4puJxHIWXT/xhC2tAku0GHKtJ6wGT1qxRJAOsBqgGp9LTcqWGHjHWT4Flw5B2afRARATrL6dPcKt/FUqfCEMLjiNFoT8hWPRmC2al/MbVEIFl7IHUCEwWFmO3QPL5C9cu+6fEuWzEBvKHSkiPmd7uwk9n5WA+o312w1/M1Smd9+zjAvW1dUYNa7a740S2AUT2cQLDnfK+1j9U+ARTJRQI6bWVr8VRTP+Icu6Q6do5dvFbzU8+I3P4CjnMUvkedFTsTKfAii/iAR/cNFsjdzxdb4J9ocUpQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=63yYF9XXRiGy/KBZ1hPb+aiOzKojeWCEnRMqFwlxl88=;
 b=rr265yEMTZ1GABzPJVtFuRHqwQYQ0ahICdxklDcmcYL8kZNfB1Dwizfv3zyMaF/o2cGTEfXrnD6NBp6rdLCV14Z5dKCdwSgWWRSjEjF1L3R5hyBXIJoaNQfFnv6LRZhWp+QY9UDIiIvQT8Vwsn7ShaaEznN7VREOrApcIrNtBhY=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Message-ID: <9d8fc4de-ecaf-4f1c-b50e-3b1a0a1c53e3@amd.com>
Date: Fri, 11 Dec 2026 08:20:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: its: allow the maximum representable event count
To: Mykola Kvach <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "Volodymyr
 Babchuk" <Volodymyr_Babchuk@epam.com>
References: <20261210150243.146180-1-mykola_kvach@epam.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261210150243.146180-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D9:EE_|CY5PR12MB6156:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c31c447-2777-45e8-5676-08df57574680
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|261009223027099003|18002099003|10067099003|22082099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261022113327099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	yeihKuB8bP5FxEul8M3NXnF/AUhztV58EA6Yj1FjfE0TbMESUFZhqTYgFEmxT0PCE0uNE6LCLbJU42C/nDnaOER6XrhTIQLl46kqOyrsaJzgEXPX8Y6ZrC3C0BSc8SrwSlUlZeNFkKnIDYKmEM0c3YJoCYNMKnqYPUO4JcKRa/FrVMU4as5o8nvO8oH2IxAGZmd8xNQ9AY54xGlsqFZoAUJ8vFHCGItr47L7wZlNPlXRb6p8tzbuOae15F+VslxTZoTV15FWimV/sf30O0r9RM/zS3HLJlEmvnxdcEUeETaKFaZTSiGmnC9cicT83eH2NjVgG4OB15LoUFw8xx4NpYOQ5n3MHrqfX5/93ocSQfxdjtCX/oTHooOsGA6rGuPckSQdm+WFVjUSgcujXMSRAxdw8mgaU0mY7zZ8GmewhClnUcHnhdlbPFoBQJmwpWp1BBU/fy1Ga6Ha75AqjJMTy+drIJVRJOgL9C1shAbNrDhv944DAxwAEX0XC98X9ifj56XszIt+gQaM0+Su1UasLhbw7fgxK9Pvgbs1HU/xU6/nt5RMYCkcOebCMw+lpgdGV7VjR3s02pSrCAi5dJTsNP23bLcBX7+AuFuRr6yFZyYv/OhGcdw4USEbpS9HiM2g328X8zShljYMiinvXsc8QfUYGhqG896u6K0h8YHjQmTokVXA6s0OUfRU8AHo9giVUU3s8BzOWwEh2K1VG3MefA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(261009223027099003)(18002099003)(10067099003)(22082099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022113327099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wzYEldVU0tAH7hfvLIbVcvgZoOaI32Mo43+o4xmXsJcrRfNxVLMeQvU0TDSyQyTSkyxw1rOp403sdZyfNObb65LcPCJ7nzrdf2UzCu0V2OoGKMhF3UMOmE7vAwrEReLnnttdyomhGyiCrGdohE6OM0t29o2u8KFe2PEWxU81rxaAd1Y2GZOtJT1fxs7Me0eLcE1hlmBHPAvhAMATqgKXIgm8SY0bV2EEGWmMx1X0FY+6O1Ihfc9wqfBkteSia3Pydl7rXCMNFQ/3hacr10opuKgK9ytQ5zGmvwK1M0FrRNMmMs9NHdy/og0LFkzB1Vz0t8cR54FjGd0u6+FmC5PQQXYm4Zb0Z1KndJmA6xygu9h8/fT/8ODeGh91Apwr+BGic/4DgTb7JVG5nfubmSekrJ9TiCmOTWiIrQ8Ectq8bNHbzkTfefcVbn74wPmDczF8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:20:46.5584
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c31c447-2777-45e8-5676-08df57574680
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D9.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6156
X-purgate-ID: tlsNG-d25034/1796973651-00ACCA5B-CD3F77A0/0/0
X-purgate-type: clean
X-purgate-size: 1415
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10-Dec-26 16:03, Mykola Kvach wrote:
> An N-bit EventID indexes a table of up to 2^N entries. MAPD thus
> accepts a Size that covers the entire EventID range. The host mapping
> helper currently rejects that count, even when it is representable.
> 
> Allow equality with the host limit. Validate that nr_events is non-zero
> and rounds to a 32-bit power of two before calling fls(), avoiding
> truncation in fls() and overflow of its_device.eventids.
> 
> Fixes: 69082e1c210d ("ARM: GICv3 ITS: introduce device mapping")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
>  xen/arch/arm/gic-v3-its.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/xen/arch/arm/gic-v3-its.c b/xen/arch/arm/gic-v3-its.c
> index 963647509e..e864b7690e 100644
> --- a/xen/arch/arm/gic-v3-its.c
> +++ b/xen/arch/arm/gic-v3-its.c
> @@ -806,10 +806,13 @@ int gicv3_its_map_guest_device(struct domain *d,
>       * TODO: Investigate if the number of events can be limited to smaller
>       * values if the guest does not require that many.
>       */
> +    /* The rounded power-of-two count must fit in its_device.eventids. */
This splits the existing comment from the code it describes. Please move the
check, with its comment, above the "The ITS requires the number of events..."
block. With that:
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


