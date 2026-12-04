Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF3B606A32C
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 01:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=M6LwRxSQ
Received: from list by lists.xenproject.org with outflank-mailman.1513443.1705065 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZHgk-0006X9-QA; Fri, 04 Dec 2026 01:02:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513443.1705065; Fri, 04 Dec 2026 01:02:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZHgk-0006X2-Mj; Fri, 04 Dec 2026 01:02:14 +0000
Received: by outflank-mailman (input) for mailman id 1513443;
 Fri, 04 Dec 2026 01:02:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <peng.fan@oss.nxp.com>) id 1xZHgj-0006Ww-GX
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 01:02:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZHgi-00FhUs-FD
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 02:02:12 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b121113-8faa-0a2a0a5109dd-0a2a450baefc-4
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 02:02:12 +0100
Received: from [52.101.83.24]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b121113-b7e8-0a2a450b0019-346553188270-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 02:02:12 +0100
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GVXPR04MB10408.eurprd04.prod.outlook.com (2603:10a6:150:1db::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 01:02:08 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 01:02:07 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1-NXP1-onmicrosoft-com header.d=NXP1.onmicrosoft.com header.i="@NXP1.onmicrosoft.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wipH/P07TTZHZZPT8LBCo4T5r24riFMlHzPkbqbSZY2V/rJpznqbVkpofYPPUVeWN5slwTb4NDR1NKmkTSso1/c8R2P4bRhabWQBBGHF9dW2gEOW0VCmxZd6glf6KwSkL8VUsijtfC60fs0RtU3Rche+dCD/frJdPKpMxMURS2WvtpoZjjJ0CzuZwglT55gVz2gmmbsuNoMPGcrSNA8G97Jk1RAPBCRKLGN1Lm6hTdtGcrXKTuCXQf5kp/z/HoTsiQO6xvbMcJnUH81V/Y0+2VG9CWwkPGJYq059JrXfyQE//VYixDaWLmhombXJW7PIaAJzcgPGl7ifIqhWyhZGqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ckm/bSNOQ5NemUWfU9b/nbHhne3+71UAydOihr1DSrk=;
 b=IYOjzp499T+dYEPb1gJVdqc9MGDI3cHs+2yb6GOUT85bsBr1itNFyTzuVARitC5eULLAmztcIQIV7N9jX2lC/cPUUKNaKTyryiXfYRv0cXDibm7V6VcwCCAHsKGgUnXCqjruE1eYzo2XkIcNrXGc+18O0ccvT8u/sT7Wbwt2q/ag/M/xW+Xpvgbb9BAXYWKT52WnBxqddHKY2dUMVKs2QZ0YJPFqS+cv/XYf/TSvnaI489wxRgD3O/W2PYnQf7bGGQ80q2MJcADiKT3vQHLvFvgX/nNqzrDDUPGtnzTF9wnc9OyW4Ke7Re8JR9bx2pPq+sH5XM6e8Q45rQdTazOJlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ckm/bSNOQ5NemUWfU9b/nbHhne3+71UAydOihr1DSrk=;
 b=M6LwRxSQ3eyTiilwCY5AtKvjoImZzLsx+wi36YKSX1yZekHWMy4mZXSgHKUifX0mJoRu8g5rYbP8MyXNh+IKw4eG52Rase4ncKvwGnLFPRtdaP7phGB0G/ghOYfVrK95gbaVCTnWBvgVAEQRFE9F7EDks3tctWWIserjhD5voAfekImSGDz/yFjixRxZQkXYliVP6mrbRSn4eSa9lARnHJ5cg9cOVD1DmpnD0NutD6D7U/+WJEz/r0pCw/JqZJitXl7W8ohFLMtmh9+5BweBh2+YFb1fJLYOBh/MK/u1Xll1KNnKlNOgS8ijv5febWI7M0NO561igwmq5Fd8c24eDA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Fri, 04 Dec 2026 08:58:49 +0800
Subject: [PATCH] xen/arm: fix spurious SMT warning on CPUs with MT=1
 encoding convention
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-a55-mt-v1-1-35ccb255cb13@nxp.com>
X-B4-Tracking: v=1; b=H4sIAEgQEmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3URTU93cEt1UU0tTgyRTY0uj1DQloOKCotS0zAqwQdGxEH5xaVJ
 WanIJSLdSbS0Az7/mjmoAAAA=
X-Change-ID: 20261204-a55-mt-e5950b5392ef
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>, 
 Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
 Michal Orzel <michal.orzel@amd.com>, 
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI1PR02CA0042.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::17) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GVXPR04MB10408:EE_
X-MS-Office365-Filtering-Correlation-Id: 27d6f028-6ecb-47ad-d9df-08df51a237c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|1800799024|376014|366016|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|56012099006|11063799006|10067099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	XFqnPb9kS+q3i9OgZctmVp0Lo5TVAejRvHga8fx2zJlAwjCTR6YtcM1kp9C/AX7nRZZWDb1K7/ZT0kO9/FTZG32L9UrImfLZG0MpRwV+jRo3KHR86FDw/7sPiHpa30MHvIP8uEHxAFTlf9DgevPWv9Vpei5w7G6q8VBl0IrTNiSqkAhGuVi39bPXLS7WqJKp26xJ+jd6iMn/uuSQ449IGAQ+jojtUmrSeRJ//DEqi63wMrofsqUi/STi5VBjOVVicbGZArGc4Gk5/gq2Jvo6EJlnRyG5FBH2aWz0UrLP2+Zdlfu0/Vg1F2ziGTLkgjOmu4YHJa7weTWXjR8AiKwq+bkKPePPqLVOdu/46BExynet6NPAWtLH++TaxIa4c9+d6IWZJF0UddVK55IBmMsIuohkK/LSndPvbHvnhEZITqZwGlsN9Lc2C3BBS62xwTN3hDu29qATudvqXldZZxFIPSUTn5oe4CyZIQ2byrW6MIZf1rqR9eivtkfK6oGmY2yqdRGvyk5dF3RK26wquMkNtq8oQAQuIdRZVhgPZy0aj1R0Q4S1uz7Vk5XmD5nB1YlZs62yFCGBzxIPJF1HSqQG8LgGZ6sSBeNPWlDxQgabj/PxSzd7zxMtAxhq81DwMHVeDP8viaJjEoSSgGG3Uk04CXLYoHneSPeNtDQnrwx24KU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(376014)(366016)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(10067099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YmxvUGxtWitHV1lJSEZ2Rjk2bWpaUHcvVzF4TStMcWlVbHhwY3JIZzdDKy9s?=
 =?utf-8?B?aHB1NGI1ak1VM2ZXclB3VTQ3dkNWS2pLQ05rbHVGRXUzeDBEU0NFa0tBanIz?=
 =?utf-8?B?M1VUR1BwczlYTzBuUi9uak5VeUlhNUdhVFVBb0ZUOXVJYjNza09VYTA2dXUz?=
 =?utf-8?B?V3dndWtiOThTRlcvN3R6ZzBZbzdCNVFiV0RweHRwdHhjTDdJN1VHQklKdWJm?=
 =?utf-8?B?STlkUXZsWWNLY0w4K2Q1TVM5MHVaR0EwbHFyK0xiN3hlRUlwdW5WNU5xY0Jq?=
 =?utf-8?B?K0JDZFNsRHB1TkwrekEzdGZ4K0d3ZitqK2RNUG1jL2RKNUNtcm9GZ3JHc3Fa?=
 =?utf-8?B?QURHMVU5WEx2SlI4QVFCMVN3bVExNkMyL2QySHk1VjNtOWhtbGNhTWhwV2kx?=
 =?utf-8?B?ajFqWXhoMkN6TkpEb2RRMzRrcEt2ZERVdlhrM1BFTis3ckF5K0FzdXhadlNm?=
 =?utf-8?B?dVhzR0kwZUcrZk5CeTZGbHNURXpWSWdzWTdEeGNjeTFaZXExTEZvMXoxOWhn?=
 =?utf-8?B?SkhoYk9HY2NmT1NCcnZ4ZEdHTjVxSGhQZllQdUt4Zm5HVDRTVlpFTWhZY1BD?=
 =?utf-8?B?MTBkVmhibWs3dytVZkNQd0ZmK2RsWXpMM0huWkFyeDZFUGNCYjdKaFFFVHM1?=
 =?utf-8?B?MWZ3a0pqNFpkdnJHQXlRM3hHamtka0dKdjZ1RlVlOFVrYVZTSTNWQ0hyV3F6?=
 =?utf-8?B?NzJFM3lXSTFkbGdxNjJMci9sVDM3UXBRQW9RaERZTVE1TFo5Z2VkbzZqNTdT?=
 =?utf-8?B?czNiYWx3bUFya0hFYmxzWTFCd2NIa3cxbnFPM3h4VnZuTHdHdkxKVU45SldQ?=
 =?utf-8?B?dElVclJaN3dobnh2OE0zc2J4N1FiQ3d6Nnc5SURoVGt4RGxFUlFoZzJ2Slo3?=
 =?utf-8?B?b0p2YlAxcTdwQlFWL0c4Mk5ac0RWVVE5Y3dFb3pLY052dnBnek1FNHVVUVpq?=
 =?utf-8?B?UnJDRTdneFI1TmNmc2o0SGJkalB3T1Z3UGNMSHgxUU5jYzk0Y2ppWElFNnZD?=
 =?utf-8?B?SVZGU1lrUlJtUnZISkRPMHAzYnNCa3BxVU1lRVB6Mi9OZmd0UzQ2RU9iZEhE?=
 =?utf-8?B?clh1QlB1Mi9qVmt4Z2dKbDNCQWpDdFZLSG9wZ3lFUVpMalQwcGREWE16bEZ4?=
 =?utf-8?B?cFplZjA5MjNwbDdlQUJkaGIwclo5c3cxcWhYK0k3MU84aERpNlBzTkVtZVlP?=
 =?utf-8?B?anh3eFhRbDE3YzJhTTZjb2xHTVN3eW9yUGRuTkdwaWJ2ajJNTTYvekJEbGRo?=
 =?utf-8?B?bUR3am8xVy8wYUlEdTZXdzRaNjRPSE12OWk3MTd1dVR4ZEpZUHJRVVVXOEIy?=
 =?utf-8?B?bklkNGtMaUFzSm96MmVScytob2FoOVRMMW4wcmFLUTgzaDJqbFFTbWRzdEVD?=
 =?utf-8?B?cGZha2Nza0l1M2ZJaEZrcnpXTTZSTlRWWjFEVUlzNGJEQ2VuTEpaU2FtbHBu?=
 =?utf-8?B?UURLeVBVZjcwaE5pQXdlSElnM056UW9XcjM3RTRoblg4dkErS0JRNTJHMW1t?=
 =?utf-8?B?UXR4Wi90SW84eG9oN21vbkhUM3dpenN3Y0xUK3R6Y2NRUjM5eFpIUm5wSjdB?=
 =?utf-8?B?VUdDdEMxSmNMQ25ubGtZd055d0pLSmY1L2xTL3QzUER6dnZoNy9zQW1WalpC?=
 =?utf-8?B?TkxxeElNK2RvTTM0aGdGZFBtNGwya0NBRlpNNTRCM1U3M29BdnBzVHBZanRY?=
 =?utf-8?B?bGtkOFRRcEx1YlZrakNjNjNKdkduQTJFbDRkdEpHbkJBL08yZVNkNnVDa0F6?=
 =?utf-8?B?blF4OFBOY1VpRE5qZWR6K2F3SUFJdndaa3lxY01XWDkzZ3l5ZUFqUkwxT1Bz?=
 =?utf-8?B?U3dOVUx3WTBhQ1pGRGVRdDJJVXExOWZyMk9YRkRkWm9EUHFpcjZIZGhJa0Uy?=
 =?utf-8?B?MGt1UTQzSlg5RkpwZFJlMldXR2ViWWlrM1o4RUdDMGJEMngzOGhrY1FvTVNN?=
 =?utf-8?B?dGZRbnk2Q1lKOWdZZkY1dFJ5QlRmcVpUcGxPYUt5WHllWGNuZkRZcGFlenVX?=
 =?utf-8?B?cjMxTXdhNWtaQXg5OU85MW5JTElOeEloR1NZdG13RFMxeXVsdy82VHo2bzVn?=
 =?utf-8?B?YlZPZmtwMzJJaWloV1BDY3JjTnhaZGVEZ0lkeGUwOVlld0c4TzN0NXpXaG5G?=
 =?utf-8?B?SHZzeU9EbzNqTGJObmVsd0tYQ0RwOXViVFY5YWdPeTJ0QmloZ1pURGxiQXgr?=
 =?utf-8?B?L1gzOGFiNEhOTFFXY3lsL3lmUDAxWUFCK0ZvVHFqdUN1eE95Njk1VXc3ZTRP?=
 =?utf-8?B?Nk5GUWFmSVhXWGtmYnJHczBwbUljTlZkWXpnaHJka0NHZG80OEloc1kwZjNM?=
 =?utf-8?B?Y0I1MXJES0c4dkZDc1ZYeHIzNStCZENLUFZwRUM2ZlV1SmNRZW1MMkJtbnRW?=
 =?utf-8?Q?eBCyzdiDiF2Wix6NNhyd5a/aPme6pTXscMWmB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27d6f028-6ecb-47ad-d9df-08df51a237c9
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:02:07.5468
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aQhp/vMYOfWaoTj5jcsa49z5gnYdwb6i0zT71qlqTrKPdenUErTUHGg6D/+gftBb3zTRoESgfFJASe3fvZBHpToAas4viem2/nhQTPFNYxT31O372KIXP2w/okQbojrv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10408
X-purgate-ID: tlsNG-42698a/1796346132-190CD9EA-F64B1555/0/0
X-purgate-type: clean
X-purgate-size: 2427
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peng Fan <peng.fan@nxp.com>

