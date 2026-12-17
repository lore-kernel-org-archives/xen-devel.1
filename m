Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCB2606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=de7pEIgL
Received: from list by lists.xenproject.org with outflank-mailman.1538077.1717278 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZA-0003vC-Ds; Thu, 17 Dec 2026 19:55:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538077.1717278; Thu, 17 Dec 2026 19:55:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZA-0003uz-AZ; Thu, 17 Dec 2026 19:55:04 +0000
Received: by outflank-mailman (input) for mailman id 1538077;
 Thu, 17 Dec 2026 19:55:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZ8-0003g3-N9
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZ8-001wlc-49
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:02 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e08-e002-0a2a0a5209dd-0a2a450ce782-42
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:02 +0100
Received: from [52.101.85.33]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e12-f479-0a2a450c0019-346555212c5f-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:01 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:54:58 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:54:58 +0000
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
 b=gOEp1AmIO80AB0s4u3Uej5thKJu2t6HMLAUcKSMiVgC1H+qqANukrVociTGGkTOb7bxyCYDzc759RNGTwHm1POx0lLroPKdpUoIR/ddG5+1WQbvA5cq7yihap2NBEMP6Obijb5M2k983WNsikaD9uR2iXiu1rbiIGXAAD2m4WNe7wHppZuJBRBwn78OhUyI1L0SHA4SC3krmQywq9KZCc4fsBWsUP9iG4qlYzzgwgzmGLIvU/LPm63JYAcx/NBBBXhTklhpOAMZLF0E/6sZPCKvRmpEavuT/gyJ3UF3puXzf6pSLkvyWOJHd9RISuDWI69hqqjl3gRqaVKTPORBtbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cOAErhlI+Oe/8WzJBU5txEYZF7CvLWGbgkU3NUr9u1c=;
 b=lnU7z3URlzoqLAtZjCst9mvVA9QKkA7ZwQJN93QyV1VtmXzFvo7f4img2xxZsLY7CS2MlfsWgwLgxhoYJWyR1HmAVqZXhS7HOw0moEidzeNXN/iuy3amHtwVdaGWTw2IGEjOz84R1nFpQWXMbD5YgYtWTffLnMiYlqSMOSmWqUGzoKDgSf11tYPCQF3Mv3W6zvG2hP8Z9aRDrgs6Aa/ABSzYgfat4tXdboSKpwCg4CbqscemKiWfsuSu7p8WFTgvzuZNy9oBcYIHfgrZng9yVJoXJY3y6PvqZeRtWI4uL6bVHys4u6b17QHMlcowOlVRvfWYj6mLI566FhLWSLkKwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cOAErhlI+Oe/8WzJBU5txEYZF7CvLWGbgkU3NUr9u1c=;
 b=de7pEIgLEb/Bjk6hE2SC1scgzwyFH55RNZA9RhltXME+qS2k7nrauKbmiUFuWln4HJrj4ExuWexK+pBfnyLVeic0lbIhYfDOVK9YEtxPom9YyA429Tvc2ZfMtGbb8AdqCVERcdcGpV0nZq/Ed5oy2f+FMloqTrlUk+5N/h8XLNM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 04/39] x86/p2m-ept: treat an empty entry as having no type in the IOMMU check
