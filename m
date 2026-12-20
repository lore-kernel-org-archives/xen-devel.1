Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E856606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 15:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=iRtHVeqE
Received: from list by lists.xenproject.org with outflank-mailman.1543169.1718780 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfIzN-00086F-5x; Sun, 20 Dec 2026 15:38:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543169.1718780; Sun, 20 Dec 2026 15:38:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfIzN-000868-3J; Sun, 20 Dec 2026 15:38:21 +0000
Received: by outflank-mailman (input) for mailman id 1543169;
 Sun, 20 Dec 2026 15:38:19 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xfIzK-000861-U4
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 15:38:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfIzK-000ogU-Ao
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 16:38:18 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b27f639-8faa-0a2a0a5109dd-0a2a450195bc-36
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 16:38:18 +0100
Received: from [52.101.65.142]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b27f669-5bcc-0a2a45010019-3465418e3c91-3
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 16:38:18 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by VI0PR03MB10528.eurprd03.prod.outlook.com with HTTP via P2P;
 Sun, 20 Dec 2026 15:38:12 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 15:38:12 +0000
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
 b=C4Ih9rhY3JY6mEjA2Yh9oujqZu7rbYbpHdEvdBRvW/LyTRqTWcvfnkSGvoZ9wQ1tnxgECQnrYYFcSpLJlWVTVQcmT4wuO8l8uJM+lshvZCtYXOySXwrAP0/wRDr58FTZskSNTbVEZZaQg7eHbYYBdnTjaR2hysA4LmKEGt0hrXaC4qf5njbu0efagb74E5oPeImfU/pkRM+mBT4anrAaFeo6JY38Zmh2Tfb9wmYuFWNQpf05b6/Wx+/rD1kGZubnuntTJajo4lW2DfmVp8GJYBf6GYZoUd1lFZqfTludMyeFvgVHCxc8PMZcgrn7lDFIlpDNviMonpGfrjJHfyNjiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GvkU2tdYt2vcFmZwm5VaWBUPZhMZtPx8XSlyg/YJ1bU=;
 b=W626YtL4bZR4oNlzkKgpxN43Fp4THTtitqDs2azFzPR8KsiM/Ysc8pxbFjfVzcFBs8D7pIIzZzZ+Ce5JYUYztULDeB85uTpter2o/Gh3cYuj44XYwpxGkrKmTdJatCrgdlKDC3ae5VgkY20TeC6iRxX6IRhOtWH9uyJh8Sapp6Ul2I60ToyS3VfsBsm2R/DU2o8FUQPg3pMh7zYeP3Kd0n4W5v+H+7tcYJ4rFWhOpku04/cD789i2yEr5pX+wYXi6wuQxbiIjY8GAoUFjFE6x/g5EQN6ee7bDPBC/ouwWBzFlDdUUZzTLaHpxl/m/eVz9bUN5EQK1nqlP1JHM1vrkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GvkU2tdYt2vcFmZwm5VaWBUPZhMZtPx8XSlyg/YJ1bU=;
 b=iRtHVeqESwoenYderBCPL0cf83e68D7LS1qjhWWNVMD2KntnfHTS33AnqoHXvFoN/oVCbmzJz5omtBBbaKB+pc+ApQnw36Au8vwE7Fwkc7AeQYjhtbp5+oBx8XxfhwIKBV0Pq4XLGz50K0B3KJVIpKVqGdzFeO6Bw85MjSPdyVxTgkTE8/gfLSMXn+LcoVKkVp1MvdnNDIRN3RnsJ0ZgIG3iAa8EJ+Gq+7HmygWe3rD50vHUw+V9gRXLuibayxfXqwySCbZh2adanzeGzhlVyTkKwcq9nC5NdJ0dmqpYfrNyORrFcD1KiaACWatARcJ8ZwTduqfIoxkxGat3JNoW4w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <0a555f2d-8b63-4d74-b437-466c3f181a91@epam.com>
Date: Sun, 20 Dec 2026 16:38:11 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 09/22] xen/arm: vsmmuv3: Add support for cmdqueue
 handling
To: Mykola Kvach <xakep.amatop@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com>
 <4c199306-a372-b083-c998-875f40805885@kernel.org>
 <CAGeoDV8VLKVZbz77i9E3jAiX_Cg6OaeQQ00eCxNQ-EOKCZqAXw@mail.gmail.com>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <CAGeoDV8VLKVZbz77i9E3jAiX_Cg6OaeQQ00eCxNQ-EOKCZqAXw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P191CA0030.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d9::16) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|VI0PR03MB10528:EE_
