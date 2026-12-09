Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74754606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EEDTtfB/
Received: from list by lists.xenproject.org with outflank-mailman.1518839.1707444 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb7rv-0002Ey-Oh; Wed, 09 Dec 2026 02:57:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518839.1707444; Wed, 09 Dec 2026 02:57:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb7rv-0002Er-LL; Wed, 09 Dec 2026 02:57:23 +0000
Received: by outflank-mailman (input) for mailman id 1518839;
 Wed, 09 Dec 2026 02:57:21 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <peng.fan@oss.nxp.com>) id 1xb7rt-0002El-MH
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 02:57:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xb7rs-00Cxv0-5k
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 03:57:20 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b18c375-2eae-0a2a0a5409dd-0a2a450a8502-12
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 03:57:20 +0100
Received: from [40.107.159.51]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <peng.fan@oss.nxp.com>)
 id 6b18c38f-f2d2-0a2a450a0019-286b9f337053-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 03:57:20 +0100
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by DU0PR04MB9274.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 02:57:17 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 02:57:17 +0000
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
 b=cGK7MS9M67UXsolIacjbextEYdEn43Fx2ou59r5CtdTrFHYYdFLm06FEI5QLw5csDIDIiPUuFnTE/2mZCUKEmdH1BxXa8RNaAHrpHE6LNto2cTWHgPzGxD81WTjJS/NODPOXBm31oRV2zhFH+EVzZrIrY7OiKV3SLdc/RHCTWl6aYZdYCSDQiL9PQSvFHzJ4ubCmSnUq5zD3teGm3nw9A1MMo2o/whmzt8lHR3Jr2JoUj/i6trpeVrQPmgH78KqJpemMAHtOTnQa1JVXHPRiZ+bkOY9WinAtxMTRYmH7hc2ZevWXvai0LS9glBPiLKyf78SM3/D1+JtrO748kJ6Asw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h7LhSHGiGFfRlKW24uWYNpUvOioHhp4Eas7buxkByfA=;
 b=THSxrkqCEcZkLkjsFuf0+s7A6aOx8bYn2tRdQJ4Ff+T9uFrIR4XVOfgdBlAEz42wdFbfVNnQaU47TBWixIWVRl+XI0ISCJf25YLeinQ8YqHWl3DvPcluNu77DC8amux/7esS5KXD+uwjbDceYhD1pF50SCKQyzYZDJ/NndTm1ykN9J/CaB15rsYRP0XJwC0XqdU+7x5rl8CE/dJ6YDrYbYuCblEkUlM4/ajos4Xt32uDIdD3JAGzDjvVhyn+2+0aR3qUODTtG1v1RSFz68z6p2bZz9Zb8zte4C90OeCCUHZ/5V0uMJ0WhD4fmf+Mv7JBK78nHysh57vp9eaede3ORw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h7LhSHGiGFfRlKW24uWYNpUvOioHhp4Eas7buxkByfA=;
 b=EEDTtfB/QHH8AVaoMQ95gDNu00RdbK01XXPk+mJmZ1z5mzID/nvJt57i42WLOMozDfo7wI0BtW3pku1tCYOci45P1atflq8VurEngRZNMUOslTZc7k57U+2kxhwxwjRbQAQyql2kpJ67ZskKUaQVVYNs6h0FKW6vl1cgvcIQOamk7EgacpYqzn4SUQmTxK7AaJW9AeflQBzEMen96F9jLjSjv1pCexnE50mKfeVZ8aYQf39oNEbM3g78wehRI815HW4JE893eMNGRVmtnQ/LyfG4Uu2BB0ScANvcjnW8JzNesdFAVWQkDITo+qX3xtEAmtPc3OsAtxu0vMtzZsjmVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Wed, 09 Dec 2026 10:53:49 +0800
