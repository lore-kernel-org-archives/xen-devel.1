Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C96606A680
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=Au6beAkA
Received: from list by lists.xenproject.org with outflank-mailman.1517614.1706418 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaagp-0006vX-Uy; Mon, 07 Dec 2026 15:31:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517614.1706418; Mon, 07 Dec 2026 15:31:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaagp-0006vM-Q7; Mon, 07 Dec 2026 15:31:43 +0000
Received: by outflank-mailman (input) for mailman id 1517614;
 Mon, 07 Dec 2026 15:31:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xaago-0006v6-Bs
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 15:31:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaagn-00E0Hx-HS
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 16:31:41 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b16d15d-bab6-0a2a0a5309dd-0a2a450b8b52-0
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:31:41 +0100
Received: from [52.101.43.69]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b16d15b-b7e8-0a2a450b0019-34652b45b6bd-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:31:41 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA1PR03MB6433.namprd03.prod.outlook.com (2603:10b6:806:1ce::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:31:35 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:31:35 +0000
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
 b=ZqGuVzj0qwYH+PidNThjPHHKWH/mn3ki44gSOuah7BqsvgK8TK4AabeWs880SxqaaKuRsxyrZt05Zqs3sHbBOVtWnDvWY8mcECHQ2CXDjMbxRgAYG8eTk6czwRapwamqKFx8Aoh+I7elzdiRFoGf9r+t7f6bElUMqEKCypaFe7A5MScEerGmxsYBqf58OtJgxmW/CwmJ8Jn3sgSQ+VMLDHTz9u1neOPNNnmJjUjvN1Ww8VvpxEkD67REMyZNP1dMwZdhGxT3lfgErSV+Vp0SasJMtgJq3xWeO8SiDia5Y/GSAvQLZkX7y6XnAec7vZlDPGSowpMCvUQiwOJjBAAbCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jlbfwdHfwyugen/N6S9rRJmRNh4/uBcZrXoNbKB8mPw=;
 b=pZAXhDC2bO5ZlITJIUKTEfgKmkfixZF5FWzQr9DUUakT8aQMF6UUYOU5IosTlxzoSEXkUBQbC9jI6UcjRAgkElmM0kbyUK8wL9XcDpPHItwWv1UVehj1QpJvrMZe+hIx5H4oqurxn/raheaLV9XtGz75faV/C6we4XGhmdH+sntYRxQcV8BsQ1hrdq+Xuv1h6vg0jxOYvxktfGbDjAJ6ro8fldFnes/8FzHKy8abowDzZKrV6G6mchhgZ94MfsIntWwshdYFd9oYBuGCY8532M6TJ5akBLlBZGfelnvs7hKcJaTYOgBeREPw8pG/JupXHeVpTAPXiJ7A8yRNBEsCQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jlbfwdHfwyugen/N6S9rRJmRNh4/uBcZrXoNbKB8mPw=;
 b=Au6beAkA9nz6L9miwNTdKNnOGpQ43X8MuFyN8CcGX/b3C+cYzLBeh2/zUrekbfSAmusXkk21KMRtbLgR0iyeKLMbVE2L02Q2jif5EZYs0uyFLDhBpQHlA9tzdk386CTbEIXJPcxbFr6qOPlr0nf4sc1dCgEBVLyveCDR1yXSKG4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <b8f5c118-d534-4ae7-9b0d-56d42b64d8ec@citrix.com>
Date: Mon, 7 Dec 2026 15:31:31 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: add get_fpu() to FEMMS handling
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <5346e67a-b38c-49c2-8ae5-6e6790e30a0f@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <5346e67a-b38c-49c2-8ae5-6e6790e30a0f@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA1P190CA0029.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:102:4d1::23) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA1PR03MB6433:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fcb0666-d5ce-430a-ecec-08df54772d5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261021121427099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	N2E/uBhXWSnTS1GL7kxH4dyDdgjrVnftP24/vAJQgqtRPgMDrQtHCLLLJYUQ1fOOkKyzDKW/XfQm3eLahkX2KpX8FNwr1mHnQQ5yr/BxDPJsKsD3WUgCScalrjj3LRTOZ2eof8dIBJev1GoJyBo/MG8A3UB00IHemfrwKsO1K7qdBilRr0MaWbizsQ0A9HRzBdwiqNII6I8sBKdGr9U/4p+/bW2fmljr9lICqVfu7rZxiaj/6qM1t/rVbnDu5TFZnySeThv2Q183gmaqgPFQB/6klTdZdJTvMUrHiEc52VXhiYozkJRCJQxKXe1863ku/od7p0GXXNwVl1cKlWQhL61NJgMyV6jE3P5gZUhs31B616aH3GoC96HxPjvT2n0FgxBuHa6dwjOs16wzSMD/Ab5zIc1phl9MSgLxvJEj7yZvjFS3LVA5DkhQa8zi9n4dOXm4TqYfhZrM9wIKZlYCcc/hopYKU96KE7I3XT7ONUjR8aZMeQfZuNBDs8Pl8+yb7ihGxJ2wx/9BhTBI8Pb9EWF6ULZLPSBpfgaqpOH3aPYbABRYAYCy1Sow+BIHJfjqFBIUbYRw9n9LeJ7x/Hc1Jao/nm62eyM+gjHSI2M1d57KiVp4xEvbHv7yJarzvQFTm5VnihkKachJcxHEXTnpfV0x2KJHxgrw8wPQLI+QFAk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MHRSSGJ1VC9leDlreGRleld0WE80aW5VTTVxa09Ha1pTNlpqRHpFcmZQUmZQ?=
 =?utf-8?B?MTk3RC91TFlCaVZWQUZyNEt0NUdxQk1Dc2owZHNBUEFBZkhPNjFFRmpMcmc3?=
 =?utf-8?B?MmR0ZW1UemdsYVM4UEpsMXVmQ0hDTlBQMmVqVUc0N2c4c3k3S0JHTU9nVHY2?=
 =?utf-8?B?eWFibklRNWFnMHhScy9Nak1jVmNwb2FIVlBKQXFGMVdrcnpISEtPQkFaUGYz?=
 =?utf-8?B?Mk5vOWVpU2M4WXJ1YzluakNKZUFOR1hiMEl1amF5dkNEZWhhdjIyNzJEZkx5?=
 =?utf-8?B?TngxeTNVOGFsTys2NkVXazJReEZzZ1daendLdWcrT1NVYmFjY3dyUU5KQllp?=
 =?utf-8?B?bkJTWkN1Y0YzN0NzaEw2MkE4UlhHYmtWY1FtVFpiVHN6QnV6SXVkT1BZbzIz?=
 =?utf-8?B?bkVPVHJsNWt6UHQ4VlhINlkyM3RTQUs4Rm4ydlFjZlhYZHFjY0FPZUpxdjdM?=
 =?utf-8?B?ZHAwK25EL3plR1VJYmtabE8xaUx4VXh1anpscDRGWnlqVWtBVDRYSUs1MlU0?=
 =?utf-8?B?VHA5WlFTMk1qTkZ0c1l2TmszRmhaQkQwVCtGRFM0M1Uya0JIMHM0UUFINWhI?=
 =?utf-8?B?NW9nWW5TTTBaYUVGbjNGN1FvVlRUQVhrNFk0dFBQaTduRUdUYm9HVXpyM2t2?=
 =?utf-8?B?Q25CQkJQYm9YWjJwc1lMQXVWZmpLc3FMRzBrWlFTNnJYWmw1ZGNpdkZoUjVu?=
 =?utf-8?B?RXg4VnZnRjBQcjFtMDhydHBtTk9rZTh4QmFsdlBSY1RhYS93TFVhMGRqSjRv?=
 =?utf-8?B?dlF4OTRTYXBYaktZM3dRK3RGc0Q3dC9ra0FhT1hCZEtBVk5pK3hvTUZUVTZy?=
 =?utf-8?B?MDQvSE8yOWMyS0JRbTY2UHA0bUZDU3cvbDRpU085R3F6ak9LOTRGcXQ3TU0r?=
 =?utf-8?B?Z3lYc25kYk5ndWRNMVR1dGNaY09rUlJYSVRNSUVPeEo4eDRaZjd3SFhiQlI4?=
 =?utf-8?B?Y2VFaFc1a1RNWFY2bk4yUXB2dER6MjBIZ2hlbEh2a0ZhL0xxQmxuejlhcnIz?=
 =?utf-8?B?Q0ptSy9DV2pJdmttQU9NYnFsYklIRnZwSmxqdmYycVVtYjJlQjEwMzY5TUd2?=
 =?utf-8?B?UWZrMzBscjliSGFxZGVpRVloeHZjZHJkOHN4eHhDRG1Ob3U3MElxU0xHNHBq?=
 =?utf-8?B?T3dkV1FnV2g5U0RVa2JQek1COEVVZEE3bVM3R0JLMCtxSmpiR1VhR1A3MkdH?=
 =?utf-8?B?dytJQUE5QU1oQUk0Nyt1Yys5U3ZmaGRDUnFkWXJ4d29ZMld2UVRuay9ySDJq?=
 =?utf-8?B?akc3NW1KZUwwRTRpcWxSOHFjdjFqMGxNRGMxcmh6cjlkb2Erbi9UR2RQVFB6?=
 =?utf-8?B?ci95SG9SWHErMzA2S2I2UG1yeTFKRGpJMm14eHFGQmtja2NwK04yVUtzT2pF?=
 =?utf-8?B?Y3F6ZldXNFVSYURXM0NxS3lnRUMvRTZ5eDloR2RrYkRJbDZJa0RHc1Blek02?=
 =?utf-8?B?dVJ0OGRtTHBnUk9UdzEyc1dseWF3aXFEbjNSVlM3azBvalhJb3FzNWZCL21I?=
 =?utf-8?B?bnpldzdvdmxVQm0xL2hFQThya254c3VDeVVjVVlWVGFHV3BiS2pDUkc4WWJ1?=
 =?utf-8?B?RU1yVyszQk5sUFc5M2JkR1pkcHdPQTBubFRZQlBpUGV6NGpid1FmRVRFMVFn?=
 =?utf-8?B?eWpkUlBuZFZwTU5OenR6QmxrWXN1QTcxU1BBVlRvcHVxRDR4aXNRLzgwK2lB?=
 =?utf-8?B?cHNFb1VTNHoxMEZSd1VBZmt4YmJkZVo4UDcrZTNhTHJWUXc0aDJVNUg5Tm8v?=
 =?utf-8?B?aUxuU2lWZ3VZS2xxSExNWjNEMWI5dGxjQ09RN0Z6aTBsbmY5NkJCTW1kazBj?=
 =?utf-8?B?c2dOTnVVZWFVajBBV3FWdDdlWUZ1TElKZjNPK2NXa1pidkhxSTc0ZkxHdUVY?=
 =?utf-8?B?MkkrbEVjRTQ0a01KblhxSjJRQ09hT0N4R1ZzSzlOeUhZM0tkYktyMVN5b0FO?=
 =?utf-8?B?YURIa2F3QjU3VjVaK0xpU20xd0lzUzBlNUxtM3BvRXEyMDBHaFg1UjJFYUN4?=
 =?utf-8?B?V0ZCak1WRktrMEkxOTdGcWpCeC9zYUR1SHM5M0FYOW5CckV2QnVPUkZaSnd4?=
 =?utf-8?B?bjNtZFRvTXRLYWMyMEFOZXJheDY2SmpkdVZMb3lDNVplOURWNWdjNS9PK25u?=
 =?utf-8?B?c3Q2VnZXZkRMR2ZyRmpuOTY3VTduekxIQzlxZDBnMDN2Uk02MU4weFJiUTBu?=
 =?utf-8?B?VFUyRE41K0hlM002cVJjYy9rZllKWHdwc2hZZmhaWE5CZ1o2dmp6c2RvNGpI?=
 =?utf-8?B?bTVsT3Q5Uzc5Znk5V3IvcmdTWjVTdnkxbFF4YzA2YVN1UktEckFiak1DRFBv?=
 =?utf-8?B?UjB4M1lza1R2aFF1SHFKR0VOZDF0UXRuNEdNOSttR1hrbEFFenl2dz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fcb0666-d5ce-430a-ecec-08df54772d5e
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:31:34.9652
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BWM3tCQIz0xPwKxwcjL7Xl6Mu87XLLbi4Pp0Swp0MD7hrt1meLf9l+R0/63rCmKrbZvPDFKziiOzgjOe3ivemwfGpvsgJwwAWDXGddh6b7s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6433
X-purgate-ID: tlsNG-42698a/1796657501-AAEDE9EA-9B222EA6/0/0
X-purgate-type: clean
X-purgate-size: 394
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 3:02 pm, Jan Beulich wrote:
> Like all other SIMD insns being emulated, we of course need to invoke
> get_fpu() in accordance with the extended states in use.
>
> Fixes: 0ebd84d58860 ("x86emul: support 3DNow! insns")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