X-MS-PublicTrafficType: Email
client-request-id: 978664b3-daea-4e6d-bfd6-5a18643c75bd
request-id: 660a194d-9301-497e-1100-08df5eaf417e
X-MS-Office365-Filtering-Correlation-Id: 660a194d-9301-497e-1100-08df5eaf417e
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261009223027099003|261102123227099003|261021121427099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|6133799003|56012099006|11063799006|4143699003|4133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
 fBo2+hVz9Oh/jxmJXo8gUPgy/gcZJu9eqZqZ/7dETvWyiCcZVP6UDxY4fW27TBPKmRwraGnsjjigUBVRiMfoZEUWym6h25s280ApQKeQ5vupKdJyh2U3gQooZ34ASpUzgyfWlLhee+CPoq4jTBYor88awBvKBLZT2htOCVczkz0xoayh/VkbZLF/3InF7NrzyPv5uX2lzCTvsAJJRUca79cWRukZ0s+/qLQnnj+fpm1O+eDidL0Om52xO4ni0gsig8FgM/9Z77i5jVrBt/7jyytlJGx7+hhlJ72eO34AIw+xfhq526A7x3NimvWzT08Qilec9LX6iaHTE1tkz1jbFNYiXMLwUXKg5MgApcri8KX9d4m/MtPkCPqPF9zFQlgkRTOsYJqQMzl3o4G5DpQeMTnDSftzGTH9CIN2ypCjBfh1Ku64FZVA+ZHQvY8nzB8nTY853afkjsTFj91FqhaMqPEaXXJ+CaRogQeFz0ngifMcVmiNYBNPt/XXzRYHNfYtQ1IaSy1xr2T66oQmOdaCiQbGm2JiVlYY4WSLyfFem2v1wYyZ3GS9iqv8Ax6iiK0Vqpv1qSnv1JnIlCbKMyozV1/FkbaQu0hOOqm5LU0gVFApD41/jf3UQAYLTzWRitOJ
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261009223027099003)(261102123227099003)(261021121427099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(4143699003)(4133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?M1VraEt2bU05WmlJOXl1bE9CN3F5OG9PNDVrMTJKSFg0ck9RL3pVMk1lZHo2?=
 =?utf-8?B?MEJmclVOSytoUmhORmZLUTVRMXhTQWVZeUJqSit1WSt6UGM3WjBlS1R4Sldh?=
 =?utf-8?B?Z243MGxmeEF5enY2UVU0V2hKUXpFdW44UjZoZVBDTlN2dTBRTnpyOS8xVFNC?=
 =?utf-8?B?OVFoOUV4NEtTbkZueEtDZlpPaDdWcG55YUVtdVB0b3c3K0lwdmZKajJSbjdN?=
 =?utf-8?B?ZGw4Y09WOGRPWTUvb1ErR2loclV3NlBuNHVKMW9kd1B0c1BwNzlSVnZoVUZY?=
 =?utf-8?B?TkRmVlQ1eTl4VUhTTXRBc2R0WHJ0bUo3am1ZTjE2UldJYURFOEgwTUZFUGU1?=
 =?utf-8?B?WUtEV05URVVTdU15N0ZUREpXS3V1ZHdQTEp4VGt4YTZGYzQrWFdHZHFxVlow?=
 =?utf-8?B?UzFzRDF6c2dLMUt6b0NxRjluWk10TVdTOTVRN3VBTzlLYkp2bGFnOU1rcHE3?=
 =?utf-8?B?aFpFR0Q4Sk9iaWwxVnk0K3BvTS9MSkY2K2I1eE9zRkQ1TFNyeEVTb1phbWpk?=
 =?utf-8?B?cHRtT0I3QXVnTlFMN2UzY050Qlg5NVBISk44SWFFVHE3SmZNY04rZEJpYnQz?=
 =?utf-8?B?N0MvUkFYcjEyUWZhZ1UxY3pKa0gyNHdyQi9WK0Z4ZWZGWHYzcm9zU2t4M3Rt?=
 =?utf-8?B?eEpDaXhWcU9XSVA1ZnBTSVI5bG9BRGhRZlpvY0x0a0FNeEVybEI5MkdVMDY5?=
 =?utf-8?B?L2tick9aNGpWY2s1NGhuV3llaEo5SE1PaUNqRW9sZk00Snh6SmVxSDRqaHI1?=
 =?utf-8?B?eHhiM3NhenBxZU1KQ3phWDNabEx1aisreDB5ZE9JUENsUGFUVExERmJwL0Vt?=
 =?utf-8?B?bFplTWduVGdGcHQzZ2tkSXlIUnpaZ2RpVEFieFRtZ0gxU1pJOElleUMzME5x?=
 =?utf-8?B?OUQ5ckdCSnJ4OWNPYUJlZ2htT1c3NVczUTB1S0dBb0h1Vi9aSktCdlNvQUZJ?=
 =?utf-8?B?Rlc3MjJ3MnFEcVM4NDN6ZkszOWQ3ZU1lWEFITmRYWlJidEdIRnU0bW8raXQy?=
 =?utf-8?B?d0w5UlZWaU5CZ1lKczZXWm5kdC9ZTGViQXh3L3F4emNrRXdQV1BBTkFNaUda?=
 =?utf-8?B?TlVkanhOakc0dHhnYmFZcGRiSkxnZ0dKQm5oN2F1VkVLOWVSRVFPSFFzV1B4?=
 =?utf-8?B?VWVRUHQxTll2b2h0UkhVTWNucnVwOWFTQ3lTQjdRRWh1M1dFdjhmQUhiZ1Iv?=
 =?utf-8?B?LzAvVmJhY09pM05tTDUvclAyNk9VSzF0NWxLdVZkUGhpVlY3NlNmTXQwODZQ?=
 =?utf-8?B?dGQ1QlRWVU4zSHQ4dnBLelhBUExVR1hmdjNzcVcyazl5ZnRkUzBiWUhpK2Jn?=
 =?utf-8?B?cS82RHBKS001UGtxRXhVbitJTW1XNDVGQ3VxSWJHS2xXU1o2eDVhOXFGbWtJ?=
 =?utf-8?B?b29GdlFyNTZpakRhaHBqSmdoeFdka2ovREpsZmRkd1dyL2I0VmpxTWRFQ1pH?=
 =?utf-8?B?OUR0Z29QWWJWU092MlAwNzFvZW9Wa1pUWFVGdjNXeVFxVzdKaVdyV1VlbXNU?=
 =?utf-8?B?SGhDZnR1YzNSR3JCQ2RtdkpDNkdhbW9pN3haZlNGY1ExQ1I2Nml1OXBnOEhY?=
 =?utf-8?B?QVBPMTRCbjFoSVNtWXhGOUFaT0RZSE9XM3R3eHB0MzJJeFhnQVNack13c1Z2?=
 =?utf-8?B?Ym13ZlRjbGtwQVFUVHZndldMQngvVk93aGIvMVZ4amFwWnFtN1RGdW5nK0Fk?=
 =?utf-8?B?ZkJUNXRvTjdqcWwxemtFMnhlOU1iOUlEQVd2L09VOWpzWjgwRGlzL3hxYVZh?=
 =?utf-8?B?SVRSbENXbk9wNEUwa0RpdHZyaGJ0SE1hWDVWS2RJbjBmVkZYZEN0SXNubHF4?=
 =?utf-8?B?VG1DOSt5OXhPVDVQNlJEWkUwMEpWb1JBcjlOdFh5czIzbit4dzJCdlptT1ZM?=
 =?utf-8?B?cmZiSmMyRzVrUEtsNHpRR090aUVnUExBZmdjMkFWUzVJb2lWL1NmcXZMTUtY?=
 =?utf-8?B?OGZxdzUrbmtQNmp0cThQbmE5UkZZYUwwdjRhdDc5eEUxNkdXOURvNEdkamZE?=
 =?utf-8?B?QVJqWjF2UzkydzVrczN5NS9lVzRyMGdrdnRBeTF2d09wakhaRWhHcHJod2ts?=
 =?utf-8?B?VGJRcmZrRi9MMjJuZW1pNHYydm9lcEpST1VldnVEOERwQ3pnUUFodGc4ZVRl?=
 =?utf-8?B?aHhQSk16MXpKcHo1Z015NEkrbExnM3Jzd2lsaklWK0xia2E4dzFackcxOXV3?=
 =?utf-8?B?bXFlZTRBM0dCejhiUHA2RFpOV2lTaEhHNS9wc1B2ZjZKdndoeEVhVVJjdVZZ?=
 =?utf-8?B?dVcyWkNwelRDellOV0tXeHNrcEd6MkIrY3BBWkVWMGFRK0dNZ1RNN2Z3YUtz?=
 =?utf-8?B?NFoyK1ljQlVGL0JpMkRGRnlpbjhpL3hRMEx0a05XNnRGQThNNVROZz09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 660a194d-9301-497e-1100-08df5eaf417e
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 15:38:12.1821
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dy97yGfPsxeIIIixOu/4JrDcdalggbOR8jqs+AnOQGjf9m1uxJZDqI14Wj1xDINtKrSIwQ/+jxi3GutxNyHymA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR03MB10528
X-purgate-ID: tlsNG-d62444/1797781098-BC8E15FD-C812A695/0/0
X-purgate-type: clean
X-purgate-size: 7377
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 12/14/26 07:01, Mykola Kvach wrote:
> Hi Stefano, Milan,
> 
> On Sat, Dec 12, 2026 at 4:47 AM Stefano Stabellini
> <sstabellini@kernel.org> wrote:
>>
>> On Tue, 3 Nov 2026, Milan Djokic wrote:
>>> From: Rahul Singh <rahul.singh@arm.com>
>>>
>>> Add support for virtual cmdqueue handling for guests
>>>
>>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>>
>> arm_vsmmu_handle_cmds() should handle at most VSMMU_CMDQ_BUDGET (256)
>> commands per call and leaves the rest in the queue. Otherwise one write
>> to CMDQ_PROD could run up to 2^19 commands inside Xen. Reads of
>> CMDQ_CONS should call arm_vsmmu_handle_cmds() too so that the queued
>> commands still make progress. See below.
>>
>> ---
>>
>> xen/arm: vsmmuv3: Add support for cmdqueue handling
>>
>> From: Rahul Singh <rahul.singh@arm.com>
>>
>> Add support for virtual cmdqueue handling for guests
>>
>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>> [stefano: handle at most VSMMU_CMDQ_BUDGET commands per trap and
>>   continue on CMDQ_CONS reads, so a guest cannot keep a pCPU in Xen
>>   for a whole command queue]
>> Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
>> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
>> Link: https://lore.kernel.org/r/0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com
>> ---
>>   xen/drivers/passthrough/arm/vsmmu-v3.c | 136 +++++++++++++++++++++++++
>>   1 file changed, 136 insertions(+)
>>
>> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
>> index e471b3c44e68..d0ad8eebc711 100644
>> --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
>> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
>> @@ -8,6 +8,7 @@
>>    * This needs to be fully handled in the future.
>>    */
>>
>> +#include <xen/guest_access.h>
>>   #include <xen/param.h>
>>   #include <xen/sched.h>
>>   #include <xen/domain-layout.h>
>> @@ -57,6 +58,56 @@
>>   #define SMMU_EVTQS          19
>>   #define DWORDS_BYTES        8
>>
>> +/*
>> + * SMMUv3 command definitions
>> + * Some commands are fully handled by the emulation layer, while others are
>> + * currently treated as architectural no-ops because the required behavior
>> + * is either implicitly guaranteed by Xen or not yet modeled explicitly.
>> + *
>> + * Emulation handled commands:
>> + *
>> + * - CMD_CFGI_STE
>> + * - CMD_TLBI_NH_ASID
>> + * - CMD_TLBI_NSNH_ALL
>> + * - CMD_TLBI_NH_VA
>> + *
>> + * No-op/Implicitly handled commands:
>> + *
>> + * - CMD_SYNC
>> + * - CMD_PREFETCH_CFG
>> + * - CMD_CFGI_CD
>> + * - CMD_CFGI_CD_ALL
>> + * - CMD_CFGI_ALL
>> + *
>> + * TODO: Remaining architecture-defined commands are not supported (error
>> + * produced), due to lack of support in SMMUv3 driver / emulation layer
>> + * TODO: Range / per-device invalidation not supported atm
>> + */
>> +#define CMDQ_OP_PREFETCH_CFG    0x1
>> +#define CMDQ_OP_CFGI_STE        0x3
>> +#define CMDQ_OP_CFGI_ALL        0x4
>> +#define CMDQ_OP_CFGI_CD         0x5
>> +#define CMDQ_OP_CFGI_CD_ALL     0x6
>> +#define CMDQ_OP_TLBI_NH_ASID    0x11
>> +#define CMDQ_OP_TLBI_NH_VA      0x12
>> +#define CMDQ_OP_TLBI_NSNH_ALL   0x30
>> +#define CMDQ_OP_CMD_SYNC        0x46
>> +
>> +/*
>> + * Commands handled per trap. The rest stay queued and are handled on the
>> + * next CMDQ_PROD write or CMDQ_CONS read, which a guest waiting for its
>> + * commands to complete keeps doing.
>> + */
>> +#define VSMMU_CMDQ_BUDGET   256
>> +
>> +/* Queue Handling */
>> +#define Q_BASE(q)       ((q)->q_base & Q_BASE_ADDR_MASK)
>> +#define Q_CONS_ENT(q)   (Q_BASE(q) + Q_IDX(q, (q)->cons) * (q)->ent_size)
>> +#define Q_PROD_ENT(q)   (Q_BASE(q) + Q_IDX(q, (q)->prod) * (q)->ent_size)
>> +
>> +/* Helper Macros */
>> +#define smmu_cmd_get_command(x)     FIELD_GET(CMDQ_0_OP, x)
>> +
>>   /* virtual smmu queue */
>>   struct arm_vsmmu_queue {
>>       uint64_t    q_base; /* base register */
>> @@ -123,6 +174,84 @@ static inline bool smmu_get_evtq_enabled(struct virt_smmu *smmu)
>>       spin_unlock(&smmu->cr0_lock);
>>
>>       return enabled;
>> +};
>> +
>> +/* Queue manipulation functions */
>> +static bool queue_empty(struct arm_vsmmu_queue *q)
>> +{
>> +    return Q_IDX(q, q->prod) == Q_IDX(q, q->cons) &&
>> +           Q_WRP(q, q->prod) == Q_WRP(q, q->cons);
>> +}
>> +
>> +static void queue_inc_cons(struct arm_vsmmu_queue *q)
>> +{
>> +    uint32_t cons = (Q_WRP(q, q->cons) | Q_IDX(q, q->cons)) + 1;
>> +    q->cons = Q_OVF(q->cons) | Q_WRP(q, cons) | Q_IDX(q, cons);
>> +}
>> +
>> +static void dump_smmu_command(uint64_t *command)
>> +{
>> +    gprintk(XENLOG_ERR, "cmd 0x%02llx: %016"PRIx64" %016"PRIx64"\n",
>> +             smmu_cmd_get_command(command[0]), command[0], command[1]);
>> +}
>> +static int arm_vsmmu_handle_cmds(struct virt_smmu *smmu)
>> +{
>> +    struct arm_vsmmu_queue *q = &smmu->cmdq;
>> +    struct domain *d = smmu->d;
>> +    uint64_t command[CMDQ_ENT_DWORDS];
>> +    paddr_t addr;
>> +    unsigned int budget = VSMMU_CMDQ_BUDGET;
>> +    int ret = 0;
>> +
>> +    if ( !smmu_get_cmdq_enabled(smmu) )
>> +        return 0;
> 
> What if the guest fills the command queue before enabling it?
> 
> Should we also call arm_vsmmu_handle_cmds() when CMDQEN
> changes from 0 to 1?
> 
> See Arm IHI 0070 G.b, section 6.3.9.3.
> 

That's correct. I'll trigger arm_vsmmu_handle_cmds()
when CMDQEN transitions from 0 to 1.

>> +
>> +    while ( !queue_empty(q) && budget-- )
>> +    {
>> +        int ret;
> 
> Could you please remove this declaration?
> It shadows the outer ret and violates MISRA C Rule 5.3.
> 

Will do, thanks.

>> +
>> +        addr = Q_CONS_ENT(q);
>> +        ret = access_guest_memory_by_gpa(d, addr, command,
>> +                                         sizeof(command), false);
>> +        if ( ret ) {
>> +            queue_inc_cons(q);
>> +            return ret;
>> +        }
>> +
>> +        switch ( smmu_cmd_get_command(command[0]) )
>> +        {
>> +        case CMDQ_OP_CFGI_STE:
>> +            break;
>> +        case CMDQ_OP_PREFETCH_CFG:
>> +        case CMDQ_OP_CFGI_CD:
> 
> I see that CD runtime updates are listed as unsupported
> in the design document.
> 
> However, even with S1CDMax=0, the physical SMMU can cache
> the CD.
> 
> What happens if the guest updates the CD without changing
> its address, for example, when changing the ASID or TTBR?
> 
> In this case, the STE may stay unchanged and the guest
> may only issue CMD_CFGI_CD followed by CMD_SYNC.
> 
> How do we invalidate the cached CD in this case?
> 
> See Arm IHI 0070 G.b, sections 4.3.3 and 4.3.7.
> 

You're right that even with S1CDMax = 0, the physical
SMMU can cache the CD, and updates to the CD contents may
not involve any changes to the STE.

The current implementation does not propagate guest CFGI_CD
commands to the physical SMMU, so such updates would not
invalidate the cached CD. I'll need to address this by
adding the corresponding CD invalidation handling in the physical
SMMU driver path, including the required synchronization.

> Best regards,
> Mykola

BR,
Milan


