Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A69B606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=ab7QxKgH
Received: from list by lists.xenproject.org with outflank-mailman.1514027.1705369 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQPs-0005yx-MR; Fri, 04 Dec 2026 10:21:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514027.1705369; Fri, 04 Dec 2026 10:21:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQPs-0005yq-Jo; Fri, 04 Dec 2026 10:21:24 +0000
Received: by outflank-mailman (input) for mailman id 1514027;
 Fri, 04 Dec 2026 10:21:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xZQPr-0005ye-Hc
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 10:21:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZQPq-007QzM-Mr
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:21:22 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b12941f-8faa-0a2a0a5109dd-0a2a450595f6-10
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:21:22 +0100
Received: from [52.101.85.11]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b129420-4cb1-0a2a45050019-3465550ba8b1-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:21:22 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by PH0PR03MB998674.namprd03.prod.outlook.com (2603:10b6:510:11b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 10:21:15 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:21:15 +0000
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
 b=fJen2rV7UQ6Y4tWINByv6k4mlHxLtyk84eKF6238CWnCeRfcVcz7EdIa5FB9QyXuvTmBfg6b6aN4TKftWy/W2QGE5/m5mZ89xyKu0EGDFfraqkmi8mZoUFchafYYs0HPPWmA5SAk9Ww3lu8/U7XGXRGzPoFpOulpd1lwEbT413GeZ9ZF4w5D/t0yi6MDBi+0dmFOg4ZHichmZqTL3Ty5lhXPCxxAAzKWWHGtpXuP1lfxDA46MMuFffGCnlMjNRGdjsuGu4Sj5/rts47TCeYOOyDD/6FW7ox+DeLp5Jj29n8XeAcZgp83bqbpmTQmv08QDH4yiBiwl9JkBj6+cCoawg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WQ9Onw/Xe0lrgNP6UGJeYRmXNLLfUUU/FxB8r+5Q+eE=;
 b=oyZwbTw79G66Z4fCWXogb7P7KCldU9/z2A8ke2p0vlcXgqxo6y8bwT0zLaNHlJji+Usw+Ng46C17PXQS2pAyMFkv7rP2gDZgwKiD+nXYjGWc66xyZYWLVq1h9NLrBDcoIVZVbs25YkN1y7c4SMbepLBKUKqTQQq0oZHpZf5pOXM7Pr6MPEp4yqXWIU2zVSctBJb1DVXO6OcU3gKqhr15J+ugn8BrmtfsN00+oy7cIgiR9azvFfDPMcU/M6ugOz9DCoumutV+e6MJQhLAa16KBG430cWr+3pZ7nf+OJwpdBvkY2dHgdGzo+Z5HdGdKN6frpPrrfLYx+JOPLIskhuMkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WQ9Onw/Xe0lrgNP6UGJeYRmXNLLfUUU/FxB8r+5Q+eE=;
 b=ab7QxKgHcJvAxZyZogT5XYKegYbiAE84AhH14z71dbih4DA/PQhVqog8g/hqIXJK1VW/MrbN7vAPrb9EpmD1GY4XiVtMHt6IF8U2KKfRMfnjPflYTLHdGZOVrJR41dDsdQjUR/anUCy6AHYyTUzyVza20n3keT/7rPjdCalQacM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <1deb05d8-0fea-4bc2-b5c4-d4df7c030b73@citrix.com>
Date: Fri, 4 Dec 2026 10:21:12 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>
Subject: Re: RISC-V bugs from scanning
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 xen-devel@lists.xenproject.org
References: <fcc19409-9a60-4ff9-b420-c90f3c117508@citrix.com>
 <1796379238.8631fc262581453bbf619ec5b2062170.1a2408bdf9b0003875@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1796379238.8631fc262581453bbf619ec5b2062170.1a2408bdf9b0003875@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0168.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36f::16) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|PH0PR03MB998674:EE_