Subject: [PATCH v2] xen/arm: fix spurious SMT warning on CPUs with MT=1
 encoding convention
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-a55-mt-v2-1-8f120111e81e@nxp.com>
X-B4-Tracking: v=1; b=H4sIALzCGGsC/2WNyw6CMBBFf4XM2po+HBNc+R+EBa2D1IRC2tpgS
 P/dFpcuT3LuuTsE8pYC3JodPCUb7OIKyFMDZhrck5h9FAbJ5VVIfmEDIpsjI2yRa1StpBGKvHo
 a7XaEuv7H4a1fZGJdV2OyIS7+czwlUb2/aBJMMIXGaIlotFB3t61ns8zQ55y/3EoBTKwAAAA=
X-Change-ID: 20261204-a55-mt-e5950b5392ef
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>, 
 Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
 Michal Orzel <michal.orzel@amd.com>, 
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SI2P153CA0015.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::21) To DBBPR04MB7883.eurprd04.prod.outlook.com
 (2603:10a6:10:1e9::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|DU0PR04MB9274:EE_
X-MS-PublicTrafficType: Email
client-request-id: 965a1653-2b2c-47d5-a3a5-df80aec57ac5
request-id: 37abc3fa-9c92-4ef5-4ff8-08df55a0227c
X-MS-Office365-Filtering-Correlation-Id: 37abc3fa-9c92-4ef5-4ff8-08df55a0227c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|19092799006|1800799024|18002099003|10067099003|56012099006|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Z42OLECfroed+VAF+RtXoTn1BBEqPo5AC7vKl/V1CYIvy53SMRdzhLmZMC40bGB8X6T+PjL2V2fVK4tP5n+GSxHYZB//tylrZvuAr244Yjs0cAQkoOvDpTluVATBXYdexom+l1FiGV+GTiyRUInjf5qEhLGSZdQL0iKG7e9Kxtn4HvjWIFmZSHRtrtCbddtPUmi7Pomp1oHXGo2m9Oe0XutC2y2bkoVsh0l1iYcWbGrfNK/A+RO4HjMvGa4rHQIyNHVzR9lzqzCPnkkmcDLkmVdk7NuVDgIgye8CQ7HeRnZ1Td+ZCgTYIE8nw2a/h7gc1179GdkHvKLkiOC6Ku9CFJGTuSe5LVYOURt01oDZTPZf6Lp6lK7cpKt1rFC2yMIuBgYP8sU2f7Y8gDi5BWQic3P0ht07Fg5rppMoBvZJxQ5yMdYajue/cNx+KmSwYfpacIABo7gbZ6ps+PP8oKjGluGYPvh29ORazi1LgzluDrGvh0CVyPukGGw7SPPIhsCdNqbXSNEY9VDEl6UOAp3fF1Cg4FNa02n3Cs4dFIwjGoEPgkWnS8H4+mPeRsZ3wt5Gs/QolF4W6pOc/pUIy4PUE/sCJN1WLwsj9Dbd4MJqrNw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(19092799006)(1800799024)(18002099003)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NjVjT0dQQTJUM1pRcFEzcENDYTVwQzFGK3VqODRpdGIwa21lNEhYYk9aQUdL?=
 =?utf-8?B?ZjlTcXVJMjhTVldNdFBTcTJGK0xSc3BrZ0w5bWhHRjIwamJ6c0pnTHA4UzJH?=
 =?utf-8?B?dk05dk9BQnJRVVpzSTJYQzBHNjUvWjFEb21JdTFUcGNadlpuTzIzTlNkV2RY?=
 =?utf-8?B?K0VkaDNIRXV1K1NVMzdxM01MMXBQL05NYmRXMS9zREtUZ3JFcFNicHUvUTFB?=
 =?utf-8?B?cW1Cc1NSUkZ2WFkvN1NvTnNUUUJ4c3U5eWZ6UXlOTTNnd3hCeVZUQTczSCsz?=
 =?utf-8?B?ZGE5ZWViVUpqTVQ3Yi80TjRuOGRBS1NGVzRpKzE1T2FYQXpDakFralJjaXBC?=
 =?utf-8?B?Yks5MGhPbWhkazhnRlRZRllUTGx4UG1VZml4b2hWRFZyenY1R21TTWI0TXJP?=
 =?utf-8?B?aURXV3NiamJDSjhzL2pvMkxHd3pTamJ2c2J3MWhCSXU3SEd1L0JZaXVOaDFK?=
 =?utf-8?B?OFJGVURBUTVwK1hJVXEyaysvUjc2RThjZi9aM2NuaXhPZjhoU0xZNzdFZjRu?=
 =?utf-8?B?elNoNmQzZVBvNWlENk9JZ2lZZ3EvQjkvQWlVZmlGaDZtbTZidldlNWJNc1U5?=
 =?utf-8?B?bzlPb3dTR0swWm9VVTNpTmpQR2ZTNGxQZjRmVFBSRnk4ODZsSlRVODFXUDJ3?=
 =?utf-8?B?c0tZYW5hQnh6L2F1M21oNUFFQkhicGFMVnlPbW5VM1ZLVUN0VXZQbUw1STZU?=
 =?utf-8?B?ZXR4cVJUZXEvdVZqbDMyWkJtTUFNd2o0U3dPc0NlUkwyZFFXTmVnd0tTNmxQ?=
 =?utf-8?B?cklVSkJ3bUMyNmljN3F1VVZ6emZFWTNVVklFVGFiZStZN3FsYU5FMDhvd3E2?=
 =?utf-8?B?YkJvV1o0V3dqOXNEUTVtVlZqVGcvejVxTlFDYUg1RGlDcXczWnNsdGpMeFdZ?=
 =?utf-8?B?dTE2Yzd3M1pUb2NoalVnellqSUwwNGhiU0tmQzN2c0VkN21RZTFTRUIrY3px?=
 =?utf-8?B?K2J0ZzRCeE9ScUp6dHlDYWNKOWI2TEdVeHBCbnNnZHJSZkd3Z1hzVExhS2Iz?=
 =?utf-8?B?YXBNMFROUTcrUnZsbzEyYWZUem4xeVEyeUUyKzlZS2dySGREdTRraFF0U28w?=
 =?utf-8?B?b0dmYWhxQ0NkQStNZ3VqNUI5NzhxMGtnS3JZLytpMllTYk5wUE1RZjdIa1dZ?=
 =?utf-8?B?MmpxcFdicEhpUlgyZHVDcE16TWZ2N1A0YTZBREZ1eGdWSnYwZHYrbnNsSEZV?=
 =?utf-8?B?c0VIREZkeG0rMGtWSzhlbFhRcmFhSVZDMGdpVHVTOG5TTnZhQXJlenhvRllk?=
 =?utf-8?B?MmtvMXhEUndBV295eVg2eS9XcW8xOEIrcFF1NHRqdGUybm9kc2JhcHQxbUp1?=
 =?utf-8?B?eVBZNHNDbkx0bkg2SzdIZXFCSnVubmlyR2VhUVRXS2lmZFI2eWhVT0tRblVV?=
 =?utf-8?B?T0ZyLzZwb21DbHlBNUFRSlA2T3pTNkFxNXVza1FUcHhUUnJCL204MGhLMUFY?=
 =?utf-8?B?aHNiODR6aHo4UCtwb1cvR3dSWFBzQktBamtGb1B3Y2oyZjhOclU4TFh6VVMw?=
 =?utf-8?B?b05STXhaMkdVZ25KZjBONW5NWmZCamtzSlI1STFCQjdabytHNnpiL21lUnFy?=
 =?utf-8?B?VXFpaWUyRXpELzVnMVBELzN5ajJLRlNUdHorR3pkcnk1OTZ0bHVTK0NyM3Nh?=
 =?utf-8?B?dXpvZHlFbHIwRFMrK3RFMzVsWVUxMnhpOTdmUVhOdGFvSTE0TnRIZTA5Ny96?=
 =?utf-8?B?bEZmcGVVUWp6WmlyVkc0Y0N0Qm5NNEFuZVhkY25ZRkVPMHZRc0RBaCtFTDh4?=
 =?utf-8?B?RktCeGtobk5lZENUWWk3dElicThQcDNDNFdxZmh1Y1ErRG51a2VlY3YyRXlR?=
 =?utf-8?B?RWI1V2VVUFpERjdxM0tGTXo2TTBuSmx6RTVBeTIyWGdUK0crRENoMnIvZkIz?=
 =?utf-8?B?WnJqLzFHNnV3QzdpSldDT2NKbTdPUWM0VURRaXVjU1prVzFTQmR4aTYrM0o2?=
 =?utf-8?B?c2FkQlk5TWRCWjc3UjYyVmRFNWloekJTRlZtQlZ2cW1LenVoWng0bDVYK2wy?=
 =?utf-8?B?b2RFMEgySE5yZ0t3eE8vUFc3c0VpNUJNZmRLbVIybEZsMHE3WDIwTVdoVmNo?=
 =?utf-8?B?bjRoWC9zTUdXbmx0OWk2QmYwRGcvSjIrMnB1cW5zMlpseitPN1lpcFdVWjdZ?=
 =?utf-8?B?alJ1YnJ3Qy9vcnRKREVrdjlsZG0xb3h2V0JiSG9EQmU4RnQvM0lIWDFBbFBQ?=
 =?utf-8?B?dURxaDVCNm5rWUZ3MnB6dGdRRWRHcmV6U0Q2NzkzNEZaR3F0OEFMUUpLTTdh?=
 =?utf-8?B?eE4xMkh0aXJkcUNRcWQxWDd1TDR6NWhDRWxIK2ZKZDFma0M4alJKRElHQ0du?=
 =?utf-8?B?L0REc0tmVE95K2FsMVFUM2RKdSt2VWJQR05GM3hwY2Q5THVWUWhiTTFKM05u?=
 =?utf-8?Q?Fys81jLjNffCS+UCB3kKmxfDk5ud6inOasdF6?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37abc3fa-9c92-4ef5-4ff8-08df55a0227c
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB7883.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:57:17.5411
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N791S2yQW0+F+P9mICSAICHxj5kMU4a6SzQyPE5OCJIyKrHxOlOTGImBSqv04TnxZGqxMZafJwPHEqxu8YxB+s04iQdjLh++K0RwGLZaOnD5EzrCr5zZKViLZUpUh7mn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9274
X-purgate-ID: tlsNG-4011c0/1796785040-5A1DDCFC-073EF730/0/0
X-purgate-type: clean
X-purgate-size: 2631
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Fix the detection by also verifying that at least one CPU has a non-zero
Aff0 affinity level in its cpu_logical_map entry. A non-zero Aff0 is the
only reliable indication that multiple threads share a physical core.
Platforms like Cortex-A55 where all CPUs have Aff0=0 will no longer
trigger the warning.

Reviewed-by: Michal Orzel <michal.orzel@amd.com>
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Changes in v2:
- Add R-b from Michal Orzel
- "verifying" -> "also verifying" in commit message
- Drop redundant variable real_smt
- Minor code style update.
- Link to v1: https://patch.msgid.link/20261204-a55-mt-v1-1-35ccb255cb13@nxp.com
---
 xen/arch/arm/smpboot.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 2fc6c36ca1d3..1abc0490d2bb 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -309,9 +309,25 @@ void __init smp_init_cpus(void)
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
+
+        for_each_possible_cpu(cpu)
+        {
+            if ( MPIDR_AFFINITY_LEVEL(cpu_logical_map(cpu), 0) != 0 )
+            {
+                warning_add("WARNING: MULTITHREADING HAS BEEN DETECTED ON THE PROCESSOR.\n"
+                            "It might impact the security of the system.\n");
+                break;
+            }
+        }
+    }
 }
 
 unsigned int __init smp_get_max_cpus(void)

---
base-commit: a1bb3efd35c2ea04c861f53df602795abb52038a
change-id: 20261204-a55-mt-e5950b5392ef

Best regards,
--  
Peng Fan <peng.fan@nxp.com>


