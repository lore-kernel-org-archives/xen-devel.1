Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE3B606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=BiAJjqbX
Received: from list by lists.xenproject.org with outflank-mailman.1539987.1717924 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeVvw-0006th-Ip; Fri, 18 Dec 2026 11:15:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539987.1717924; Fri, 18 Dec 2026 11:15:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeVvw-0006ta-F1; Fri, 18 Dec 2026 11:15:32 +0000
Received: by outflank-mailman (input) for mailman id 1539987;
 Fri, 18 Dec 2026 11:15:30 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xeVvu-0006tU-LB
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 11:15:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeVvt-00HaLb-Nh
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 12:15:29 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2515cc-8faa-0a2a0a5109dd-0a2a4503d4ae-8
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:15:29 +0100
Received: from [52.101.70.126]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2515d1-fae8-0a2a45030019-3465467ed26c-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 12:15:29 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by AMBPR03MB11694.eurprd03.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:15:28 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:15:27 +0000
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
 b=OeTQTOLENSXcRlnXqWKaZl1zdBuBXa08b2CL3Q/NFoV2Gg/mo+knKvqk+CE3eh84256tuZhBwYdcZ2DsoEV9iwKCsEeZVHTzp6bYz3YlZjfnFhDm5+2oBIWPuIAlkoVjAm0mXeDr4oeSIKBt41VQpbNvQe0HHljINc2/LmbXzP8QqQn2hLDfJof+522jtVmwaDKD18FlEtitNO3xnTEM/N7OQBl5xI4ni7NwzYcDReC5In6QaSrgbLM3CzIawELoAHWVS5PfLKs8Ypi0p1Qz0d5VlV+SXR62cLHwnHn9jyGEXbf/DO3NVSJUoodDtpKCI44ezuZ7EMaKRykk5mZIOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AvqlWLW+/IjSBpQB0zOlaYPPzya1j6cyr5BE0nYkWls=;
 b=CwdsPdMPqiHkCHgNWkziQIV9dl1IVE7Zoch7m/QVXeqPBfRj8WrOO8riPuBgOts+kG1NKOylJ7ybWGXX/4NNWWW9qA9ipEbpBJ1B+JZflij/n1IEnF12ZT9SeeoEicllI48ycdYex/1mHs6oT4d74dCp5uAZ3balXZFDhVBEFXtWkXGxA8eE/gqicUrVJ5TGYmwcar4nq2Ot8129ZujwTbMfuVqxY1rHJC4obGSeJJQPj2tjGrkf2Zd9W7MP1OazTFgjuV7U1+hh8/dMJ5u0qXmICEUsUJUBskuERBdf4SIkvRfm/cg3WCwa3sHkyk0XTjtVe/dnxe/XIyHDc7Kchg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AvqlWLW+/IjSBpQB0zOlaYPPzya1j6cyr5BE0nYkWls=;
 b=BiAJjqbXs34t4unxBLPp9aMHgq7ZGPkDAZDCxxm+aCTX+njctys7J+OEbOLdkGaQsvpuhmrAz8tvGDbn5KYHUWZ0nyeNKGSianF89YKtu9zdrirJ/PyWgUjeNH20eqKnsTKrQ+jjU/C6BZLOm7KAdC8AFr/yqGNNnGO+U2KPo5EcofrFjKQz79jjdOA9fU7Oao1CHSADZe1bQR4iJG05DUb6RPgsKgEG1QPrtCqALutZ75qCWFtt7p7c4bXYf6SIh0R9mkeluE3ZkGAKjpNwA/Oktvaz1a5zndmB+CVpBUI23XZPZxb1FmS5gnnSjBpYqEU/RExunB7FLkMNhhvaLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <9222f97c-1174-40a2-9909-5e7a4eb157e7@epam.com>
Date: Fri, 18 Dec 2026 12:15:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 08/22] xen/arm: vsmmuv3: Add support for registers
 emulation
To: Mykola Kvach <xakep.amatop@gmail.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Rahul Singh <rahul.singh@arm.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <4f7bd0e5cbe5e46f3ba12a7276ca9a49635d6b95.1793726692.git.milan_djokic@epam.com>
 <CAGeoDV_Pe+mm0yJMtXHgfVjDg-_0YkoytrM3yQc7W=nu_qk6Xw@mail.gmail.com>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <CAGeoDV_Pe+mm0yJMtXHgfVjDg-_0YkoytrM3yQc7W=nu_qk6Xw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI4PEPF000001C3.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::84d) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|AMBPR03MB11694:EE_
