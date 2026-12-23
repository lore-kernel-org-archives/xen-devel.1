Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED960606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 18:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=vsrQsFHY
Received: from list by lists.xenproject.org with outflank-mailman.1546916.1721986 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQfc-00017d-Oy; Wed, 23 Dec 2026 18:02:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546916.1721986; Wed, 23 Dec 2026 18:02:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQfc-00017S-Lb; Wed, 23 Dec 2026 18:02:36 +0000
Received: by outflank-mailman (input) for mailman id 1546916;
 Wed, 23 Dec 2026 18:02:35 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xgQfb-00017M-2T
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 18:02:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgQfZ-00DKl9-K1
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 19:02:33 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c0c91-8faa-0a2a0a5109dd-0a2a4509dfe8-44
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 19:02:33 +0100
Received: from [52.101.43.45]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c0cb7-be1a-0a2a45090019-34652b2d45a9-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 19:02:33 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA3PR03MB7254.namprd03.prod.outlook.com (2603:10b6:806:2fe::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 23 Dec
 2026 18:02:25 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 23 Dec 2026
 18:02:24 +0000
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
 b=ffHMZ9maJyTQnT4nR/i032eQ6rWzwno4dLIAkaxOKMCLfW4FPGA95UhtaV2MWJ5CHypahWc+KPMSY3lbt3av/bNf3q6l6V+NYUhysFIBnQQ1yqa2H2aLuV0g9Q659dIrzXKpcrj2H3EB7NWUGD9nHHyooCe+VR/ciRUigTOD4RTZRMmHnU+n3KVOslbdFliy2cAHqsX+1CwV767OpewVjk9GMRKqtqDK1PQtV2Vrvj/Mv/ADDM10BOrDG6ZV53+BtMkGkRuK+EEcxv9g6aSpggFR98KeDFvg6R6B/GNZIU3VIIVkaomQKSlPsnESMoAfnayh2V6VVT7JisxflXNCDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q4LBCaMfNWQ9X/Xd2dAxoNMVV7/D0VKQ7rxd8Oz9E10=;
 b=KbSS2sScWNUuWSKw3Xn7faEOGz/eRLVSNDB+lcy5wiW1JEjXiEGK2s99LIPCzHFSZ4yaORotQk9PWxQUjNQ1cAYJfv/1so8BwQsF1pwukC4JdmbK9gAAnADdE/Y8hIp4PsOD4i5KOzjtAWI4Ei1rMII5TrYUZP1WBoxgGMdzFvJeGobUadbCEMDUuLH9pZwqHNTZ+bnHWRTAnLzaZcL4tT6yTmtfbDbpFrQ50i5DiSZuHJV9BAEnWTePk4tMeb/8BJVv0QIX3ifhxei9SqOmZzfl9pwXBcM6FCBy67ZrJm1Ftl+FhRjVLhR+1IL2micfXQDHu/VpMYMKpwCW8FPNkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q4LBCaMfNWQ9X/Xd2dAxoNMVV7/D0VKQ7rxd8Oz9E10=;
 b=vsrQsFHYIktZoZx9nUlQkAESOyciQgUfxgVw6IuX0KDrXuI/FKalKfvBPweij7BfZHEDlV6uMmIu1TwCTnhU5rL3zVwfGkIj2umQGqJarzVT3OWFBanB8O1D0Pc34UvGAFOISTOt+LwhpO/P6/h92IBT6QnQdm0G5tKgx/vsMA0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <42743d6e-583c-46ad-bf71-1f640fef68c8@citrix.com>
Date: Wed, 23 Dec 2026 18:02:20 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v2 2/3] x86/xstate: Rework XSAVE/XRSTOR given a newer
 toolchain baseline
To: Jan Beulich <jbeulich@aol.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <20261222222913.99730-1-andrew.cooper3@citrix.com>
 <20261222222913.99730-3-andrew.cooper3@citrix.com> <ayv_ekytnIApICiZ@Mac.lan>
 <42c494a5-ed38-437f-8a39-b1c3af3be6da@aol.com>
 <6cf5007d-e3df-4732-b58a-4b6fd2d5a685@citrix.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <6cf5007d-e3df-4732-b58a-4b6fd2d5a685@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO2P265CA0481.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13a::6) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA3PR03MB7254:EE_
