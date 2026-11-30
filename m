Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D60606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=Uuu9F2sl
Received: from list by lists.xenproject.org with outflank-mailman.1507310.1700313 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXtr6-0003HQ-DC; Mon, 30 Nov 2026 05:23:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507310.1700313; Mon, 30 Nov 2026 05:23:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXtr6-0003HJ-Af; Mon, 30 Nov 2026 05:23:12 +0000
Received: by outflank-mailman (input) for mailman id 1507310;
 Mon, 30 Nov 2026 05:23:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xXtr5-0003HD-2C
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 05:23:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXtr3-00Gwhy-TF
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 06:23:10 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d082a-e002-0a2a0a5209dd-0a2a4509d47c-18
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 06:23:09 +0100
Received: from [40.107.201.61]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d083c-be1a-0a2a45090019-286bc93dc393-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 06:23:09 +0100
Received: from DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
 by IA3PPFD0CD2113F.namprd03.prod.outlook.com
 (2603:10b6:20f:fc02::2d5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Mon, 30 Nov
 2026 05:23:07 +0000
Received: from DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81]) by DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 05:23:06 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RC5GR2RDqnZ3toBidqVANme+Z79SzcRS+ibMeaUEwMrp43Ai8XwdmuC9ZQbFoa/KWJCoGVr717sn0l1rKJ3urQN+R7VSZRZWpEqcSEE7wCXKkH7YNphNWe+J6anAyno+xxb0ghLsqlIfMT+7QlK093Vuqn8okKYTkiTjGmYAfktxsjfACMAEUVoQ+Ull3GEtWIqq0MT75MueqpT4hUibcSkX384BdFd3yfhyStHZnKYREPR6HNGktEk3LbTz0bbkK13YYGhLubqyyWPo5qPcZGlTe24/T4W7qtJgUGQOjqj0JQDMjwOeKP6vAY/l/B97gJ2lQI/Iaoatdq3Qa4jqyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tOYqdCnfug/3VBo+fQ7/s9iXi5OCx/qpGbDdTkeJTAw=;
 b=FOtCyAQ0NnOKLGqmDaosOepyruk+Jim0dGOJSr2c7IM/RnML+Oft72D5AEkQb08d6Whh1SEqzXmlqtyK0SsKzOW11FnELfVGLLqGL6gKOFZCWrAjfQWjr5ZmdFd6xZysn8/mfBOXY1+QdRinxAEHK4JpMlv3lCo6zbHpnkfHQBspIXASfZVEin8X9LEBygl3nG/8Y7WsvTlghZU9QdXSF/JdHHQikJ35+itk46RhpdtZFKMlyx+9QfKB0TzOZj0rJU0pGVT0nmv6LMHHFlrxSMnaA7aFB5jqgvswtfN10OyNwCi9b2iZqX+L1bQ1Gno9QU02vcU05/HhWSkpE6E9vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tOYqdCnfug/3VBo+fQ7/s9iXi5OCx/qpGbDdTkeJTAw=;
 b=Uuu9F2sl85xL3QWxoGTtPe3Ax2KGspqYSHcB/7SiJuDbP4HFZVqvYoJQQJl6hv7D1zkeyx4zVNYCPml5230sefHcC66Q00hCb9FGF52SBa1S7jgm1aIrvZOSHg/PnK8MziScZ2T5E7rCpunkatkMiYFpuiyj2mpFd40tpOylm4Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH] x86/vmx: advance guest RIP on PAUSE-triggered VMEXIT
Date: Mon, 30 Nov 2026 13:22:50 +0800
Message-Id: <20261130052251.18990-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JN3P275CA0131.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:d0::8)
 To DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSWPR03MB989140:EE_|IA3PPFD0CD2113F:EE_
