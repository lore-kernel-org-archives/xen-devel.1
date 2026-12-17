Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDDF606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=muwe0C5/
Received: from list by lists.xenproject.org with outflank-mailman.1538153.1717387 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZs-0000z3-FM; Thu, 17 Dec 2026 19:55:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538153.1717387; Thu, 17 Dec 2026 19:55:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZs-0000yw-Bi; Thu, 17 Dec 2026 19:55:48 +0000
Received: by outflank-mailman (input) for mailman id 1538153;
 Thu, 17 Dec 2026 19:55:47 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZr-0000xN-MM
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZr-008Z2Y-3B
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:47 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e31-bab6-0a2a0a5309dd-0a2a4507b736-6
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:46 +0100
Received: from [40.93.196.29]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e39-b4ea-0a2a45070019-285dc41dc1f1-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:38 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:55:35 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:35 +0000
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
 b=JTe0c/PYEXYQ4JrKwBYFLix5r0lxJCl71MJIQlNO6p36HYRUTepkA4mavh36Tq5fZAHe7ieDJIlFxHKrTWb5qxoSYubhFRqY5+Z9zto3DjSFxkaPNm7MSzTz/sGvC4knzI5zUjGiLAJ7yUh3YTCNNHImp3v/iHEXHMq3UXov3IpIjJ3Z0ZVtXrMNBE+OwoGZgfE2X/GnKwwh+blur3bS6H3/gUm0NYxTphd6sFz3+tcxQawBVJTTK470E2f8yk4EZzEVASh8r2RQJkNyi0+yFUqOhGwg3U0O7eEJYOV5wFWArIwnAO6QIQdnsn4wqmqsh5LTR0jZDR4vt+sulJc31w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FPBSRZcoIgsYLKhcYbUijHIxp1q69vFYAQoOYWBh0uQ=;
 b=ddJ8qT3pEb6PIldVpYOr1vGDX5gUbPlQRTDmhn2aVrjGpjR0kWH0HSTpMgAHbx7iW/a/Z4/xE004fkJXbOVWwO6XW2x1fiQkx1mfMP4NsDtf1TOj2LbGIKW60T352+/mGpw2Y8bvp8372FkVQGPRgo0xzw518sEu4qtmtUFQ49GXOlx08TqsUGZhuy3FhsRSx5Dt1TOB+blM3wTXDsQ3qIa6G8NOQfTFFwkEuPUrmZlK21DK75xM16vcSI2qx9+HATbbHuJkdn2xepZhi0CnKSNHaZlmaS+DLSAJ6Oq2AZ65y1/cSEwPyUxR6ZQGbrV4l8n/gHy0RA2WD3IAgH/tng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FPBSRZcoIgsYLKhcYbUijHIxp1q69vFYAQoOYWBh0uQ=;
 b=muwe0C5/ymLFlk9W9HgbJ0q+w7gfSojEoTzJWczltQF0keNR0P5WFzbA1IjDpKhSAiBU6lDDJdM3yPPuUwHgjnYp8NavEFsF7WwCayg2FE3jZZBBZ6Tn6+CHWNqTaT8uhNAwu1zVQMGCOpzK3jF/HndghRpJnlZcGmJ+DiPHAx8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 16/39] x86/p2m-ept: don't set access field in a table entry
