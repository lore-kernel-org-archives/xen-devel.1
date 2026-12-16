Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE5A606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=jJ4q58Nq
Received: from list by lists.xenproject.org with outflank-mailman.1534645.1715911 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdr9o-0000JH-Ga; Wed, 16 Dec 2026 15:43:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534645.1715911; Wed, 16 Dec 2026 15:43:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdr9o-0000JA-DY; Wed, 16 Dec 2026 15:43:08 +0000
Received: by outflank-mailman (input) for mailman id 1534645;
 Wed, 16 Dec 2026 15:43:06 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xdr9m-0000J0-FY
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:43:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdr9l-005n3n-S7
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:43:05 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b22b17a-bab6-0a2a0a5309dd-0a2a450ab336-44
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:43:05 +0100
Received: from [40.93.194.33]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b22b188-f2d2-0a2a450a0019-285dc221ca7b-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:43:05 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BN9PR03MB6105.namprd03.prod.outlook.com (2603:10b6:408:11a::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 15:42:59 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 15:42:59 +0000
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
 b=YopPMZseX+9O6500WudjFIyZ7t8/MuRY46fNnbyLFHpCJ9BUZxgpDtzaBHfEfbBrln+mxmNbtXaAyP3eOiC2BxZ6vhmsc4ZYiiYmvgUD1OLIAPgOAENybI1Zb80kFD7/miTA4Xm4O5RjntYMEJL4sJItDlVFH7AVxuqW1llBiSLjV1h/TU6gnq+SYmn24z7YJYSAI3cJiOIOhSt1+mWfudnuj56ZLGWNsmboN8e68w3tiv6h/sQyGP8piS+HVo4wjkNnzaJgx+9MUjhlgm9aPlFHwkpdxukPVQ4DYQ3hDRSHU3Js4g56unrTNXfdfgvhnLmIWh2qlDcVqp8fLoTj6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=huDHddTz6a32UqKog8Qmfhyr8a9ODG0hlRzGxEXxOzg=;
 b=h0XFzNOnGIn78SWki7ShfCg1qe8NvXPYk6QFNzM/bu5SAN6DNJa5zKTxH/KSYl1/p3upbjue1SFdWipA8qhHhObRXrcceKPvGohYkpL613V9+XDQh5YhyfYQr437WLD2R0SRy+MsLugAUQexKmS42Smh2yScDLMA4NrVXhaVsIxERBq+qzlWcgcjR3ORiBSPi3irkjmZo87w6kVw5FvJ4uZObmXfe3/dP2Z/NBgv1XkeWB0g7VdoK/MzN9uqLOaKZoZfdr15HhxPHv6Z1DF0Cy8Q7XLEWZH6YLW03jVo2FK8TqBtRs01UzYAhvIa6RzlvglEIimLS2u0OAg0/B5rWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=huDHddTz6a32UqKog8Qmfhyr8a9ODG0hlRzGxEXxOzg=;
 b=jJ4q58NqDMBj+Rz0/bH4OZiIN/X3Ap4JLfX0oSl4Tq4dseI+jhoi9iKsa5Sar4QFhLtKkbYDI3K8iWwtfQz4eIsZ8hWwVRBSnXTGkRegliQvS5Uz6yxrXddP9Ka10/HuscP0/iJjCGJNKqJy+GIvBAEpHxBJXD34OA/azyuUAKQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <b78d3c43-b7fe-496f-801f-ae20289851de@citrix.com>
Date: Wed, 16 Dec 2026 15:42:55 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 anthony.perard@vates.tech, michal.orzel@amd.com, jan@xenproject.org,
 julien@xen.org, roger.pau@amd.com, jserv@ccns.ncku.edu.tw,
 marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 0/5] xen/sort: sync with Linux
