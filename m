Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C67606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MXjUvkho
Received: from list by lists.xenproject.org with outflank-mailman.1538088.1717315 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZL-0005Dj-Ki; Thu, 17 Dec 2026 19:55:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538088.1717315; Thu, 17 Dec 2026 19:55:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZL-0005Da-Gd; Thu, 17 Dec 2026 19:55:15 +0000
Received: by outflank-mailman (input) for mailman id 1538088;
 Thu, 17 Dec 2026 19:55:14 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZK-0004zK-34
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZJ-00A4XK-Fq
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:13 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243dfe-2eae-0a2a0a5409dd-0a2a4504d9a6-40
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:13 +0100
Received: from [40.93.194.4]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e1f-b57f-0a2a45040019-285dc2047070-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:13 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:10 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:10 +0000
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
 b=WABnPuLN2Zc9Gy26tEQ43HlAwp04L3amkgSK/38JdRJDrdJN7CLe0/l9kRvOLjPxwnSxkSuVyzQc+Bdxp7cFOU9Z90yKj8R0jbz0Z3ryuPlIXls023g56gKnfYhwnNU/uQ4IwxIXjRqCaKDqx0deXBOw2ttxkK76xMe9F8g92w5zBktWQebz8474jg+s85hpj4CBPlxWVIfAuK8K58HRnhWOVAUixnKlblqqHTX/UGbl3lBUaB5iBza1zKtDG0yHaRzAKlLeZrpt1yVsF2xwogbkh+HbnOY3EaAtacHwx/NDsugyyrTF+DglqPOjrPm3UrBsk921N/F3OGb1bkN63Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0jMYRq1oy8a105qRPGqJJIsmtUvxEk0Ru+yEG79ZKq0=;
 b=uNGjKa6HxDSYuGwrq3eYtngUHQV9c4X4OtEerD572jpdkLJGE4R/nkZgzcW7hAkMvQSG35wfoGeZZGlgJsFPJF4dOeu5xedeU/wZ/lZij0vThBmKVaClev1dhYz8vIJQie2H+unqZhCiwwWohajmO/HfGbmN21kLd0+W5nSiAE5okyi4Vfts0cP8UcsaZpYS2s1Drby9Be2qDNLwLBIB8vWv04UYkgsN/QoMbbSmlbMQXQsTSkDLXiYYBjiEEREDMORxQxvJu7lXqWvp0H8h4mZZSm0SLq+MvIpjj1G4dr/atiDun/fOF5uQg25C9Jm1+ueZCxt1vCnKI1s4PnWn2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0jMYRq1oy8a105qRPGqJJIsmtUvxEk0Ru+yEG79ZKq0=;
 b=MXjUvkhoR6eOvc7yHRSqB1pzKyzz3AatRPhQxLa9ORkemhv/9aJkGBe8KOd8pGTyCJHs7eSjMnzeKBiHZZY6LCPZMkLZZQtjxVCebULfxPOxepVGmU16tcf5p63nNEXLxx0DEgbi2TS6IVp7pbo4PJWEOSZq/whHO3CoZbXC1kw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 08/39] x86/p2m-ept: dump a superpage without permissions
