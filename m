Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1E0606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=tD0x3wNy
Received: from list by lists.xenproject.org with outflank-mailman.1545146.1720249 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0Dv-0008Ur-K3; Tue, 22 Dec 2026 13:48:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545146.1720249; Tue, 22 Dec 2026 13:48:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0Dv-0008Uk-HR; Tue, 22 Dec 2026 13:48:15 +0000
Received: by outflank-mailman (input) for mailman id 1545146;
 Tue, 22 Dec 2026 13:48:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xg0Du-0008Ue-3J
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:48:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg0Dt-0040xB-GJ
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:48:13 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2a7f94-e002-0a2a0a5209dd-0a2a4503c66c-16
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 14:48:13 +0100
Received: from [52.101.85.20]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2a7f9b-fae8-0a2a45030019-34655514303b-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 14:48:13 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA1PR03MB6420.namprd03.prod.outlook.com (2603:10b6:806:1c3::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 13:48:09 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Tue, 22 Dec 2026
 13:48:08 +0000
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
 b=kPvgXLiManmz0UI3B2FbvLfwDb//HJi7cNYJOpFfiLHPbFahSLx/qA2tYumEWo7493fi2avgWnxgRbt4E57R0cG0A2dF8MZoBlxbT0VOdloZyBFYytyPUFHfNCQaWPuDHV4mepNZ8tlQnOMBgl/NGyqcHwDLTZ+ldAsYB4ouWC7PNsddEq+V4YNKPRcxzX24jL3C22+7PsxtYhKmXX4DggJfjXullWf+JBmXE+fOQj2j1Z0db+pjVsExwdMJQrPIMcvjFLT29aLN0gkmXt502C4RANQIbRV2CwiDtk0poz8c6VlitaSW3aLAbuRReBHOK814xw75N5sJtx+884Xcbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TkEKPbV3HJRkFGqZaf9ZPwBlLwV3+eK+4nXFCg67QKc=;
 b=AflhhQNynjtDtj2NSJgI1OO2x5qNktTtUdyWCVqIOZ1YFySZn3XpKk8qUmdPSRSa6asW6Sj4iEkP0extatPfloRZb0v2fAIWoU1dqnExhS/daroARl60HyYXiIEGzDWOa9Qk1jI71/d3/ceJCc3sc2XGZV/hP/mml4VT5BadpESUQv6llXhJ2mIcuqhAhkYnhbIovtoyXoqKikvAhSipsibRFIhCASLGXkoyyYRAfSJQwQqwwFEG1jRKpduNT80jISP/1aPTCGTBchFJMyKduUxA/ixBPu3x8j0zFSTu96uw4F69POqGsBWdREOICC2gv+ekCzHT1E2yungPK32bOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TkEKPbV3HJRkFGqZaf9ZPwBlLwV3+eK+4nXFCg67QKc=;
 b=tD0x3wNyROc+O70AJl+CZVuxkT5TYY6x1nYbN5+UL3yoJOefWKDtEp1iZJFsOMv306FXRDbsDKKFMCBFUrXSV397IH56yN47hPXMoYCQ5Dx+dpHoQXfqJKYLHbC+OPetDhGTdNUxGateA5ahkVwrGU0sM9I1EA3moIO/N7XSEm0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <eec9e46e-05b0-4abd-815e-5ffee7169017@citrix.com>
Date: Tue, 22 Dec 2026 13:48:04 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 alejandro.garciavallejo@amd.com, Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH v4 1/4] xen/rcu: introduce the concept of RCU epoch
To: Roger Pau Monne <roger.pau@amd.com>, xen-devel@lists.xenproject.org
References: <cover.1797859711.git.roger.pau@amd.com>
 <e0440e04bfd09b6935d1c1553c061a7d5be1c059.1797859711.git.roger.pau@amd.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <e0440e04bfd09b6935d1c1553c061a7d5be1c059.1797859711.git.roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0087.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:190::20) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA1PR03MB6420:EE_