X-MS-PublicTrafficType: Email
client-request-id: a7752225-c0d4-47b0-a1f2-737ff8ae5ca0
request-id: 853e11bc-8997-4daa-d682-08df5cf8384a
X-MS-Office365-Filtering-Correlation-Id: 853e11bc-8997-4daa-d682-08df5cf8384a
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|56012099006|6133799003|22082099003|18002099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 FvMXrj+SX4OMIZar9MIykZLbmVT8qdKHOobmBfA51gzqPbzYaY5XDtLLdFz5uOCBfGLCVmp1iJdA8AHITrLcLsNaqYQKvSkICUqcBUzArae1dETvefDbO9EASNozuC9SAsolCqTjMGOsM1MdGbsqEfrqS6+ZeB+cTi/gc9PVFh2s/2Ccgr3/I+G7VaoPmXYzU9CteDZxGydQbC3IdsW684Dq8Mt0F3e39IJA9ppOhdCQXau6rS+aSSdN6WhnxZX0AjG7zFW95QDvcxbq4lWU+MKx6iIXAxPYPPeFoNDGoYPcZ2b+M7ahPCK9v95VUI1vI+rHOaDtQsz1JHC+tol9iQ7F0JbR6fUO0sd6K87xVMFlmbE95kO+P9icQ6VrZi3AzAM+sUWaVkVS1+dAibeuh/NBZVfoOI44hYqGkoO5XPiLjBudhuNBIFqBBVBjpczM6zOLJCXUyxhuauEMyuTlUUC6xV06vXNOYU0g+WubT0pH2K5dVi7cULRzHgAxV6uAzMIkIGT8Fzq5ds6cw/+JCXGkdiBUwvuq11fdJm17m2mOfPDpQHfpFrh2k9CHOP3YScqBr1XA4Zn4LddfVZzxoH4BvyYkLAmEHhK/ARufn/h7SX1ML/MGZOQXJX+MZWLrUOPQnfRRPfcEw2Gb7eEaRiLdwUhFjV6zc52YIJh0HOM=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(56012099006)(6133799003)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?OHNkcHVNV3h3RVpJNmhDVzl6cnZYUFBvL29GL1VXN1BiS1JtVXVRU0xwbU5x?=
 =?utf-8?B?ZlJ4SlRIZDk2STVzRmdmSVNPUUUrQUh5UUgrUmxaTXowQ3R0YnBYOVMvbTUx?=
 =?utf-8?B?L29IRkl0S0pUVi9kTmxGVUpFQXZrRmlZYW8xSVQvWVRLbnNNYjN4RmJnN09y?=
 =?utf-8?B?VzJ2ZU5sTStUNTNUTFQvMlZXaXhIc3ZXc0U3OU93SHJZU3l2eXE2SWduMldX?=
 =?utf-8?B?dXJRcVNNeEdtVk4vWG1wMFpSalk1YjNOd01XZXlINlE2aTJqYmZpVUdlSklG?=
 =?utf-8?B?b29MV0xYb3BiRWNvSitsdlBtenltbmp0OERFR0R1ekk3b2dKRk5SWng1L2Uv?=
 =?utf-8?B?c045Sy9BYWdvQUNCSzA5dWhRQndPMkdpMmdyNUtUeTAxQjdBa0RSKzR2MDZl?=
 =?utf-8?B?Q1FvZndESkVjT0V4ZkdKT3JaMkJPT0c2RTN2KzN2bzhkUmNBOGp2cHNPZDhS?=
 =?utf-8?B?dExwaVpPME12WnNWN2RtY2Ivc1ZxYWNPV0ZaWEQwdXlZT1dTaFlldjA3WldV?=
 =?utf-8?B?dHJjRE12bU52N3lWWFphcmJmbFMraERKRGdxSVVjbXptakhYMCsrbnlWaS9q?=
 =?utf-8?B?Z09vZXZFSk0yOFJaUzg1d3JqMCtMeldpTWNPQms0anZNNk5lakxjclpZc3ZI?=
 =?utf-8?B?UmQ2TEhvMXlxZ0xhMmpadk4vUTIzTGJoWko2TDM4dUpnOUtCWUp4cjhDWVF2?=
 =?utf-8?B?N0xjOE5rbUdic2I3U1QrMkJUbWV6VGUzN0UwUFdwMmp3R21SMjhaY1FvOUls?=
 =?utf-8?B?d3R6U2NybkxBN2Qzejlhb0dKaEFqUmdPQU9IeVJyaVlLN1BZVkZjajVsdkhi?=
 =?utf-8?B?K2FuYXRCNk50dlBYV2VnQURobWplV3d1WlU5a0dMc2h3MEIwSVEvUjlGZ0hz?=
 =?utf-8?B?blpJQTNBUUY5Y2hSMU5SWjB3VG96elJlYXBTMUc5YkQxZnRna1EvNDZscmdy?=
 =?utf-8?B?aC9rK1c1UDlvOFJvTGlUeVgwalBybzhSbnBPMkVaTCt1N2NzY2tKWTMvbVJj?=
 =?utf-8?B?QVpDaHVRZnIyaGJybVhRRHJOV0NmQ2dBOUpiZFlOUW16T3BRblZBYVlKY08w?=
 =?utf-8?B?alR1ejZlQldqU3NyZ3dBaDVKTTdiUnprNExYS1d5VlpGcGZZRFZERWFDSXlT?=
 =?utf-8?B?M3BtMU1HUmN5d2xPZmdLSGRGa1dJMUkzd2VEd2dPTVFGUEpqV2tpa2E5dzdT?=
 =?utf-8?B?Vk13Wlg4OVhlSzY0MTFGV296Y1Bkelg0ay9JVXFnbERoRmQrRjk0Q29sQXJI?=
 =?utf-8?B?OXhvS0xMcmZZYWIvcWxKZktiVVU5Z2tOa3BZNEpLdU1BY0htTzlUY2Ixa2Zn?=
 =?utf-8?B?T3dMbFpaQ2hKc1VxOW5lTXh2RkE0cm5mblp1OC9rVHlURzZ3a1NJQ1BzeWFh?=
 =?utf-8?B?Y1dxQnRlV09reis0cTNYeEtKSDZNT1gzSzBza2dYOUtsT0ZsYnFUWGZWeWRl?=
 =?utf-8?B?emdhNmt0TXdTY2ZKQ01vTndCNE1kWkg1bko3TEZsaklBN0xwVHYxeG1IRHB4?=
 =?utf-8?B?Uk9NbWtxKzhlbkd3cWN3Wk9qUDRMaXNtZVN4aUJLNnVabnZ2aS9tSnlNeEFX?=
 =?utf-8?B?SXZwUTJiMm83SFM1TTFoVlZTRlVJQmpHYTRrd3E1d0hkeGFCeUVjTGRScURN?=
 =?utf-8?B?VjNqVlI3THpjMTlnQThsMzRsKzM2MVJPajVvRXBGK2ZyUDdKYVdobldZaEp6?=
 =?utf-8?B?enFOa1JpNC9KMWhhenJrbW5kR3V4LzAzWHUweWU1c0RJU2hXM00xSnk5dk5r?=
 =?utf-8?B?ZS9Od0hmbFUrWnRaODBmRm91bWxYdDJuaTVIRElFOHZpQURaS1VCckRXZ0tm?=
 =?utf-8?B?RzE2cGhadTJhdlNFZ1hKZmkrSXBma1YxL2lJNVAxRmNaeFZpUVVJL0JaZWxV?=
 =?utf-8?B?N0hHK3E3RUVoUmNCOFdUZ3RmWFZUKzBzRXkxUjdINmhZSEVoUmt0ajdHWFRM?=
 =?utf-8?B?WHRjNkdGTTh6VGdUVno5VFladW85TVhMa2xFYVl1UXpyaTVOOE01WlBBN2Uz?=
 =?utf-8?B?bzNSWTB5WTZ3RTVkT2lxYkcxQXRNaWdFUUZZdkZqcDZSTnVKRDltQVRxYzRn?=
 =?utf-8?B?QmlLUXJMWkY2MGNZT2ZyRkxhZVd0UXNITitWQyt1SXVyeCtiOFpJQ2ViaDA4?=
 =?utf-8?B?MnVYeEpFU05SbVVkV05IZll5YmVrWkdxK2p1S0dSdi90ZVFyaG9UVFZKbEFa?=
 =?utf-8?B?Q2c0ZUh5SDg4TXdxbkIwM3NXOXo1WXZaajVHSUtTVDdPdkF5Vm9EamFrUjRh?=
 =?utf-8?B?V1V1V0JjTUpxbE14V1RKQy9HRHMzZ0s3MTBnSGRwb0NpSXdkQ2FELzVXS0RI?=
 =?utf-8?B?WVNLSnEyQy8wUERmLyt5LzN5Wm5uTEJpRUt4SytyMWxGWERkYTBWZz09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 853e11bc-8997-4daa-d682-08df5cf8384a
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:15:27.8436
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rayfoj+g0uvP39Qwj1Ev83HnOPy5JvJxJhFz2Ht+0Mull2pOOOywOdk+xyuZEDvAMAjOymNjIY1AF1oMxyX9dA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR03MB11694
X-purgate-ID: tlsNG-33051d/1797592529-7468B4E9-CA2F3726/0/0
X-purgate-type: clean
X-purgate-size: 17902
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 12/14/26 09:52, Mykola Kvach wrote:
> On Tue, Nov 3, 2026 at 7:30 PM Milan Djokic <milan_djokic@epam.com> wrote:
>>
>> From: Rahul Singh <rahul.singh@arm.com>
>>
>> Add initial support for various emulated registers for virtual SMMUv3
>> for guests and also add support for virtual cmdq and eventq.
>>
>> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
>> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>> ---
>>   xen/drivers/passthrough/arm/vsmmu-v3.c | 573 ++++++++++++++++++++++++-
>>   1 file changed, 571 insertions(+), 2 deletions(-)
>>
>> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthrough/arm/vsmmu-v3.c
>> index e3ef68d193..070fe7af79 100644
>> --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
>> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
>> @@ -1,31 +1,589 @@
>>   /* SPDX-License-Identifier: (GPL-2.0-or-later OR BSD-2-Clause) */
>>
>> +/*
>> + * IOMMU stage-1 emulation for ARM SMMUv3.
>> + *
>> + * TODO: Using ARM generic implementer/product/variant to avoid activating
>> + * errata workarounds in the guest driver due to emulation layer.
>> + * This needs to be fully handled in the future.
>> + */
>> +
>>   #include <xen/param.h>
>>   #include <xen/sched.h>
>>   #include <xen/domain-layout.h>
>>   #include <asm/mmio.h>
>> +#include <asm/vgic-emul.h>
>>   #include <asm/viommu.h>
>> +#include <asm/vreg.h>
>>
>>   #include "smmu-v3.h"
>>   #include "vsmmu-v3.h"
>>
>> +/* Register Definition */
>> +#define ARM_SMMU_IDR2       0x8
>> +#define ARM_SMMU_IDR3       0xc
>> +#define ARM_SMMU_IDR4       0x10
>> +#define IDR0_TERM_MODEL     (1 << 26)
>> +#define IDR3_RIL            (1 << 10)
>> +/* Only CMDQ, EVENTQ and SMMUEN supported */
>> +#define CR0_RESERVED        0xFFFFFFF2U
>> +/* TODO: Right now only 16-bit SID size is supported */
>> +#define SMMU_IDR1_SIDSIZE   16
>> +/* The CMDQ/EVTQ sizes are currently set to the architectural maximum. */
>> +#define SMMU_CMDQS          19
>> +#define SMMU_EVTQS          19
>> +#define DWORDS_BYTES        8
>> +
>> +/* virtual smmu queue */
>> +struct arm_vsmmu_queue {
>> +    uint64_t    q_base; /* base register */
>> +    uint32_t    prod;
>> +    uint32_t    cons;
>> +    uint8_t     ent_size;
>> +    uint8_t     max_n_shift;
>> +};
>> +
>>   struct virt_smmu {
>>       struct      domain *d;
>>       struct      list_head viommu_list;
>>       uint32_t    features;
>> +    paddr_t     addr;
>> +    uint32_t    cr[3];
>> +    uint32_t    cr0ack;
>> +    uint32_t    gerror;
>> +    uint32_t    gerrorn;
>> +    uint32_t    strtab_base_cfg;
>> +    uint64_t    strtab_base;
>> +    uint32_t    irq_ctrl;
>> +    uint64_t    gerror_irq_cfg0;
>> +    uint64_t    evtq_irq_cfg0;
>> +    struct      arm_vsmmu_queue evtq, cmdq;
>> +    spinlock_t  cmd_queue_lock;
>> +    spinlock_t  evt_queue_lock;
>> +    spinlock_t  gerror_lock;
>> +    spinlock_t  cr0_lock;
>> +    spinlock_t  cr1_lock;
>> +    spinlock_t  cr2_lock;
>> +    spinlock_t  strtab_cfg_lock;
>> +    spinlock_t  irq_cfg_lock;
>>   };
>>
>> +/* Helper functions */
>> +static inline bool smmu_get_smmu_enabled(struct virt_smmu *smmu)
>> +{
>> +    bool enabled;
>> +
>> +    spin_lock(&smmu->cr0_lock);
>> +    enabled = FIELD_GET(CR0_SMMUEN, smmu->cr[0]);
>> +    spin_unlock(&smmu->cr0_lock);
>> +
>> +    return enabled;
>> +}
>> +
>> +static inline bool smmu_get_cmdq_enabled(struct virt_smmu *smmu)
>> +{
>> +    bool enabled;
>> +
>> +    spin_lock(&smmu->cr0_lock);
>> +    enabled = FIELD_GET(CR0_CMDQEN, smmu->cr[0]);
>> +    spin_unlock(&smmu->cr0_lock);
>> +
>> +    return enabled;
>> +}
>> +
>> +static inline bool smmu_get_evtq_enabled(struct virt_smmu *smmu)
>> +{
>> +    bool enabled;
>> +
>> +    spin_lock(&smmu->cr0_lock);
>> +    enabled = FIELD_GET(CR0_EVTQEN, smmu->cr[0]);
>> +    spin_unlock(&smmu->cr0_lock);
>> +
>> +    return enabled;
>> +}
>> +
>>   static int vsmmuv3_mmio_write(struct vcpu *v, mmio_info_t *info,
>>                                 register_t r, void *priv)
>>   {
>> -    BUG_ON("unimplemented");
>> +    struct virt_smmu *smmu = priv;
>> +    uint64_t reg;
>> +    uint32_t reg32;
>> +    struct hsr_dabt dabt = info->dabt;
>> +    uint64_t offset = info->gpa - smmu->addr;
>> +
>> +    if ( offset & 0x10000 )
>> +    {
>> +        /* page 1 */
>> +        switch ( info->gpa & 0xffff )
>> +        {
>> +        case VREG32(ARM_SMMU_EVTQ_PROD):
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            /*  Write allowed only when SMMU_CR0.EVTQEN == 0 */
>> +            if ( smmu_get_evtq_enabled(smmu) )
>> +                break;
>> +            spin_lock(&smmu->evt_queue_lock);
>> +            reg32 = smmu->evtq.prod;
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->evtq.prod = reg32;
>> +            spin_unlock(&smmu->evt_queue_lock);
>> +            break;
>> +        case VREG32(ARM_SMMU_EVTQ_CONS):
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            spin_lock(&smmu->evt_queue_lock);
>> +            reg32 = smmu->evtq.cons;
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->evtq.cons = reg32;
>> +            spin_unlock(&smmu->evt_queue_lock);
>> +            break;
>> +        default:
>> +            printk(XENLOG_G_ERR
>> +                "%pd: vSMMUv3: unhandled write r%d offset %"PRIpaddr"\n",
>> +                v->domain, info->dabt.reg, (unsigned long)info->gpa & 0xffff);
>> +            return IO_HANDLED;
>> +        }
>> +    }
>> +    else
>> +    {
>> +        /* page 0 */
>> +        switch ( info->gpa & 0xffff )
>> +        {
>> +        case VREG32(ARM_SMMU_CR0):
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            spin_lock(&smmu->cr0_lock);
>> +            reg32 = smmu->cr[0];
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->cr[0] = reg32;
>> +            smmu->cr0ack = reg32 & ~CR0_RESERVED;
> 
> Do we need to synchronize this with arm_vsmmu_write_evtq()?
> 
> Events can be forwarded from a Xen tasklet, independently
> of guest command processing.
> 
> How do we make sure that an ongoing event queue write has
> finished before clearing EVENTQEN in CR0ACK?
> 
> See Arm IHI 0070 H.a, section 6.3.9.4.
> 

Currently, synchronization is only performed when checking whether the 
event queue is enabled at the beginning of arm_vsmmu_write_evtq(). 
However, you're right that we need to synchronize the entire event queue 
write operation, since there is no guarantee that the event queue 
remains enabled throughout the operation.

> 
> How do we handle disabling the virtual SMMU?
> 
> I couldn't find any emulation of GBPA. What happens to the
> physical STEs when the guest clears CR0.SMMUEN?
> 
> Shouldn't new transactions bypass guest Stage 1 or be aborted,
> depending on GBPA.ABORT, once CR0ACK.SMMUEN is clear?
> 
> See Arm IHI 0070 H.a, sections 6.3.9.6 and 6.3.15.
> 

GBPA is currently not emulated, and the handling of CR0.SMMUEN being 
cleared is incomplete.

Currently, we don't handle the corresponding changes to the physical 
STEs when the guest disables the virtual SMMU. I'll look into 
implementing the required behaviour, including the GBPA emulation and 
ensuring that new transactions either bypass guest Stage 1 or are 
aborted, depending on GBPA.ABORT, once CR0ACK.SMMUEN is clear.

> 
>> +            spin_unlock(&smmu->cr0_lock);
>> +            break;
>> +
>> +        case VREG32(ARM_SMMU_CR1):
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            spin_lock(&smmu->cr1_lock);
>> +            reg32 = smmu->cr[1];
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->cr[1] = reg32;
>> +            spin_unlock(&smmu->cr1_lock);
>> +            break;
>> +
>> +        case VREG32(ARM_SMMU_CR2):
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
> 
> Could you please ignore writes to CR2 once CR0ACK.SMMUEN is set?
> Arm IHI 0070 H.a, section 6.3.12, says CR2 is read-only at this point.
> 

I will update this, thanks.

>> +            spin_lock(&smmu->cr2_lock);
>> +            reg32 = smmu->cr[2];
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->cr[2] = reg32;
>> +            spin_unlock(&smmu->cr2_lock);
>> +            break;
>> +
>> +        case VREG64(ARM_SMMU_STRTAB_BASE):
>> +            /*  Must only be written when SMMU_CR0.SMMUEN == 0, otherwise ignore */
>> +            if ( smmu_get_smmu_enabled(smmu) )
>> +                break;
>> +            if ( dabt.size != DABT_DOUBLE_WORD && dabt.size != DABT_WORD )
>> +                goto bad_width;
>> +            spin_lock(&smmu->strtab_cfg_lock);
>> +            reg = smmu->strtab_base;
>> +            vreg_reg64_update(&reg, r, info);
>> +            smmu->strtab_base = reg;
>> +            spin_unlock(&smmu->strtab_cfg_lock);
>> +            break;
>> +
>> +        case VREG32(ARM_SMMU_STRTAB_BASE_CFG):
>> +            /*  Must only be written when SMMU_CR0.SMMUEN == 0, otherwise ignore */
>> +            if ( smmu_get_smmu_enabled(smmu) )
>> +                break;
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            spin_lock(&smmu->strtab_cfg_lock);
>> +            reg32 = smmu->strtab_base_cfg;
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->strtab_base_cfg = reg32;
>> +            spin_unlock(&smmu->strtab_cfg_lock);
>> +            break;
>> +
>> +        case VREG64(ARM_SMMU_CMDQ_BASE):
>> +            /*  Must only be written when SMMU_CR0.CMDQEN == 0, otherwise ignore */
>> +            if ( smmu_get_cmdq_enabled(smmu) )
>> +                break;
>> +            if ( dabt.size != DABT_DOUBLE_WORD && dabt.size != DABT_WORD )
>> +                goto bad_width;
>> +            spin_lock(&smmu->cmd_queue_lock);
>> +            reg = smmu->cmdq.q_base;
>> +            vreg_reg64_update(&reg, r, info);
>> +            smmu->cmdq.q_base = reg;
>> +            smmu->cmdq.max_n_shift = FIELD_GET(Q_BASE_LOG2SIZE, smmu->cmdq.q_base);
>> +            if ( smmu->cmdq.max_n_shift > SMMU_CMDQS )
>> +                smmu->cmdq.max_n_shift = SMMU_CMDQS;
>> +            spin_unlock(&smmu->cmd_queue_lock);
>> +            break;
>> +
>> +        case VREG32(ARM_SMMU_CMDQ_PROD):
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            spin_lock(&smmu->cmd_queue_lock);
>> +            reg32 = smmu->cmdq.prod;
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->cmdq.prod = reg32;
>> +            spin_unlock(&smmu->cmd_queue_lock);
>> +            break;
>> +
>> +        case VREG32(ARM_SMMU_CMDQ_CONS):
>> +            /*  Must only be written when SMMU_CR0.CMDQEN == 0, otherwise ignore */
>> +            if ( smmu_get_cmdq_enabled(smmu) )
>> +                break;
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            spin_lock(&smmu->cmd_queue_lock);
>> +            reg32 = smmu->cmdq.cons;
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->cmdq.cons = reg32;
>> +            spin_unlock(&smmu->cmd_queue_lock);
>> +            break;
>> +
>> +        case VREG64(ARM_SMMU_EVTQ_BASE):
>> +            /*  Must only be written when SMMU_CR0.EVTQEN == 0, otherwise ignore */
>> +            if ( smmu_get_evtq_enabled(smmu) )
>> +                break;
>> +            if ( dabt.size != DABT_DOUBLE_WORD && dabt.size != DABT_WORD )
>> +                goto bad_width;
>> +            spin_lock(&smmu->evt_queue_lock);
>> +            reg = smmu->evtq.q_base;
>> +            vreg_reg64_update(&reg, r, info);
>> +            smmu->evtq.q_base = reg;
>> +            smmu->evtq.max_n_shift = FIELD_GET(Q_BASE_LOG2SIZE, smmu->evtq.q_base);
>> +            if ( smmu->evtq.max_n_shift > SMMU_EVTQS )
>> +                smmu->evtq.max_n_shift = SMMU_EVTQS;
>> +            spin_unlock(&smmu->evt_queue_lock);
>> +            break;
>> +
>> +        case VREG32(ARM_SMMU_IRQ_CTRL):
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            spin_lock(&smmu->irq_cfg_lock);
>> +            reg32 = smmu->irq_ctrl;
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->irq_ctrl = reg32;
>> +            spin_unlock(&smmu->irq_cfg_lock);
>> +            break;
>> +
>> +        case VREG64(ARM_SMMU_GERROR_IRQ_CFG0):
>> +            if ( dabt.size != DABT_DOUBLE_WORD && dabt.size != DABT_WORD )
>> +                goto bad_width;
>> +            spin_lock(&smmu->irq_cfg_lock);
>> +            reg = smmu->gerror_irq_cfg0;
>> +            vreg_reg64_update(&reg, r, info);
>> +            smmu->gerror_irq_cfg0 = reg;
>> +            spin_unlock(&smmu->irq_cfg_lock);
>> +            break;
>> +
>> +        case VREG64(ARM_SMMU_EVTQ_IRQ_CFG0):
>> +            if ( dabt.size != DABT_DOUBLE_WORD && dabt.size != DABT_WORD )
>> +                goto bad_width;
>> +            spin_lock(&smmu->irq_cfg_lock);
>> +            reg = smmu->evtq_irq_cfg0;
>> +            vreg_reg64_update(&reg, r, info);
>> +            smmu->evtq_irq_cfg0 = reg;
>> +            spin_unlock(&smmu->irq_cfg_lock);
>> +            break;
>> +
>> +        case VREG32(ARM_SMMU_GERRORN):
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            spin_lock(&smmu->gerror_lock);
>> +            reg32 = smmu->gerrorn;
>> +            vreg_reg32_update(&reg32, r, info);
>> +            smmu->gerrorn = reg32;
>> +            spin_unlock(&smmu->gerror_lock);
>> +            break;
>> +
>> +        default:
>> +            printk(XENLOG_G_ERR
>> +                "%pd: vSMMUv3: unhandled write r%d offset %"PRIpaddr"\n",
>> +                v->domain, info->dabt.reg, (unsigned long)info->gpa & 0xffff);
>> +            return IO_HANDLED;
>> +        }
>> +    }
>> +
>> +    return IO_HANDLED;
>> +
>> + bad_width:
>> +    gprintk(XENLOG_G_ERR,
>> +            "%pd: vSMMUv3: bad write width %d r%d offset %"PRIpaddr"\n",
>> +            v->domain, dabt.size, dabt.reg, info->gpa & 0xffff);
>>       return IO_HANDLED;
>>   }
>>
>>   static int vsmmuv3_mmio_read(struct vcpu *v, mmio_info_t *info,
>>                                register_t *r, void *priv)
>>   {
>> -    BUG_ON("unimplemented");
>> +    struct virt_smmu *smmu = priv;
>> +    uint64_t reg;
>> +    struct hsr_dabt dabt = info->dabt;
>> +    uint64_t offset = info->gpa - smmu->addr;
>> +
>> +    if ( offset & 0x10000 )
>> +    {
>> +        /* page 1 */
>> +        switch ( info->gpa & 0xffff )
>> +        {
>> +            case VREG32(ARM_SMMU_EVTQ_PROD):
>> +                if ( dabt.size != DABT_WORD ) goto bad_width;
>> +                spin_lock(&smmu->evt_queue_lock);
>> +                *r = vreg_reg32_extract(smmu->evtq.prod, info);
>> +                spin_unlock(&smmu->evt_queue_lock);
>> +                break;
>> +
>> +            case VREG32(ARM_SMMU_EVTQ_CONS):
>> +                if ( dabt.size != DABT_WORD ) goto bad_width;
>> +                spin_lock(&smmu->evt_queue_lock);
>> +                *r = vreg_reg32_extract(smmu->evtq.cons, info);
>> +                spin_unlock(&smmu->evt_queue_lock);
>> +                break;
>> +
>> +            default:
>> +                printk(XENLOG_G_ERR
>> +                    "%pd: vSMMUv3: unhandled read r%d offset %"PRIpaddr"\n",
>> +                    v->domain, info->dabt.reg, (unsigned long)info->gpa & 0xffff);
>> +                return IO_HANDLED;
>> +        }
>> +    }
>> +    else
>> +    {
>> +        /* page 0 */
>> +        switch ( info->gpa & 0xffff )
>> +        {
>> +        case VREG32(ARM_SMMU_IDR0):
>> +            if ( dabt.size != DABT_WORD ) goto bad_width;
>> +            /*
>> +             * Emulated SMMU capabilities.
>> +             *
>> +             * Some architectural capabilities are currently not implemented
>> +             * by the stage-1 emulation layer or underlying Xen SMMU support,
>> +             * therefore they are not advertised atm even if supported by the HW
>> +             */
>> +            reg  = FIELD_PREP(IDR0_S1P, 1) |
>> +                /*
>> +                 * TODO: Coherent access not supported by the emulation atm.
>> +                 * Guest must perform explicit cache clean
>> +                 */
>> +                FIELD_PREP(IDR0_COHACC, 0) |
>> +                /* Transaction stall on fault not implemented */
>> +                FIELD_PREP(IDR0_STALL_MODEL, 1) |
>> +                /* Terminating a transaction with RAZ/WI behavior not implemented */
>> +                FIELD_PREP(IDR0_TERM_MODEL, 1);
>> +
>> +            /* HW reflected capabilities */
>> +            reg |= FIELD_PREP(IDR0_ST_LVL,
>> +                            smmu->features & ARM_SMMU_FEAT_2_LVL_STRTAB ?
>> +                            1 : 0);
> 
> Since Xen walks the guest stream table in software, do we really need
> to depend on physical SMMU support for two-level stream tables?
> 
> We always advertise SIDSIZE = 16, and according to Arm IHI 0070 H.a,
> section 6.3.2, ST_LEVEL must be non-zero if SIDSIZE >= 7.
> 
> Could we always advertise two-level stream table support here?
> 

Yes, that makes sense. Xen walks and decodes the guest stream table in 
software. Therefore, support for two-level guest stream tables does not 
depend on the corresponding physical SMMU capability. I'll update this 
to always advertise two-level stream table support.

> Best regards,
> Mykola

BR,
Milan