Date: Thu, 17 Dec 2026 20:50:30 +0100
Message-ID: <20261217195101.15369-9-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0035.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::22) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: 0dc17cd7-7d93-4626-c36e-08df5c77a80b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RMxiVOSj8r5qoy4188rSqyUX83NsOoL4eztmR5pkf+7MirrX0/bJp7ZIYjSLY2xJmt37R4QybEIgy8U0y4A1ig57Opr/e28t4h+zeZZSzN1NOH3WKhISTAc1GHH1Tr40FrYCD2g3KE9/Q88WZGeM5HMn5lH8wh3chZLZe3zxEjkGKVwkDHLcmqXzHdVOdnurOyBuFCj2GKpRnwtJJ9MWDw+htPFBeEKZG6n06vf+B5ZVSP+Re79nPYjyKojG/coDl7EZG8y6W4UBXP1k4fBl73zhDU75wI054mGmVZ3Ez/4LrhCG1k5JyuCZku4m7xLKIsn70AsCR69i60J2gua3cyZJ3EIV1s8Sez0+NOMvTx4yKbeWcUCHps+HPNvoTznH4UrAbV6EoephWmvObLqqkLoRRhINvTtlVC3qeNCX0e0WDHLLmZYjuwcaHHAn0kUWnTEDigOa24qu8HV5Qfd9VyIo9TTD9Zta22akbLHaJtV/D1l7vCruSktluLcN0KW31PqKkl0ygt/WYkCbqXlUSZHqK/U6B9xmDZH6fCwOPqUJEZr/FrONiT9q1RwNuRFfM4QqjyYmFwVmopdyblJz2h1zjRBTlRCSqLuXsrLT7gy8e3UGyC1M0MOHQS5+xUaKODIM5x8cPgfuVGDht9UIfoVBVn5V7RDnhXiRXAUESds=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JcLvX/I53sJnxKS7cu7pIqoLGB8LUkRgoLxlJLCyZfwllfOqOJ9IeOT/bJNa?=
 =?us-ascii?Q?gdzOz1uyuIiJLOUlOmHo8OpJR3SWYW48gqwZIk+2CDmz4SVlUDbiV8z0W/yG?=
 =?us-ascii?Q?MCXdZELb8OKrKicdjlb4sd1gyO3wqHlOTGMgmVA/X0ANDLpltAwrb18ZQ8lX?=
 =?us-ascii?Q?JLfim9DU+avz9CsbiRt4rw9TCLymnt9iwZAgbpBMbnnDxUYhIbtC1cX6pek+?=
 =?us-ascii?Q?ltl3FGdWFlQCt7jAgE6C3cdevuQ3ue2i88/t5Tj+n64Gt0JnmFM/wPTo65zf?=
 =?us-ascii?Q?iNOM0zw1lPlAlgNDtwEaqLBfpkUU9bhr3bZFNBERyEHes7su/6wsKKL/+Qqc?=
 =?us-ascii?Q?F9m9mAcaTKb/qXbFUs9Rr1JVOZVHtROUKCtNC/oJnYjo275gWUrYA3rilApk?=
 =?us-ascii?Q?cpE4iCtqnWk713fVKE7AZd78RMt7HVT7kCXYwJ9uPrwIXQUTIq7DAjq/d3d2?=
 =?us-ascii?Q?qakjsX+EHK7wwT0VBxkA558nZQKPGEO3UnbK9r4AX3XfGrjrsuYjF0/VM5Bl?=
 =?us-ascii?Q?PVJSIczu9ZMyzoXJWRkysmsLSPi8h2nswjNNCdiE3SFtPH9WNFKCUkPkzjHq?=
 =?us-ascii?Q?oIemy4SLdOdJlBfrZlxM290cbk4gj0rt/fO7qfZcv5fFTGScTc4GoDNJWKHg?=
 =?us-ascii?Q?VqGsE5wtpf4sUbSNqEJA5/C/pDGWwoqtykbJ/VjV3fmIvjDuqeKP0pbwbHpG?=
 =?us-ascii?Q?OLJ0q453EnlyEMXNaUrAI3AyT5XcaGv/u8J+1ej4dxjEmR0RhaEazuOlg/1G?=
 =?us-ascii?Q?YTxrReAaMVB359kMBZJVzrtfmu60s63rJIy5o6GM/nMQY7Ko1ZBEB/BZq+x4?=
 =?us-ascii?Q?vR+U5ZlfDNaclPBDSyYwqaJjU2BYEaBmq81VD7n76WczWKSC9JiJnHsPYcAD?=
 =?us-ascii?Q?KNdfeAmT0VW8R3d80OwYFHVM98iH1GvQnokuRfnKlnC2DK0BpASsMOBJpr7L?=
 =?us-ascii?Q?HM6IWVY0oIwNZuZJ760DdSqE20VdF+TFe2DAlNGLBXD/X/fzQaOX/3EIlgZp?=
 =?us-ascii?Q?Y7+U936aLzXY591K+Pi5ZNYA8aDW+8TM29FZ8pA7Qwibzg8b1vM7IZweHK5t?=
 =?us-ascii?Q?BXCa1PQmGLz/Mp/I0v9i2gejYPYdv59m4UBgDDPMi6fdlhttD71uiTpXIDfe?=
 =?us-ascii?Q?V+7kH2s+U69jkIv43I7yKAuiG7dqdLRQxYVxYP8B1esMLjXClq7UzNwhbvUL?=
 =?us-ascii?Q?BcOSOHsRqQUfKG0+00Kxrk2MKmpMKYG19Ap1yF976uMCLeDcuDM7HzCaMJKU?=
 =?us-ascii?Q?qiq0Ln0jD8ySlwZcbkAL49OYFOPcAhPeh5iAy8orQJ1b0eiz/0aDu/Dpjogu?=
 =?us-ascii?Q?e+cg7i/UMcyOTIUGjCcnpGg+tUoxBvYeBTkgW/mR2ivrZBH/TTSo8TWsvCm7?=
 =?us-ascii?Q?eI5wkkVveKDqVRMEYsc06O4wTAdytXbb+7iCv5pBaKQEm6n2TmZKeyaUyiZ0?=
 =?us-ascii?Q?Xa6pczQqUggJAIDwovhLTg/NOpo8Hld+kbUNV8g50c1W6v+2cKxyM3TKEpbw?=
 =?us-ascii?Q?Qoj+JZYwBxNyRnG9daRAWs16SJWwrsgEdTleZ1z9m9ifhI2nuozBlC3IakTx?=
 =?us-ascii?Q?2LNUdPX4Qus0LhuaM5se0OtyzSSM5cEjmIAhl6vAjz0Zzdae9Z/9ge40nl3P?=
 =?us-ascii?Q?NQ9KOJ9/oYoCdGGRWEj3UD32T2QV7nJ1/Y2fJRyhj5w4ULvKkev6dTQvFNcB?=
 =?us-ascii?Q?N7A/5TMeQJKEMbVBmwIgWDHjsSpDpDWbXSPwKtQymTKP0FHS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dc17cd7-7d93-4626-c36e-08df5c77a80b
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:10.2385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JRa3hciMFYPQjrcpOt3u3HaKEzphK6aWxTs807XxqlHN26Vf2TWpgMl0WcjEOJOCmSn1Wjwa58mPkNnaseX/ZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-ebf023/1797537313-532CCB50-4CB50438/0/0
X-purgate-type: clean
X-purgate-size: 1354
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The debug key dumping the EPT prints a 4k entry without permissions,
with its frame and blank permissions.  A superpage without permissions
is skipped, as ept_next_level() fails on any entry that isn't present
and isn't populate-on-demand.

Print such a superpage like a 4k entry.

Fixes: a6cdb9545035 ("mem_access: introduce P2M mem_access types")
Fixes: 59e89cdabc71 ("x86/vtx: Disable executable EPT superpages to work around CVE-2018-12207")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 58bdecfcf90e..f57e5cb9171f 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -1567,7 +1567,9 @@ static void cf_check ept_dump_p2m_table(unsigned char key)
 
             order = i * EPT_TABLE_ORDER;
             ept_entry = table + (gfn_remainder >> order);
-            if ( ret != GUEST_TABLE_MAP_FAILED && is_epte_valid(ept_entry) )
+            if ( (ret != GUEST_TABLE_MAP_FAILED ||
+                  is_epte_superpage(ept_entry)) &&
+                 is_epte_valid(ept_entry) )
             {
                 if ( p2m_is_pod(ept_entry->sa_p2mt) )
                     printk("gfn: %13lx order: %2d PoD\n", gfn, order);
-- 
2.56.1