Date: Thu, 17 Dec 2026 20:50:38 +0100
Message-ID: <20261217195101.15369-17-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0025.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::12) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c99f881-2322-4994-40af-08df5c77b70d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|5023799004|11063799006|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+caxye6ePPHqPWyufyGrGhFZolncPkMP31Xgs3lyRJH9R9+kRoH4Uq/ZOljuwgHa8BkJapR5iSEVnZsDH0vcEbSkheMgsdWMcrfClsZkqgAMM0AvKeokE6De+W3WuY04XgJs/sW4EMDoV0E640j6qvMcLGCBFYrBUDcvkI1daI1FFSgv0HKV21sAGE5kHkVjzH5SPPgblJZaGJ5AChDa2x7ejsmmKMSJqZ3x4aNViqHXLkX0B3qhUI6cCZxBIrE6upQAvFPN+DM4CqJrfibHkhOgWqQbmuV+R83pSmjSflElMrqey+OKyyoh27KCa9OlTm2RiAEwiuhjSILGSYkFDBajso7ZeKUIsB3D5OPnZdlrm8ufJlEQH35e2VpmmYG0RsSX7kWDrOLvQmIU/wJDK5qIUEFcEyg5I2ZRXj1oVuahZ0oen22h24A72MN3w3j38qrV6Dc9i7CeaslbauGJ+v0ZdSmqFT3sgeFm1mwDC7d6XFAedULkgaURoWIYCdSSd64WgYvrrwrfUe6QltFCKk1GdCVwyKuArJubbVWTWoMOpk0f5Ot9mLWZMcNGQwkDDad+/6y3458eLfi7mTu0bg6nQXCSl4JGI5BhNsBRZLkU1hAy+LR4JhuLIc1oVDxFJ/jg7zJZkMFwW6uJghLYQu8LzJI44dTCEN3APVDW5ns=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(5023799004)(11063799006)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EaaYMheSUyY7C7VVOBgl+6WpiUvCO5l50oD0iPkm2cYKQSrHlSD8OQFCsEaw?=
 =?us-ascii?Q?LwWnyXDknMv4gSL5vwGkm2c4NGogxeclZ7aNzLIUrQ5iewRsq9KZ7NjgHJ5/?=
 =?us-ascii?Q?7WAIx4wp1G6jFFEPWm2V0kdvqRF+lwJEGqh5vI4qGJVaCSIIPD7IgIV1PDZ/?=
 =?us-ascii?Q?8wRcBoINZ2NAWBu1YWhKiQA8G+1hDfWyW+YtOmS+JekBptg/RE6yea/9vWWo?=
 =?us-ascii?Q?gdfPxZArv8Oq/AIz0Icv4dJeI9RLHqm5EawyHJjqM+ZzylVtHkIjcMqcVW86?=
 =?us-ascii?Q?bP7sn7Ay+ZSWNEdctYdVnQzUGtzzhHslMRVYU3dyt5aLygOjiyyUpwq6rmLu?=
 =?us-ascii?Q?ohdtAlDRg3d2Fq/KfihX8BBvrSYwnne5tpGpkh17IxeahoSbEzJMDk/G2GQ2?=
 =?us-ascii?Q?iHr7H1bqF972qSViKkcqy3j2hkQRtOaXej9kg7h29/n8wbstEgaz5wTMb5EG?=
 =?us-ascii?Q?9U3Fye9t377QONaLs+sr7DIo2WeYxubEYtKyvDVk6/g1tB+hld2IH+q7YuqT?=
 =?us-ascii?Q?jO+JcB4MxCcU95GI1eFnExlAzqNbYCq9g+nopylJ1udHCxqbC25Mj+hQUQ0Z?=
 =?us-ascii?Q?nf27WW3XRDDvlVAQ1S09V0fgBg6MAInhIKjbrS8XdileysGnWzyl3Ddavi7o?=
 =?us-ascii?Q?dtqKQ/1CnCBferuQA+G0hmTHgb6kivQ3nLxdsknI4NiBex3w3i8aWb2sBiVB?=
 =?us-ascii?Q?gunKmgwEXqrSx0Sv/CYKOhHPkeFlTlobHC3BLf8rlXDJapO5DoINX+HbcxqO?=
 =?us-ascii?Q?kAJ0O6v3T8o+s5BI5K+NZtHvRWWOmdNLOF+oWcwPIEtzMnmrtM6ARrXeDx5H?=
 =?us-ascii?Q?qnElcIauanBX6auXSeIdFp9OPEFbQm0m6ZmzmN5RZ22lQMSEsGYeBhebU71W?=
 =?us-ascii?Q?KrI7liwiDpbvHX9F1i0EenCQNF32ABYGdnxF07eeQUWVycFpr/hTUy3hUoGM?=
 =?us-ascii?Q?H2+QiwUJSAbjIYfjxi+UnoFiRtwKout7su4bzMeOhFuLNlRQq8AFKL3gKS8u?=
 =?us-ascii?Q?MRRAAkVaB2dmMfZvxC/z9bNeOgaNyUb3mbpZHhutsYQtaOiYyxCUURv2RD+r?=
 =?us-ascii?Q?Gjlh/2ks3YnMTHv8htXeeOAZDcF96Yq0yAvxdiMvdvhwoadLz3LbIj7y06YP?=
 =?us-ascii?Q?qxmsKTKMZSjR2JiptYZJCZ2hGmElMyBiL7CSAN9C0DWR6uq4SqOllQMOF+pz?=
 =?us-ascii?Q?1wzk0j4ub92vXleH5ZUlh0ypsZb2BuIIwqAWhokJf5La+Ib2bIEo57g0ICED?=
 =?us-ascii?Q?BP4tVCDxhN65g8RWWS1siCPt2BBlVnHekS+ZUZBHzWH2XPANB5qXaS26sG5Z?=
 =?us-ascii?Q?IwRu1xExA38i+y4qYHQdaH/DSHPsVSxdfOjQtwFTvtRew/rci2dYz0tB3sGn?=
 =?us-ascii?Q?jvSNKK8QrxvGsgzkt2dz+u6VaVczIOzGjTCAQDikkm7FaCfUCsCCZsSm/xuB?=
 =?us-ascii?Q?B0XwXvF4eeYxGbBdKxsHInTFWuKdraL+MuUyoj5Is3I8klhW7VXkJ6XqOGyJ?=
 =?us-ascii?Q?nBbUM5uL6+zzGjKrnZV/jZItirM0SfnZcsOyyAoEhDFXzaCTvJhmHsVLKXBZ?=
 =?us-ascii?Q?W5p4DerN6GMsk4Vb+S/OUrnqc5obI0y62YVSbkAnPi+LH23Q7FB7QXpsW3xq?=
 =?us-ascii?Q?TJBrQhIpRRPkIItvuszNrFj/UepFSPRv/zt1q3gVpNofqAGmTtVuRIJFHXTX?=
 =?us-ascii?Q?evauZ4mlGTobMZ479VuHbfx+tDKyqhQnjjh8Nx4MP7BdmSaN?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c99f881-2322-4994-40af-08df5c77b70d
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:35.4054
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tUKsv87hfMIhuFqcQB6b0vNYgBJDlasUU/N6nMckACjGd3Ld9AHCZjwlbDYyvkq4oJ08gdAO5A8kOuaeBReTOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-ef75cf/1797537338-372DCAE4-0C597286/0/0
X-purgate-type: clean
X-purgate-size: 896
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ept_set_middle_entry() stores the default access of the p2m in the entry
it builds.  Nothing reads the field in a table entry.

Leave it clear, so that the bits of such an entry don't depend on the
p2m.

No functional change intended.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index beb6a13a4e33..41ae1d0fa68c 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -216,7 +216,6 @@ static ept_entry_t *ept_set_middle_entry(struct p2m_domain *p2m,
 
     ept_entry->epte = 0;
     ept_entry->mfn = mfn_x(mfn);
-    ept_entry->access = p2m->default_access;
 
     ept_entry->r = ept_entry->w = ept_entry->x = 1;
     /* Manually set A bit to avoid overhead of MMU having to write it later. */
-- 
2.56.1


