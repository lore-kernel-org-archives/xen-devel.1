Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45045606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m4+rfzGL
Received: from list by lists.xenproject.org with outflank-mailman.1538081.1717297 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZG-0004Vd-0V; Thu, 17 Dec 2026 19:55:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538081.1717297; Thu, 17 Dec 2026 19:55:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZF-0004VH-RT; Thu, 17 Dec 2026 19:55:09 +0000
Received: by outflank-mailman (input) for mailman id 1538081;
 Thu, 17 Dec 2026 19:55:08 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZE-0004Lu-GL
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZD-00CNkb-TY
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:07 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e09-8faa-0a2a0a5109dd-0a2a4509ddb8-18
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:07 +0100
Received: from [52.101.61.65]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e1a-be1a-0a2a45090019-34653d419358-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:07 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:04 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:04 +0000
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
 b=QEIrJgtWLAbgK2LxBE1rwVQ97RdccIjSGfFJmLqca1rC8qy5TjKaTHS72qvemmZb1h8foogVyzotXqeAjcgAQD0Q0wj6kGTwiDOD/QRCSkk/D9oKhoZwQVak3RrMCO0EZGQ+vjtiN37kKiznANszbRN62sydB9W80QFGxQ95JN9qTpOxA7eMPz0/og+6hfeP0VVLJnV2b+gRdj89tH0VEe0Ou/pbTkIw28HMfqx9f4hF7Ybkpx2qGj00u1xUTsgIZvwpg6NX0Fol08JlbGFlwAl47SmxSyO+eTDhXxlEudA2i2FK9rjjVdbKWvJIJJAUUR6qTh9U5r2c7pzzxFLX1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZR87bTvGp2YZYrzDV0xVB4SuqMIIJkbwQbwWNy2BGXk=;
 b=sCX7Pr4QF/2fIsJrQQBvqWEBh4eHTZ4ZuZ7bssHUX6UVOvw98YzhGa8EmPUNJ+EMuuZBT15mb7E3ZZD1ni2t177lVFaXVRzt5mq5BYB8EnlZStKHeuA1quEoEz8kmr7QuvnaTwlt5JTcmGOnuObL9fGDmGBhrjqohzGbYNk+nGja6wiiNXu+3trRly5C362IkJUkQ3hnCia3T88YI9+f+oaYDzqRKuST2f3bFt597BMUPmMVq9nhj5exh+qHSJyZN3pjSnPWWwDvbWAuWNRoDHO/1S2XRUdXCzDtJbwl1BB8kCXUA4F+RfWAAZNYkdQtTZcochm3EQQmhkFxNC1Jvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZR87bTvGp2YZYrzDV0xVB4SuqMIIJkbwQbwWNy2BGXk=;
 b=m4+rfzGLjRQBXffQE0xbFxLXSzLFFbhnBV7z8+xqSsFcyCtVzohY/aJMD7E687MWo+magy7BpietqUINfSzvIB+H8jTbcMbCHfBGawOyppJykzDGGK3aDhAfA3B72XjmJyeOcY6hT5Et30gJz972ZufFyB4jf6afMlSx6xggogE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 06/39] x86/p2m-ept: don't add to the frame of a superpage that has none
