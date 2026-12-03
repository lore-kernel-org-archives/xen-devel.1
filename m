Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F3A606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=XbEeqGQ1
Received: from list by lists.xenproject.org with outflank-mailman.1512947.1704754 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZDBr-0002eR-PI; Thu, 03 Dec 2026 20:14:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512947.1704754; Thu, 03 Dec 2026 20:14:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZDBr-0002eK-Md; Thu, 03 Dec 2026 20:14:03 +0000
Received: by outflank-mailman (input) for mailman id 1512947;
 Thu, 03 Dec 2026 20:14:02 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xZDBq-0002eE-1E
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 20:14:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZDBp-00G6ci-Dl
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 21:14:01 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b11cd80-2eae-0a2a0a5409dd-0a2a4506dfb8-8
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 21:14:01 +0100
Received: from [52.101.52.43]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b11cd87-195a-0a2a45060019-3465342b87eb-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 21:14:00 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by MW4PR03MB6588.namprd03.prod.outlook.com (2603:10b6:303:12b::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 20:13:56 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 20:13:56 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U5xlt45YeIdOcIQd5gz3/m4kqYYf/OkVT1NDWB15VrJHUagu7dgB6HaIe7qgJfij0t6pM0Z9s8QY4qQoiV9kc522uAK//yAO4MNe+6L58PatgPCQ+f59Qupk/iFzMsIhkAkdE1kb7TsxOLFJJaWhxdh845ePExcLteNufi5tj2odSqSwZ7ckE87ZGOEL34bx09LdMHOdjSMW5/T/eL39Hmtua8DcUlW5ForUXLECVJKp3ik74Ja2OLwx4Q894UBgtKvlUJ5yeGRr9xxvOcxKPKk8uyZX1paoPGzzTYY0zlDqguoT8WN10fxbFOlfL/iZcWGWMIa2YGqbwtoPz8xfBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bdqFMRXgDTRteyQIO3S0RUJPbfrPyeanLbVP/dvBwE8=;
 b=WpPPoQTbal8s//fqSGBgEXK8+HUqCTwGBBaGE9XT1HQH4ER/hoqHHBNmKKUPLqTw5L6acoi6MJSzL4jBWunycvusz9pdl0h2KENMF/OR8DH76CrydE04EMda4v7ekEZ3235WrYkIbBiEz7js7pl/j8oA8GkRwQhJkbm8ee42ezPunQVZhmPjLIvlDTFdz3Qs3VAa4HLDYqYUFZEna7AQhmuCoavCnXOyABVcKOysmCdYNVxUFSXmPbU8EkD3h9i602qAz0utW3/j+xU7Pqj/vkfmKCoc4Tgp0rHSilv2Wo6gWYWzaQkzQRQchyn/f2hNaU4ESY6cADG3xy+vbC6cPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bdqFMRXgDTRteyQIO3S0RUJPbfrPyeanLbVP/dvBwE8=;
 b=XbEeqGQ1rb3b/QIVmoyTnkhPS4wnXilFUKzMooGiWnjGCpt1u4SSQtb1+fmCut6oBdZGAFwo4wSxxcRns6g12jJhGb+iZ7SypB6cM5NYPomDa6f9KyqD5Dfzq+0lupCRc6SQLUGIXn8+YcFqaI5mMyGJ1gaaI0daD3W220EECyY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <3b2326c9-e016-4024-bb31-c3b43949aedb@citrix.com>
Date: Thu, 3 Dec 2026 20:13:52 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>
Subject: Re: Xen 4.22.1: CONFIG_LIVEPATCH=n with CONFIG_XSM=y crash
To: James Dingwall <james-xen@dingwall.me.uk>, xen-devel@lists.xenproject.org
References: <axHLiID9QfpHFKlS@dingwall.me.uk>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <axHLiID9QfpHFKlS@dingwall.me.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR3P191CA0052.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:102:55::27) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|MW4PR03MB6588:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b58370b-18f9-4d42-8db4-08df5179f5a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|5023799004|11063799006|261009223027099003|22082099003|10067099003|260925021911599003|56012099006|260925022911599003|260925021311599003|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261021135927099003|261022105027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	tObnO305TY7xfHEYKVOSsxXzQpHFm3VAxHxjVu2ieKSzk/kgLBMxFv4l5SMS/DouJtcDGNwG4pNL/uUixSWmEBBpcAi8+qbGNt08LxTmpHO/O3WMaePYWbk5uzV7A9wa6MOcRiIl7XTEJcOvlCuoDqX/bViaMmbODOXIWFvxr+zyoSdUce8dqNq1TYjK9q7wHBuQs+ItVSWoMQpyF12dppopX2pun5QmphybEozjlG6t9Y3VUbi3RBoDXSBvlXZHclkIwd/Bt5nYjNSrUqOMmdefxOs/SegrjH1v0mlUw49ofE4XvK8ewE2ENTocJngmfjuqbjldCIvT2Ik3qVkfCKxGrO/TohuKUCw+n47h2iWFvBj4AmKzNhv0Ub+yibtcpRpFsK63ejatQ5GXmcgtm9UGBSsM0GkZjYp35huuKSeFmF8MxWSJvHe8v9H4V6xAaW4PbtlEVMl1L6XucEJmbQ58M/GnrPYt7crYZkyo4I8wHVM0hm+tDIUZB74vAtBl5RcTsQKLbYbXnjQVVQPn9K1k+1LrjImo7kjnvDjpT+o5nxDTy+qfps8uhb+Bn0112mkhmMTrEwU0qRUo72Osw7QS8oLiCERw4xaM0ZCXprvprlN4asz/ZCD0FZkoY8mAWPa5G1tLUEgu/UgXkSFXTlYF28bgLfmWU+fBY7WvnDk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(5023799004)(11063799006)(261009223027099003)(22082099003)(10067099003)(260925021911599003)(56012099006)(260925022911599003)(260925021311599003)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261021135927099003)(261022105027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VHBIVERzaEoyQkczVVRwajllU2ltTWlFNG8zb2loRS95cllNbjhVZXpWZHg1?=
 =?utf-8?B?aTRBZC9RcXJEK1pkWW15dnZpOXlqNVFpcWVDcG0xWXBDUmhqcWkvS3BFdFAr?=
 =?utf-8?B?Qk92ejE5clc3YldjSTI3V3NXNW5yU1R0SC95MEZyUTh5dmNtdVUzbmIrZ0Zp?=
 =?utf-8?B?N3dYWGVISmhpaGVLUzROemdOZlc1a0Rkc2V6RitXVzFBVGxJSGlFWkU1bDFD?=
 =?utf-8?B?OXJHOFNvejB1cWtxb2JJYVd5SEhDY2RJeVM0Tk1DdkpQc2tuajRDVFdiSWJh?=
 =?utf-8?B?TDdrZmk2NHhMS0kyTGtYRTdqUytNTVZ5RzJ6bGN2RHByQzlvYjViNkFTZTds?=
 =?utf-8?B?cm9jRjF4aDJxTjFCR2tKWnZNSlowRmpGQk1tejdUNjN4M3graEkxODJPZ3NN?=
 =?utf-8?B?dzhtMWFadHdVYTRVUDlCZTVKaDlFWTduWm1NajhIV0hYc3FMeDFWWmh4b2Yv?=
 =?utf-8?B?WFp3RDB2QlgwWkhjV2xjdGJvN2pUZ1pxc0FWNk9PUGV3eU5MZmRNbXNiWFJw?=
 =?utf-8?B?aGVsZlU2WWpQQnhCWnk3RnVXY2pCeFExTHdVRDMyRktWbWFXQTN6WUdTdjVt?=
 =?utf-8?B?UUtZbnRWUDg3NHgwQVJCL0EyUmFXV09abmhRT0pjZ2dMbEc5S2VDckd2Tm5h?=
 =?utf-8?B?ZEFYd2tHUnpoK0srSU0rcUxBaXBBNXNBRWlyelJXTDM1cTkzUmJzRjJYb1hV?=
 =?utf-8?B?Y3VhdHRoWVVwMjVBeDRnbXN1elo0WHJ0bUNOYktCY2FVc0R5RjdsME9jQ2xh?=
 =?utf-8?B?eXZLbllra1IyUXJPUVlERS9WdzErQUNTRjQvbFNYZTY5MmVvVmtqQUR2Yzdo?=
 =?utf-8?B?VXdPWDlPOGFESGZrV0gwMXBzaE40TUxZRCtzbG91MGdhVDRUUGxkdmMzRGxT?=
 =?utf-8?B?bkNCUXZtTXZXUXRoY2lrNktmL1kvc0R6ejh5bkJVTDdIQkdzRFpZMXo3eEIv?=
 =?utf-8?B?Z3Nsb0x4bVJ5UmQ3dVZhNFc3dDFxd0FyMmJtOGpyZkhpMHh5cUpHdHBmd0JC?=
 =?utf-8?B?bncwOFN2dWZoNEowc3BXNHhveTFKS0JDdDlBV3NyWUY2dlJnb0RUcXA3K2FL?=
 =?utf-8?B?SUVzdWVtaWVkMkZuNEExQjI1OG5LY2MxZmpJNzR6bFd6UjhkY2I4dXBHVEEz?=
 =?utf-8?B?eStTblVtVWF0TXJuTzU3S3J6aGEvNnREZWFaTS9MYndndG1XdytDZld5NkJ2?=
 =?utf-8?B?WXY2d3pZSTlyOUZOMmYwR1ZndG9TbC9sOVFBSS92TFluVnEvajlhRHAwelFQ?=
 =?utf-8?B?ZGhoVjRFeUdpeVlXeEFHNGxDRGdhWk5HQzNvb0JTb3I2YlFFQjBoUllZSytS?=
 =?utf-8?B?L0RwMVNwUGNHZUU0TEZYdkVmZWFOdUt3SE5iWlh2YU82OVNVS25IaEMvTHVY?=
 =?utf-8?B?aTQ1RkxSdmJhcmNsMTZVVFNWUkJ2WTRwVElKZFZEeS8xaHljSEZRZE1iU1hz?=
 =?utf-8?B?aUZadEROWlc4WktYQUFOWHUvc3dBTjdKN29hNHI4dWJsZFdoMm0rZEpyN2Zh?=
 =?utf-8?B?TVJLUzJvRG9SYXFVNVlqM0xvNGk4Y2E2d2NWVERkVTJwZTBQQkRaOXRiSlI5?=
 =?utf-8?B?MElQTnVldnlQV0NTWFVwdW1IdTN1RkYwZkI2RXBLUTJZRzhuYUhyQjBmd1dv?=
 =?utf-8?B?a3JrYXFvbjZwRTIvaTd5czJYYzY5QWRaVVd5RE14RERJL3JtYkNxWFNIdEZ2?=
 =?utf-8?B?Y0ZHbXd4RDBlaTdJL0l3KzV4WWwrWkNJWEYrRWY1Z2tsYVpVbVBYZG1SNlMy?=
 =?utf-8?B?Qm9sWnpwVFZEcUxDdjd3a1EzOSs1ay9US1Z1clBubzQrdGcwZDl5ODUzMysw?=
 =?utf-8?B?YlRZWDJ2L3JBaUROSmROZFlyZEhzSTczVEs5SWoybzJWQUcxNUx2L21GWE1G?=
 =?utf-8?B?bU9TUi9VcGxqWmU0RVlJM3NOS3ZQdDdBbU1pRmduRXlmRkNuN1dCY2VOcXZR?=
 =?utf-8?B?MjBkcUlaUDRvQUhqQXdUWG9wSjdocUVqSjFsTlkvdzFVTWRUV1JNTGRSSjFk?=
 =?utf-8?B?SHhJQUNIc1gzcXJuMFpVU1MrVGxjS3ZTVXVqMmRBb1k1R2lYQm94UDM5MmlJ?=
 =?utf-8?B?QjdKbldwZ1oxbDRaYTltUGUxZzlTNndxblpacmI5aDJPN1o5OC9XYksxWW1C?=
 =?utf-8?B?cWRCREV3Z21Ec3hoK3loNXJGVDRHejk0ai9hLzcweGlBNVh3TXYxWGtpNFhE?=
 =?utf-8?B?ZnRvNi96MnIzRmo5VkZ5NHNJT3BFeTJKQzVLeWdRYThsUkpNUDZDWHlBMTdS?=
 =?utf-8?B?Q1Qwa0Mza2UycHdyUStDc01kbnAwRXpGSCtpbm9aaUJSZTNrVUZDVVZTSTRW?=
 =?utf-8?B?RFpJM1dtSW95NDczcTJBaWJ1R2hKTW5TQm51QTZ1NDlOaXJhanE5N2VJVFBl?=
 =?utf-8?Q?391bWPFNgSTP6Qv4=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b58370b-18f9-4d42-8db4-08df5179f5a6
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:13:56.5145
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iHOSZ5Oxq3UZV0zVntNC5h+HDmvrFlXlUy+Po9Vgy80OZL+01Y3wNCj9xlvg4ZdZvx04PQ3pSQbq0Bl0X0SQ/G+sTFVTSOGvhGGrtrUv+q0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR03MB6588
X-purgate-ID: tlsNG-16d1c6/1796328841-F72C677B-A939EB23/0/0
X-purgate-type: clean
X-purgate-size: 6954
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 8:05 pm, James Dingwall wrote:
> Hi,
>
> I'm going through the process of updating our Xen build from 4.20.5 to 4.22.1.
> I've maintained the .config from 4.20.5 which had CONFIG_LIVEPATCH=n and
> CONFIG_XSM=y and just updated for the new release with `make -C xen oldconfig`.
> As soon as the dom0 memory is ballooned Xen crashes:
>
> (XEN) [2026-12-03 13:24:40.751] ----[ Xen-4.22.1  x86_64  debug=n  Not tainted ]----
> (XEN) [2026-12-03 13:24:40.751] CPU:    0
> (XEN) [2026-12-03 13:24:40.751] RIP:    e008:[<ffff82d040235649>] do_memory_op+0x829/0x2b5e
> (XEN) [2026-12-03 13:24:40.751] RFLAGS: 0000000000010202   CONTEXT: hypervisor (d0v0)
> (XEN) [2026-12-03 13:24:40.751] rax: 0000000000000001   rbx: ffff831077c6ffff   rcx: 0000000000000001
> (XEN) [2026-12-03 13:24:40.751] rdx: 00000000ffffffff   rsi: ffff831077c6fd78   rdi: 0000000000000000
> (XEN) [2026-12-03 13:24:40.751] rbp: 0000000000000000   rsp: ffff831077c6fbf0   r8:  00000000000000ff
> (XEN) [2026-12-03 13:24:40.751] r9:  0000000000000001   r10: 0000000000000000   r11: 0000000000000000
> (XEN) [2026-12-03 13:24:40.751] r12: ffff83104f8d5000   r13: ffffc90040457dd8   r14: 0000000000000001
> (XEN) [2026-12-03 13:24:40.751] r15: 0000000000000000   cr0: 0000000080050033   cr4: 00000000003526e0
> (XEN) [2026-12-03 13:24:40.751] cr3: 00000009d2423000   cr2: ffff82d040459b40
> (XEN) [2026-12-03 13:24:40.751] fsb: 0000000000000000   gsb: ffff889046c00000   gss: 0000000000000000
> (XEN) [2026-12-03 13:24:40.751] ds: 0000   es: 0000   fs: 0000   gs: 0000   ss: e010   cs: e008
> (XEN) [2026-12-03 13:24:40.751] Xen code around <ffff82d040235649> (do_memory_op+0x829/0x2b5e):
> (XEN) [2026-12-03 13:24:40.751]  01 89 ac 24 8c 01 00 00 <48> 8b 15 f0 44 22 00 c7 84 24 90 01 00 00 00 00
> (XEN) [2026-12-03 13:24:40.751] Xen stack trace from rsp=ffff831077c6fbf0:
> (XEN) [2026-12-03 13:24:40.751]    ffff83104f8d5000 8086000000008086 0000000000000000 0000000000000000
> (XEN) [2026-12-03 13:24:40.751]    0000000000000003 0000000000000000 0000000000000000 8086000000008086
> (XEN) [2026-12-03 13:24:40.751]    0000000000000000 0000000000000000 0000000000000000 0203001a00000000
> (XEN) [2026-12-03 13:24:40.751]    0e00000001480000 ffff82d0402507e4 ffffffff83f508a0 0000000000000200
> (XEN) [2026-12-03 13:24:40.751]    0000000000000000 0000000000007ff0 ffff83104f8ecdf0 ffff83104f8dc080
> (XEN) [2026-12-03 13:24:40.751]    0000000100000007 0000000000000000 0000000000000000 0000000000000000
> (XEN) [2026-12-03 13:24:40.751]    0000000000000003 00000000000000c0 0000000000000000 0000000000000000
> (XEN) [2026-12-03 13:24:40.751]    0000000000000000 ffff82d0405ff058 ffff82d0405ff100 000000000000006f
> (XEN) [2026-12-03 13:24:40.751]    ffff83100000006f ffff82d040600118 0000000000000202 ffff82d0402567bd
> (XEN) [2026-12-03 13:24:40.751]    0000000000000202 aaaaaaaaaaaaaaaa ffff83104f8c1000 0000000000000000
> (XEN) [2026-12-03 13:24:40.751]    0000000000000206 ffff82d040350cb3 0000000000000000 0000000000000003
> (XEN) [2026-12-03 13:24:40.751]    0000000000000003 0000000000000006 ffff83104f8d5000 ffffffff83f508a0
> (XEN) [2026-12-03 13:24:40.751]    0000000000000200 0000000000000000 ffff831077c6fd8c 00000cfb4f8afe20
> (XEN) [2026-12-03 13:24:40.751]    ffffffff00000000 0000000000000001 0000000000000001 ffff83104f8d5000
> (XEN) [2026-12-03 13:24:40.751]    ffff83104f8c7000 0000000000000206 0000000000000000 0000000000000000
> (XEN) [2026-12-03 13:24:40.751]    0000000000000001 ffff83104f8d5000 ffff83104f8c7000 ffff889046c1fad0
> (XEN) [2026-12-03 13:24:40.751]    0000000000000000 ffff83104f8d5000 ffff82d040347b25 0000000000000000
> (XEN) [2026-12-03 13:24:40.751]    ffff831077c6fe48 0000000100007ff0 ffff82d04021ffcc ffff830043fbc070
> (XEN) [2026-12-03 13:24:40.751]    ffff82e000000000 0000000000000000 ffff888100000000 0000000000000006
> (XEN) [2026-12-03 13:24:40.751]    00000000009d2423 0000000000000000 ffff831077c6ff08 000000000000000c
> (XEN) [2026-12-03 13:24:40.751] Xen call trace:
> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d040235649>] R do_memory_op+0x829/0x2b5e
> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d0402507e4>] S common/sched/credit2.c#runq_tickle+0x304/0x651
> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d0402567bd>] S vcpu_wake+0x13d/0x224
> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d040350cb3>] S send_IPI_mask+0xc3/0x20b
> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d040347b25>] S do_mmuext_op+0xda5/0x14eb
> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d04021ffcc>] S do_event_channel_op+0x1cc/0x112a
> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d04031d0fa>] S pv_hypercall+0x50a/0x563
> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d04020142d>] S lstar_enter+0x13d/0x142
> (XEN) [2026-12-03 13:24:40.751]
> (XEN) [2026-12-03 13:24:40.751] Pagetable walk from ffff82d040459b40:
> (XEN) [2026-12-03 13:24:40.751]  L4[0x105] = 000000006fcb1063 ffffffffffffffff
> (XEN) [2026-12-03 13:24:40.751]  L3[0x141] = 000000006fcae063 ffffffffffffffff
> (XEN) [2026-12-03 13:24:40.751]  L2[0x002] = 0000001077c79063 ffffffffffffffff
> (XEN) [2026-12-03 13:24:40.751]  L1[0x059] = 0000000000000000 ffffffffffffffff
> (XEN) [2026-12-03 13:24:41.162]
> (XEN) [2026-12-03 13:24:41.165] ****************************************
> (XEN) [2026-12-03 13:24:41.172] Panic on CPU 0:
> (XEN) [2026-12-03 13:24:41.176] FATAL PAGE FAULT
> (XEN) [2026-12-03 13:24:41.180] [error_code=0000]
> (XEN) [2026-12-03 13:24:41.185] Faulting linear address: ffff82d040459b40
> (XEN) [2026-12-03 13:24:41.191] ****************************************
> (XEN) [2026-12-03 13:24:41.198]
> (XEN) [2026-12-03 13:24:41.201] Reboot in five seconds...
> (XEN) [2026-12-03 13:24:46.206] Resetting with ACPI MEMORY or I/O RESET_REG.
>
> Google AI suggested that the xsm_ops structure was being freed and that
> toggling the LIVEPATCH .config option would prevent the crash, which it does.
> I don't know if this dependency between the config options needs to be
> expressed to avoid an invalid .config combination or whether a different
> change is needed to allow XSM to remain independent of LIVEPATCH.
>
> Trying to summarise the complete exchange if LIVEPATCH=n then xsm_ops is
> in .init.data and gets unmapped after boot.  With LIVEPATCH=y xsm_ops is
> in .data.ro_after_init.  These are details that don't mean much to me so
> it is possible I have misunderstood.
>
> I am building a patched tree but I don't believe there are changes which
> would cause this.

Hmm.

We should have de-virtualised all XSM function pointers by this point,
and shouldn't have any remaining references to the xsm_ops structure. 
This is both a speculative execution hardening, and performance improvement.

Can you run addr2line and identify ffff82d040235649 more precisely?

Can you provide the full .config before and after, and the full xl dmesg
please?

Thanks,

~Andrew