X-MS-Office365-Filtering-Correlation-Id: a59bb1b9-a104-4766-d1dd-08df611ee617
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261021121427099003|261028144727099003|261026121527099003|261102123227099003|261022105027099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	gDlaRW6ehXa4EYHtci42nKvnfLxV3ihkAk3VKVostqI8P3BF2i21seg8TeV+etcWc0pPwtAciZqNf4ZSJ2RiQSphRYGT2HpwVHUQu1OYxPmR7xOS9vgUcvJgbr3qfKSJ4v1PhZ7qPeDyN5vRrhiutM2y62BBu9CoIHTgbfhc2rc8YROeWMLQr4AtVjEhp8mYCMdChvSsV10zsb/DcMiZ+1G8BBWnASKjTPiYlrpN7vzW9xopgWzlbyD5WV9GDQ3dJlWduKVJn8JO9yKky5vpUgWXjHQ6zo7DYpdw0lr20nv/DY6Gng/FZeAqSskHX5yVlmaO9xOmkuq38PXkT38YuGnkVsN+9INdXs3h2u3MwG1hD9Cr6gig/xwSc++6vFm6v0TlZbdctQYFyhjDs9Le3CCmqcTTY+CBMmSpe/yJh39g3eRU5WfzaoeoC9IIornOb5/R3tcA6eqRNVc5TBTwFIG4kckdXkJiFVJA6ngMiZawfK+IflACb66tMqwBwaZ2CtPIFh/tNwEnXR+XU/Z71LdiDEz/FnEoFx5/SSFl0MwgIa81uG0gFaF0nW5aR9YJr3ra5DNQpQ+PtGbEJrlfv5LC0BittHiXlImLg8TeP6vNwKCea39MkUVSB0sxd3HsQ3sZa9focCOhZVdlvdRzr2bjZWjCM90fuowjNi5Akk8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022105027099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VTkvcjJKTmR3cUJGUFhKVFVvYjBVejdhbjhRbm43UDZwblI0NXRHUkxqd3l0?=
 =?utf-8?B?Tk41Q1lQbVhSQStjZ21KSlZxQWF2VTFvVG9kVmxibHVXeGtIaWJHRFQ0N0NW?=
 =?utf-8?B?RGd5K2hreXhKU044bllVRTNHK3pXY0tNajV1cDZwU0JTS3VsZEV6azVCQ1VG?=
 =?utf-8?B?QlZkYkRNRktTSEJWVEVyVjJZR0ZMZ2cyZXZIa05HME1xaXFMbHpwMDM3dkNW?=
 =?utf-8?B?L0RHcHgrWEY0UzFlMDVsczcxbnNDNU5CT21Sa0o4a3ZyTmhreXlHaHcvVVh5?=
 =?utf-8?B?ZERGR1lDUzM2Mm9iSlNsdHlGbkY5SWdLYjJZVzFTOVRIc3FkMnMwZ0JYdUR3?=
 =?utf-8?B?SXE5dG9LUnFSYmk3NkR5N1IxQit5blNQMlB5NDI4N21EZmk2TC92dzNtanY4?=
 =?utf-8?B?NFlyemNyY0NMOFpHQjFpbGJtZG5iWHJ1ZmQzWFFmdjFuaDRVUVFhZkdOZ1kv?=
 =?utf-8?B?OWd6anEzcCtrSkpMeWdPTzdDV2NIbHIrV28waW4wMUkzbzl3cE81a0V3VElu?=
 =?utf-8?B?NWo2eTl1cEppcFNGVlI5ejJhaGsvUmJWU0J4VnFaQUJmQlh4dndxL1RKRGlp?=
 =?utf-8?B?YUp0QVRwOWp5V3VDbzRSb2pseGY1d1lEeUhwREY2bVZ4L2xaK0RJZk9GZkV2?=
 =?utf-8?B?Uk4zanF6bUNOcC8ybHFlYVJWR2VJeHlmTWk5WnUySXlSclBVVi9jcVV5THNE?=
 =?utf-8?B?M2xObEEzSGgzdEphZVpSOFdUNUxnRTB4SHBmUEdPdmM4ZnkreXhGRm1Jc1BV?=
 =?utf-8?B?c2hubGprMS95NE5Fd1lDNUdiaHl5WkVFY2lqRnBOb0N4Vm9nSmdkckduUlFZ?=
 =?utf-8?B?blZyMDZPMlZwNVY4MTVmeFJLdm5RVHFlMzVHaVN3S3BRQ2ZtM3JrK0VpOGw2?=
 =?utf-8?B?aUpFdlkrdS9tRFhRY2k4NXJObThxU1JKOVZoNTYwMkxUVVQyRjFkYUtQWU1m?=
 =?utf-8?B?WnFGdUduOGNvYmxMNHNVOVByaWlCTEZ2NjBhMGNheGpFTWMvTEhDb3lZcHM2?=
 =?utf-8?B?YlhkUXdNRDE4NDBZc25XcnBaRzFqNFZVeVJNQU9xN0w4dEEreWpMVnVCNHdH?=
 =?utf-8?B?R2M4a0hDZ1FGQVF1MXZSQTE3WVM2NVFLSDFYa1FWTGtVVkVabDZmQ0ZHUDlM?=
 =?utf-8?B?a2ZXdGVieTBXanY3bit3am51OG5xM0dFMWtHZC9qZjYzT1k5WDQyZWUyOVZo?=
 =?utf-8?B?RkExQVh0NEVyYlBvZldLNkgzM2cvS1BucFUrcGZGdjFFSFY0bmVQZDlINVhh?=
 =?utf-8?B?ajA5V0sxemdGcUdaazQwUFJuSXpHZERGbkh4SWxYbHpsTk4xUERac0FTRCtP?=
 =?utf-8?B?Q0pBU0hpVG93bHN1UG1BdEF2RnUyanR6ZFVodlVtWktBemtIeVJyQjlzNHpx?=
 =?utf-8?B?Y0RBMFJSWXRkMCsydXFFR3hOcFc5SUw1d0VpOXFpbFl2U2xpQzRERUUzUFNO?=
 =?utf-8?B?OWtKNkhGSUdPemJHNkQvcVVFZW9tajRxcW9XaU94RytBNnVEVUp3cG9iQ1RQ?=
 =?utf-8?B?K0pzK0NEeDJaLzZlaWdNck5lYk5qejlQQU1HK3pPLzYyT3FESnlWSnpGYVJC?=
 =?utf-8?B?bmZJU0gxWjBrM284SjE0RW5XczVsVGs3ZXhybUgvWFJFRUNlbkFpN1ZzaC9v?=
 =?utf-8?B?bS9OL3ZxZWVONkQ4NmhIVWsrcVZaMHRVWVJqaDRnc0ViTFhzMGtMMWsrUGNT?=
 =?utf-8?B?REY5VU5uQyt5RVYxUi9wTGVWOW5KL0ttRUk4Z2g3TnNDKzdmc3NwQ3Q2bHVM?=
 =?utf-8?B?b0plUi9oT1BxT3owWCtmazBoVk1WcVVIeitMUVYybHViaW9uckh2M21saXdh?=
 =?utf-8?B?b29pdFRyRUtuRTVpdWpFYXpwNHU3S29JZ2w5WFVwWVhhZStmWlIzS1dhelhH?=
 =?utf-8?B?MW9OcVplZHdmckFNUW5EMTRKV0VhSkxORURaY2ZwTUZzRjlOSEdaUHpSazV0?=
 =?utf-8?B?Q1RMS1ZWZnJLM3ViK3FpNXhhUFhNUktDSndCbnR5Mkl5eU1tWVBscm5tY3Vq?=
 =?utf-8?B?Zzk4V0F2cmxCcURmc1I5TjV3NkJnUDA5THY2SjlDUTdNOFdiV2liVDFBRXlq?=
 =?utf-8?B?UUR1eVhqK20vckVLZDNOc3g3b1Q0cXAySEFwdXZtbWk4L0VEdFpIZXFCNzFk?=
 =?utf-8?B?elowMDZRR3F4cythYlErL2U4dW1DQnFJRlZGeVd5VkJOc0Z6UzdqVjhDUitr?=
 =?utf-8?B?NlVDczl4QkVzbXZOQWQyTXlzZW5SRHZVd2plck5GQkloSHRVTERrWXFja3hp?=
 =?utf-8?B?R24zQWZFdjdTWTlvU2s2R2J5UlZTVE9BYmJRVTBOQjQ1Qk0rMEpPOWxIYlpx?=
 =?utf-8?B?MlpTbjJGeUZmZ2NxRVBXUFBjOVo2M0kvcDRwUUZmZU1LRG4zSFRybXVwTlUy?=
 =?utf-8?Q?w9m/691qoAdB2WOM=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a59bb1b9-a104-4766-d1dd-08df611ee617
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 18:02:24.8765
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ye53/kGb/QrjCe0M1Gs/3x6WqrT7pu3c4D3xMgfWhxOIz2ROoPNX+5R7sFplzdDjtQc9+pGFhSzG18n0PxP+QTHYNsDn0QCVIuK2qR+Lg1o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB7254
X-purgate-ID: tlsNG-bad1c0/1798048953-FC817034-7C2B1165/0/0
X-purgate-type: clean
X-purgate-size: 3302
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/12/2026 5:51 pm, Andrew Cooper wrote:
> On 23/12/2026 5:32 pm, Jan Beulich wrote:
>> On 23.12.2026 18:06, Roger Pau Monné wrote:
>>> On Tue, Dec 22, 2026 at 10:29:12PM +0000, Andrew Cooper wrote:
>>>> --- a/xen/arch/x86/xstate.c
>>>> +++ b/xen/arch/x86/xstate.c
>>>> @@ -310,21 +310,21 @@ void xsave(struct vcpu *v, uint64_t mask)
>>>>      uint32_t hmask = mask >> 32;
>>>>      uint32_t lmask = mask;
>>>>      unsigned int fip_width = v->domain->arch.x87_fip_width;
>>>> -#define XSAVE(pfx) \
>>>> -        if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY ) \
>>>> -            asm volatile ( ".byte " pfx "0x0f,0xc7,0x2f\n" /* xsaves */ \
>>>> -                           : "=m" (*ptr) \
>>>> -                           : "a" (lmask), "d" (hmask), "D" (ptr) ); \
>>>> -        else \
>>>> -            alternative_io(".byte " pfx "0x0f,0xae,0x27\n", /* xsave */ \
>>>> -                           ".byte " pfx "0x0f,0xae,0x37\n", /* xsaveopt */ \
>>>> -                           X86_FEATURE_XSAVEOPT, \
>>>> -                           "=m" (*ptr), \
>>>> -                           "a" (lmask), "d" (hmask), "D" (ptr))
>>>> +
>>>> +#define XSAVE(suf)                                                      \
>>>> +    if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY )                      \
>>>> +        asm volatile ( "xsaves" suf " %0"                               \
>>>> +                       : "=m" (*ptr)                                    \
>>>> +                       : "a" (lmask), "d" (hmask) );                    \
>>>> +    else                                                                \
>>>> +        alternative_io("xsave" suf " %0",                               \
>>>> +                       "xsaveopt" suf " %0", X86_FEATURE_XSAVEOPT,      \
>>>> +                       "=m" (*ptr),                                     \
>>>> +                       "a" (lmask), "d" (hmask) )
>>> Here we use the '=' constrain modifier, which GCC states: "the
>>> previous value is discarded and replaced by new data."
>>>
>>>>  
>>>>      if ( fip_width == 8 || !(mask & X86_XCR0_X87) )
>>>>      {
>>>> -        XSAVE("0x48,");
>>>> +        XSAVE("64");
>>>>      }
>>>>      else if ( fip_width == 4 )
>>>>      {
>>>> @@ -349,7 +349,7 @@ void xsave(struct vcpu *v, uint64_t mask)
>>>>  
>>>>          ptr->fpu_sse.fip.addr = bad_fip;
>>>>  
>>>> -        XSAVE("0x48,");
>>>> +        XSAVE("64");
>>> Yet here we set fip.addr in the object before the XSAVE().  Could the
>>> compiler remove the assign of fip.addr knowing that the inline
>>> assembly below the operand is strictly only written to?  Does "="
>>> make compilers imply the whole object is written to?
>> Yes and almost yes [1]. While it was "=" before, that was already wrong.
>> And XSAVE itself is not just a write either, it's a read-modify-write for
>> at least the XSTATE_BV[] bit array. I expect this was wrongly inherited
>> from the (otherwise similar) FXSAVE logic.
> I'll split this out as a bugfix so it can be backported.

Actually no, it's only a latent bug.

Prior to this patch, the "m" was only for pseudo-correctness.  There was
a real pointer capture via the "D" (ptr) constraint.

I'll fold the fix into this patch.

~Andrew