Date: Thu, 17 Dec 2026 20:50:28 +0100
Message-ID: <20261217195101.15369-7-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0195.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:57::7) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: 92b4e76b-3a00-4ef2-cc6a-08df5c77a4b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fghU0mhuS/uFxNoLkx94659XnKQra27QD3Rs/LVLzjpRCZEJrmTFyatpqxF2iCTf8YI0/xnWaOU617bO4RQZa8uSOCvfIogrcd/TouG+WakWp1HkQhJgu65K5LtotMaNA2kL3p4lWblqIg0J0FSnRl8HBchq/BKizC+MIcBz1uiNfmq2roZI9vPHFlJoT552BdIsX03dSy8EIMUbo+YmPKqRdc+kOsQaKuLhr2kKcWHJzKf/++rVSeya9a+/tiwGLeG6hcOtHhhXbD/6T/+CBcMHmTcGXp6h3YCsDhOiCteH6X1eeIYzEKfuQ2+k7eyjH8WFEHu5kLyCdrIDlI0xUSGRb0I+Xf8otz5vdBoIvcEOxlA565iA7GxNf8JuquH01lC2gIZ9Xvi6vQxDOFmHKJ5feRZT6iAor/yR39V1yGiD+x7ZcCaKCbdXivEafW7hU12wn8/3KYNUD8RLPzWO2HmkHCbqE6k8tKJ1x96VU33aexTivOhkKSiblrnEeZ7d2oDy49dNN3hTC5r0peau6WzDWIm7CBOs3E3n6hOWKLeim5O5xuZ/523Y/wPB0XPrjVzrytUIu8ESJw+Shll05dUtlCJjLEYTe4u/5JRt4r6kobXEi3zaJiB2g2jafBXfZKnwqftJUfiwp23GyeXTZLHJYEHB2/l1vE8mJsIzRds=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TirECw+u80+ZlF1DCe4/GACPOdqdUxGPLQoFwoEEXkpnOYicbmYCkcdlweLR?=
 =?us-ascii?Q?z4hPnq+jp2xf4xMwkDkcZMmmjNGLxiAs61eYaTIDuuJ1sTEnopSaSvqwT2Sr?=
 =?us-ascii?Q?AoCraPN/aUwjbHmGmUFcpr4Q81zQttxtAnc5Z038KHDB0Tpf5T6P7ENrNhi6?=
 =?us-ascii?Q?2EUsqn2IFj58MHDOl01APeKNKqQvnZBVyeSZhPIuZmwFEfaJhQRRmNlX2QB6?=
 =?us-ascii?Q?6lvsfz2DMGQyYQRa5yIf6iaM0Dy1ftCwHCDUv2viaDaurhlBtGI6uXg0Q4Gq?=
 =?us-ascii?Q?ICQ87GVDs91jUQY1AyOhMEsNSs7/qo2zGo4/vZcU3XL4MPYQQIc76P2+FP/7?=
 =?us-ascii?Q?WImX41AhKJ7syQujKX5aTfT6Zz6kKMSdy1OojetreqpTTD70Ul0v8eK4F74B?=
 =?us-ascii?Q?dg4fbrcJ8X4V+yJwymp3lvQSf2W6E9skuDpwA3zPxfwgojkgwlJco5QyxiSw?=
 =?us-ascii?Q?auda5pMsbAKfj8PkyJ+a41NXCOubyM9aOfT4S9cUX15N/qc4rLaj9Qp0KE2H?=
 =?us-ascii?Q?TN3FGVMWVbJhD84+5lgh3q0YPSfxEajmx3Hevea7MZL517grTX9UL12EWqOK?=
 =?us-ascii?Q?/FxUZjbW9PYaTlSgilBJF6UN6ycSKyrRtIP8XOQP7ylLI8Mf4DLtvQjRSPHo?=
 =?us-ascii?Q?27Ooc/IU2p0c7Bo64USfrXg1so1BT+C+QI3Z1yOl+/BW+xqbnbqK+8aK1QEB?=
 =?us-ascii?Q?URAKcTlPAKnIablf7OnEO2NYMG3F8bdqad+cgLIsPmZUTBsqF+BP5J/bpMGn?=
 =?us-ascii?Q?qI2mnvdGNh7/8C5U0bgyEuWCZt8daNRd+f6nEoA4JniXT9wkFCyf/5jp00mR?=
 =?us-ascii?Q?N2hWREnor5wtV0S2c1SyCbrrGoqDG1nUisygkDIaLtqWx/bW+1eMvIX+ns1J?=
 =?us-ascii?Q?OW1ZA6HcM71jsj2icJqdoNWZH+K6LypvJPHWMrW5zmptVOWsbmRb2Yq3Sg3Z?=
 =?us-ascii?Q?eNMpc7XVj21YbMtiHieUNgxnk/sMKnT3WrUTKk00KwnLbWLTVbKiX1MjdCd2?=
 =?us-ascii?Q?0Lq7juB6GcGPi0tFw8noiGBCSU6aJLcrg/ETN0EK9M7fQAN0Y8Ecbv3QNUs7?=
 =?us-ascii?Q?jOiRttsL5bLhxb911lytATmj6PODVRye5Cdgyy2MA6mCOewYQe6FT0PZD9KJ?=
 =?us-ascii?Q?Kz5h0rFvX3E4i2i+yK5E+Y0UebvmdbhIg0WH0Bdh2S0jUJia1oI6CuCODulx?=
 =?us-ascii?Q?AO+Wz5ARhC/OzZ39SH8EMTFXxCrB83uuQoZ+eFk9+vNm8Br1RjoN+cEQLpWo?=
 =?us-ascii?Q?LeIPHj166ps0qu2/plBI5pf1i/d6woDc54lpeRPmMxpxOsvLCIJDi1NMTRab?=
 =?us-ascii?Q?cL51REV8FfKpH28FAmjokhT90QeJYjodrzYO21qoHzgFRpYvSuYmPbA6/4X3?=
 =?us-ascii?Q?oj2YkYFt6Ng2RLewnf1/8w7/6QEZZldA5vxgPFqfaXdGIIppLR8dOnq6fm7O?=
 =?us-ascii?Q?IgCvcM/axZlL8E+DvpSPwJsvQzsNLCrYobnU+a/6iwCZq/Qx+uvXox01JR0t?=
 =?us-ascii?Q?ogFHMqIGh2Of27vrdi5X41uJCjiWQybp8Wp4oaVUsn30N+MqVK+KFHH2cF6s?=
 =?us-ascii?Q?MRK2m+32Zy2MzX6V/m4cnjmEalrJGWoCOyQbAUDJaCQY3BeeVAAQF2AgKDk/?=
 =?us-ascii?Q?3YPvoz2FyTzdtnnHuhzbfDnZ6u17daPFnLsUi1S+KiffOncbAU+AN/WV7rOO?=
 =?us-ascii?Q?i+zV8BW8C5slm7enepiMTkhOxwwiEDC14avaWJLu0LJXZPbW?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92b4e76b-3a00-4ef2-cc6a-08df5c77a4b7
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:04.5804
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uoVk7KEClHzNjl5L5ujhqfC10Jm9z+FTAOUaft+tzRWy12SSa7MOcH0sChYttRcDGJQJXDP8CxpfUOX9U3b51w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-bad1c0/1797537307-3A0C5034-CDE422AA/0/0
X-purgate-type: clean
X-purgate-size: 1330
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ept_split_super_page() adds the offset of each new entry to the frame of
the superpage.  A populate-on-demand superpage has INVALID_MFN as its
frame, clipped to the width of the field.  The sum wraps, and leaves the
new entries with meaningless frames.

Combine the offset with a bitwise OR instead, as p2m-pt.c does.  The
result is the same for an aligned frame, and all ones stay all ones.

Only the check for an unchanged mapping ahead of the IOMMU update looks
at such a frame: a new entry that is made populate-on-demand again now
counts as unchanged.

Fixes: 2dcbce976901 ("EPT: 1GB large page support.")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index a7d811e0abbe..e97ba681f8fe 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -273,7 +273,8 @@ static bool ept_split_super_page(
 
         *epte = *ept_entry;
         epte->sp = (level > 1);
-        epte->mfn += i * trunk;
+        /* OR, so that a frame of INVALID_MFN stays all ones. */
+        epte->mfn |= i * trunk;
         epte->snp = is_iommu_enabled(p2m->domain) && iommu_snoop;
 
         ept_p2m_type_to_flags(p2m, epte);
-- 
2.56.1


