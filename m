Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12EC606A336
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Iq8Pixme
Received: from list by lists.xenproject.org with outflank-mailman.1514145.1705441 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZRGR-0000nT-7O; Fri, 04 Dec 2026 11:15:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514145.1705441; Fri, 04 Dec 2026 11:15:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZRGR-0000nM-4I; Fri, 04 Dec 2026 11:15:43 +0000
Received: by outflank-mailman (input) for mailman id 1514145;
 Fri, 04 Dec 2026 11:15:42 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xZRGP-0000nF-Si
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:15:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZRGP-000VUl-8C
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 12:15:41 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b12a0d7-2eae-0a2a0a5409dd-0a2a4509aa24-24
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 12:15:41 +0100
Received: from [40.107.130.88]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b12a0dc-be1a-0a2a45090019-286b82581a81-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 12:15:41 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by GV1PR03MB10940.eurprd03.prod.outlook.com (2603:10a6:150:212::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 11:15:37 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 11:15:37 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V1+YOJQotuBmkZQSmNUHCnKxbtvQPy/z8izP4uLKEChGyruIuePgCAQX99EEysjcHicd6OAynglarkGP+w+AIA7YcNBoT93bp4xyUVhF+mZ+eeXxHoU3Qov3RW14F+cGvDH6l0FR6RmtPgVd+vdDPMuDGag5rDikBKFtYK+tPIBMnTov+C+38Dr5eV4hlKhb1pZsG7h9s7/ntSZpnYgmxn1rFDj3bib62sA5X1lkwM5g8+iXdDwgnJhg36EDXOLF6NXZQc4Ei8kFmkiEyMGaKeGfNUTJqEbdcWZw0zCj7O/VBMm6xoBUGpkWqeWrUbGa5nlUeLw16Z4kM2Ryhx1yMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IZn8hOy5num3kpnoe5Ai+3ut91Bdf74JG6KkrWvPYpk=;
 b=T4HFUonsTFhgMYzQN8ln8YwWeMWFp4721reAkLUzT8X354fB6WrQzxkUMWXJz3Du7JzTKbz+wSMHt7LHoNhHpdAsnrJpj0J2VYoN+ihN5eyZEooxMqwNwHepI6UVnDvpKaLsoY7HjLDrvAn1Hd65uja15Ud8jkzGKnq/7x76XA9zmUQuW0oI6WKOq90oQSSNkVbXzi7e4lhO9QLEz0xR+ctW/yvw0Mq4+h7uXihnSomBgGyTwANlgwMRTiW7Suo11xqtnRfiGhEgMZTQjNXLNxJO21Ccy0OaYPh9m/ZJ+pT/cwXXUMZVPOuzctWuY/y6G3T1UcfgBTqkyrL3mF6ZFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IZn8hOy5num3kpnoe5Ai+3ut91Bdf74JG6KkrWvPYpk=;
 b=Iq8PixmeX78SOsi/CKvxCFunJpKl0RQMliLLhsyS0q1R79RX1PnTfKRNpm+x60+eIW5SNBlU0VCN1n2zsMRiULkl+e2b0zWtuM6kKIk2AwESSgf4yP5FBxYuVMp8Q4JA31VKS0GjveOyTbNuHrGuIj8GSy/lutvDBy0ChWCzvP5sSUM8+8PM8CUGbds69IxhdEj38984TkMVWInqxa48QuaL46swhxytO1IyeZWaPEN+h9ihhyUBMqeEih19LSBCYuZbFY7pGzbgr4yAmsSlJM5fc/8S0yWkqD1v+FYpBlFBmxWkhjBB4rEzF4r7HhGjqMemcVb/z1vQ767zlKIcag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <6717bd19-ffb6-4cb8-802a-c90bed0089f3@epam.com>
Date: Fri, 4 Dec 2026 13:15:35 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] misra: deviate MISRA C Rule 18.3 for is_kernel*()
 macros
