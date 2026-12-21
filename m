Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086B6606A334
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=vPOB3dGB
Received: from list by lists.xenproject.org with outflank-mailman.1544553.1719776 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfkmX-0002wY-Nq; Mon, 21 Dec 2026 21:18:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544553.1719776; Mon, 21 Dec 2026 21:18:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfkmX-0002wR-J5; Mon, 21 Dec 2026 21:18:57 +0000
Received: by outflank-mailman (input) for mailman id 1544553;
 Mon, 21 Dec 2026 21:18:56 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xfkmW-0002wL-N6
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 21:18:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfkmV-004LWw-SP
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 22:18:55 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b29975c-8faa-0a2a0a5109dd-0a2a450c859a-36
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:18:55 +0100
Received: from [40.107.201.15]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2997be-f479-0a2a450c0019-286bc90f358b-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:18:55 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA2PR03MB5868.namprd03.prod.outlook.com (2603:10b6:806:116::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 21:18:51 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 21 Dec 2026
 21:18:51 +0000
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
 b=vczs8NEvKe9FqmRNWkVGscFdtGW9hRERtjD4wB0DDu/CPl6aU6UqPUV4CLIrumb6A35Irw8/oSUCjRc68fkTp1In4YuWWMP+VdmSrHmYjp70hBsydRiuI8L51sSVkJZ4C8N055svnAlkygbaHvxH34Un6qQ9AH3NffK5KawPK9n5H+Pmdn3ZAXMjnoJtVQ3dMkivAZ9HRTf5l8z7ahzFwrkcpOCbO9rISSU0ozZhqnKpJSooBHdK9h6DDG31dewR6teFa7AYhAUBuQAk6np7zoQDUQqOZabG8xsuMRaLkt3KzcLCTomFfz2Rgu1mr7EYdUCnIb1Cc/obigMoJNqM3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1lZAkOSXPOEaU/hwepZ8HHSU1XY/PGtGIEyBJCX2/YA=;
 b=NigVg1ACOoNQmLFAt5+7Wj5O2S+SYZXnEvMrTewwDIhNrp07lWSJpSR/awbmlQUbJYKF/N3MI8BrwfPPjuPk5RSFeXf4OMskLtagzUeGScEVHaBpQFcSLYnjIkS+KH8kPgDnDy3Cf222E48sCOU8JdDW8atTkWG4BOs/HW5P8k45nCnd1LSly62YrgQXyQVK+TMBLFPexy1MCgmsLE5MDUGlegS3wWTPLWjFcRkcS/OBPfAw9yiNkPXOBkL+UXsNevkiD83LXB+7LXwAcyl/GisNupBhPxsW8QCD71biwwJVvZgROy6pEvlHFampv93ztEK8ae47OKPAiM1UYYvmDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1lZAkOSXPOEaU/hwepZ8HHSU1XY/PGtGIEyBJCX2/YA=;
 b=vPOB3dGB5ZiMn5GfcEBpOVLEgONbbAVxIX6dfbz7gNkIxiKsuWaat+4/IBK//HSWMam8NDhPyJCiCKAmztIy/QZvEqyHjYjO+l477LZpBmeZy1oF+ymyZpFZ9UaACMImSVGdcsS9TTeLQ65GMmJAYgFOE9lsGiUDL54kUytRfKg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <26090cdc-5153-4160-8b0e-05e81450b21e@citrix.com>
Date: Mon, 21 Dec 2026 21:18:48 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: correct CRC32 with byte/word source operand
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <507bde1d-bd68-43d0-bd08-dc0c987ef9f6@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <507bde1d-bd68-43d0-bd08-dc0c987ef9f6@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0524.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:2c5::9) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA2PR03MB5868:EE_
X-MS-Office365-Filtering-Correlation-Id: 3822ed72-576f-4b23-ca80-08df5fa802de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|3023799007|261021121427099003|261026121527099003|261102123227099003|56012099006|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	FtRixf/M35vgV6U7vayc47cs3ZoCqSi4ITyhUJJlzbqNhlXBdvq6UxVAY1UQl/17naOHBZPD8tJ07iA/nbZhiGv7otRiDPoqhgxU50ay3+XBmTY/Hju0ho8u/o5r9x6o+vtpcb+EctItjReSC8ItVgBM6F/IC/5J2Tfd73sY523vsgr46Ae/qYXkgvaHTXc89QvkBzqt9aaw4gIsTtrOU3SeD5zbX9J7UCW0TWxcD8Q3G7o5HIi2fWQa3DnaIcGZh6jjgOR0LSWdj2h2CASOYI4UvJNlPNR0G2qb61NhNzIbVEEo/o/wxql+YbQ2hyaRK1C8252Oha2kWjEKl3MvEiw8R2tqTgk7cQEz5AkZjcj+4kPSmjXS0QgaJCLlVSRdNucgn4FKqDG+HoLiqiLZJVpGOMaSpXlXWJgLHOxm4j2NXKPAfQfow9EvxRYOgjTcanUnmVtpyP+CbGdXlO7kYGFEirH1FGtAPSsPkluArkWAujjbsnfvJBK9sbZIAOIwf9AwAdAcCQKDONBJsBPYLd9Wj6nGCw5MWMTXeee3i/rGMtvZcVS5+BEURET+zKcMMPyeZfiMThShz+384xwcm2tzEdUxHED3brL7Vf6tvkTPQky1hS//mOTTqJ8OQ5RwAKG7RwcbnT6sdhjSWKETN0R1dfIXrFeb4YDA9jJkAEo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(3023799007)(261021121427099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WVR6MVFhRm01RnZJZ3pwWHZhcDBTVUdKY3BpL1VocVZnckVoeE5GOS9ESkxY?=
 =?utf-8?B?akcwazJsRTNqaDg1QTd1aHVpV0JpZElJQ2haVlFKdmNKUDdtWEQvaWh2cGNK?=
 =?utf-8?B?NGlSYTJ3RGR3c29JaWlCb1RnMDEzdzI5MlNYVytPYUhuY2xqcFgwVWxROE1y?=
 =?utf-8?B?NU4ybzFwZS9ybnF3S0NYb0UzQ21VVUxmSlI2VHp0cUh5dUh6ZlYvVnFnTUNh?=
 =?utf-8?B?MWdyYm8zS0l0THJ0ZkE0SlFoeXVLYXJ4UGc4VzdQUEgwRjNaSUlCZlB4ZUg2?=
 =?utf-8?B?YkxjVENWM0VhRTljVzljdHNGN2xjQmxHQk9yWCt0ZlJKQWVKQnM1Qnl6enFC?=
 =?utf-8?B?dFNlR2RvZFFVTm9Cc1JyNkJSMThZWFo5SHdRVVptT2dlejNZZTErU0doQlVj?=
 =?utf-8?B?eUNtMFBzNUdsNGJNdFlLejlVUm1pMjFId1RTTU1reXkwMUVsbHZRNWNaMUFV?=
 =?utf-8?B?ejhWbk5kMjFDMmRoRW1iRnV6dGIzUnNDWHJlRHpqbTNpZ0pzRllITlNvTXVn?=
 =?utf-8?B?U2hGWXVBa1ZBK2VWakY2bmpZZThxYmpQL3dLSHVIS0J3NDliS1p4S2h1L0I5?=
 =?utf-8?B?UVNFMElZUGgrc254ZGpiNTIvYnNxRUlCazdFWDdpYkNZYlA4Y0xmR25TMjNU?=
 =?utf-8?B?SVZiRStwTHAyRG9PM255L29SVXZ4T0tQTzVtR0Q4TlRZSWdEWDU2TXkrZE5q?=
 =?utf-8?B?OURvL1VzUDRnV3NkcmU5aXY0UkYrSmVHMkxreFcwOXRqZ3ZpcHd5TUpEa05V?=
 =?utf-8?B?K3VkdTBLYytpQ2psK2ZYMVpER3A2ck1DZGh1eEIvNXI1bGpqa1l6ajJPekJX?=
 =?utf-8?B?d0pxZGZqUHh5Mk02b2lKdkNrWFlrUjlxNit6YmdiZGZvM0dQYjJZakNnekhh?=
 =?utf-8?B?MHhaaFErc2RXbHB0TnAvVjZOMWVxdmttdEFwTXdKZXlGNHRCSHhaY3FrTmNE?=
 =?utf-8?B?eDNQSm9qRmR6eXFobHZNbktQSGNYVGVoVHI4R3gvSHdSMXhOUzNKeVppVUR1?=
 =?utf-8?B?c3lCOU5qV01yN21RaFdvRGlFOVlENmZ3VVVkV0R4eG40dTdyaitQc0F0VGFH?=
 =?utf-8?B?SW9iYzhEMXhnSXdYc2hlMzJWUEtPMzVTd21jSVByL1lRY0RTUGd1bWEwWEYy?=
 =?utf-8?B?S0Uya1EyWEV5Q0ZoditUMktOYXdvS3J3a2xJRHA1MGl5SGN3eU9PTUJ2ejVJ?=
 =?utf-8?B?ZnJzbHV0MWxodkJWdnh2b3JRbGFUTlY3d0s3blkvYUhCZm8xK0l0dmc4c3ZU?=
 =?utf-8?B?WXJhclFJNm5oVTBPS0tZeXNrSmJ2YXNHd1ExSWJRTHlDWUJMVHF1azlEYXBC?=
 =?utf-8?B?RkIyRnBHYlRVczh5c1dSUGo3cjBtdFo2QUVBUll6M3oxWmREWE0wdVQvVVI3?=
 =?utf-8?B?YVNtVzZNblY0TlVVM0l1NWdaMS9WWmt0Tm1oL3BJTVJpS3BRZVVHWFI3SFdG?=
 =?utf-8?B?VUtUMVlqRU04elRxenhkOG4xTlN0a2RrbE8zRzJXZGszSUFnSjJMYWtac1RG?=
 =?utf-8?B?OERqeldUaGtURGJmVTFqdUk5dVkzMmdYZ29wZjRwZXJJQ2daa2lzazZXTTAz?=
 =?utf-8?B?SnJYWmVMMytVUjd3Q0tudk1tRzdJOWdIUDMxaWNrcVprVFdrUUg5cjlxNUV0?=
 =?utf-8?B?dFpPb1JqVWNLa2p4cFhLdEMycXhrK285bHZZRDJkZHoyaUkwcFkraUFvR0ov?=
 =?utf-8?B?UWtnN2hzT1A3bnJ2UVhkbzA2WU1QeW1KSkZWK2dLM1E5TkJ2WEtGR2N3clE0?=
 =?utf-8?B?WmtTaEV6a3BCcExBSmZNdnVBOHNVYTRaME9WS0FJS0d1R0RYSWcwbzh2WmI5?=
 =?utf-8?B?bitnSlo2eVJPVHJjZVZmejZLUlNnTTM0UFVDQ0h1a3dNUjhOTXZqbFRMd21u?=
 =?utf-8?B?ekJneXkzVmFpUFJ3TUhYS1I1dlYzclJRZCs0NmVCcU5qS3lCb2g1MTFSN0Jw?=
 =?utf-8?B?dUFVamVCUDAxS05rYW45ZUc0bU01NzNWWVRSZzNnT2pRcWxhSStJOW9xOFBs?=
 =?utf-8?B?RWdlTlM5bzV3dEVHY1RpeU1odk1vbHdhN09qVTZ2RlR5ZXBpVGdFMUplNVJS?=
 =?utf-8?B?QThoRktMRFJ0Qk5mOUd6dzZGMTNDMVg5NE01UTdiaWdIZDE3Z1RHUytpUk1l?=
 =?utf-8?B?TnlFaUdDbXJXNFM2NUtRT25FZGszREg5d1hWM05kanFnNTJ4ODV5WHdPdThm?=
 =?utf-8?B?RisrSlRBYjFJTmkrcDgzUmFneWo1U0d3QW1USG5xcElMSGcyelBQNHJTQXgv?=
 =?utf-8?B?S1VzamZQWklWcHpaLzJUV25ZaXI1M0x6d2YyQnQvNkRFQVVWTFlEakVuNWFB?=
 =?utf-8?B?V1JXYnlQTGR0YTlmejE0RG4wUHVnUGw4UEtGck5DVnBsV0I1MEpuQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3822ed72-576f-4b23-ca80-08df5fa802de
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 21:18:51.8062
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gXM9i53LflE2lH0jErGWWvinKVg2sMtpsSoLGuxVI/EMTEl7bAdnj0RfNAXQbn6LTJ+PdKWLsQKSSKKGCRVAkNEu1qrpbc68fj5B9Z4mwMM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR03MB5868
X-purgate-ID: tlsNG-d25034/1797887935-51538A5B-1BA376AF/0/0
X-purgate-type: clean
X-purgate-size: 1288
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 10:57 am, Jan Beulich wrote:
> Irrespective of the (nominal in the encoding) source operand being
> byte/word, the other operand - acting as both source and destination - is
> a 32- or 64-bit one (depending on REX.W).
>
> Like VEX/XOP/EVEX-encoded insns, legacy encoded ones using 66/F3/F2
> prefixes to distinguish different insns never have 8-bit destination
> registers (nor 16-bit ones, but that doesn't matter here). Therefore
> adjust common DstReg handling rather than adding a custom further
> invocation of decode_gpr().
>
> Then re-read the register value, as too narrow a value would have been
> read by common DstReg handling for byte/word forms.
>
> Further op_bytes cannot be used in the switch() there, as it never
> reflects ByteOp.
>
> Also correct decode_0f38(): ORing in Mov is pointless for MOVBE, as its
> ext0f38_table[] entries have .two_byte set, and TwoByte aliases Mov. It is
> also wrong (or at least misleading) to leave Mov set for CRC32. With that
> done, code handling major opcodes F0 and F1 there can then be folded.
>
> Fixes: b45a4f1ed6 ("x86emul: support MOVBE and CRC32")
> OSS-Scanner-ID: ANT-2026-LUI4EHDC
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

