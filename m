Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DCC606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 17:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=deVPGzFU
Received: from list by lists.xenproject.org with outflank-mailman.1542199.1718681 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeyM0-00071c-9B; Sat, 19 Dec 2026 17:36:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1542199.1718681; Sat, 19 Dec 2026 17:36:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeyM0-00071R-4k; Sat, 19 Dec 2026 17:36:20 +0000
Received: by outflank-mailman (input) for mailman id 1542199;
 Sat, 19 Dec 2026 17:36:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xeyLz-00071J-AE
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 17:36:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeyLy-00G0HJ-67
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 18:36:18 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b26c03c-bab6-0a2a0a5309dd-0a2a4501bc12-26
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 18:36:18 +0100
Received: from [52.101.65.109]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b26c091-5bcc-0a2a45010019-3465416daf7b-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 18:36:17 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by AMBPR03MB11568.eurprd03.prod.outlook.com with HTTP via P2P;
 Sat, 19 Dec 2026 17:36:15 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0731.010; Sat, 19 Dec 2026
 17:36:15 +0000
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
 b=li0WTC0M1LDCd9oN8r3WRTd5l7GNyAqT1DbbDmOhIB/yqbm/9GlcGeRS5WiHxgp3WrTafdQYZEPJf0igiVCIhT5AM/GpQE6ncYT1CTwF8v4936h7z/GPtHBNqTol57HxR3kqf5Zgf0Udq8W+H27gXr8d62z23Srx1eECyr4IL4Y686ZdoiRkvjxJ2fVrzv2TbKFNFN/iQh2cWVNfLe0pKBNtZza8s2WsgdNOoGbGI6ZdY6fCa4ezMB94nuowBI8gFQ6NJdmcnZ+49tc4cBTlyMaduMoaJzCW5dzhSXTTQAu3/tIF+nmKDKQRrV5Mk+cAVPsrdpaIhznpP3Dudrf29g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CIc+BUmtrNJ6rbNJ+4zvAdROzj+n6oemJS/64+s2ewA=;
 b=t1ZdRPX6hqtn9dAf8CZHybnaSeSxJlH8BKAFu7rmwxtu2rgcghyqWGqVL9VL7Uz1eOUjQkYNHF5pPI+r0XFhjq2EfnHVHfvYTWb0hBG3ej7RYCFfx5bCBRNaF81DJeMK034yNjaCg2oZhV2vbdJQnaWIDbJeMJ+EwGl/Hes4+n8xAiqgF6FIvFgnaXMqbiJBRmKvmrDlzgwvZL0O3m5XyGn5mfnMoil+JpDDhDkeKVJd6is2vysR7BHs5+/68R90T1lDRFoltc/oqT92io8Yw7WDh7vcJ023T2Ffur/KkkJD263njAxjcX53QCCmRhxy8TfbWtHOxZ4By7JhIp7avg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CIc+BUmtrNJ6rbNJ+4zvAdROzj+n6oemJS/64+s2ewA=;
 b=deVPGzFU5FhajcQAljVDydJL6wIjorhGivhQ6aDJwC9EuwP/a1CJ6LFTVGfZ81C4yWlcPuIGM97sZUZ1MV2yFmubMHt2dZS6DEG0ST+Mgf5vUAhTOFSemzfna+sIkWX11nsPFJkgxUaXM+czFCrNyW7TKyAlR84kfXiOpnq8DNuJ8xmT9y2W+fY9E34otXaXm4uJzhiVUx/fRTvS2aI32kWGACxCs1sawAImE82MAeYiBfA7PvtSgIsRSsWAsIfL2wyHNkuUa4UJPxWDjGmU+ERv/KMY6yBlSVd5q+ZvFr+kPEI3SbPQdBrvH2nGYXNEY3PHSBNLBieM5lEVmQPH4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <87c59e6d-071e-47fa-86b7-4437b4a08eff@epam.com>
Date: Sat, 19 Dec 2026 18:36:14 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/22] xen/arm: vsmmuv3: Add support for cmdqueue
 handling
To: Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com>
 <4c199306-a372-b083-c998-875f40805885@kernel.org>
 <f8a39e90-797d-4d9e-a486-b66fbe0feff1@xen.org>
 <ffc5e67f-0795-710b-e807-c4b2958411ca@kernel.org>
 <68e69f5b-f9b0-4867-8bc6-297c9ce7e254@xen.org>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <68e69f5b-f9b0-4867-8bc6-297c9ce7e254@xen.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: FR4P281CA0254.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::16) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|AMBPR03MB11568:EE_