To: Kuan-Wei Chiu <visitorckw@gmail.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
 <255a4581-e525-96d7-aa94-ca660eef44ce@kernel.org>
 <9b205cb4-0f1e-4f7e-9dfb-be9be7f61ffe@citrix.com>
 <ayKpakal9_3Xo0YW@google.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <ayKpakal9_3Xo0YW@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR3P193CA0044.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:102:51::19) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BN9PR03MB6105:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f610e2c-162f-4f3f-cd3f-08df5b8b4321
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|56012099006|4143699003|18002099003|22082099003|260925021911599003|260925021311599003|261026135527099003|261026121527099003|260925022911599003|261026130827099003|261026140227099003|261102123227099003|261021121427099003|261009223027099003|261021135927099003|261022115727099003|261021133027099003|261022113327099003|261022105027099003|261021123027099003|261022075727099003|261021130227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NOIQ55ElXFkM7O9F2hpyiOLN/43XOjwFFZ2J4VSGIkTxOCCSR5KjZqegGGsN0LE6yQ5xpbRhe7ezQwA+AcZqDN37Vw+1bu2F3t8isvWPSC5I+4takNlLbgfwQ5l+TxcJdLQnuvtok/KaBTe2gSyoMJE0Zpdzp9raUQhVW6NOgxJsdlko5xR0m+1mrADGo7hSkP1z7nOxIldKhDAa/qANRx/APKiqpimqok5WBr5J1auf2d6VJXn/X9oNNR6XElJ/OQ1iEWZe8PG6pRQ/9Q/PywL2PZn99deBLexYgM6gEcx/7CzOX4Tw0gC76+f3V3cq1/B46SpuLBkM/1FvDC1I0/HAqPylT+kKVffPRzWEXBQV/Iomr8uV4Jf7z2Tf85EAWF0YjzX9aaxmjWgs62kQAc1OMUG7ipZ1+7Tt/06O0j9ZYVIzrrsS8e9gcw0RPhbHgs/wwgHWjtQZxYWmp4/K8R4DEtw0E0zLnxVoBW9g+CleFVPWK7lAx/cJX21HGcG79n01GuAfpNuPvk3HysSVO3gK11hcaDvDMrRoNewONXhIMclp0vmibkRHibWsIxX7Q3ifDmJvv29Lbw4jR8Hc6VRvjsAYCenr6FLy3NJ6MGf5WUdMp9Bq7u6jg9VjQKMM
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(261026135527099003)(261026121527099003)(260925022911599003)(261026130827099003)(261026140227099003)(261102123227099003)(261021121427099003)(261009223027099003)(261021135927099003)(261022115727099003)(261021133027099003)(261022113327099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021130227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dm9JWDNkZjdIbXdoMkpTWmlpbTdZZzFlVDhqQnJIYWcxZzdiYkpselhUbStw?=
 =?utf-8?B?NjVtbVR6RjdldHZZZ2FqT3Q0eTEyTFNLblJyMVVSTmp1WW5teDFhVUFtZGkx?=
 =?utf-8?B?eGdaNmh0TjQ3MVBQcnh2VDJPWEt5Y1lSVVVrSkR2WlBMakEyMzRZL2Z5U1lx?=
 =?utf-8?B?WTQ4NEdMWVZFTm5jQTVnbVIyWVRjM2hUVUptN0hoWEQzcnhOWmhpRjRHMHlh?=
 =?utf-8?B?c0NZbUlIUGlsbXZXUDRydUcvN1JUYWFPUmgvM2dUdHErNFR6bS9uZGFRR3ZH?=
 =?utf-8?B?akp6YndpWmtna2V1OTRjRTA3QjdoK0NvZ2Zlb3BrM3RtZHFGMENwSDhVcG9N?=
 =?utf-8?B?UkwzZXJWT3owQklHVjhPRzhMS0FsTCt6OUtSVzZoWXUwcHJoS3hmOEhDdVpN?=
 =?utf-8?B?UlVDYXZvU2xKRStzcjlzYngwSkYvMXI5TStOdVZtbFNYR01jV1NOMG1YTkFW?=
 =?utf-8?B?cmplWlNzZXYyK2JMMUpvd3BOYmE3YU0rWWlYejhNa0JjbnBoM1N6eFpIc0xy?=
 =?utf-8?B?emUrRjh4cXh5MFFWZThnWERpL2U4d0dScGdIMGZTaERvMU1BbUUycm9ka0Ji?=
 =?utf-8?B?a25ncGZPcGdBcWFxM0lmdStpeCt4RTdRR0pGVERPNHI2VHEyemhwZlRQL3Fx?=
 =?utf-8?B?SS9xaEthTi90NTNONER2eEd6WlNHZ283cDRSMk0rZ2ZQSGhWVkNZc043WnRz?=
 =?utf-8?B?cHFnaXFlQ3pKcXZ5U0g2WmVWZnQ1YWkySHNTMEJ0cms0UFcxaVFNQlpvaFRL?=
 =?utf-8?B?MFU3SVJNaENWcVFuM1cwSFJ0NEp0b3hWYW4ybGdNajNvNFBtTi96S0pZY3JG?=
 =?utf-8?B?Mk1BMGFDNVlPU3JGcEhBZ0xCcDNOdmY3b0RmcnJSY0FON3JDUHgxdVJRMHlj?=
 =?utf-8?B?Tm5USkgwODhrS1FDR0x3eVlRR0lNa0tZTktRNzFPZ2VOeWdwaGQrME1EMnY3?=
 =?utf-8?B?RncrMWJSMVZJN3FSSmprTGFsQWd4dWdNWTNYYS9LVXA2VTB5N0lLSWRSdG1j?=
 =?utf-8?B?NjhEZTJ3TzJzeXlJdW9GM2x4d3RWS2VTYmh6UHpweWJkVmMwUXU4MllFTUNF?=
 =?utf-8?B?UGM3Vjd4TGV2LzlKTmtKenQ3aEprWUhCa2FaNjRka0svSGNUMkJOU1drWHlo?=
 =?utf-8?B?RlZDZ0h5TFBOb1QwSlZVdG93Zlh0SEp3aS9NZmNreTRaUGZuSUdVcEpVUVU5?=
 =?utf-8?B?OUVndGJvQnZlMEsrRmRjdldaVVZLazhGVkgrYmJVbGxGOGhhaXhCVmgrTTMz?=
 =?utf-8?B?Q0hqWEpReUM5OWsyNngya0JRR0VSdHY5bnRBR0gzRVcxbVdnWDNFVHREeUtr?=
 =?utf-8?B?T2kyUTBLN0Z1N1NmY3hWY1lmK3JaWnNKRWdhSHRpT1NzbFNyZ2puK0NGa0NJ?=
 =?utf-8?B?aGJkd0ZzK2F2aTEzNDZpSFV4RFZGZjN3VjQ3MHN1WG5XVnJ0QUJEcVcrS2ly?=
 =?utf-8?B?cWJyWHdubUVHOVJ2bWIwSytlSWljVTQ4Ykd6ZWNETE1YbW1Gc1hjMjE1WVkw?=
 =?utf-8?B?WmlRVWUrejZjUkR6S01BZFc0RmxyQW1JTTIyTFJvUXlRSEd6bmVIK1ZVYmFK?=
 =?utf-8?B?dVp4bVRmaHQxQm1OSi9HRG1xR3I3SjNJZ20xUy92SU9ucmptVlFwUHlQaVVM?=
 =?utf-8?B?K3kxVnhpeXhjN2NOa21GSEFwcDVSTU1EMEFiY3BSYkU0cDh4eS9wdkp2WU9x?=
 =?utf-8?B?Zm1xZTExL1FpUmNkelNPc1E4bUdSR3ZwSTY2emZ5QW1ILzV5YmpzRVhNOWpD?=
 =?utf-8?B?bk9vVjEvZU1xMXJURU8xM0lVakhVb0UveFBMdk9iclRhQW1oTGsxSy9ScE5J?=
 =?utf-8?B?K3RXZkxJMXhXU2taVXl0a2k2Q1BINkM1Ni9scHdoMzRBZURmZUlmQWxORWcy?=
 =?utf-8?B?YitVYjV4ZnZaUGR4V3cvaFBaanRjbGRFZHpiZkJ1WU1iQmdONzBUNDJzZUov?=
 =?utf-8?B?ckNuUnQrV2s4bjlVNUloNk1MS3k0UlZ0a3Z5RGorUExKc3RWQlZDdzN0SEtB?=
 =?utf-8?B?VTh3bU93aDNpc1J3bVRCc0tRRHEycTZQaCtSWjJENGlGQzZtT0Z6Ykl5aEpV?=
 =?utf-8?B?QU4wc2xWZVAwOGJBZ25SdE1FM3JaY0owTHFVeDR5blFrRmJxMFZkTHBja3Iz?=
 =?utf-8?B?TFJjQ0ErMEpyUXBDUzlMYVJxRmMxdTFkc0NrUDEyeWRpR1lXRWlTOE1EMWdq?=
 =?utf-8?B?K2oyam5tdkJuWExjV3NWUUxyVTM5WGlRM2EwOXUweUhRQ240VDNnSStSTGds?=
 =?utf-8?B?enRjWlQ2WG5HdEs2ZFhXeUNybGhzRGZ1NHdlelo5K2gwbU14TTJoeVVESVNH?=
 =?utf-8?B?N2VyNkZhOXhKbDR4Z09mcUZ4YzM0TkRwV1loeGRBWnhaVXMvRXJtZz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f610e2c-162f-4f3f-cd3f-08df5b8b4321
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:42:59.6529
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 09WCusv9SE+Ww0YFcM8UDS16X9VGKkqJOC6eQZmUiFuxO2ZMvnrSCKaCpRv00GVZtEVD2bac/7rbt0smiJ/ketR1j1G1szVUAQzFLd2nuuU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6105
X-purgate-ID: tlsNG-4011c0/1797435785-512C8CFC-F9724318/0/0
X-purgate-type: clean
X-purgate-size: 3625
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 3:08 pm, Kuan-Wei Chiu wrote:
> Hi Andrew,
>
> On Wed, Dec 16, 2026 at 02:13:16PM +0000, Andrew Cooper wrote:
>> On 16/12/2026 12:16 am, Stefano Stabellini wrote:
>>> On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
>>>> Sync Xen's sort() implementation with upstream Linux to pick up
>>>> bottom-up heapsort, the double-pop and final element optimizations, and
>>>> the comparison function documentation.
>>>>
>>>> Build tested per patch on x86, arm64, arm32, and riscv64.
>>>>
>>>> Below are comparison and swap counts sorting 10000 elements:
>>>>
>>>>   pattern    old cmps   new cmps   delta   old swaps   new swaps   delta
>>>>   random       235468     136712  -41.9%      124239      119219   -4.0%
>>>>   sorted       244460     137425  -43.8%      131957      126872   -3.9%
>>>>   reverse      226682     140687  -37.9%      116697      112047   -4.0%
>>>>
>>>> On arm64 hardware with -O2, calling sort() out of line on 10000 random
>>>> elements dropped from 7643.3 us to 6485.7 us, a 15.1% reduction.
>>>>
>>>> George Spelvin (1):
>>>>   xen/sort: use more efficient bottom-up heapsort variant
>>>>
>>>> Kuan-Wei Chiu (4):
>>>>   xen/sort: optimize heapsort for equal elements in sift-down path
>>>>   xen/sort: optimize heapsort with double-pop variation
>>>>   xen/sort: optimize heapsort for handling final 2 or 3 elements
>>>>   xen/sort: clarify comparison function requirements in sort()
>>> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
>> I'm committing this, but there are some corrections I'm making too.
> Thanks for the review.
>
>> I get a sneaking suspicion they crept in because of the new AGENTS.md,
>> and I'll be submitting corrections to Xen's docs later.
> I started with a manual version, messed up a few times while splitting
> the patches, and ended up using AI to help adjust things and run a few
> review passes to make sure it was ready before sending. So yeah,
> changes like ISOLATE_LSB() were suggested by AI. Sorry it looks like
> still didn't quite meet upstream expectations.

Yeah... IMO AGENTS.md was committed prematurely.

>
>> Mostly its around the handling of the Origin tag, but patch 1 uses a xen
> Would you mind pointing out what I missed with the origin tag so I can
> get it right next time?
>
>> macro which wants undoing (the rest of the function uses bithacks
>> everywhere so abstracting only one away interferes with readability),
>> and there's some inter-patch indentation changes which have come about
>> because of the tabs->space conversion, which I'll take out to reduce the
>> churn.
> Sorry about that.
> I'll try to be more careful in the future.

No problem.  This is good debugging for AGENTS.md.

This is what I intend to commit, with all the cleanup, now running
pre-push testing:

https://gitlab.com/xen-project/hardware/xen-staging/-/pipelines/3208435123


The main thing with the origin tags is that git:// URLs are about the
worst possible option to use.  HTTP(S) are far more useful, and Linux
has a shortener scheme, so e.g. patch one should be:

https://git.kernel.org/torvalds/c/22a241ccb2c19962a0fb02c98154aa93d3fc1862

(Full details in https://korg.docs.kernel.org/git-url-shorteners.html)

It needs to use the full SHA because it doesn't come with a matching
name, and 12 digits will become ambiguous in the future.


Finally, for everything like this, the maintainers do get prerogative on
how to structure the imports when the source isn't clean.  It's more
important to have clean history than to be identical to the source.

~Andrew

