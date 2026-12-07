Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57011606A68A
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=zf5TH4kW
Received: from list by lists.xenproject.org with outflank-mailman.1517699.1706482 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaeAE-0007cQ-DJ; Mon, 07 Dec 2026 19:14:18 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517699.1706482; Mon, 07 Dec 2026 19:14:18 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaeAE-0007cD-83; Mon, 07 Dec 2026 19:14:18 +0000
Received: by outflank-mailman (input) for mailman id 1517699;
 Mon, 07 Dec 2026 19:14:16 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xaeAC-0007ac-FO
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 19:14:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaeAA-00GjT0-M2
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 20:14:14 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b170554-bab6-0a2a0a5309dd-0a2a450ac750-36
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 20:14:14 +0100
Received: from [40.93.194.45]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b170585-f2d2-0a2a450a0019-285dc22d6dbf-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 20:14:14 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CH3PR03MB096083.namprd03.prod.outlook.com (2603:10b6:610:346::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:14:10 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:14:10 +0000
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
 b=CT92a/kycece//eu/XFv+O+sq0mW370d8/StdnUFMkHK3vvVg8LjSecnmZdnvuZ3NYX9ZJQNTziHY82WB3r/N0n6ZNgoI+dukTVo265CwmwE4BPMlu36igrKnytYVYJAkFm4e829k+dfvAEvndId02MNQEGUkWuMZr0DLVLr6kNCaezy8a0CWpArPhvy6iY9Pjdge40M2QiNn3DuMQ33r5G9X7ziwUVXzp4/TKbix2hB7p9CSxrMbNLuFXxXEUhJZP6IeHc26H4onalVMN3tOQjENptEsCE8/oGPdBxZABO6GXITJ8B4TgtBKxtYsij0xhju6wyF9qQI36dE6bgG9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y1ttvjg3IQr6xjUczvSv4ME4FEGIbzLtmR6eo5gp3YI=;
 b=oFtMT4OsAquoiRYfbEdBHr1XkBZO3eLQ7ZPTTTW/tT6X2NwsgSJCoc/SVXJnT7s+aOI97Af/cVdfls6pAeZz0Bcw0F6AmgjWgvEdg+MhcM/70akdahZ0jERFzkrtDgcEAeC/hFAP60NunhcHaK4Y/YDChyLnUmpX2WX7iDugmZ9mKWvkX7cZLggENBGbRbzvdvK3i6GT7N+kXrkSJH3ikyaLonV+1O133PGYdYc+v4jYkpzVB8GByqWQ1ChrNHCIdria+Fw4xR4G/y44y72+Jt+4XC++ltnCypjPuDE/yZT3dQ8CdYzPDX4SgwA8Cv5eTuHZ0MbuRusEIKwW2H/V0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y1ttvjg3IQr6xjUczvSv4ME4FEGIbzLtmR6eo5gp3YI=;
 b=zf5TH4kWuG6LHoFx5IE2Qv4yLcC+bz0whHYUCFwv8cZpkRKs4Glv9OqnusS+/6dMyRCHRCrKbN1h7dbDaPFmlt7jDP+MRy5dArsS4DQSHmTEyq4ZIFFhd8DFALfNevumqC4ed0nQesAe3P5OvV4xQXxBRH0aJonzHKQ6gY2GPs8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <a3ce1e75-e9d3-4d3d-b74c-1042be377a58@citrix.com>
Date: Mon, 7 Dec 2026 19:14:06 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] VMX: don't have TS set in HOST_CR0
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <3096eb45-48f8-4955-b772-8d4f0c8ab15c@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <3096eb45-48f8-4955-b772-8d4f0c8ab15c@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0067.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2af::17) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CH3PR03MB096083:EE_
X-MS-Office365-Filtering-Correlation-Id: 999efc68-43c3-4914-35d1-08df549645d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009221227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	ZH7Paa35xA6E/tD7z5jPlUJ2iHAV72Mxe1vvvxyUZ/ATF5OtUKFQDGYi1MGjxRQBABFtT3obrbP896smvE7g9ZeBNOWM/Vj1M2yoD2/eNsTd4gwZnOFFpOXhy5U5QETmqeEI5kKvqoVZ1hXW/olqN/RVbXr62jK3EoDpEbT/RxFH0qbhn/EXiHo+Ax5VCtf3ESpDVDmGUyFRiyR0XvrkQymmKz91a3dwHqo5dU2a8jitEJXl02NdSxNQdYd5OlEQ6Y+Yrga7RlZZEwZOtlKTd0/RaHC2yJw6xCnPkpDY/z7+QkETYZoaaIIMLg8BIApBNe3ZJGgXQEdWS+k4DeEzFcnJ2ZrwPZdbiyWOTYKHaX1vTwpEVLy8cmQ1s5hT+daFMLuiYFI3lhyQYpBpMgWD+vOP+AIEEeNylLlZRedvTGpPNbvPn1aZMJvJBe06wDnwNisH72OAMitE5ZXOoNsfdgXgDKQcZD26V9uHxPyHWPwrwIoLftP5os0OwI9mz2Bz8o2TZOmNJRV33qBw+C9ZnY88tQatLKdJJud8SdvIqw6CaTVUA9yLpu/1WfLVHJDcIOx853Xay7o6CLTstUlrcnsCwZwlBdpb605sEdsrWSnAM86BgtDbvfpmznCYp8RD
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009221227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZjRYVUlzMGR6TmNkSFphb21MZThLY3NmUlR0QmhPTDlEUmU4OG1Nc1BtelZy?=
 =?utf-8?B?dzNtN1VFQmszRHZuak5hS0ZpclpYUnpJbWhmejlrTTFSMHBPb2JtMVhKMDFK?=
 =?utf-8?B?UEVaL3hCb0RQTW1zZ29HWU5hMzlZN213VFdyMDByZkEwcVZYdTFQUjBFNEpV?=
 =?utf-8?B?WE05bEpINXNUSnpaMXJ3ZTlKWE14YmdWVzhTdmxtK2hMZmRVSDhzUHdQUGl1?=
 =?utf-8?B?UUNVRFBBbG92YU1LdnhXTjdCODlzL1NTK2tmWSs3NzliY3FGemQ4L3VUd2xU?=
 =?utf-8?B?d3E2T0k5RjJnSVJHMEx3Qld4UHFxRjlOeEdQaXNvbHpxYUdwaDJYWndXODQ0?=
 =?utf-8?B?RW42YTgwekFmdlo1K2RQVHkwT0RZalNvM0FBL20zTGNFUXF2WVhMd3Fwekx3?=
 =?utf-8?B?Zy9scWQwSFFFMFlzRnFXRjdaM0VaQytOUW52SWdwVWVmcE5NUmRTMmhneklH?=
 =?utf-8?B?ZWloV0lISHpuN2RYT2tYUXdUSzBGcVVxeXdUQlhWZ2cwU3NOQkFoaGZvS1pG?=
 =?utf-8?B?NS81MjY3Y215M3Rod3owbnQweUptZW5ZT3AvNEJwQitnWmYrdkVjdUczZVdF?=
 =?utf-8?B?YTVIRXFFdjNmZ2NNZldZUXdkdVltSktMamRXc29mNEpTK3RHdExFWXdaSXNF?=
 =?utf-8?B?amRiUDYxU21mcGNtYnFpdXR1L0hpNHZia2FicmJpZ3ZlYjVFMEY2U1ZSZlpp?=
 =?utf-8?B?NlNwTVBFWXlmaHVDdDV3a0xTMTd4dFFGSW1tK3hoOFdSbVRSQ01OczJHaHF3?=
 =?utf-8?B?c0NiZkZ3a2xYUGdoNkszeEpPVjVLZkpnSDl4UEZwZFNFZFdsTUVSRUEybmlX?=
 =?utf-8?B?WmFNRC9jV05KMUduYmtpTTgzTzM1N1dHYUpXUHlobU5BTy9ScjBuc1lDTnhP?=
 =?utf-8?B?R2k4SVZGcTZyODA3bXRXa2RWTVhwNzMxUnY4emIza1RyVWZDMVdvKzhIQ3ZS?=
 =?utf-8?B?K0duM1E4N05mZ3QrK2dseUVRbmRaTy9TdmhGaFlabnNyN2ZGV2NsbnhQSWZS?=
 =?utf-8?B?OGFqQTZORFhuR1VjYkd5dzlJZzVmYk50QW9TS29nWGFHWmxTL3RUR0piUmFn?=
 =?utf-8?B?SzNBSmJoUWFYN2IybW5jMHRrN05rcEJ4cDJGM2s2Yzk1Y3U3b3BIMEpJRzVD?=
 =?utf-8?B?cWp0V2cyZlF2TFF0ellkQ1cyNEx6S2dJV3VPSDNOQ3J4SVZpcjA2bzdNTnUz?=
 =?utf-8?B?YWFXeWZMbjE4bGdnQ3ptSHgyR1VLeW5QMzZ6VEFxOHNseEp5dExVNUdjZ2Ey?=
 =?utf-8?B?cjlOdDJIV0Q5MVgyOUhwM3JTUm1EWnpYUWduWXE5M05tRVN5ZW5lcGRyQnBK?=
 =?utf-8?B?UkRJMjFhanpocEhBVjVVc0JHZWJXN21OaEJPSUZPazc4dTQ4T1NabWFOVFlq?=
 =?utf-8?B?Qld6ajVPazhob1l6enJscXZMS2szVThaM1FlR21KOEhvcC9TYUk3eGNhUXNS?=
 =?utf-8?B?ejJEazFxNUl2aFM4R1FRT0xQODBpVXFwbHBlZnI3ZTZRSkdsazQ3UkVKWWda?=
 =?utf-8?B?TVMwbDduNk05K1pxWGtQWXRRdVlqM0prd3I4SDQ0aEhNbm5Qam5MZWRqNzRJ?=
 =?utf-8?B?Um9McjF2enM3TnlOQUxDQ0xndnhNbVdvUGE0WFl3RStJNUdDTUtsNFJvTnRi?=
 =?utf-8?B?UTllUXg4aEpJNVA0dC96Y1p6SmNzei9Iam9PV3doS3lVSGpkMkFFZGEybjdu?=
 =?utf-8?B?T0pRMEY0aktpWFRGcmhtMExrbDdNRXpnYlkyTktKY0syUFlLZEtEUTRrQmg2?=
 =?utf-8?B?T3pGNXc0aVF0UkZVU2dlYmVkUlJmeGMrck9NNzRCZ0pwemNUbjBMTWFzVXpw?=
 =?utf-8?B?WVlvLzlyZTlaMTREZ096UnNLRnhGdU00dFNITmFMWERuWUl3bTQyYlJJVHZ1?=
 =?utf-8?B?NTBzdzVnNXRiV2RERk9aYXQxT1gyaktIcXJveHdPWHpKaVNZbElEdjVLMnVm?=
 =?utf-8?B?MWtWQkVJaDNvWVRjU3docEdVM0hvWU03NXp3R2E3ZGVlZUFGZ3NVNFFCUExs?=
 =?utf-8?B?Vkx6d0E0WndvRzVaZUFhWVhLZlRCVFUrTmhuVThWM0h2dDVscExqcjZmYm4x?=
 =?utf-8?B?TXdYbEJldGdWSFlUYm9ERnRBYy9VYzFSRkxkcHVKQXNJNHJEWUczb2d4QVNN?=
 =?utf-8?B?WVdjZG5saVNYRzdndXEwYXNycVJlTG5ZV0JPMnpLRU9RalYwbndNWkJDWGtF?=
 =?utf-8?B?VWRhN2R0STZpUWNPZWQvR1VKRWd5Q0FWZmdaa0laUGhVV2VlUE00QVdrMVg2?=
 =?utf-8?B?Zkhtd1laUWExT3RuMXgzMWxXYlJqbjVqeUpjS2xqQ0Y4ZnU1TUNobGx3TDZv?=
 =?utf-8?B?Yzh6ZEdGTnVZN1dCZTQydk9DMjl2Titwem02TDZqYlN3aTA4OW1qTGZ4STRV?=
 =?utf-8?Q?abk3vxgNEiW0eJZc=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 999efc68-43c3-4914-35d1-08df549645d9
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:14:10.5591
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: axR3ickcGFPp2JLw+fTAgP5SDVG+ewebxy3jiI7lcCSN9nh6+0jJfIcUv5Lq+hzZsQclgQ9TWn5TZI6qalnQdUHNKG9VXbMGP4GYjHHy6uo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR03MB096083
X-purgate-ID: tlsNG-4011c0/1796670854-52CDBCFC-0E033524/0/0
X-purgate-type: clean
X-purgate-size: 3643
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 3:38 pm, Jan Beulich wrote:
> Latching the current CR0 to set HOST_CR0 in a VMCS is not only wasteful,
> but problematic: The vCPU we're running on may, when it belongs to a PV
> domain, have CR0.TS set. Code elsewhere in Xen, in particular in the insn
> emulator, however expects to have CR0.TS clear except when running in the
> context of a (PV) vCPU where the guest wants the bit set. Use the value
> that trampoline_protmode_entry() and efi_arch_post_exit_boot() also use.

