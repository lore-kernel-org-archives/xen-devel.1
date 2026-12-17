Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81C4606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yQpgxsFe
Received: from list by lists.xenproject.org with outflank-mailman.1538073.1717261 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZ5-0003QL-Sv; Thu, 17 Dec 2026 19:54:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538073.1717261; Thu, 17 Dec 2026 19:54:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZ5-0003Q8-P2; Thu, 17 Dec 2026 19:54:59 +0000
Received: by outflank-mailman (input) for mailman id 1538073;
 Thu, 17 Dec 2026 19:54:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZ4-0003PH-TZ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:54:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZ4-00FHrm-AX
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:54:58 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e09-8faa-0a2a0a5109dd-0a2a4509ddb8-12
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:54:58 +0100
Received: from [52.101.85.69]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e0f-be1a-0a2a45090019-34655545811f-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:54:56 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:54:53 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:54:53 +0000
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
 b=lruOorwv9kSli3kYJuJYkCZJRJuGrQiDj+uL76cxFGFEORrqzE02zlHmSwYAxG5Zvd9f4cYFMUIVyVykrKvT8jaw4QwHCph4061saNqiN6fALGr3UtHmpz3mf5xIOiqMrm2pTQZ4R/4G4oMJq46Ots5LWs32wcRVJ5L8ivVWGovYD661U/NAvm46aHFBVCIUN3scXXdJc/0DLOukLZkfMwwSPDqQo/GB3nNLh/ImIyo6iLGh3h4HAE0AqSwXwon5HjQ5POOeBT8sqR6Q7UaBc2ZKC7gQnTnvFoHTTmqYx3sD8SPvirjCJsZ/EiFE98uyV75u2T/FkMeyz1qsOc0t0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UqZzPXLr2+v013q5RpEGgToVTf5p1MvmdaS7Vs2p5PY=;
 b=jdpLX7M0q0G9c5oTFbSSiF1xltJRMUVOhUDOVkGzjc4cxwC0cRwkr9PUvOVenGPag7/CZKARkIvMwYi4GbNQ3bMffDOhwf4RVlcX/UDYNc/oglhAUdosGONAiAwmJMaPuphqRR9jxZKD88FOgJrs3yOg16mk3EWZoprT+2YAn5sVMsRMkGIzyxV5P61v2qwO8QSn/qmP3cYX4vqF915RlSkN+rDyxGzRDuusp3ClnXMAdxauA8O4TVQWpsG0HGKYSPXli/Im4VrV+WKX/wM9xyJGWmbM1n6pBG+OkKX09MT4GB588N6azAjKybWAu+ORuGv1pEdpeCf++1S+/jPzew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UqZzPXLr2+v013q5RpEGgToVTf5p1MvmdaS7Vs2p5PY=;
 b=yQpgxsFeoB/pj8GfqLlhRxFIPKrvjZOCJahytcCbk2tklbq0YJJzFVO1KDjTsSnxAg+m5i3EHW3PfX2jf1w0QGLlRkpUGakhG4lk4MEWaKtCOeeq8EahkyU4UZ1eWADaY8acArx11FjtxFndAtT2A8id4Sl/JmfDIidAYIBj2gA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 02/39] x86/p2m-ept: split a superpage that isn't present instead of replacing it