X-MS-Office365-Filtering-Correlation-Id: f323cbcf-c941-4726-ceb8-08df51f05423
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|4143699003|11063799006|18002099003|22082099003|261026121527099003|10067099003|56012099006|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	mUyILWtNfyC+UNWbO8jDqm0QNng+O3oXgl0VzlcTfYEYtnFP3uDYjttAZNlW2KP5CE3vGsGgDzx4UsRH4lvh1ygehmrXdMhSohIsgJpAwR8dceCnROlENbGHpCv515/xN2gZkpDT91sZyIwTcHNMl+sRRK0dm6GUpEaE6Q/mzrZnrpSo8P50zPqWLF+qz2N81JdHMbBw9Z3zKNzdZTVqK/QmSluGjjAKDuQWcT11RfaH+lcM+Eh5elxAYZ7wDGBUBtWfPSOv7yimkvYfuCZRTF6RJDVj5S0OdpzhjLVG4xDaCx3RXxgyixemW4yyCutS+slSbYfANF/9M7e4XhM3i62IYtM6X5XAKtzofWTHkXxwLwr5Cq9kixwrmtY09TH7S14MR+t+cY4AybS9a3Xzpc1oLUHo0IKI0uthpwP9rVZeYJX4MqcT3bHH0mKBGOYXBXl229oXbFr5Y/Utyr5ndwM+4vOah14CX8H3bGp7PLdBxNo6WwaWnxb9b0JA2oL+JRy4+E1yEEMpVixAXAWtClwQw8mwJA/sEhAnR5ktDCgzRS7zSM6t3tB+ZAML9oss30Vd4mcJV+YDzobJ0r+jTyNdCqlFekaHt8Ihv/T739yiorvY3KOe2wwWxz5oTjgs
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(261026121527099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VXA5d1htVlZKYVFJRHk4YmlxTzlRTmFYVFN0cnQzYk9QSk9tY05jRzB1NDUy?=
 =?utf-8?B?em82ZmNTTjUyMVBmMFF6MnZicW5IenpvSXVuUGU5TVlmQnpqN0RSNjAvQU1H?=
 =?utf-8?B?WlBtaCtKZ3pKb0YvQWVadW1XVUo5VElYWmdLZ0wzbjVqRUFmTnpFTG1CRmNO?=
 =?utf-8?B?UkNyM3VPaFhyNDdabUY0c2tQY0NKd2lESkR1dVl5TEZVa29DKy94Q3h4aWlk?=
 =?utf-8?B?ckhwRmM4L3ZFZWEyMi8zVjdJZDJDNlZxQ1k1R0tvQm5rWWVMQlFlVjJ4dG5z?=
 =?utf-8?B?OFZWN0x1U09FUVMrWFo5TW9tYW9XR0RpMjZmN2VrbFhJTFJYMFcvNFgvOENM?=
 =?utf-8?B?ZlZqWTBGUXNFMXBGMHg0TDZXbXRrZVQyMzZRWXdoK2N5Q1lCaCt4N2xqT2py?=
 =?utf-8?B?dm40WjFpRGF5WWc1cXBUbm51b3A1WUFvTGJFdFJpREhGelFUT1dzenBxV3Jp?=
 =?utf-8?B?WTFkV1ZXaWN0TERPWHJ1bDhjTFlrQm9nM3hWTFJyVEM4WWJVbUtlOEZVWEZk?=
 =?utf-8?B?dHE5NVcvcWhPZ1lTQ2NsNTFvTmpkMnNnVHhiSCs3WVlrUkk1NHNQTWVGZjdX?=
 =?utf-8?B?MHJmek5PN1dMZStPQjlXMHk2QlBJLzl5RFpSWFZocmdDbEdIOU9HV3RJQjdI?=
 =?utf-8?B?alVQd2VkWG1QMkpRVGlTREs3VmlMRE5HeDVHbHFYMG0zSnJNWmtTQ2Jid1ZC?=
 =?utf-8?B?OEhYd2F3cWY0YXlJSHgrQmhuVTJlMGw5Ly9jMk9HQVI4RGc5dDMrYnk0Umxh?=
 =?utf-8?B?cGVPdlpYQWxHNE5sNVdjQ0EyUlRtZ1JiN1MxazNUbHpiV0IwMDd3Yi8rb3BR?=
 =?utf-8?B?OGZtN2YvQUFvRXkySzhMSEhaelU4NGs4eHk4MThFaUJRMTV5T21ONTJsSDZV?=
 =?utf-8?B?ZUpiMUtVNGZqdWgvd1lNK3ZacUNnYkNzREF0Y0tEcmo3WmlMZWZwRnBDem1V?=
 =?utf-8?B?TFpDSng4elVHTTZLK25XWE1CTm82cUN6YWc3cmJmYjlXbEFRQ2Q2dUdRMi93?=
 =?utf-8?B?YlhPNG16SnIzSGswMXN6QWc5WXhZTTdhNjhNc3VUSnovTUN6N1dxcVhnQ3Fz?=
 =?utf-8?B?eGw3enFiZjdMVTA3VERrTHp4a3k5VVpqYmNNWWJaZStzSlc2REhuV2hHc010?=
 =?utf-8?B?MXJVV3FCMkdhQnlnZ09ZZ0dCSlFDTmZQQUxPN3RqWmw1VW82U05uWXNUanht?=
 =?utf-8?B?S1hpaEgyWUhaL2tvcUt5RCswZWxQL1pQeTlGd20wOTRFTWtlbDRUMXp3aU9C?=
 =?utf-8?B?ZWg2ZE1Cek9UaGNxejhpSjhNK1N1NlpWbDdKN0RZbGlwNjZ4R1ZBVFc1R2tx?=
 =?utf-8?B?VWZtNG10QTFCaENjNklGdVIybGFrWXVRSXMvbUFuMFlZSENPLzRxTDN2SXdZ?=
 =?utf-8?B?T2NWRFZQQUQrUUx4WXhvQnBteEtPYWt2eUxBcG1zUmwzd0UvTHdXNkJkSk1Y?=
 =?utf-8?B?d1ZoRGtFdVJTaFNZZWZTT2NldEwwNnlRMmllRHVYS0gyMk9YTlgzUFNPUUli?=
 =?utf-8?B?enNKYWd3WFNpcGFVaHpFT1dHR1ZXT3dJeDUyL3hMZk94Vzk1U3BTc0xjVVZZ?=
 =?utf-8?B?dnlqTFJLdXhKeXZ2VjVNS2svSnpSSFIra3c0RDNjdU01V2xvbkpQTk90K3M0?=
 =?utf-8?B?UnJPLzU5V1BWNHJWODZ6VDRtZUlxYmZhanpnVE9sdzg1YXExTDB0V1d1cE5C?=
 =?utf-8?B?K0hjaHRnZ1ZHR2hacVk2djVPRnBOZFM5WGJNNHRTbXVPRmFnY2E3NFRuZDFH?=
 =?utf-8?B?OEhRZUNEQ3lKbHNNQmNSZjcrL0lKc0VXYjFjUGNGMXVtRWFNb0h2QVVnSW5P?=
 =?utf-8?B?dUZaQ1QyY3ZKR1RGaTIzK21uaWJzdUtCWnh2MCtKSU1tL2srS2tUN0lRN3pG?=
 =?utf-8?B?QUN5V0RyT1h3alFQaEVDZkxWUnBVVjg5Q0tKRm9wVW81Qmc0ZXdtcDcvNEth?=
 =?utf-8?B?eU1kKzNHTWhPdzh5VVJteHkvbEsreTlTOHAxeE0xOUsxeVNVZDhtb3MwaEp5?=
 =?utf-8?B?cW1TbG1ZcVo5OU5VMjVVNkxlMlZzem5CakdMcHB1UEFGaWpVVnFhODZVdG9y?=
 =?utf-8?B?enI2dXZkalErVjMrYzVuM21GUUJLaXF5alBPR1M4cEljRGE3Rk9TemkzZEtY?=
 =?utf-8?B?Yll1V04xRHdCWlpUeU9QaTloWSt2ckxTVHdmcFIxSXpNeXZpTk5RdzhXemxS?=
 =?utf-8?B?d0dqNng0MEdBd2NtZzlpeFlUdEo4UGVzbVQ0Ukd3dG11U3pIQndPa090SzIy?=
 =?utf-8?B?a3Npd0tXVnlxcExMNWFOWFBlcXJPRWJUMkhFTW5nR1pGOE55L0dINnVlejhZ?=
 =?utf-8?B?ZDkrdm8zNzdPbTJZVjB3T2txTkFpeDVsNkFUbUx2aE02Y0lHUDUzalhuWk9R?=
 =?utf-8?Q?Nt64szJ1LNHAUJLA=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f323cbcf-c941-4726-ceb8-08df51f05423
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:21:15.6400
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fN1GwwTYV6tgY6kB9CfseMpDIoycca6CXDAcBTKeq/fkMWrV96avk1ylSVCmIdmJp+WAh84Vr+6axp/VB+NXUWg51957oA1Y2NrzSE2cYGA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB998674
X-purgate-ID: tlsNG-c201ff/1796379682-736BD2A1-3511AD4B/0/0
X-purgate-type: clean
X-purgate-size: 2005
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04/12/2026 10:13 am, Baptiste Le Duc wrote:
> Hi,
>
> Thanks for the reports. I created according public issues on our gitlab
> olkur/xen:
>
> 1. cpu_khz becomes 0 for a timebase-frequency below 500Hz (medium)
>    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/67
> 2. IMSIC device tree properties allow undefined shifts
>    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/68
> 3. IMSIC MMIO regset validation is looser than the former exact-size
> check
>    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/69
> 4. p2m_set_type() swallows a failed metadata page allocation
>    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/70
> 5. paging_ret_to_domheap() returns success when the pool is too small
>    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/71
> 6. total_pages counts only the free pages of the P2M pool
>    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/72
> 7. hartid_to_cpuid() matches pcpu_info[] entries never set
>    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/73
> 8. APLIC source number check off by one, source 0 not rejected
>    https://gitlab.com/xen-project/people/olkur/xen/-/work_items/74
>
> They all carry the SECURITY label, so the batch can be found here:
> https://gitlab.com/xen-project/people/olkur/xen/-/issues/?label_name%5B%5D=%F0%9F%97%82%EF%B8%8FSECURITY
>
>
> Anyone can pick one up: assign yourself, then open the fix MR with a
> Fixes: trailer and link the issue from the MR sidebar.

To be clear, these were found by scanning the security team did.  None
of them are security issues, because RISC-V is still in development,
which is why they're fine to be out in public.

As they're suspected bugs in staging today, if fixes appear, they should
be at the top the upstreaming priority list.

If it were me, I'd use an "UPSTREAM" label or similar.  I think it's a
better fit in this case.

~Andrew

