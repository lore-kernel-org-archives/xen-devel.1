Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342E0606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=eJl69wXU
Received: from list by lists.xenproject.org with outflank-mailman.1513250.1704925 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEhK-0006MC-Ie; Thu, 03 Dec 2026 21:50:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513250.1704925; Thu, 03 Dec 2026 21:50:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEhK-0006M5-E3; Thu, 03 Dec 2026 21:50:38 +0000
Received: by outflank-mailman (input) for mailman id 1513250;
 Thu, 03 Dec 2026 21:50:36 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xZEhI-0006Ly-8M
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 21:50:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZEhH-0037NH-31
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 22:50:35 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b11e407-bab6-0a2a0a5309dd-0a2a4505855e-34
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 22:50:34 +0100
Received: from [52.101.193.20]
 (helo=CH1PR05CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b11e429-4cb1-0a2a45050019-3465c114659a-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 22:50:34 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BN9PR03MB6025.namprd03.prod.outlook.com (2603:10b6:408:136::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:50:31 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:50:31 +0000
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
 b=iRamYN4mm8ucAdLfg5fnz4prlrb17EpRsr1kGPAnYfki9B0uw4W36NAxZ89aTbYnzl2XOVaMgOfjqHTjc2gdXlcWEUFFB17Mfq6AnPq9UrZHoKDUI61C13Wbr7ujdjfIjEXD4OhEYUhmFmHMR2lzwxDOJmzKknc9d8JGRZqR9wl6g04+ckGiuQbhtTiSgecrb+xNgv2aeTpVUDCiPDHW0CjejiEWlsHVOWEP74o1p47R+DHv1MNDF5lTcnSANEwXvd5UHXbTaWrrbX2dhgrHi6wtXI+87pUWlKVRvRGx3BwmuM4eoK85eeW8QhPH1lQa3HUaUKBiI2nkqZ1jJDd+DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FWS1pTrIQy9g3RuPLl2NZ0u8DkKMVfDq75qnHz8ylR0=;
 b=VPxdRe06wyzs7Rss4sRnVnLpgmMqAWKvjDgf0xjpMXOxjquENHuQa8dZ0dQcMNa9wvjTaaWs+OUZM42LCd4gK4bZ3y1INY2AvEjzE7r1kPIWBzEOIQ+5seXDV3IfW6CmUp2sPxxOAY7qLzwOWBW6dzGfCyQsPJRl/F+nJiwALfvWTmiV1FHkPwuBMV6UB3Hx8SNUC6cmL8v1yiNi9RA2cwUTa8zYQzlLuxvdWsxL4gYZUvMsy5VtCbBfjcv2lgm+FCdUBGXHku+kdFY5ZV7ksqYwJX8wsWnP8z8Dp1LqG6RkXbWzqDU8FyT7dGW6xNODG8AVwLvXisCV2hf/KGJa+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FWS1pTrIQy9g3RuPLl2NZ0u8DkKMVfDq75qnHz8ylR0=;
 b=eJl69wXUiMs9puua/RJQnb4shanflUPfHN/D9+wpkvdS8y/cUtNoC3dUpPkeNTBdH20an/hbsqY76BV5M4NmAeUaIMMttk900lw5/HUwWYE7EyZE67HBqHMUy36envtgACctPd9RD6RBAGGI4u3eR+mkQ31HjiZkHtr/XkG/9k0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <24694473-dbab-4bc2-b7b6-c0452b1cb791@citrix.com>
Date: Thu, 3 Dec 2026 21:50:28 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>
Subject: Re: Xen 4.22.1: CONFIG_LIVEPATCH=n with CONFIG_XSM=y crash
To: Teddy Astie <teddy.astie@vates.tech>,
 James Dingwall <james-xen@dingwall.me.uk>, xen-devel@lists.xenproject.org
References: <axHLiID9QfpHFKlS@dingwall.me.uk>
 <1796333333.8631fc262581453bbf619ec5b2062170.1a23dcf6b21000c7df@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1796333333.8631fc262581453bbf619ec5b2062170.1a23dcf6b21000c7df@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO3P123CA0030.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:388::13) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BN9PR03MB6025:EE_
X-MS-Office365-Filtering-Correlation-Id: debfcfdc-7625-4503-af86-08df518773cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|5023799004|4143699003|261009223027099003|18002099003|22082099003|260925021311599003|260925021911599003|56012099006|260925022911599003|10067099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	K6OsmGU33lUxGBpavCbpWFrcZLMKBgOLqIObHxpF98KsUv5ZVVBsANtOtYMKWEe0jgRwHraFSLx6K5TWP2YXe2QY+gGZe7BUELI/R5XthPAE19eD7kF496vGgCm2s5P+wYYoj+2T21oSFlOmhWZL8NohdrEZXgvEg+6mAj4I8TW/jE5KqvkXrF5sNHAX2gMWrLHv7SZqXQorUQX3xJ7T9UpJJOZZp6Ugco1uw9JZRh5rQauqbkc4At0iyA94FAgWkWBWiMYf2e3gKMxM2k21/6euMBL4fmb0czdL8El3LTP9N5LpjGO9HrdS9CfhVyQe06Xt11J8Ydr6/eYl0mQP+kJzn9V2lvNCusrNoy/Fh/nLg7y4y4Lok4TAU4ehVCsE4S9hrKYqbZ0kTsz6glAalUCqMgEdK1WNusSRCLSiD8VecGbnvFbjXDsN1Zhx0t+Svlz7T+yWSjLj1bq/L5rEJNcBgbsFnW3YSWMwnuz/P1Rr7gPcZO0VB9P4ZSvfuRwP+Bhw3kfxgJxlFFPpXriKNSh2KrOqzmzqSkWTuxbq6820zqWs3yLpgJ/9DlbX2BfRymTSxFUmdXx5ajUTQ/3SFMwaRM/jd/TgUifD065dEGz235a7vfNq4TTSvAQkVt5szqJAmIWEtT5qUeWs6t7Nj3TemYV0kojRyrL6gBgJa44=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(5023799004)(4143699003)(261009223027099003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(56012099006)(260925022911599003)(10067099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d0cvcTJGZjFXM2l0LytsbG9tYm9Iazd1d3BxYjRveXNNQ3hlRFJmaXAyMWVK?=
 =?utf-8?B?clRkUEZ2L2JhZm5aV0JpMDh2dE8zdGRPY3Ztd1diZnN3cm9VUmNzWStqSVc2?=
 =?utf-8?B?Z0d6S2IyMXU3Q3lxdmxlUFhjK2JBWGp2S21lRjVyR05sNlQ0TzdaM21YWlMr?=
 =?utf-8?B?R2ZtUFhHSkRmNFEyS0NURVlzOGpLamxPVS9vZy93NXZ6WXpoYXF6ZkhDWkJj?=
 =?utf-8?B?TkRjNlVUTHQxTVZvN3NydzhKZVdWTjJxNDJXKzRsWktSVlE0YlpEQ0VzSDJi?=
 =?utf-8?B?T2tmM2ZReURDMjZIMjFoT2dTQlFiT2dwa3RneEZWSjZlcHFpVlpkOTdQclZZ?=
 =?utf-8?B?bFYzTmNPTHpSNzhFQlF5c3Q2NHZQaVJ4S3AzY3BDTWM5Vy9FTWpSTjRmTWVI?=
 =?utf-8?B?VHg3OCsrVjRXQlZGaExXY245OVJxb0RUbDVMS0oveGZicmllUzVES0JuYzJE?=
 =?utf-8?B?anNNVzVSQS9td056KytPajVwdDlJZXJQWGlETmNycWdpbVQrOTMyMDV2YTBE?=
 =?utf-8?B?MUxPa2owQUZHaHVsU210aE56bUJpcUdJc1E1Ym5laVd6YnhVL1F1aTFOcmpl?=
 =?utf-8?B?eWxHU1dScStnd2NFanppR01vUHp0eDVOOUwrdXV3Ulpoc3RDUXRXVWR2cE80?=
 =?utf-8?B?cWQ0T1lsUlJFcjJpd2JBRlVwWkJpK0JRRnhJWmtiTUNxMlJtQUVMOXc0bTZ4?=
 =?utf-8?B?QVgvNFFrUXpHc1A0UDdQY21QZUJWTi91Uk1UN3BDYjB2aVNuTkZTby9jVmRC?=
 =?utf-8?B?VHJ1V2ZqUFoyYTk0UU1UQkkrN1ozdXJsRmRnb2VQY1kralQ0MDZHS2hJWDc0?=
 =?utf-8?B?c2FyaElRZ04weHRyWGN0TjFSKy9tVWNEMXBqeFZvZjlvSTF6ZEFRNlNNWDJN?=
 =?utf-8?B?NkljMk5tOVd5WHBMZCtrbjZrUm5IVWV2VDhCaG9naVhzNVZnazMyWVYwb1J6?=
 =?utf-8?B?N0svNGRhLzR5aFVZdFZ6RCtRY3BMa1NtVTNvSDlCUE1xNmh3UE5zdkNTdmdN?=
 =?utf-8?B?TWR6SDQ4bWUvWFJiSytvY0ttMnNSNDlZcUZ6SCtGNnQ5V1IwdFNHaFlGS0gz?=
 =?utf-8?B?dE5mNjRta3podmFKNk9ZQUxwcTVnOGE2dERWMFdMRFhESDNqT25SOWczWVV3?=
 =?utf-8?B?d083d3UxUXdMZmV1UysvTDRQU0NndElON0ZRTzdZbEVNWUp2OUpWeERRU1lu?=
 =?utf-8?B?bTRjNmdwWlpnRnJFOEN0eklRbWxFY2NsQlJLTUtUeXJqeTgvUHMzeUh2VmZj?=
 =?utf-8?B?YzRSMUt5V2REVm9aM1oxczE4c0VLNzAzR0wzYWxmdHNqekg2ZzVld3pENFVt?=
 =?utf-8?B?STRMeGdjaTdjYjZ5LytjankrMFdNN3F6S2NMOXhVU0t6MXVLTFZtanl2dWdl?=
 =?utf-8?B?THhvOUk1QllVaVdVa2xOUU5uaUtrMVduVnVkbE8vR2JneFJyamVuV292bEgr?=
 =?utf-8?B?UTNmampyZW5yMjl6UlErOFluRzBiN1k5ejZCUWQxancwVWhqZHNjc21rRkdw?=
 =?utf-8?B?aG8yOGtrZlNaa0pYMFJKcXJkOFVrdysvL1J1eS9LMmszZ0dkSXlMY3BtR0d3?=
 =?utf-8?B?dXlyUHdDSmpnQlo2K2ZZbFJHKytmWlR6RjNTaGxuZ0Znd3p4c1E3OEE2Sk4r?=
 =?utf-8?B?MEVOV2RYeEMxME1LK3EyWGMzT1ZMOEx2YkFqRm9Eak9WcnM4YUpwQzdRUDFa?=
 =?utf-8?B?bXc2OWNVaXNpUDB1eDJTT3lCanlLMnJqWkRqNjBtdEJVVEV6OWQ2MTdiNUZ3?=
 =?utf-8?B?eEpBbDNpRkRkNmVUSzJzZEtLWjZaK2RaTjdkazdva1R3NmRYQTVqODd5ZGlk?=
 =?utf-8?B?V1J0b2MvQm93MERiRWlMNVVOd1BGNmNjaGwyUlJLbUhsNDV4U0xPaW9lZ2FK?=
 =?utf-8?B?RWptNGFCbGl5ai9jckpOTjE1R3Vtc0Z5NGp3V0JMcGMwYmJrTVN2d1B2OGlq?=
 =?utf-8?B?UVU3cWZjUjU3VXQvdHEvam5GV1kvaGxtdlRGSVFOZ3NIUUszNHNMOXJIZnNp?=
 =?utf-8?B?N2NaRFpRYXFlM2t0UCtlbzJ1Wko1L0J5ajhVMTNJWi9pRXl0bDRScGF0NHdY?=
 =?utf-8?B?MzR5Z2pLLy9NbG8zQS91SWo5TnAyazB6Mm0rZUdFa05ucmx0MXllajlmVW10?=
 =?utf-8?B?dTUwRUFoWTUrUDRwLzdvR2J0cVFJRHRXM0tyRzFYRFZ5aGFHblVOdXh2SjZC?=
 =?utf-8?B?S0dFMWwybDkyOVRuZWx0dGFDTUxuUmNIc1BiTnA3OVhOODJwZi83dE5MTW5R?=
 =?utf-8?B?SFNTdnJVKzB2OHlRUlkrN0dtQVV0T2Y1YXh2WTZxZjZ0ZTJ2clF2S1F5aVNv?=
 =?utf-8?B?VjVvZWliS01uaytaN2dIOU9NcW92cTNaaGJmc1RwSVRXRGZvZHBoZGVlTElv?=
 =?utf-8?Q?QVYm09r29XR//f5M=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: debfcfdc-7625-4503-af86-08df518773cb
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:50:31.6792
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uwlq3yeyIiMAoZbXvOY41Dd3g/QxDfLziNpGjd+5q//vSIxgkxkz2oORY74a6zI0KgxBOqOfERASMdivXNJdsU3XWmzIuUKflwZS13L9ZMs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6025
X-purgate-ID: tlsNG-c201ff/1796334634-F54AC2A1-EB6BAD0D/0/0
X-purgate-type: clean
X-purgate-size: 9246
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 9:28 pm, Teddy Astie wrote:
> Le 03/12/2026 à 21:10, James Dingwall a écrit :
>> Hi,
>>
>> I'm going through the process of updating our Xen build from 4.20.5
>> to 4.22.1.
>> I've maintained the .config from 4.20.5 which had CONFIG_LIVEPATCH=n and
>> CONFIG_XSM=y and just updated for the new release with `make -C xen
>> oldconfig`.
>> As soon as the dom0 memory is ballooned Xen crashes:
>>
>> (XEN) [2026-12-03 13:24:40.751] ----[ Xen-4.22.1  x86_64  debug=n 
>> Not tainted ]----
>> (XEN) [2026-12-03 13:24:40.751] CPU:    0
>> (XEN) [2026-12-03 13:24:40.751] RIP:    e008:[<ffff82d040235649>]
>> do_memory_op+0x829/0x2b5e
>> (XEN) [2026-12-03 13:24:40.751] RFLAGS: 0000000000010202   CONTEXT:
>> hypervisor (d0v0)
>> (XEN) [2026-12-03 13:24:40.751] rax: 0000000000000001   rbx:
>> ffff831077c6ffff   rcx: 0000000000000001
>> (XEN) [2026-12-03 13:24:40.751] rdx: 00000000ffffffff   rsi:
>> ffff831077c6fd78   rdi: 0000000000000000
>> (XEN) [2026-12-03 13:24:40.751] rbp: 0000000000000000   rsp:
>> ffff831077c6fbf0   r8:  00000000000000ff
>> (XEN) [2026-12-03 13:24:40.751] r9:  0000000000000001   r10:
>> 0000000000000000   r11: 0000000000000000
>> (XEN) [2026-12-03 13:24:40.751] r12: ffff83104f8d5000   r13:
>> ffffc90040457dd8   r14: 0000000000000001
>> (XEN) [2026-12-03 13:24:40.751] r15: 0000000000000000   cr0:
>> 0000000080050033   cr4: 00000000003526e0
>> (XEN) [2026-12-03 13:24:40.751] cr3: 00000009d2423000   cr2:
>> ffff82d040459b40
>> (XEN) [2026-12-03 13:24:40.751] fsb: 0000000000000000   gsb:
>> ffff889046c00000   gss: 0000000000000000
>> (XEN) [2026-12-03 13:24:40.751] ds: 0000   es: 0000   fs: 0000   gs:
>> 0000   ss: e010   cs: e008
>> (XEN) [2026-12-03 13:24:40.751] Xen code around <ffff82d040235649>
>> (do_memory_op+0x829/0x2b5e):
>> (XEN) [2026-12-03 13:24:40.751]  01 89 ac 24 8c 01 00 00 <48> 8b 15
>> f0 44 22 00 c7 84 24 90 01 00 00 00 00
>> (XEN) [2026-12-03 13:24:40.751] Xen stack trace from
>> rsp=ffff831077c6fbf0:
>> (XEN) [2026-12-03 13:24:40.751]    ffff83104f8d5000 8086000000008086
>> 0000000000000000 0000000000000000
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000003 0000000000000000
>> 0000000000000000 8086000000008086
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000000 0000000000000000
>> 0000000000000000 0203001a00000000
>> (XEN) [2026-12-03 13:24:40.751]    0e00000001480000 ffff82d0402507e4
>> ffffffff83f508a0 0000000000000200
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000000 0000000000007ff0
>> ffff83104f8ecdf0 ffff83104f8dc080
>> (XEN) [2026-12-03 13:24:40.751]    0000000100000007 0000000000000000
>> 0000000000000000 0000000000000000
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000003 00000000000000c0
>> 0000000000000000 0000000000000000
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000000 ffff82d0405ff058
>> ffff82d0405ff100 000000000000006f
>> (XEN) [2026-12-03 13:24:40.751]    ffff83100000006f ffff82d040600118
>> 0000000000000202 ffff82d0402567bd
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000202 aaaaaaaaaaaaaaaa
>> ffff83104f8c1000 0000000000000000
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000206 ffff82d040350cb3
>> 0000000000000000 0000000000000003
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000003 0000000000000006
>> ffff83104f8d5000 ffffffff83f508a0
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000200 0000000000000000
>> ffff831077c6fd8c 00000cfb4f8afe20
>> (XEN) [2026-12-03 13:24:40.751]    ffffffff00000000 0000000000000001
>> 0000000000000001 ffff83104f8d5000
>> (XEN) [2026-12-03 13:24:40.751]    ffff83104f8c7000 0000000000000206
>> 0000000000000000 0000000000000000
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000001 ffff83104f8d5000
>> ffff83104f8c7000 ffff889046c1fad0
>> (XEN) [2026-12-03 13:24:40.751]    0000000000000000 ffff83104f8d5000
>> ffff82d040347b25 0000000000000000
>> (XEN) [2026-12-03 13:24:40.751]    ffff831077c6fe48 0000000100007ff0
>> ffff82d04021ffcc ffff830043fbc070
>> (XEN) [2026-12-03 13:24:40.751]    ffff82e000000000 0000000000000000
>> ffff888100000000 0000000000000006
>> (XEN) [2026-12-03 13:24:40.751]    00000000009d2423 0000000000000000
>> ffff831077c6ff08 000000000000000c
>> (XEN) [2026-12-03 13:24:40.751] Xen call trace:
>> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d040235649>] R
>> do_memory_op+0x829/0x2b5e
>> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d0402507e4>] S
>> common/sched/credit2.c#runq_tickle+0x304/0x651
>> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d0402567bd>] S
>> vcpu_wake+0x13d/0x224
>> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d040350cb3>] S
>> send_IPI_mask+0xc3/0x20b
>> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d040347b25>] S
>> do_mmuext_op+0xda5/0x14eb
>> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d04021ffcc>] S
>> do_event_channel_op+0x1cc/0x112a
>> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d04031d0fa>] S
>> pv_hypercall+0x50a/0x563
>> (XEN) [2026-12-03 13:24:40.751]    [<ffff82d04020142d>] S
>> lstar_enter+0x13d/0x142
>> (XEN) [2026-12-03 13:24:40.751]
>> (XEN) [2026-12-03 13:24:40.751] Pagetable walk from ffff82d040459b40:
>> (XEN) [2026-12-03 13:24:40.751]  L4[0x105] = 000000006fcb1063
>> ffffffffffffffff
>> (XEN) [2026-12-03 13:24:40.751]  L3[0x141] = 000000006fcae063
>> ffffffffffffffff
>> (XEN) [2026-12-03 13:24:40.751]  L2[0x002] = 0000001077c79063
>> ffffffffffffffff
>> (XEN) [2026-12-03 13:24:40.751]  L1[0x059] = 0000000000000000
>> ffffffffffffffff
>> (XEN) [2026-12-03 13:24:41.162]
>> (XEN) [2026-12-03 13:24:41.165] ****************************************
>> (XEN) [2026-12-03 13:24:41.172] Panic on CPU 0:
>> (XEN) [2026-12-03 13:24:41.176] FATAL PAGE FAULT
>> (XEN) [2026-12-03 13:24:41.180] [error_code=0000]
>> (XEN) [2026-12-03 13:24:41.185] Faulting linear address:
>> ffff82d040459b40
>> (XEN) [2026-12-03 13:24:41.191] ****************************************
>> (XEN) [2026-12-03 13:24:41.198]
>> (XEN) [2026-12-03 13:24:41.201] Reboot in five seconds...
>> (XEN) [2026-12-03 13:24:46.206] Resetting with ACPI MEMORY or I/O
>> RESET_REG.
>>
>> Google AI suggested that the xsm_ops structure was being freed and that
>> toggling the LIVEPATCH .config option would prevent the crash, which
>> it does.
>> I don't know if this dependency between the config options needs to be
>> expressed to avoid an invalid .config combination or whether a different
>> change is needed to allow XSM to remain independent of LIVEPATCH.
>>
>> Trying to summarise the complete exchange if LIVEPATCH=n then xsm_ops is
>> in .init.data and gets unmapped after boot.  With LIVEPATCH=y xsm_ops is
>> in .data.ro_after_init.  These are details that don't mean much to me so
>> it is possible I have misunderstood.
>>
>> I am building a patched tree but I don't believe there are changes which
>> would cause this.
>>
>> Thanks,
>> James
>
> Hello,
>
> Thanks, I took a look and managed to reproduce locally, it seems to be
> a bug in alternative patching code, "g" constraint may add a load to a
> register, which here could access no-longer-there address.
>
> Can you try this change :
>
> diff --git a/xen/arch/x86/include/asm/alternative-call.h
> b/xen/arch/x86/include/asm/alternative-call.h
> index 809023bc4d..c877998f83 100644
> --- a/xen/arch/x86/include/asm/alternative-call.h
> +++ b/xen/arch/x86/include/asm/alternative-call.h
> @@ -94,7 +94,7 @@ struct alt_call {
>                    ".popsection"                                    \
>                    : ALT_CALL ## n ## _OUT, "=a" (ret_),            \
>                      "=r" (r10_), "=r" (r11_) ASM_CALL_CONSTRAINT   \
> -                  : [addr] "i" (&(func)), "g" (func)               \
> +                  : [addr] "i" (&(func))                           \
>                    : "memory" );                                    \
>      ret_;                                                          \
>  })


To explain this for more than the 5s I did to Teddy, I agree with
Teddy's analysis that the "g" is probably the cause of this bug, with
the compiler deciding to manifest it as "r".

The reason why the constraint is here is to tell the compiler that this
asm block references func.  This matters for optimisation when trying to
figure out whether func ends up ultimately referenced or not.

But in this case I'm pretty sure it provides no information beyond the
[addr] "i" (&(func)) constraint, because that is a captured pointer
which means func must be considered referenced too.  Hence why I think
it's safe to delete the constraint.

I am intrigued as to why your compiler tried to manifest the "g"
constraint in a register, but it is a valid transformation of the asm()
statement as given.

~Andrew