X-MS-Office365-Filtering-Correlation-Id: f132565e-15f7-4660-2e66-08df60323666
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|11063799006|56012099006|4143699003|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	M4MTKcPwQFk7JxaECROsgbfeO3WWM4pBJZf+3kr2BwHuKiIW1/FvWIrgs3ssy6hzBfuW/7Bhus7Ooxzck0Wn5eZXFVXXAVBgFf5poqLYk+sXnDIdm9WeqEOnTEeJXGOTgt4NOaeUPuKL6VKwCggjQgl8b87KPk0pXmgZT+ZWjo+t9Euna9PfUGT8bra6eYD4IZSjjbHcl131mCXkV9Gu8oWZgVs0zWIViH/dWnWYAqE7WbI0FTz+X7+RG37I5clWovzFtCedrlLttHD9ogbBXyrbihlqT8ZMjRPO+zn67RwokiHbz44jNXiqP4wmqSiHRRg8b650Ncy5418Y84VOEQSCNH+Mbo/rv7sPKNPj4/x2Ljw2JglpO1CZn8di4pGK4gCfo5kQavlVylxC3y0DR8zqAARvVKdoY0nMcRBD0E1/WlUPP6NVg1b21kleu6WPa6AEVlnNOB3G+++ZaIFPWUxBYR6Q0KwkIXIP3z4bSzapGfJn60Cdamg/T7Reu0Dh/PHsjhWSELLZmgI8JfCxmHARvuxCccswb33cfU+Mqv0FbQF2rTzABgjkxwC9LeFtooT92HSUK7s1QP3cSqmLo4VdpJMUxVHXghHFA1wz6JXyc8QqvmiRqbpbkooz/Sfk61kzXeCKgIoFkYkz3fg98OraaYb1P9S/mp2sQI0F22Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Zm5UT0FneEE5MjlPamRLSnkwdE1kbXorSmxmamF1L2pObzJyeDBoTzJRWVRw?=
 =?utf-8?B?UUxJSDFBU3ZDNmNFeDBiYk83Nk9BMmRjVk5Zc3ZudHhjTzVucUUvUk5sR1lS?=
 =?utf-8?B?ZE5ZOVNEcjZLV0l3NlF4c01vVGRIRU84OXFzZEZpNmRVUUdERFlHT1dZTlg1?=
 =?utf-8?B?Q3pxc3Y1U1V4YzU3MGhHTVM1c3BVRXlXTHBNYlorcTNoV1dSMEh0cEVUV204?=
 =?utf-8?B?QmdZRXRKRmVrU2RtOGlRbDdmWUhEUXNTVHVjUndqaEViSkxzMnJrUUtQOTNr?=
 =?utf-8?B?SUk0eEpvZ04xV0RDb3BxSmxxMnVFNGlwVW04K2UwWkZ1ZXBhUXVSMGZMWVh3?=
 =?utf-8?B?dVRPNmsxbU9IekhNeXFIOGpFbExuOFp0MGNyRmFPMnFuUUlud01qSFQ1RkVX?=
 =?utf-8?B?WXlRd0Y1WjJTbGE2dHgvMSt4ZitodWhNRzl2S3hrVUpTNy9USEQ2Y0FySnVx?=
 =?utf-8?B?eXFiS1NDcFZjbDNhU29qeDNGMCtTbnBtblFLZzU0L0pBZEVPWmdGV0pTbGJh?=
 =?utf-8?B?UFExOThtWXRsU0VXNmZVS0h4S3ZSR05XRFFWbkJ3K3pORldCWHFkaCt2WWVG?=
 =?utf-8?B?V3JzY2NvRkNPR2tLUm1ibk14RGYyZ0YwRktUY1crbDNnWDdvb21QbkZxMkJN?=
 =?utf-8?B?VldEMWxRWmFHWE1EUFBDalpHRDZxdjl4aFRLdVE0YVc2bnJ0U0lqSzVuc1Ex?=
 =?utf-8?B?a0liNmxLdGhLTzgyc29JNng4cGl2Yi9qaVpMMlV6c0VvYlMzNHp6WmxsSWY0?=
 =?utf-8?B?QUhjTVAvNEw4cE9VdmN5eEtBYWtCMTNJUnFjZnd5UVN4NzhUQlN2ZWJyWlM0?=
 =?utf-8?B?VnJ5NmY3MjVicnFjZFBzS0FrL3hOODA0M1hVRlY0UDNaT0h1WENIVmwzd2Js?=
 =?utf-8?B?NXd2d0NZK05oRHp0ck0ra0FTZXZGb29oWVo0VXg4enlaWjhUWEFvSzQrUFN4?=
 =?utf-8?B?MzFLNVV4V2NXR0djNW5vVElPaTlZNGZiMGxwdGx6c2NRTUxBd2dtYmh3ZnYw?=
 =?utf-8?B?dERnOW04OEVaYVFkcDR6NkNsaS9GekJpUnI2R3lOMGNLSUhXYWM2czNYVWl0?=
 =?utf-8?B?TVU5eUlPQzhndkhjdXN4Qm1GVkJDVzNlRitFZEV4bjd2Y29ncTB5T0s0R2FG?=
 =?utf-8?B?VGs5WmI3emlCRXBweHdCOC9LUk1Bd2ViaXNNSURsdGRJd0xWOFU1N3ZqMEdQ?=
 =?utf-8?B?WXRDeE9CbTI1a0JYajU2S1NaaFNEbUsxeGFVV0NjYmpkdEEvTWJoaHN1eXdn?=
 =?utf-8?B?Y0ZHam1PbHBJcENaeS9yeVY4b2wyTDhneHllQk9pZjBOZ2JmYlNoN0Z0b2R3?=
 =?utf-8?B?NzNKa2d3Yy92eXlia0k0MkZpS1FydkxLMDRXWkg4VEpZOGw2VWxhN1FySk1Z?=
 =?utf-8?B?bUdoWkJPVTJZdlV3YkpNRGl3NEd0N09tTy9seHRSSGVUVHJ0WDVGWmIyQ1JK?=
 =?utf-8?B?d1pBTkhrQW9WZ3dOTUh5NTNDVGNGQ2hkenpoRHZIWUJFc3lLMXlMbVQwaHNK?=
 =?utf-8?B?L1pJVTMxd2VGdzZneW5heVYxamFIZE9POHQzbHE3aGEySVRhWmhxNjc4VHQz?=
 =?utf-8?B?SGZuazNBREtJME1rUmYrNUI0eVhMR2pRZFpMQVdhLzI3TkRyVm5LbzVkL0Vy?=
 =?utf-8?B?WGJnb1kyMnNpY2hkOHYwMEtXQTUrYUVjNTNJTUFsVS9qL2p3bzA4STJGd0xw?=
 =?utf-8?B?ZmdZL3BJV0ZyRFMxd2huc0hmYzZiY01ZNEtlRFhJTTdnZENkQlVwVWNSeHlQ?=
 =?utf-8?B?VnM4M0xXaURxcFdOb054OC8za2dydEdmdENKQkxseWphSjE5bDVrbTkyQTJH?=
 =?utf-8?B?WUNKRTJyM0NrQzNSZWtkdnd2aFIrL1hTTzZic2tYZkdLczhBeEplSVk4Y2d6?=
 =?utf-8?B?b0h2WGRYNDNIbzh4N3hTSVNmVjd0eXZQbDBQWmdCZjFtZ05YL1lmaVpVUlRz?=
 =?utf-8?B?YXBWZkIrb0FPbVFhTzgzMTNkcjBDUS9ScHJOMHFPTHRzcUc5YjhRWXJQMnJx?=
 =?utf-8?B?Y20yWDVZdjF2WDMvMmZXS0FrOWptK0dLWEZtbklLeld6a3lsTm82SFZaOXlD?=
 =?utf-8?B?OXhPbnRaaTh1YVJIaG9uYndtTS9vazM5NnY5ci9VbkwvUW5PRW5ESEYxOHdw?=
 =?utf-8?B?Q1ZzOVNMUXZjMEtkWUY3SUp6enByZWpJZmMrekhNazNIUnhjcmk2aElhWmhp?=
 =?utf-8?B?TjRlMjMzdzR5MGV0WDUrcXFRaGp2MXd6d3JCdHF4Z3VBdllneEtocHFoTlVM?=
 =?utf-8?B?OXhDMnFaN0NoM2dEUE5HMVFoajRLY0Rwa0R3RWpWVVJHR2tVT1NwdDloYTdx?=
 =?utf-8?B?ajhLNllCbUlvUEF3QVhCTy9SWGlXYlVMTDB2RnEvRFpxZEtubkd6cXRhdjdK?=
 =?utf-8?Q?VClFYnC9smjFrT6E=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f132565e-15f7-4660-2e66-08df60323666
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:48:08.8433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JjDndwUHFPI0zpFNjyqw6KHF4Z0Gt/zmr6ZwC5y+3VUjN4amJnFlq0Ao0xuzOLl1U3h5r4bsZGyG2eUpGXEPnSJs5ZNBkyoRA7V/SVMb6YA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6420
X-purgate-ID: tlsNG-33051d/1797947293-6F8C54E9-EB45A91D/0/0
X-purgate-type: clean
X-purgate-size: 806
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/2026 1:34 pm, Roger Pau Monne wrote:
> diff --git a/xen/common/rcupdate.c b/xen/common/rcupdate.c
> index c1b6b2ae768b..ebd6df756c87 100644
> --- a/xen/common/rcupdate.c
> +++ b/xen/common/rcupdate.c
> @@ -49,6 +49,11 @@
>  #include <asm/atomic.h>
>  
>  DEFINE_PER_CPU(unsigned int, rcu_lock_cnt);
> +/* Store epoch when CPU entered the RCU critical section. */
> +DEFINE_PER_CPU(unsigned int, rcu_lock_epoch);
> +
> +/* Current RCU epoch, bumped every time a new callback is queued. */
> +unsigned int rcu_epoch;

This variable wants to be in it's own aligned cacheline, given the
access pattern.  Right now it's dragging most of a cacheline's worth of
unrelated data around the system with it.

I suspect the same is true of some other similar variables in Xen.

~Andrew