X-MS-Office365-Filtering-Correlation-Id: 718a3bbc-f699-4daa-0355-08df4ea203c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	MQadDyCXtROCOsSNCDBAUMcvW2moY5857IbqAZr2yplGcYC1OQ1t4feAwxSzfHiKxIyEepU1uF3y75I74kmwYsIw6MVXSkifQR8YGI7S37C8xtIw3mYrep7tdgsd8mhVLHvn51KT/J4zmpAI5DiXR0zezcfI0N+K/dHCjS6qRW+xmBwLMcrQ3jJ3jbqpGnwsaRxUEb8dbJMLm1TCH1G+MpsgVhy3FTerVsg+4xgKSo5Sgvqd0i7B0I74AqDHioUFUW9sE+zIzYfx1xc9dIV6fPMTUvSyOxzDUe+D+KNLA7gEW/KeAY6jCpGuLEDSpp4N8qOcnzBId7DAvdjeC2eP9gljxHpe/7iZ0bX1QA4BY/pwzS7O0aYlX/h7sZDzMVbkf4UyXhxOWQzYKdVE2Z6issjbQ1XYh7BXotSAxZeYYu/XK2qpkh8T1g+QieRiZ1bZIgQBSUlgCb6u8JkXLuR/GnxKb2/j0Jn6n4j7ar5+/R1TcG4Vgw7pvFr9xr9eaIi99Ypp4vayDWeg6ShJfmznXV8EUC2qwzi/eqSX5BOc/0yH93Cs0LOW3PRpY7dPpP5t3om1rxAUpX2AvtTpdDTHVAyGUhbugvHTNpawpNSVeQxPx0YNIjKL174cabaqkDiMAofvMCIPeZRqOJwhf9FUO6O2a3lXM9ZCKYOgGvg63j0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSWPR03MB989140.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ErQVBIYLdIWJqZ4gmGfC7JQOKN5UvQFDB89YykxD3GRiXfImdLL9PodDt4ZX?=
 =?us-ascii?Q?ehc/S5yjabvByMTz4rdXS1Ol9xstZhCsaIrjf+u9M7gqJNJkUdm0DufcH7Hz?=
 =?us-ascii?Q?VEqYXEDkOt78fTdnFwTL44PnFhyitpXX6jS6iZvG6LEL+0tyx/4SXz0j4i1T?=
 =?us-ascii?Q?bMZrzyAhV5Px9AvItWVMKHWd1Q4KItoDOzLT7lYGHD555RnrwSSLrC2mEszU?=
 =?us-ascii?Q?rhCbeSDM2lIpVqOfbfAIkSGUwI3GlkHEd1y8M5O6s2OprCWEjYmOQ9/oAx08?=
 =?us-ascii?Q?mUpJ567siHLvUt5a/XAipkwjffHS51Gj6utJRPmKRkvpBs7c3nvXWef/4Vo5?=
 =?us-ascii?Q?84YgoqVZv0HQ+UJIQUV3plDa/pMFwM/a/f03A1na3/vxpH+MXCzd7cKqCatc?=
 =?us-ascii?Q?1xDcz2V7q4+yzniMbEh5z1Li05XQ3KdkDJe55AEUiShcA9h17UZ2erkR5kmp?=
 =?us-ascii?Q?tnBYvxcEC+TUjkP8rJZOx7eXBKsugLb6QHWkB6Zoy2lSXHhC95mhX/XUjJP9?=
 =?us-ascii?Q?lj3zd00T+fxftPkVpUnfeEuOlRJVgmPwlRy5bfKgCCLJl5Z3g9bKor18Tptw?=
 =?us-ascii?Q?d8AVhMqJuH6bKbhqVXwlzyBV3z6t7j5oA7q9O/JWIOSp5oLHbnObRKQN+Msi?=
 =?us-ascii?Q?hH5R7SqUEQmesdXoTkp7+wgdhDrr6/bvUxNk2Ccj+URaunQfSJKHYDRZmWjh?=
 =?us-ascii?Q?l92+NqrHf0BXs37z+6pCQwsRVsQZuGqxdAcHNOujrWkoEn8aEamUbB8V55h7?=
 =?us-ascii?Q?FOWRdDVJss8IDkaibqcSoQ5pB4gmCBswI3FxI9QYU2X27/UZ7Mg09Seu++nV?=
 =?us-ascii?Q?75HXKyrSuJtW/iv5SOCiv8VVt4hbbQi8+uNO1nK6pDS22lumA3Cb+Q3W9sAe?=
 =?us-ascii?Q?i9Ye0Hv15d0bpZdsRb7xY6545eF+RNfHup+95M5wT3HZwiIDeOvx+SGd6pK8?=
 =?us-ascii?Q?J7+6Je8pka+PrD/ty6h23ymAxr/naeQxPMCR6lKywgHs08X9KfED6ubj4iHW?=
 =?us-ascii?Q?IZUkPrzWNl2ROSFvHCOM9JJ+Csrktwb5Sk+SAyUMFxhp9lst/HsInCzR/85k?=
 =?us-ascii?Q?EOaGzh1Qc4kSQTd3JRpAU3v0kF6x4MRXIek1ixh2k0M7sbMPIeoypAdeY4R6?=
 =?us-ascii?Q?57SJDgFNw8kk6tOW036nQN7jhWWicf4ewDlhOAIs7ufwVcyP0ExbbNaXDG8W?=
 =?us-ascii?Q?kDRYiXAmDdlrE6ooB97dJzu9DMQ/x/Y22ofEqf2Gy4U0w7kRK5bOKLFpFtLS?=
 =?us-ascii?Q?9bo/OZnbyWlUXkUOodLO5GMtfWPtg43O/WYqGIgW/qDboISXlGWACmbFFk3W?=
 =?us-ascii?Q?8TXJUyHv3/0gG4OmU8GJoIU5c7wjSGl3OYxcf8XH2BvBCRPdZ7UtYHIG1eI9?=
 =?us-ascii?Q?mEHSbEfNFQhgcNI4jQF97o6nQH0LhtZohBsqxNfJV/rrgprZmcy80wmKcSXr?=
 =?us-ascii?Q?esRNUttaJji3EoduiF673B6mxQ9jHu4wz/8H5Ikb+P0Nmmu85Z1OJeSCxANr?=
 =?us-ascii?Q?jGnccIwjxSIC1och7vz9RoVGB8jnXIeY6c2kdAHQ5sjVBWl+fKRUW9arK1nK?=
 =?us-ascii?Q?oyp5DlBHMwdLFoLThUVKP/wvMFqtq39s7uTq4ejTiTAhvBubFMW880Tz6BPg?=
 =?us-ascii?Q?3zgtjNxyRCrlpp8sRWRcpydL2VWaLq6OqgVlN42agDUZcdBwcae+FtrOcAdg?=
 =?us-ascii?Q?Hodicb85DgebZRJZDOI7kHqgYMQqhm9qqsTfNUU+TywGQvxVioneHCVmEcdl?=
 =?us-ascii?Q?YGjkeScYnQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 718a3bbc-f699-4daa-0355-08df4ea203c6