Some ARM processors, such as Cortex-A55, set MPIDR.MT=1 as a topology
encoding convention to indicate that Aff0 represents thread IDs, without
actually implementing multithreading (SMT). This caused Xen to
unconditionally emit a security warning and incur a 3-second boot delay
via warning_print() on all such platforms.

Fix the detection by verifying that at least one CPU has a non-zero Aff0
affinity level in its cpu_logical_map entry. A non-zero Aff0 is the only
reliable indication that multiple threads share a physical core. Platforms
like Cortex-A55 where all CPUs have Aff0=0 will no longer trigger the
warning.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 xen/arch/arm/smpboot.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 2fc6c36ca1d3..05fab1fe5174 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -309,9 +309,30 @@ void __init smp_init_cpus(void)
                     "It has implications on the security and stability of the system,\n"
                     "unless the cpu affinity of all domains is specified.\n");
 
-    if ( system_cpuinfo.mpidr.mt == 1 )
-        warning_add("WARNING: MULTITHREADING HAS BEEN DETECTED ON THE PROCESSOR.\n"
-                    "It might impact the security of the system.\n");
+    /*
+     * MT=1 means Aff0 encodes thread IDs, but some CPUs (e.g. Cortex-A55)
+     * set MT=1 as a topology encoding convention without implementing SMT.
+     * Only warn if Aff0 is non-zero for any CPU, indicating real threads.
+     */
+    if ( system_cpuinfo.mpidr.mt )
+    {
+        unsigned int cpu;
+        bool real_smt = false;
+
+        for_each_possible_cpu ( cpu )
+        {
+            if ( MPIDR_AFFINITY_LEVEL(cpu_logical_map(cpu), 0) != 0 )
+            {
+                real_smt = true;
+                break;
+            }
+        }
+
+        if ( real_smt )
+            warning_add("WARNING: MULTITHREADING HAS BEEN DETECTED ON THE PROCESSOR.\n"
+                        "It might impact the security of the system.\n");
+    }
+
 }
 
 unsigned int __init smp_get_max_cpus(void)

---
base-commit: a1bb3efd35c2ea04c861f53df602795abb52038a
change-id: 20261204-a55-mt-e5950b5392ef

Best regards,
--  
Peng Fan <peng.fan@nxp.com>