This patch wants backporting, but as a follow-on we should gain a
XEN_CR0 constant to use in these three places.

[Edit] with the first hunk dropped, adding the constant and cleaning
things up could be part of this patch.

>
> While dealing with CR0.TS, also extend the check on the VMX_CR0_FIXED{0,1}
> value: We require CR0.TS to be a "flexible" bit - if not (anymore) for
> Xen itself (e.g. when PV=n), then for guests. Also adjust the comment
> there.
>
> Fixes: 511ab162efe4 ("x86/vmx: Remove lazy FPU support")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> "(anymore)" in the description because prior to the removal of lazy FPU
> mode we would ourselves have required the flexibility for HVM as well.
>
> --- a/xen/arch/x86/hvm/vmx/vmcs.c
> +++ b/xen/arch/x86/hvm/vmx/vmcs.c
> @@ -723,13 +723,14 @@ static int _vmx_cpu_up(bool bsp)
>      BUG_ON(!(read_cr4() & X86_CR4_VMXE));
>  
>      /* 
> -     * Ensure the current processor operating mode meets 
> -     * the requred CRO fixed bits in VMX operation. 
> +     * Ensure the current processor operating mode meets
> +     * the required CR0 fixed bits in VMX operation.
>       */
>      cr0 = read_cr0();
>      rdmsrl(MSR_IA32_VMX_CR0_FIXED0, vmx_cr0_fixed0);
>      rdmsrl(MSR_IA32_VMX_CR0_FIXED1, vmx_cr0_fixed1);
> -    if ( (~cr0 & vmx_cr0_fixed0) || (cr0 & ~vmx_cr0_fixed1) )
> +    if ( ((~cr0 | X86_CR0_TS) &  vmx_cr0_fixed0) ||
> +         (( cr0 | X86_CR0_TS) & ~vmx_cr0_fixed1) )
>      {
>          printk("CPU%d: some settings of host CR0 are " 
>                 "not allowed in VMX operation.\n", cpu);

Honestly, I think this wants deleting rather than editing, or at least
re-working.

The diagnostic it gives is unhelpful if it ever trips, and we don't
check other bits we allow the guest to edit, so adding TS like this is
creating an inconsistency.

All VT-x CPUs require CR0.PG,NE,PE=1 and CR4.VMXE=1, and this property
has been consistent since the outset.

The CR0 FIXED values have been identical on all CPUs; 0x0000000080000021
for 0, and 0x00000000FFFFFFFF for 1.  The CR4 FIXED0 remains identical
at 0x0000000000002000, while FIXED1 changes based on feature capability.

i.e. with the exception of these 4 bits, everything has always been
flexible.

The presence of the Unrestricted Guest feature allows GUEST_CR0 to have
CR0.PG/PE=0, but HOST_CR0 must still follow the FIXED values.

The only bit which stands a chance of being wrong is NE, and that could
be checked like CR4.VMXE is.


CR0 or CR4 being wrong causes VMXON to #UD or #GP, and the vmxon_fault
path has a no-less-unhelpful error message of "something went wrong".

If we really want to be less unhelpful, we could look at CR0 and CR4 in
the error path and identify the offending bits, but there are faulting
conditions that we cannot feasibly check (e.g. A20M), so this path is
always going to be best effort.


Anyway, I strongly suggest dropping this hunk.  It's making things worse
rather than better.  Cleanup can come separately.

~Andrew

