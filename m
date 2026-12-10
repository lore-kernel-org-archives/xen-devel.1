Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5F8606A335
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=LA5km8UK
Received: from list by lists.xenproject.org with outflank-mailman.1522871.1709865 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbm3F-0000pS-54; Thu, 10 Dec 2026 21:51:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522871.1709865; Thu, 10 Dec 2026 21:51:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbm3F-0000pL-1b; Thu, 10 Dec 2026 21:51:45 +0000
Received: by outflank-mailman (input) for mailman id 1522871;
 Thu, 10 Dec 2026 21:51:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbm3D-0000pF-P8
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 21:51:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbm3C-004aBZ-Ju
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:51:42 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1b1ee3-bab6-0a2a0a5309dd-0a2a4503d304-14
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:51:42 +0100
Received: from [52.101.66.116]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1b1eee-fae8-0a2a45030019-3465427448a4-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 22:51:42 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by PA4PR03MB7264.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 21:51:39 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 21:51:39 +0000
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
 b=oEbp9jgrxaZPjn6urA8BVDnROW0LfPawIfC9iFY+vUfzCh3HjNAhjoKKJ238KEdDdS7siILY3RcjAMRPcuTNbQlYFh6L0cKOjIKCcUpuDuR0AbWgJLivnpAqL9wvNdmse4O7mhqwkelfB0X2XMETCpICpMIMizmnizIPWfe59oNk2ey9eXTs9O8wMuvW+TPo/nOnDZmRywd5VMj5hz8AFuSZ28th3R3mrACmpsXV6fn6yFGqibFk9ajhk0aX/fhpwmZaEpO0JSUOhpcDfuMzh3KWHs72sVkGqVuGBSXBRTdfNinC7WU+bxdb/LitfExTeWLtDJozNBKlar7VVLB+eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rKc3ytqeXlrPiVjsIEMpIMhKGYgi13R6mNoKZ4LYKls=;
 b=f1i8WYRLWzdVrFdQVpAWxOtcIWCUjWWlw2B7qKDtoF1GJeglSw7pcJEYsZV48RIlsI1nJbN8yunAdag7VcxDwhOKWe9ia1fLwsate5BeYwa9xA3Hq2d7BTB4WiFLZlBA/vMlxW6oF3tKBjdLmba3tim/owydoBmH+HyfMk3FNIVROu9Tbnj3A/UJh3j66zUBfkcsJbGKbHMDMQT+sR2IMeU69EPkT2CC9INZujW6/TOtzT/59CVmhRJE5QvexsoNjrsoVyVX9E288Zdu/HeldaFUrreddVys2QgRylwW8j6/fdlw9OA2jH2DwncUVwHsmkIBELKU8mXF05Axnir2Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rKc3ytqeXlrPiVjsIEMpIMhKGYgi13R6mNoKZ4LYKls=;
 b=LA5km8UKO5OxrKK9mnWnyRkZGEf2E3fXsB+fas4ZJyiHLlPxdqgPTIjSi6q7wWiFJYz7aM1cjMmWUMktiBtFHfwuUNZQlKgwxlMJU/mjwCOKMT0rb53emWRM+Igr1lp5Gy78Ial03CN3hcT/53DGoC7giMNgOtNZM0oL6tTC5ThvEB1zjRU2LON5OQEae1tIapl4hPCxUoHo24X4N5+OOKr9urkBtH5wa9XRC1vn7/CSlZFmCJh0CYwGX0q2bzFh/2xoeq1HxbHnsEoHLcDFEERjQePxR0VSfyL1jd8Lk2/pgQk+0ERUkWBq0qGLHLhiJ3Wgod1ebz2ivHhzNt35Gg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <6aea3dc9-3677-4baa-b178-61ad65a6b81b@epam.com>
Date: Thu, 10 Dec 2026 23:51:37 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: vITS: ignore CLEAR for an unbound event
To: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>
References: <20261203231314.165183-1-mykola_kvach@epam.com>
 <87qzfsfu8n.fsf@epam.com>