X-MS-Exchange-CrossTenant-AuthSource: DSWPR03MB989140.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 05:23:06.8705
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8H8BP+t324vBA/UkDKg4mmn1BdTnN36kJJevnhUwRusVHnJH2BFlhoB1LOzlGA3DgeR2vtsjCnXxakvT0SZBWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPFD0CD2113F
X-purgate-ID: tlsNG-bad1c0/1796016189-FCA16034-90E44C6B/0/0
X-purgate-type: clean
X-purgate-size: 854
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

The handler yields the vCPU but doesn't advance RIP, so the guest
re-executes the same PAUSE on resume and can exit again straight
away.

Call update_guest_eip() so the PAUSE is retired before yielding.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
 xen/arch/x86/hvm/vmx/vmx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/xen/arch/x86/hvm/vmx/vmx.c b/xen/arch/x86/hvm/vmx/vmx.c
index 3c7374a9ff42..a5c68b5b53f7 100644
--- a/xen/arch/x86/hvm/vmx/vmx.c
+++ b/xen/arch/x86/hvm/vmx/vmx.c
@@ -4794,6 +4794,7 @@ void asmlinkage vmx_vmexit_handler(struct cpu_user_regs *regs)
         break;
 
     case EXIT_REASON_PAUSE_INSTRUCTION:
+        update_guest_eip(); /* Safe: PAUSE */
         perfc_incr(pauseloop_exits);
         vcpu_yield();
         break;
-- 
2.34.1