X-MS-PublicTrafficType: Email
client-request-id: 95ef4b32-8c03-4dd5-8fd4-64d075c6bd21
request-id: 31fe5caf-eab3-4103-1a49-08df5df6950a
X-MS-Office365-Filtering-Correlation-Id: 31fe5caf-eab3-4103-1a49-08df5df6950a
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|4143699003|6133799003|3023799007|4133799003|22082099003|18002099003|261026121527099003|261026135527099003|261026140227099003|261022115727099003|261022075727099003|261022113327099003|261028144727099003|261026130827099003|261022105027099003|261021123027099003|261021133027099003|261021130227099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 +4KiLJwAso76XKhfWyVZKQPWdhd5NAfirdE1wDr8MqSuWh7TC94f+lGaIuKSyNtYI3qDyxcQLOu39T6QhqppFCU6B8/OHMW4ajeRdSvjLFhvAwWBgZcD9Cfb6iC+IhYmCevf7N985NnIbtRJu85Xm8S2jvqrndRm4KNFFSh3H9rM8BaET8A7sTy9FAW1QUs1KIui86mp8pNgJ9CWsiQuCf1Mqtfg51PgIRw9tHZAGSi9MWHIR0acs4ALjL4aRxoRNzp0R/KBe5xosK0Gx9rwhA1rw5CgukrofSunnIyZF8YDkPBOMgmJzSL7enGjCyQ5oC2u1iQPl3ma4Zpg/qCpEwCJn+gSwftHrXAaeriTYDH8eyizc+yn6hgwjPlTPEFMuW2vUq0M1IMOJl+oqbKqERWy08igjGZg9mjIKzm/TuQ+8cYerGiUjo4OVgsF+4gewrYptuT5gbQnZe3vUGCk5YToyKOak0PM2kc9dtTV6hE7gb4vLtm/GGFYsONdSx+/g0BqZztoVz2SEQu9ArAqijZ+nK6rePQnb3Ei3Q8ikcm/wptzszzhJdU+tlZaNOj25LDLcLgxwjcB0fw7FA6UG8DkXF7PGzom14+D4CkbSi0GYBXAHLjc+4QdHl1JhASK
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(4133799003)(22082099003)(18002099003)(261026121527099003)(261026135527099003)(261026140227099003)(261022115727099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026130827099003)(261022105027099003)(261021123027099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?RytheHI5UUZ2cGc2MzJqTnVmTmdLVGQ4ZElpbHdtY3lKek9OdWxuSEdDR1RU?=
 =?utf-8?B?azRWRHYrTGxWZHlYSlRkUUhJNU90RHd4RVVick1UQlZRUHpweFF0bW1aa1li?=
 =?utf-8?B?VGZpY0RTNFBuM0syRHM3eXlHbWZZZjllSWtDNmc0L1VldGZxZkRxWjh1MWw0?=
 =?utf-8?B?bnJ5N0NyRjM0ZGlzT0l3OUw5WWdlT3pJVkNaTGF5Rk1RazBQeFk1QnFqaEN1?=
 =?utf-8?B?KzV1SkpsYWRBdkdUQjNZcm1iMmF5UXpXdE9XQVV1bGFxSXJGQmVlY3ZJU28w?=
 =?utf-8?B?NXdNV1FHVmNCd21CUnoyU056akNMSXpPb0gzcGVabmlBekxWT3NiaWlpV3Z0?=
 =?utf-8?B?bllRNFpsSWRSb0EzcHRyYnI5Q1Q5M0hXSElSWnZ1M0NjbWVVdHZPRS82VmNJ?=
 =?utf-8?B?N01UWExsd1cySXB6RFlxa3Aza0pEdjdUYVdrS2RwRExSRzV3UlBETU9LcGVE?=
 =?utf-8?B?MmFHUlF3ay9oaGR0dytBMHl5S1UzTGExbGVkZHkxQzRSVldMQytsQnJBcFRS?=
 =?utf-8?B?V2c4cmkwVzR3a216RUx4d0E1bFhTYklWVmRjb3ZsUWpHbGM3TXlQTDBuSVlT?=
 =?utf-8?B?Um8xanNDRlROMC9pcDdyZzdjUG9rRGFMVC9XNTltVENOTlg3dU83bEF0a0lr?=
 =?utf-8?B?cVVtUDcrWlFDNHJFOEp3bDhEZ2xTQUQ5RnZYUXdTMXdiVGxjVmgvcUFrOG96?=
 =?utf-8?B?QUtpMmp4YjZyM1F2N1lNeDZLdGlndWM1djZQZEJ5WHVNY0dOVDc0cGZ1MmtJ?=
 =?utf-8?B?UTZ3U3FoaFUzQmhJbE52S1BkMFFiRmQrRW9lUnBWUlVLamVncDV1TmVZSjdy?=
 =?utf-8?B?L1ZDVzZteFJ2aU90Mm01ODNJKzFSQTZwUkd5dVU0bTZVa0F4R0lXUGgxd2d4?=
 =?utf-8?B?anBlOG1KYWdXMGVFVTdEb2pWdHdhUzJTcFBPYmhoSWZnci9sNlpWT1MrQnly?=
 =?utf-8?B?V1dVTXlQbnFNRnZiMENROEx0bzU5dUpWNm9OdUh6WU9JYWF2RnpIWnhVUVl2?=
 =?utf-8?B?b3pCVloyRjJsYVowemRFSXJEM1BKMnZqb1FZdDQwVGxBclQwY3R3MlI5ZWtl?=
 =?utf-8?B?UDVEVE5iRjRRcEJHb0Z6aGM0WnlYZTZuL0UvRlNiZGI3MHEyUG5uZUptY0ty?=
 =?utf-8?B?QVhiNHRJVlpjenN0VC9BUml5UkNSRXFKTzlBVEdEMWdYUGQ2OGFBSVlTZW05?=
 =?utf-8?B?SEI2L0prMUIzZk1XMWV0RDNZWXg0eGV2M3lhQS9WMitmenVzZ25HRU9FQ3pi?=
 =?utf-8?B?SHVhSnZBbGlSR0gzZitUMXRVVGVrUTdvS0dVRGpNazFRNnNNRkV4V1Q0VzRM?=
 =?utf-8?B?OVpkSlZIOEI0V2dVdWRDRUNIUGJWSzNmTm5hSHd4SkkwTFlCdmFjYXVoVS84?=
 =?utf-8?B?YXplbjVieUxZQXZSRDRveUQwSUFnMnJDT1N3TjI2TWZqRkF0RkpMMWY4RlVt?=
 =?utf-8?B?dHVGSnVyWHBkZDNETWxJTklGclFEMDByU2JjWmhjWUdXVUVjb1RtZ1Y3ajhQ?=
 =?utf-8?B?d3djTzcwZDQ4V3ZQUDFEL3V4cXRzR3FkdXNjdzVXWVBuVmxtdXF0RlJjcDU0?=
 =?utf-8?B?SFI2aWRSaUJLajROVThpVTdCM21pS2ZaWkVnNzl3cUh3UVpmdWkwNVJaY0RS?=
 =?utf-8?B?c0hHQ3gvWFc4TkFLdGJXSHBMa1l2ZWJIRXRwTkxERGdZSW02ZWdlZlVtWVYy?=
 =?utf-8?B?MmR3UzYyK1FaT1UxQnVyUmxZRWdiNDEzZ0g5dDJMbmpKUnh5NjducG9XYVZW?=
 =?utf-8?B?QWdPZEIvNGZUcTFOM29oY1dQUm5PMjVZbjBTMWQyOFJvay9UTE1VLzdQREY2?=
 =?utf-8?B?R21zWmdSTitCbTdMazUxR3Z3ei9VcGV1UVBQWXU4Ykh4UWUwRk9MaDBwdHp5?=
 =?utf-8?B?ZWNSSnNvQzl4L002UytVcjcxemZSSFhZVUQvUmRDVUlFc3R5dkcwOHM2VHNG?=
 =?utf-8?B?RjJKTldSWUZqdmhlUGc4VTg0ZEpxK2lPRnpuRFdtWktJUzJETFk1b2hWRlAy?=
 =?utf-8?B?aVV6Y1BTM1pZTHh3N284dC9Nak9lSVg5K1doRGxCT2NUazMvVUsyaFZjcGN5?=
 =?utf-8?B?V1hXN1F6aHZXTjBVeUxLV3RXRjdjUWFqZEhYYW0vUWpSZWJOa2ZwdXdkTmVZ?=
 =?utf-8?B?QndhRm8zT2x6ZUR5eTVsYXVZYkhPU2k3cjNwMmpmNGNKdGREWE5aTHFncW1l?=
 =?utf-8?B?YkprZjg0bk1LWEMyZWJtRXliTjZxVFJPTUdCaWxWc3lJbGRBcDA5QTZnNTQr?=
 =?utf-8?B?V1B6L1JYdTlFYmpNcmgxdndjemd6WW83N0k1aXk0QVUyZjBTdi81SktFUVYr?=
 =?utf-8?B?OTRpZW1WaERWS0wrWi9OWFJWN1FuSDl2cWhRWWdDczFaN0NJOHptQT09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31fe5caf-eab3-4103-1a49-08df5df6950a
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 17:36:15.5075
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yjttKRA1xza7anX3/aGRPhq88VfIJLGdkxJcC2BhWPaYJo/TCSmjbpkg1+k6Yix6gpaNOUTnXrKIk/jZPNfa5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR03MB11568
X-purgate-ID: tlsNG-d62444/1797701778-4F54D5FD-A5446B69/0/0
X-purgate-type: clean
X-purgate-size: 3769
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien, Stefano,

On 12/15/26 05:43, Julien Grall wrote:
> Hi Stefano,
> 
> On 13/12/2026 17:19, Stefano Stabellini wrote:
>> On Fri, 11 Dec 2026, Julien Grall wrote:
>>> Hi Stefano,
>>>
>>> On 11/12/2026 18:25, Stefano Stabellini wrote:
>>>> On Tue, 3 Nov 2026, Milan Djokic wrote:
>>>>> From: Rahul Singh <rahul.singh@arm.com>
>>>>>
>>>>> Add support for virtual cmdqueue handling for guests
>>>>>
>>>>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>>>>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>>>>
>>>> arm_vsmmu_handle_cmds() should handle at most VSMMU_CMDQ_BUDGET (256)
>>>> commands per call and leaves the rest in the queue. Otherwise one write
>>>> to CMDQ_PROD could run up to 2^19 commands inside Xen. Reads of
>>>> CMDQ_CONS should call arm_vsmmu_handle_cmds() too so that the queued
>>>> commands still make progress. See below.
>>>
>>> Can you explain how you came up with the budget? A lot of the commands will be
>>> forwarded to the physical SMMUs. From my experience, this can be quite
>>> expensive depending on how we emulate it (e.g. we may want to add a SYNC after
>>> each command). So preempting after 256 commands seems quite high to me. It
>>> might be better to preempt every 5 commands at most.
>>
>> Yes we can change the value. While reviewing, I have been running tests
>> on QEMU and managed to reproduce the issue I described above. The budget
>> fixes the issue but I have no frame of reference on real hardware and I
>> think you are right that it might be expensive. I am happy to go lower,
>> e.g. your 5.
> 
> Thanks! While reviewing the vGIC ITS command queue patch from Mykola
> [1], it made me wonder why we need to keep the command process in both
> PROD and CONS? Wouldn't it be enough in just the CONS branch?
> 

Are we safe relying exclusively on ``CMDQ_CONS`` reads to trigger 
command processing? Arm IHI 0070 H.a, Section 4.1.2 describes the 
expected guest behavior when checking queue availability, but it does 
not guarantee that the guest will read ``CMDQ_CONS`` after updating 
``CMDQ_PROD``.

My initial thought was to keep command processing triggered by 
``CMDQ_PROD`` writes and introduce deferred processing through a tasklet 
once the current processing budget is exhausted. I was planning to 
address this in a follow-up patch series, as outlined in the design and 
cover letter.

Let me know what you think. I'm okay with proceeding with Stefano's 
approach and removing command processing from the ``CMDQ_PROD`` write 
path, if this is a safe option.

>>> Also, even if the preemption is lower, a guest could in theory call CMQD_PROD
>>> in a loop. So I think we need to understand whether we also need to add a
>>> budget per pIOMMU. I am not asking to add it now, but I feel it is a bit
>>> premature to remove the TODO for preemption.
>>
>> Yes good idea. Milan, please keep the TODO somewhere.
> 
> There is one more thing we need to take care of. With the current logic,
> we are taking the lock for every read to CONS (or write to PROD). So
> worse case scenario is all the vCPUs doing the operations together. We
> could have enough commands so all the vCPUs (let say N) will have a
> batch to handle. This means that the last vCPU taking the lock may spend
> up N times the batch time.
> 
> I think we would want a fallback if the lock is taken and read
> smmu->cmdq.cons atomically (it would need to be written atomically as
> well).
> 

Agreed. We can use atomic reads and writes for smmu->cmdq.cons to avoid 
waiting for the lock when it is already held.

> Cheers,
> 
> [1]
> https://lore.kernel.org/xen-devel/1d7677bd-7261-4090-bf55-02f4b054d936@xen.org/T/#t
> 
> 

Thank you,
Milan