Content-Language: en-US
From: Mykola_Kvach <mykola_kvach@epam.com>
In-Reply-To: <87qzfsfu8n.fsf@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA1PEPF0000AE2F.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6a4) To DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB3PR0302MB9208:EE_|PA4PR03MB7264:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0d4ff66e-497c-4ba9-8196-4f29c1ded154
request-id: 6a88b91a-df53-4e76-ecd3-08df5707c4e5
X-MS-Office365-Filtering-Correlation-Id: 6a88b91a-df53-4e76-ecd3-08df5707c4e5
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|10067099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
 4sjqJC1ERJd5vHWqgB9PviY1R7NjdAO+PYiXt7tQB3Ak9g3+cbNrS/0BDnFf84B4zxfC4fSfibPuQ4qpejUfNr4dR9XVLtdXNhQvNOd2AP1NIkaKpjwe2mJkPgOHKMWNkpQNigLxFni0ZVh+XySvENz77WLtGj3ZZvLH+LeSqu9ylarKye2WMbxIs+F7jiQdT2t/aB3tsyRy9imQpvzHQ3z9XKNWJb44IwmOZ+/xdfw8oK9Cz5fkBHZdSNQ2lGiDwBTmWHP+l6ScaZtkfZBg/zM0Msyq9POSogui9KT8ACTSMVErGQDz4dsh7Z1plw4kdcYjZGX7HQGYUlVBkaG/GNMkRh1McogcE3PoyKWImJY+1oCIDCRXA/1wPp4P/0e5TADu+afSZ2JJbSzt9zO09eD4lzPtx+VrnwCuxvS0EaVRsdqwjFwCzs4r7ycpH3RnvWksD/ONZ/raWueDWxouPE17aXugj+mLatDtmO6IKVLK206LU8EDWEsaJHtqR98LU0bmTkjnlZlZkSJiY293eydyV0bL4kOqji5AogY7MsmF/629rZYL4YyREa0/gJLfyqteaorPfKgZ0HGepNGelPUas9d31Mv6VfHbBGRgp4dS8fTT/zBplrYLfP45MtJsTZ7VssbWb42tR3KTamhzM8V1UfD90kIObB0t2YeiKDo=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?cFNNb0xLQmExSmF3TWFkbmJCMUhBcGhwd2NXVHZqWDlSOUpTNmg1N2N1VW5r?=
 =?utf-8?B?YW9kK0VFRGdqM1JnSmZlUGR2djkyakZxZ0RKd2ovS2FPUlR0MGl1Y2drdmY4?=
 =?utf-8?B?TDVTeTNsUVE0bTlEMTVMcklKT0NETUJDc0l5dHNYY0xCaWdvbGJhMWNMY2s3?=
 =?utf-8?B?NkI2WVlnVldIbXN6MlRHeXQvanQwSE10VjFWV2NPTFY0ZjJxSUZSbCtpd3hp?=
 =?utf-8?B?RFlPU2d6RDZVOElCOUN5Nzl1cXRkMFBqNExDTmtHNnRvcDFNZElJTFFOOHRN?=
 =?utf-8?B?bTlxSndicVo0Mk1kMVBxc2hKSk1XUVNNKzZSM3hMTDcwN1gxZHY2NWVWMklj?=
 =?utf-8?B?WnZqeEFxZlRxaTlMVTJXUm8xc29tcUYwSXBTa3VJQVFhbHRheVZHdEpnZDQ5?=
 =?utf-8?B?M3VkaFVwcVBlZjJhVXk5elI0WndBV3g3V0s3NFovdlFoeitPMGRJVGFmRkxi?=
 =?utf-8?B?UDNVYjV1YnVMM0VWWC9kcTNuOG84am1EalRTWDRFWVlDaXZSK1dwRlJPbHF5?=
 =?utf-8?B?czZvblhIS3YxWjg0NWRZcHZScGE0WmpWV3VoZU5CMnpZbzgwSk5SOTR2Mlll?=
 =?utf-8?B?VE1uVVdacytxMEEvRm1JUG1FamJzamVwaE5xUTRCRDRkV3BmalRqQzlsZVgx?=
 =?utf-8?B?S2c5NXNmOFM0ZzJTd0VOMkxja3BMdllKK1VlWTdNelpWV3ZyWjdpYSsrUjJk?=
 =?utf-8?B?ejBodlA4dWhZYUVJckV6WDlEMjErR2hVN2QveUszUVVXYXZTeUxRM0haU2wx?=
 =?utf-8?B?ZzJ0NUZxZVBGMkE0T0pFSDNXOWVncjViNncrVmtGS3JCT2ZSWXJGRWhGVG4z?=
 =?utf-8?B?YVJtU1VsZTBVU3ZoaERFTUZoQUR2S2YvSXM2OFlaOFp6TG1ldmtLWm51STho?=
 =?utf-8?B?R1NOQVFzcnN6SVR2cUtKL29RL3cyM3hYSDhaejMwUldGYUh6MXk5OVdqdjlE?=
 =?utf-8?B?WUM0eHB2V3RjdUZIV3VrTVBJN3lGcGJVb2piT0NHem9QUWZsMGt4dy9XS1Rq?=
 =?utf-8?B?T3ZmU1c4eHdqMCt6bjhOSnc3d1ZPTm9SejI2VVNxY2xpVzYvczNudytYdWEy?=
 =?utf-8?B?WUpwblZreUFaNndpQW5qOHBqeUFXWm83UHBTY0kwemFZWklHREw3OStLb0F2?=
 =?utf-8?B?UkdubXUvaS9RQ1R1RFp2d1hFWEoxWU9LTE1QWDgzbGZBVFpzYnZRdThWSFdW?=
 =?utf-8?B?a2FUQ3VPUEowNGJuVFNrOTc0UnR3aFZpV1lSdy9NL00rL2VUS200N2JrSTU2?=
 =?utf-8?B?QlE1RDNlWDBqcVJDaTdROU40RGFrbXZFb24zWlY3V3phL1gzVmp6MEdxa1gv?=
 =?utf-8?B?QnhyWHltQ042dFBoOW1zL3M5Wm94SGVKV3lsWWN5UVhacUpOV2JXWWorejdS?=
 =?utf-8?B?VFJrWW1lVmhGSXFlbis5c2hzMkNMM09uSUltZ1p4M3VyTldjUjVpdWJRcUVW?=
 =?utf-8?B?WTZoTy9FVDQwejd3Q3gxMlpUZ3grbzZkVVdWcDVmdHNwa2VJNEpEeXVEL01a?=
 =?utf-8?B?YWZRN0lscFNLenhmWEpHcjRpSm4vK1JTR2tZTE9VeUdUWVp4Nmg5V1haSHlM?=
 =?utf-8?B?OUI1OFBxSlJkekJJTlZpRHJPRFRlVXh1LytYdExnZ0tFbVl6VTdkQ1pYek1T?=
 =?utf-8?B?aHVnMDNFWCtiOHlHRDJHUCtZdUsxSkNsMWo1TnJrZ0dRTWhDMzZDYUZtSEVy?=
 =?utf-8?B?cEFoY1A0YWZnbGpad1FKKzIya0RkRG5lQ3RmYXJjMS9jNGNCZ0NVVDdyaXFF?=
 =?utf-8?B?QlZJVlRmdUY4T29LNGJwY3pnL011d1ZMYzlmdU8zV3lnRkI4bDk4amJKR1dl?=
 =?utf-8?B?QjlXTkphdUdxWDdLSVF2ck9UZ0JEVERGbGhhb0tUN2pjWFh4UlJKUi9zVVdp?=
 =?utf-8?B?eFQ0RHV6TUdtc1ptcEhCVWR4b1U3d0xDbHFlWWJiYnFzUk0xc1VGQ0JUZnN4?=
 =?utf-8?B?aklkWDg0aE1QMjJTc252WkZGRHBrZWxHanltcWZobElYKzZCd2p5Q2ZDWmQr?=
 =?utf-8?B?V0N6NlpqalhlRHZNMHkxSVBqMk5IdXBLcE5qODVTWHRZUXhsaUVnQ3lrUzUy?=
 =?utf-8?B?b3ZTTUdRRHZpYnZ4cU5JSGNtN0k1WW9DSHRnalUvSTVheEQyOGM3RGcrMlBu?=
 =?utf-8?B?N2RzODZjZ3d3UEc2a0JrMVR6VXJvSlRHZmVxVkMvc2ozaEwyR3FiOW5mbTl3?=
 =?utf-8?B?L0V2czBEd0hsbngrWjVRYUJsaVArZVpoQmFCQ0ExZlBlbExjWU1ORVNGdVhq?=
 =?utf-8?B?UGpUK08vdjZpYXBGL3BmNi9RUkI3WU9QaHl4NTgyMW10NktEMWoyak55QWdz?=
 =?utf-8?B?cGdnaFlxQUhNT3hIZG53Sk5uOXMzQTlTTEZGS2dzNFc0T2F5TWhsUT09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a88b91a-df53-4e76-ecd3-08df5707c4e5
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 21:51:39.0990
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KrNgKOskwRrXFEwmizKdShDM9VWAHk/f/LHMv+75P115S9wULREuztUxLD0/MaehlHUqhkFauPqMBu8fGT+vaQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR03MB7264
X-purgate-ID: tlsNG-33051d/1796939502-74C884E9-691F46D8/0/0
X-purgate-type: clean
X-purgate-size: 2881
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Volodymyr,