Date: Thu, 17 Dec 2026 20:50:24 +0100
Message-ID: <20261217195101.15369-3-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0161.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:55::9) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 10ed1462-9eea-41a7-109f-08df5c779dd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|5023799004|11063799006|261026140227099003|261022075727099003|261026121527099003|6133799003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cxC2qjuIFVCk9dGpnm2w0hZR/wWDmHpIGAwFTLuZ9oGwS8yW5ccv8iaW9WPPe3+HCzWv/tso/uOP4BlPXqaFjQzwhBz8CshqVhxMXHz/WpiUHjhTHHv4nAvKmNGC1HycWs6TlVZ6V/OVbq4PFouy112jp2zxQ1hsbEelX9fGfjGc5WPTZBKqKMFxiqTq79eh8ifBB7QecRaaPW6oj7TubBlPQb1NpzKur6TwNoQUR+U6wge+8P0WiuXiE0RZbVJ/YaGeG2+Ctg6ga+2bRnyEMnZBZslI22foR8P+WZwwnDg5UiXE1JytnI2WiNcCkk+nNGdrjlw6tFgjduqeZznfyZJGUdQVdyCHKyycm628ew69gyPxd3v2IeU36L2zrOr6Ud08c+BXfCL87/5S47/ybx5e885oVIRW1E5hZRlIIDqEFAatDwEf7N4MGhc3zztFuDjDIvJjpq+K767vpPzZwp+eMgC66DPMaHJSp5AJCcYIABB0YOmejngLUt3g5y9SM2h7RufyXtcQ21x6LBJsQNTZVJlGHkaW9tnLqcQB6SyJDSj94OVNkoohUmaR29sQEYZlUInyBEx/T9gka6yksdS15Td8s0Y4V60shOXnRlFqGlCXLnoZpmkqIIIfB+GAuyzWRX+3lXMRv8Q2LiAbblC4bmaqV4lbz3ppgOdTYrs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(5023799004)(11063799006)(261026140227099003)(261022075727099003)(261026121527099003)(6133799003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XQgHmKgixKwdC6sq/fKYbNTiJ7KP+gwAOF5/1s+zs0YOTKIZ2wlgGq89S+tq?=
 =?us-ascii?Q?uTUYOvtqSxTRfAT+fw/pwpedTnffpiFJdysHDo4GzkavnFAd9PoCxMoodg5H?=
 =?us-ascii?Q?KVpQRBJe/gAcRbLwLMpGNZv2yduLtRm62Fed1qCxXdMWlecxTNnrR7gl9+9o?=
 =?us-ascii?Q?xZicQBFmkcpGpfOqccS9YBS+jqx85gr0p0Zicgbed1/dcxFiFfoyTtVmgGeH?=
 =?us-ascii?Q?6wJbjaTp1rsShX95u1rCnCeh9JA35ftRjEV6ZvCvyhYhKZNob56KEfsuTyaH?=
 =?us-ascii?Q?3xtB5fvcB673lSXK11r0BqAzz86CfM5SG+AUqNKd88BQRNKjAOp8AXqt+3vy?=
 =?us-ascii?Q?0jLu01iE2s9B+uQrCgjewGKyJ8R94h+mJLC0XqDGJrJPRv3hOiF3/zRNw5Ww?=
 =?us-ascii?Q?SxRx32Tnimz7tZ/F4p8oKGd6fSss6mXw5F6c2r6VvHZ9JSk3U0DfvZdXHKAk?=
 =?us-ascii?Q?jdFGFtmuV0ApUVSUt8wRcl1wA8phClbUEUIpOR6Ex+1CAOny8k+Fa6VfDhso?=
 =?us-ascii?Q?xM8fBopjo1QsjPm1KYA2MtkcUZRimp6rT0rvTLIg9Dm2JknltNrEdsvQTUxq?=
 =?us-ascii?Q?OMW1P1/U+c/qqUfoxvDfGYfi6Y5t6qO8HvyiVbPf08znbq5NyqwLUfshCWPU?=
 =?us-ascii?Q?UBAzjzz1rCgyF+iXIRqXX9t05jNQcJCGsOX6n0gRszExK0BIekoq6njmwN1c?=
 =?us-ascii?Q?/7xQl8rB2cIyaB9q3hyvpCy40BX439mMoyyaQCG4yjXMDBeqFcSLIJHBOp0+?=
 =?us-ascii?Q?ZqEepWCpJzQ54dHqsuUJORyHXoJEsSZeNasyzIVbqFuQ1XGSpnLJe/odB4df?=
 =?us-ascii?Q?8MQPHda/i7RrM8gXx52xOF5lNcT5bORwu8hXHEfKjNCO5m3aWZPiyawrdOc1?=
 =?us-ascii?Q?y97fP9XcXKRdhZPN0KtMo8LuUxXICp23wI/r5rTfKVprxvH0yvBgj+zCQJ8Y?=
 =?us-ascii?Q?Vb1G77Mo33c9xiezJ0D990jNDh7eunihKDUcm7zyCS+1xIOu18fJc6SRZAms?=
 =?us-ascii?Q?1yMQhwecml0uiCuBpt7E7xuDI7GFg/i7/ZU2AqXaTqzHeO/Xf2FUH+j8VCS2?=
 =?us-ascii?Q?SaA0m7Ae6pT/SO8cSlBPoEcPRumhsI6U98beceD23ttbCLVrlM3IEWooqC6k?=
 =?us-ascii?Q?QCiRCNZYLDnlrn1YtvEv1rb4qLSRou2dv6yxxQA3THrjPG/FQm6NRnu9ZEdL?=
 =?us-ascii?Q?zTkGmqcmGujapT+AcFBcJAYzmoPrwtfAJZtDyVONOdLHhl7PC46BAI46+Pw/?=
 =?us-ascii?Q?RWnS+CGGe4VQKo/HOdp6dRDeb1394UUWrv3wucB/cy1y/ZSyje+b+gYd39dc?=
 =?us-ascii?Q?Y1m6ei1M+ZCnAyTQc5MrjKt14T6d5QuzjeptA3Dd4mfl33QEe550TV8vWEc2?=
 =?us-ascii?Q?yqYaDsZ2ZeSvEbTc5WpCdr/1kqc7Z2HhgvqwiIiUTIwi2CTVZpsUtzJ7+ZtA?=
 =?us-ascii?Q?Ev+8r3zuLyjnmildgi9IhDrICuqA9eXNmjA/6f8d8zysepIJkeAMIGNdDceI?=
 =?us-ascii?Q?VCRWRWC6WKshrUCIK7MoenpW2sTXefIp3LhnoRLrCVelJ+14fduytup4Pg3a?=
 =?us-ascii?Q?KZ9PoVd/ybXRLavdM/UHVXGao3ORDd6gsIKunou+Wil/QgPWhxyfEr+D6Cr2?=
 =?us-ascii?Q?kVd9+SJMGiRpzPILLl69BrUhFFiOPSENWuI+BA/Diy47XizBvOGKXlZA/VjS?=
 =?us-ascii?Q?g7rwC0+ZG01Bd46gKXk35xYofLyXbQe5DLOFECZfNsDXrs86?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10ed1462-9eea-41a7-109f-08df5c779dd8
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:54:53.0661
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2mBFYtiyxItVAwbTDipDM3NsKfjbuMm8ZJSTVa8gGAwvSobBLndErgxbHeL4Tyi4Yct9z8b+uojwiNkOgM76GA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-bad1c0/1797537297-BC8C9034-E6365BAC/0/0
X-purgate-type: clean
X-purgate-size: 2310
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ept_next_level() only reports a superpage if the entry is present.  An
entry that isn't present is reported as populate-on-demand or replaced
by an empty table.  A superpage whose access allows nothing isn't
present.  Neither is an execute-only superpage when executable
superpages are disabled (exec_sp), as its execute permission is then
removed.  Setting a mapping below such a superpage thus replaces it by
an empty table, and drops the other mappings of the superpage.

Report such an entry as a superpage too when walking to set a mapping,
so that it gets split.

A superpage that isn't present has no valid memory type.  The 4k
entries split from an execute-only superpage get their execute
permission back, and are present.  Make the memory type of each new
entry that is present invalid, so that it is calculated on first use.

Fixes: a6cdb9545035 ("mem_access: introduce P2M mem_access types")
Fixes: 59e89cdabc71 ("x86/vtx: Disable executable EPT superpages to work around CVE-2018-12207")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 204bdb054a89..5f3e0f362ac7 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -278,6 +278,14 @@ static bool ept_split_super_page(
 
         ept_p2m_type_to_flags(p2m, epte);
 
+        /*
+         * A superpage that isn't present has no valid memory type.  Make
+         * the memory type of each new entry that is present invalid, so
+         * that it is calculated on first use.
+         */
+        if ( !is_epte_present(ept_entry) && is_epte_present(epte) )
+            epte->emt = MTRR_NUM_TYPES;
+
         if ( (level - 1) == target )
             continue;
 
@@ -345,6 +353,10 @@ static int ept_next_level(struct p2m_domain *p2m, bool read_only,
         if ( read_only )
             return GUEST_TABLE_MAP_FAILED;
 
+        /* A superpage that isn't present has a type and a frame: split it. */
+        if ( is_epte_superpage(&e) )
+            return GUEST_TABLE_SUPER_PAGE;
+
         next = ept_set_middle_entry(p2m, &e);
         if ( !next )
             return GUEST_TABLE_MAP_FAILED;
-- 
2.56.1


