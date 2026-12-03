Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90CA606A688
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jZhhUq4S
Received: from list by lists.xenproject.org with outflank-mailman.1512168.1704465 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ50d-0008AQ-AV; Thu, 03 Dec 2026 11:29:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512168.1704465; Thu, 03 Dec 2026 11:29:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ50d-0008AJ-6N; Thu, 03 Dec 2026 11:29:55 +0000
Received: by outflank-mailman (input) for mailman id 1512168;
 Thu, 03 Dec 2026 11:29:54 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xZ50b-00089s-W8
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:29:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ50b-00BrTE-CU
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 12:29:53 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1152a5-2eae-0a2a0a5409dd-0a2a45018032-16
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 12:29:52 +0100
Received: from [40.93.196.64]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b1152af-5bcc-0a2a45010019-285dc4403d7a-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 12:29:52 +0100
Received: from CH2PR17CA0005.namprd17.prod.outlook.com (2603:10b6:610:53::15)
 by CHXPR12MB999246.namprd12.prod.outlook.com (2603:10b6:610:2fc::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 11:29:46 +0000
Received: from DS8PEPF000000E3.namprd05.prod.outlook.com
 (2603:10b6:610:53:cafe::4c) by CH2PR17CA0005.outlook.office365.com
 (2603:10b6:610:53::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 11:29:46 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS8PEPF000000E3.mail.protection.outlook.com (10.167.23.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 11:29:46 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 05:29:45 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 05:29:45 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 05:29:43 -0600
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
 b=Jniads3NoSuNNzQrHrz4OskIdeeGcMbALvHCASRfwobKUwD0SnHqlHUz7tMPM3yNRpxZi+fzSp5TMc09Iv3ZermjrDZr0mEnOrwMgscd0ACpOOKTtKiM5HZ8NLNEcz87TQX9tVw5fJgrvCIi0X6F/ScgOljhhtq+r/MazgwUhnRjQysblBfHEwPAtKfFY1gBU4AOl9M9EBtLkSEQFT56GLxRz0ThE8DVYtZ/7MSUkxwMolmnsV8re6QtW72Ai4KVa73Pk0pviAaRB1NV7kWOsP6TW3dtKyMwQuOYqhL0k7AiJqID4DQk9jIjUsLasHgxx94ljfazH89/3OS+ki/TOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HHS2A6JNIW+hp2YorOPLshsx0VMU9uv7CJbaSQdZ570=;
 b=nC+GvslClY91Rjhc4Wh5UaOoNsScSDqkR0A27EKKe1ACnFgd7fhBC49qP8rkPvZxQWOv/rI9E7zE9LQCPraqlYXk7nZ7H/xJ+jJVRMWGAUIHa/KQ4jjhMmayk/oUPKP94sgkDP4RbrzdMi2PblMWmpBolzfGwkx3E2hkbDLWP6YPeIgxkZvND8FXDF/G20YkIKCEuju1Sl69p0/6FhlsZZ1Mk/JMLEie2BxmOzpKBKXL4XeBkxBE3zCFFY36PX6dUSnPBxZJVXku4KGiyNQF3iml4zMC5n2MSg+ev9xI+iT0zENzzbeb2AHVvAyOgrtNinD91f52JlxCn2JJ+Irh2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=valinux.co.jp smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HHS2A6JNIW+hp2YorOPLshsx0VMU9uv7CJbaSQdZ570=;
 b=jZhhUq4SGymeUBdIKB29wgkYlmhgf0VhDxR/w+mQrfsEwN1EDuJntbZmoeQQyXe/pWtoMzUbXpKvo8yuMR8NjdXXb/nd7s4nvilMRWpljiufZyF/lQoa/Q8LgIERv4qVgrSZ0D3ZYgbrlpNOVedICy9MgYQjgz1z8EXiQjRDz+c=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Message-ID: <f677b7bd-bcc9-4e1b-9cb3-e5986b1e824a@amd.com>
Date: Thu, 3 Dec 2026 12:29:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm/acpi: Crash when unmapping from the ACPI fixmap
 area
To: Hirokazu Takahashi <taka@valinux.co.jp>, <xen-devel@lists.xenproject.org>
CC: <jbeulich@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, "Julien
 Grall" <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261202100559.164564-1-taka@valinux.co.jp>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261202100559.164564-1-taka@valinux.co.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E3:EE_|CHXPR12MB999246:EE_
X-MS-Office365-Filtering-Correlation-Id: ab5589ba-0814-4b57-f055-08df5130bbec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|261021121427099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261102123227099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	fIVOewaNEZrkWqrkUwoQneqlLfb8QrLaAYw2OigNhfJKY4W1sYeqrUny3EoiH9j3slhjCp0LguOvk9dlvWqNp7QHk6hUP1ZZQhUOi/mBi7A6SUJvoLDZC+G9ib7FYRy6L/KEGhD6P3XG2oWdZ65Bc2C4mMS33wBflE/UaAVNqxQF2mE7e9kbyNaj5tg1OxoBhgnlO7YuGKfcogL0kjwGGNOIsXybawEuL8+DoGabLmPGBORS4TYanwbgzordzIaNh/E3GNxAlVd0mvilpVd5mH5zuPFwwlIBeOMOK5zWl/QmKK9vEySKHIy7NvoxZ/UhryRziNTD+x8zo4zrsILAV4e7wH6Gf/P28bjJuswOrWirUHnhNnVpAaSN0JRDzWAaXBk/69RuqjEKUAitG1i1t4B59DtYjxFQHumy26mOg0xaOGXEcEz7NQ+BudgC54lZZrJQ/FuUnL86NLvuydDpZNOmk4k53VASbZLKYjEfqJmHsHLdBB14qUlVsJwyXpR6EA4vNyYDKyWKxb720gpJKNsuav04wPhLSXr6yXWpeNWZ2i6Uo6GJXfhoDYZZXKn21jYi9/PRrheXYaDHPKhurhwLAuM5XJVdm5NgD+Nju8WuVeRqiirAfywQ40CPkjworA3uvujRUCE+JrEBdHU1rFjr4Z77zWAus7VnJSHaVueTRzBAIqdEPzc+4ktPwmkdpiWmR7lG0mIGkAUFthWy+g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SMy0vrn8OlnF048/0lRndUDmB0DTk2xOecve0m5wTCq/znkcteMnd/7DEAZin0ZBnCnA6zNpzVq0A4bOvcpjdjkGVmxmpHE1gmHcYyW/OdA0XQueMz3ffJaf3dNHW122PHbgECRThTgjqE/pOF869uaLFOduUQmYIbMtKyEN7oO12o92Qz6G2mBH8ELc4DZHS5WVcgtzQCsMHvFpPeHGynYSmxfqD/hfgIYoIn0n5M5/Mcuy6IzNgc8c7wbIT0DKQ2ftw+DGxwyyvKrluGvc8sW17dKLuedV33kb8dRZb673bCqsuAZ8YU7ngMXcFZEc0p3HeD4InwRtOX35sJFl9FRxpsdO0I0q7fPkF7O0T6fROG4QaKwZoi2gyv1UcK97itnLy6MV2RhyUErTpSs/hTvVdwd7JwD5+2Nj0uTzph5/t+LEIL1VmznDo9t4weWE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:29:46.2238
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab5589ba-0814-4b57-f055-08df5130bbec
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHXPR12MB999246
X-purgate-ID: tlsNG-d62444/1796297392-BEED25FD-22F4E797/0/0
X-purgate-type: clean
X-purgate-size: 1458
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Title should say what the patch does, so for example:
"xen/arm: acpi: Fix off-by-one in __acpi_unmap_table() ASSERT"

On 02-Dec-26 11:05, Hirokazu Takahashi wrote:
> Mapping a very large ACPI table may trigger an ASSERT crash in
what's a very large table? Please specify the exact condition that ASSERT describes.

> __acpi_unmap_table().
> This happens because the boundary condition used to validate the
> region to be unmapped from the ACPI fixmap area is off by one byte.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
>  xen/arch/arm/acpi/lib.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/xen/arch/arm/acpi/lib.c b/xen/arch/arm/acpi/lib.c
> index 736cf09eca..026bce9b73 100644
> --- a/xen/arch/arm/acpi/lib.c
> +++ b/xen/arch/arm/acpi/lib.c
> @@ -84,7 +84,7 @@ bool __acpi_unmap_table(const void *ptr, unsigned long size)
>      ASSERT((vaddr & PAGE_MASK) == FIXMAP_ADDR(FIX_ACPI_BEGIN));
>  
>      /* The region allocated fit in the ACPI fixmap region. */
> -    ASSERT(size < (FIXMAP_ADDR(FIX_ACPI_END) + PAGE_SIZE - vaddr));
> +    ASSERT(size <= (FIXMAP_ADDR(FIX_ACPI_END) + PAGE_SIZE - vaddr));
>      ASSERT(fixmap_inuse);
>  
>      fixmap_inuse = false;


Please also add:
Fixes: 4d625ff3c3a9 ("xen/arm: acpi: The fixmap area should always be cleared
during failure/unmap")

With that addressed:
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