Thank you for the review.

On 08/12/2026 03:15, Volodymyr Babchuk wrote:
> Hi Mykola,
> 
> This is a good catch and I don't have comments about your approach, but
> I want to suggest a few changes to improve the code readability.
> 
> Mykola Kvach <Mykola_Kvach@epam.com> writes:
> 
>> MAPD allocates zeroed pending_irq storage for every event of a device,
>> leaving the inflight and lr_queue list heads as NULL pointers until
>> MAPTI or MAPI initializes the slot and assigns an LPI. If collection 0
>> is mapped, a CLEAR for an unbound event passes read_itte() with
>> INVALID_LPI (0) and dereferences NULL in vgic_remove_irq_from_queues()
>> (via list_del_init()), crashing the hypervisor.
>>
>> Check that the table entry contains an LPI and that the slot belongs to
>> that same LPI before accessing its queue state. This also covers a slot
>> that has been reset by DISCARD. Arm IHI 0069H.b section 5.3.3 specifies
>> a command error for an unmapped event.
>>
>> Fixes: 70a7fe3a55da ("ARM: vITS: handle CLEAR command")
>> Assisted-by: Codex:gpt-6.2-astra
>> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
>> ---
>>   xen/arch/arm/vgic-v3-its.c | 6 +++---
>>   1 file changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/xen/arch/arm/vgic-v3-its.c b/xen/arch/arm/vgic-v3-its.c
>> index b2103d820d..b2774edb11 100644
>> --- a/xen/arch/arm/vgic-v3-its.c
>> +++ b/xen/arch/arm/vgic-v3-its.c
>> @@ -346,13 +346,13 @@ static int its_handle_clear(struct virt_its *its, uint64_t *cmdptr)
>>       spin_lock(&its->its_lock);
>>   
>>       /* Translate the DevID/EvID pair into a vCPU/vLPI pair. */
>> -    if ( !read_itte(its, devid, eventid, &vcpu, &vlpi) )
>> +    if ( !read_itte(its, devid, eventid, &vcpu, &vlpi) || !is_lpi(vlpi) )
> 
> Your change makes the comment above slightly incorrect. I want to
> suggest to follow the same approach as other functions (see
> its_discard_event() as an example) and just put separate check:
> 
>>           goto out_unlock;
> 
> +
> +    if ( vlpi == INVALID_LPI )
> +        return -ENOENT;
> 

Ack. I'll split the checks in v2. I'll keep !is_lpi(vlpi) to cover
nonzero INTIDs below the LPI range and use goto out_unlock to release
its_lock.

> 
>>   
>>       p = gicv3_its_get_event_pending_irq(its->d, its->doorbell_address,
>>                                           devid, eventid);
>> -    /* Protect against an invalid LPI number. */
>> -    if ( unlikely(!p) )
>> +    /* MAPD allocates a slot for each event; MAPTI/MAPI binds it to an LPI. */
> 
> This comment really does not clarify anything. Maybe just say "Check if
> pending irq is bound"?

Ack. I'll use "The event slot must be bound to this LPI."

Best regards,
Mykola

> 
>> +    if ( !p || p->irq != vlpi )
>>           goto out_unlock;
>>   
>>       /*
> 