Date: Thu, 17 Dec 2026 20:50:26 +0100
Message-ID: <20261217195101.15369-5-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0041.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::33) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 419f936e-adb9-44d4-bf43-08df5c77a123
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|11063799006|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+VHt2/EZf0RjqJ7AANiMJELILyo4PP4E0ZYCojng7iRaWvzsuL7Savh26QhXbig0+ha12h4HsDKK0AaLEgSkQjDol68lwBi1DeRydRdJL1RKvhZQyzjbuMXN02eA0QW/GsS4JnMSv+u5rfV285/tcGKyf96n4WKWv2vGLGwnlaTs09c5aG0mrA5VSh1IMNvufyclwi2HugiJoA1w8V3kV+IncZVff9+vDttCINKlNwy9fWPdFGcx+osbc3NA0955eqqFAjhNqj+LEnuEa1J7EaG8cb0p42lILXT56ezhPidBxSohqhZQdduXuqXVRZ/0BqWBFjzPNnetEE1+7XogQBcpMKfStGy/SO9Etm4r5dQ2rCMQx7XBA//FHE9yP9AlwJqOAZBS+y4AH7NVy2s9TpFhj7wefp5A1oB88uEWbzEaWCl5fJf9XEor3ITu13gzEfiuHpjwS/he9J/18Wmy3lz5SRwVkIBVEIF7nOzCNgXnLq6/Adxq/9O8wyu+GiaDZ41fRK4cgiJoXWIGS6wpynkWNK/VMu/SJaR3JRuWk2mPn22q555hWt4+5tMoEcLMGEtYce+UWnh61bd1NUBvMHCaT2nnzKSVi+/eSMcDxLEaCutzr7BoBB+ZZS525vX4fw1Tvz9HUPOS0k3kM26PWyZmbiZmNKXrIotmJe4MnJM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ErLjDOfV7GpdX7TsUk4K+oCKKwfBzB8cfpKHhkoOQ+QeBHvzWV4TTLi2wegi?=
 =?us-ascii?Q?mWWyNqXDQFZgfw1H6MGgSj+V+7Pbt2URCQzyDAMueY1COVRbREH5URbS3TTU?=
 =?us-ascii?Q?4nS8z+TU7XKaae5bCSoIeSBNmHi6ZoivohS0+xLR7zY4/2WwYSzakMhjoT57?=
 =?us-ascii?Q?oKJEJFyAm4pzIncQO9qaJHTpczo31qgpbozTF4LWHD2db3PT5vI8opf8dBAf?=
 =?us-ascii?Q?BTw2N5mF59wd8RMWEZQ09mNlgx8bxn/CyA2Saqfcq4HfvrLQ+vJ9EaOlTAOh?=
 =?us-ascii?Q?+z/2pk+7DvKql2XayTz5SwpwsMir87dr6S400bjrjzb9zB4iQ1x0WlvMkn3e?=
 =?us-ascii?Q?eKfkR5Wy8fGUr/f5XFr5kS9Km7dmHM9LdeWhQYEu885ySKaj+50qUZj9BolB?=
 =?us-ascii?Q?uSGVBKqLLloo8ehlz9efKjjl7q0s3UY5WyZM/qpxC8AaFG/dhICgojRDLXoU?=
 =?us-ascii?Q?+kvtj2mJpilJE3wcajaXYC5g2cvyt/js4k1PNfOcmsqK+kEqv1iKSpJucIwk?=
 =?us-ascii?Q?f19QBAVkOru3vbgS45PCSxa603m83xhav53WixafCANI7hkuTWNBi5JI999v?=
 =?us-ascii?Q?if0Rqc8I7r8KneTTT6s8h/CuNiDpD2nEfSGrHaKBpXvZRI84KbSbKg4SSwXF?=
 =?us-ascii?Q?QGzEmGogSMrPyvpg7CD01M+Tt7UfIGULGgXf19L++gNW9Roj7dvBaWGGZyqu?=
 =?us-ascii?Q?krnzwpvPvdnHBcn9Tk/HGtONKxw0yZH864xPksPni4wg+AH8Mw5c5QUWoiQu?=
 =?us-ascii?Q?SBXwGKGxWouZqJt8SAQYYuVB73lk5iNm3Fdvikkc/weJIlC154dq9Ih59LHU?=
 =?us-ascii?Q?K32YVsnDYhffwrJUwXEQ11qU9n2Ff/ygEeHHoM3EYy1s4kbk+Stay/NuA2eV?=
 =?us-ascii?Q?Ifg+HEzvXDO/eFfg47wfbLDZyvlgIdoeoe00x78LW37YGZtGJnYc9P7w6P+T?=
 =?us-ascii?Q?Nq5J7c4LSQOdTZIvRQgdyL5yBbXb510dEOkixmLrlDpQxUM2FBkvdoZ1ewGP?=
 =?us-ascii?Q?swh4xPsOsD/Vn2k5PaFI1Y3rYe5ybh48lkakCywz/NJumcwrppzqQR2oNWQx?=
 =?us-ascii?Q?IJPoqZHHOhR7bz4Y+hY6JlFMUDhp4RVPsSCniMO2fmCLmDIzO35MCD9L9gMd?=
 =?us-ascii?Q?zwGqyxipVf9eQ0/X3KSaEVQXwIb2tay8QMCid4mukPvwLU4TZhIW+yKjj5MQ?=
 =?us-ascii?Q?SogE6i01pnP+52o0wt4gFftw68FPqEjv0uW2YdruJ8d4uQzBejL2W56rBTXR?=
 =?us-ascii?Q?ZwKxQ4LVLqtvLTRJZQHlzmkewaIvLZDScK+7ryICJidZRX/88tsuGHbD2kCl?=
 =?us-ascii?Q?8b4/kaNGqABphlee0evdwEz1gAw/oBMHnRLYRn6q4tNY5f7+WKJDEoia0hij?=
 =?us-ascii?Q?q+TgloyEbIGNbTjB5Lu9nTJE+lY/8Q0YKydFN4WG7JlG5c8g2yHAAyqD3LWQ?=
 =?us-ascii?Q?lbcW5m0mNEQ46e5kBoCJ/ynERYGJeP1IOMIFU//ji4a1gg9blI14wYbHaQ6E?=
 =?us-ascii?Q?3KCvDBlebVwsIk/rkh3wFOD4gYi0C0kcHlA/4W7x8q9DfG7zgpK2P0U1+xp7?=
 =?us-ascii?Q?hC1XuW8VqaHkoM6Xz8EZDLeE82fC2VObTzaCL3moogTvu1ZFrDDsjb6Kvem5?=
 =?us-ascii?Q?XABK3WRiRG4l8cO/+YawHEJvj4awhR9TdckCUToB6v8OjyLJBEoj8zNVztt2?=
 =?us-ascii?Q?oFWhex1aOTJZmlZC+W3zFA9L9gQ/qzPZPyQmgp9FXTvSaOMS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 419f936e-adb9-44d4-bf43-08df5c77a123
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:54:58.5820
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nezytG1w0GbDhTD1KrBX1Xmc+/qN7iuihW78QgyppJKrARHgMMnmsOIVjKwyfuxtkO4fv5nWU/0+9QH1Kzv24Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-d25034/1797537302-776D6A5B-FFDE189E/0/0
X-purgate-type: clean
X-purgate-size: 1380
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ept_set_entry() skips the IOMMU update when the frame and the IOMMU
permissions of the entry replaced match the new mapping.  It derives the
old permissions from the type field even if the entry is empty.  The
field is then 0, p2m_ram_rw, so a read-write mapping of frame 0 at a gfn
whose entry is empty counts as unchanged.

Treat an empty entry as having no type, like p2m-pt.c does.

Fixes: 3e17f3c8296e ("x86: EPT cleanups.")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 5f3e0f362ac7..a7d811e0abbe 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -938,7 +938,9 @@ ept_set_entry(struct p2m_domain *p2m, gfn_t gfn_, mfn_t mfn,
 
         /* Safe to read-then-write because we hold the p2m lock */
         if ( ept_entry->mfn == new_entry.mfn &&
-             p2m_get_iommu_flags(ept_entry->sa_p2mt, ept_entry->access,
+             p2m_get_iommu_flags(is_epte_valid(ept_entry) ? ept_entry->sa_p2mt
+                                                          : p2m_invalid,
+                                 ept_entry->access,
                                  _mfn(ept_entry->mfn)) == iommu_flags )
             need_modify_vtd_table = 0;
 
-- 
2.56.1