To: Nicola Vetrini <nicola.vetrini@bugseng.com>
Cc: xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <9a5e6e8a05ff6f0d5975ca71f25e6311cd092044.1796372428.git.dmytro_prokopchuk1@epam.com>
 <742eb6fe2f24abc084b97e163ffcc66e@bugseng.com>
Content-Language: en-US
From: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
In-Reply-To: <742eb6fe2f24abc084b97e163ffcc66e@bugseng.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA1PEPF00005B98.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::62d) To AM9PR03MB7526.eurprd03.prod.outlook.com
 (2603:10a6:20b:3de::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM9PR03MB7526:EE_|GV1PR03MB10940:EE_
X-MS-Office365-Filtering-Correlation-Id: 00513d2a-cb5a-4b4d-2ba0-08df51f7ec68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261028144727099003|261022115727099003|261022075727099003|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	ZEjC8D0lGAFzSbjsUbA1RDbbf4xjsm/l3IdWSksS4B5pRTMw88nEorI3ilPsiC2zSaJYloI8wkeuSKIA3SyXSq0z1/a484WysZhI+jOzWB7QVQDbScvyyy11S61C4aDKvhXktPqZB2fxdGutHTNTL+3B4Os61LzhDK0UMNl0/0N2u9LtIAyHfbOFzHpL6KEvhikAOdcSAmI9egirFYT1pvE2hIhYvyOAHlTvd00nflXYppBLaH+M3JUmryVXkF2CUs2hWv4ZrbI88jut4mhokrhvF3lRK9k2b5aRQ3mKRhNMvfSiwUN1o6L6Xba7PlbTHO7GbYXNDvLWG0l1x8K4ZkGpPsKO0wH+kdjzCdLfzYmGELLFSb6Pt+zHLDQ8j500v5yoR3DbCzOGLW5S0uWYq35zaxE2SFI2cQMDvCNYggJy8EKsEDtt0J2XZ1+SXDlpkba33RNCrFHiJDToURcgixEEKI7itUdq6AO0TIFdjtEYbW4ODjy1ll/S+cD0ZhILP+hZMaGJtUjKS7edC1VCfY4iOOAzD2yuOwn1IEahJL9XIkjK2wAHc8uB6QU74VXmrc3zEDZd+8Tq0S5aHzzwsMq4icYXIZtl9g6MUh91yxmplv5MmXhgfjwDfrXlYIM/PateqHCAsJWh8pTb+B8MPdBhOyOV12GnvtnEUxqoABA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM9PR03MB7526.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261022115727099003)(261022075727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021135927099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZHVDd3pjeFo4cVA0SkRjZ2lEczFRR2pHL0xYbldIOW5uNE41OE1vU1EyS1Az?=
 =?utf-8?B?aVNLZThqQmNnU3lSRWVOZEh1UUlpenhxeTJzVGpDaHhQQ1NPaGlnaWZOMzU1?=
 =?utf-8?B?dU9wWGRmMUtZOTQ2eGNEZzFQVmNDenhyQ21Ib3lpNDNnSUk4YXZ2QzMxN2Fp?=
 =?utf-8?B?VTZ5OVpITExGV1Y2cUR3Z2lxYVNaSkdxeGE0OXd3dlJxZWdCM0dVSW5rNHlk?=
 =?utf-8?B?TFNlMThIaUN6SVNlNlRIK1h4dnVsQmltaCtuc2loK01MSENuc1dMNjVuc2V6?=
 =?utf-8?B?MDJlWmFZZW8yWGlDUEVtdzRQWmMvUG83Vk0vUHJieElSSWYxbWZPblcrbTVu?=
 =?utf-8?B?MGo1K0tGTEp3YkhUNldGaUhPdGNpT1lQRlJzbXdYcVBhNFBncXVGQkhWcEp5?=
 =?utf-8?B?ODk4MERObnU5VnRCSkVUaFhYTEREWi9VQXNDb0swbHovTUptLzNTMFJHNngx?=
 =?utf-8?B?NER6aW5ValdiRkROcU1hVW5PVkdwckxGM2Y4dlpTNHdFdG12RWFEQldKc1lj?=
 =?utf-8?B?UVN2aU95UlNNR1dqSEV2V3hDNTM3b3cyYnpPRGttdkpPdTJ3MldJaFE0SXI4?=
 =?utf-8?B?N2EyVER4QW13ZkJZQXpLc1VwdW52Zy9nUkw0MkZ0QUNRQURqbnNiNVJRek1O?=
 =?utf-8?B?OTBVNG1WWDZIVHd1eUdOR1c4U09ncHVnekoyN1NXa1Y3U3ZWQzJnVC85UkIr?=
 =?utf-8?B?SmQ0RHF0bjJ2cVp2eDMrWmhwbE81dFgyT0wrR2MzQ3R3dkFRandDdG5wNmx2?=
 =?utf-8?B?YmNNSzhhSXFWeWxmSHZmRVlLTjBDcTlZMXdMbXQyWWgyTW1pTU80cWlaMWRZ?=
 =?utf-8?B?L3RxcmZtMUFWdnhvK1ZxMS82VEE1YnlOMkVFTXRBSTJ3U2JqakwyT1hsTStW?=
 =?utf-8?B?SHBzWFNYMWtCNkhSZlJDU1cvWmhpcWdvdWtYQWN0d3laVVRqZ3RiT21UQ2N0?=
 =?utf-8?B?dmxySlp6c0pQQ3NBc09hMStocjNJQTFPSGpKc2RyaXRGSFBNRUY5Qzg1S3o0?=
 =?utf-8?B?NzNDT0x6cFBhS2NVVHBFRnhYS1ZVL2VpMW5NSEoxZTl3a3RVL2JsbHVnNU1W?=
 =?utf-8?B?YUo5Rm9DVUxXL2J2N1RwL2pwU0xBdjhmdHJubzdQRVNIc2pKZWpWTXArNTJ5?=
 =?utf-8?B?RjRNTjRUcE5sRUdIRXRaTmVTeXptVVBCSTRBVU0zZE4vWmFHa2Rielc4djFo?=
 =?utf-8?B?L015WFAxOERFN1hTRVlzajRmTEh4MWhmVmthMzIyazZaVEc5WUhIN29qdnlq?=
 =?utf-8?B?TEJqWlhTOEo5QitjRHZCRE92QnIyUVNvYkVWOXhKV2VyOTNYdEh3UDhESDcr?=
 =?utf-8?B?NkMzdlp3UGVsZ21ZQ0hJeGJ0OWtCV3hndGlvSjRGQjdnU2Y4SFl0Q2ZQTzFw?=
 =?utf-8?B?QjBab1V4UXo0MkdzOWJSMmUwNkpXSEZZQzlBRndoNS84U1JxN0NlT1NjdEd1?=
 =?utf-8?B?c0V3S0w2TWhtWThQYUhORjBvbjlIWTVoQkMyeWFEVytGY2R1bmhMc1czNi93?=
 =?utf-8?B?VkNZK2hOck5OclNQQjJDMStYdTRza29vUGROVnlkNi9EeHk3cksrZTZXYVho?=
 =?utf-8?B?MFF3RkR1Wk5WbVk2SzQ5Y2pVR0hCSnRoWGx4WG1GOGFxZWtBY3gyWHlROXk5?=
 =?utf-8?B?TVBLdkZMaFVMaklyMUZNZlZHb21UV2JDa2cveXk1dU1kcTFBbk9HeEZPOFdL?=
 =?utf-8?B?RE5zNHB1ZUtYUG13Zll0ZFYvNHd0bysrZDFzOThIRnpGZ2p6VUx6R2lXMzAv?=
 =?utf-8?B?RklBcVF0WllLbVB0SzJNYkRLVTJMSzV4WnhUQVQyZ2Nyakh0Y2czZk9QWHZh?=
 =?utf-8?B?UVpvV2IyWFhaQ3puN0dnWEwwQVJmSGlUa1gwV0JGdFRVbVVqVFdBUXBIcUY2?=
 =?utf-8?B?Qkg1eFZuK3NDSTU3R2wwUzNEVHNuK2d4eTVSd0xjelRGb1kwVGxPQXFrM0Zk?=
 =?utf-8?B?cmdOT0svUEYwYks1WU5tZnlrOC9LeHNlN0Q0RC9WWGJCaDdKT2hCb3NEaDcr?=
 =?utf-8?B?WG9YV2tUVFVuRDFkbW1qYmQ0Zi9TSW95RDd2SkRvMnVIeElTdVY1QjZQVllZ?=
 =?utf-8?B?SkgxNTRJTzRBQzZPZ2t4NXJSQW41SWM1bVJFSllBM0dWbkRhVm9pQWpKVVhr?=
 =?utf-8?B?bWxmUUFSY3lROFg5bktxYXJvekhtam80YjgrYndIM3V2eTRFWXlDNURCWVln?=
 =?utf-8?B?SUpNK0VwdmQ5cytNcE1BWmRGNUtET0dmNGNUNUplSEs1U3FOcC8zeU9Ld0Fn?=
 =?utf-8?B?N2x4NTkrUE9FVi9oeVN5L2k1eXhITStCNXlFdU1ORGp3N2dDUHBDQUJjN3Fu?=
 =?utf-8?B?ZGFSMVIrUG14VGhMZC9HL3cvYnJUVkFJNEp0U1dwNDRmckFFRlRkbDg1Q2pt?=
 =?utf-8?Q?y/kabc+Y8M6KmgoI=3D?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00513d2a-cb5a-4b4d-2ba0-08df51f7ec68
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:15:37.6875
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XhfxjawUJVsnCxb0MF33FRNss6XCzTjVTarDts2HK8e2kS0nH0gZYlLl1YSG5BmR2P/MqlT6kvuh39axndQ9osgmI1NKaCdRWh+iNVAQ4wA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR03MB10940
X-purgate-ID: tlsNG-bad1c0/1796382941-FDC6D034-2BC6F91B/0/0
X-purgate-type: clean
X-purgate-size: 1939
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 11:24, Nicola Vetrini wrote:
> On 2026-12-04 09:44, Dmytro Prokopchuk1 wrote:
>> MISRA C Rule 18.3 states: "The relational operators >, >=, < and <= shall
>> not be applied to objects of pointer type except where they point into
>> the same object".
>>
>> The is_kernel(), is_kernel_text(), is_kernel_rodata() and
>> is_kernel_inittext() macros check whether an arbitrary address lies
>> within a section of the Xen image by comparing it against linker-defined
>> section boundaries. A pointer outside the section is a legitimate input
>> for them and simply yields false, hence such comparisons are safe.
>>
> 
> Why would this matter? The standard only guarantees defined behavior if 
> you compare pointers inside the same array, no matter that the compiler 
> doesn't take advantage of it (probably due to the cast on p). To me, it 
> looks like a more reasonable approach would be to do the comparison in 
> unsigned long and then rely on the assumption that no information is 
> lost in the char* -> unsigned long conversion.

Looks like Xen has this deviation established already:

-doc_begin="Conversions from and to integral types are safe, in the 
assumption that the target type has enough bits to store the value.
See also Section \"4.7 Arrays and Pointers\" of \"GCC_MANUAL\""
-config=MC3A2.R11.6,casts+={safe, ...

> 
> e.g.
> 
> extern char _stext[], _etext[];
> #define is_kernel_text(p) ({                    \
>      unsigned long __p = (unsigned long)(p);     \
>      (__p >= (unsigned long)_stext) && (__p < (unsigned long)_etext); 
>       \
> })
> 
> in this way you avoid the violation at the root.

And we can update macros without new violations.
And all four macros should be updated: is_kernel, is_kernel_text, 
is_kernel_rodata, is_kernel_inittext, to be aligned.

Well, let's wait someone else review.

BR, Dmytro.

