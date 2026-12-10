Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34299606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=heBvsw3j
Received: from list by lists.xenproject.org with outflank-mailman.1521848.1709374 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbglB-0003f3-UE; Thu, 10 Dec 2026 16:12:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521848.1709374; Thu, 10 Dec 2026 16:12:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbglB-0003ev-PV; Thu, 10 Dec 2026 16:12:45 +0000
Received: by outflank-mailman (input) for mailman id 1521848;
 Thu, 10 Dec 2026 16:12:44 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbgl9-0003ep-Qi
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:12:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbgl9-00244b-7N
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:12:43 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1acf6d-e002-0a2a0a5209dd-0a2a4506d51c-28
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:12:43 +0100
Received: from [40.93.194.58]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1acf79-195a-0a2a45060019-285dc23a70bb-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:12:42 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by LY0PR03MB558401.namprd03.prod.outlook.com (2603:10b6:404:229::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:12:39 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:12:39 +0000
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
 b=aho64LUIiEZRJX9Dgy28EdWdaLjfDC5BVCipjVUgdSkPXwnCkG5FzDgPurLf7h8n0RPxhBTecc+wAz3epJlWCqEdV5dyXvM7inhfurHNWmE14+YJss89b02D70DngFtotb+o4h6scVKmA67i9uDGbl1vxvvKtE8//hrdWFlPvjmPNAluVMoukMlOszZiwMPjMBWmJsGKVpaS47I6GXivsUTqYRE6Zu6/l2VYTSczjnHmHFeucu396IzPAbUs1Zn15ZeCsxiuSer/jet+eL6Vptl5CisXE41s1Vf/QuWqwUxmEoCH8Geh4iIx81jAXGlLAo+PBnqaojey5FVCU1J5mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sCp8QXaZ55VugetE0GvkUAcrKcua4SYCazY6Q2UbZD4=;
 b=tnSert2Q0silTW4ASfSy/Kdwp0cb53mc0y683Mn4tfVCXsoOOVKyEsJPekklJO7kbE5YKKMU7QlZVrVl6Tqtj0TQCZL4fm2NguH3RQHbZJI1L3vi/1qxxW3RE+AGV4wYvKEwXG/KXJ/ZIw3BCwuUuI0jzlefoLPBxJkNpY72M/EPNwn4koug60GNbaMQ4JBg2gZb3iwMfH4Hy5qMbJJwfRkaUGgDNdxH9d6hauSrW+5SkNitjNYOQ6kEszYKRCXxd25PK6XjxZiz1gJowHwN2hZBYKc+YE6hAldv4F+LqQajIs+UiMXi1H9AFKdNu8puLSGBqviXX/E9syIYrHniCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sCp8QXaZ55VugetE0GvkUAcrKcua4SYCazY6Q2UbZD4=;
 b=heBvsw3jD2XEAoSRRk1lnxAyaDytCEzvG5re5HEnJJAjEqoU6O0R1H8vLFO1+c3wBFw5vJY+SFMfISp8VQFZ5TOTwiIIJv343bUXvpClykFc+19oxq4mWWJksWMGBtKdMD9X13eNeTjcdenUNJ99et+SK/4dtftio154QCkChxU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <a018bb74-647f-4969-91bb-cf3e7d2b0299@citrix.com>
Date: Thu, 10 Dec 2026 16:12:35 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86/E820: avoid calls to reserve_e820_ram() for reserved
 regions
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <7a06083b-0f1e-4851-9d01-a357c5c543ff@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <7a06083b-0f1e-4851-9d01-a357c5c543ff@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0298.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:370::17) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|LY0PR03MB558401:EE_
X-MS-Office365-Filtering-Correlation-Id: 55419618-9e67-4300-cafa-08df56d86994
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|22082099003|18002099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	BXNna0ZK2Jk7jb+lfffX/e4Vtg4SjE9A3aznHpQZVgUtcvkhCAOmgX5BnTTSru7iSzpcbPmNKXEFmUQ0SGr8C2DnBfu8rCTDWoXm5WukiNkiCssegkvUUVhwS8z6ot3BlszQ7Y/d12fV1Dj0yMkH3WiLY8mEORXpa0TfumygWsfowFHr9gdFSHdtWDtjowHCJUUOXg0XbWko137ebqe6heDNaiMTgtPm4xYTHNeE8eygl242aUK9bixuqvlm+mKvyDcbkNDkiDnZx5QQWLGiMDuI7tkPvaDJBOWGZ0/j772Dar/y9tddBQgNljkXmlfif2yVlO5tni4pcibtN+k+PoACh+/pjtZ4p4Rfvvvt6Sg3NjaB8ltHDVCTqVjmZ2L90Q8bVRSWe7T/NPmqwjKTIZLgeH/opCQqX8K6NGDJ+2iyT9WI891DqGV+PM5oaw5NjAi02Z7HXD3fhbwPHCxanIgoOsPZJ0ks4LyacAR0I9/kp/3GBWloGZnF2flkzwvj2jQRlJpjDLh6KEPSBLoLHGZtIsvvIhX4lcPRJUmicgh/zER+Yo/payXH70jOM+sKxReJ3owkqaLCQn2e8yzP7LpIkZHusYRDXrPipXXHqm5cd3gxM/2cGSmS4k/eg9ts/tYgkYXOxKjYfStJqPQ3jibv3l+z6IN3QqMEBCwiUv8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M1RSTllkY09pU3FYdXlaMS9rVHlrdWR2NjNGMHU0aHFiWUVRbW0wb1E2dERo?=
 =?utf-8?B?UFNvMGo5c1ZGOHZlVkRFVm1YK3l5L3A5b0VISVQzVHVTdUJ2ZTdvS3Bnc3d2?=
 =?utf-8?B?WnpwSnMrVG9OV1dDSkpod1c0MDBoQWhhaFQ1bnlEeTdkYVI3TER2Qnk0dXlN?=
 =?utf-8?B?N0taZSswVko5SGRrSGJ1Yjc1L3VxNFU5Znp6U1BOVFdWN01UV1Y5MThKWStx?=
 =?utf-8?B?ZlozRFBFSG9PeWRtZStHeklpcUVXUVk3WmwrdERGOUpzcVlMdVhMZStLRXFu?=
 =?utf-8?B?R1d0VkhmL3h4NnFkQ1cxOHY2Tk11cWpBcE5HVjB4RDRxV2M0TWpvNjdRZzRJ?=
 =?utf-8?B?U1JSKzN1d1J0Y2xUSU9uYkVLbEE4QjRVTnVuY2wxRSs5YlhMSlZXTjg2Q0Mz?=
 =?utf-8?B?ZzlnbVpmajZ4dDNYSFdWakhMQlpIbVIrd0Zka3Yyc01qSUFzYlF6MVJ0eXh6?=
 =?utf-8?B?VEc5dE5CRDQwcG8vTDhldXNhQ1hrZEdIYWFlL1ZKeEdITkl1OVR0SE1jVGlV?=
 =?utf-8?B?RlhYVFgyRVQwb25YMm1JOFp4ckZRbTdtUUhuV0N2UTdoUzFENUNzYzF0YTdm?=
 =?utf-8?B?dkgzQUlIUllERlA5VS9uSU5Qa29rS3Q0dzRrYkc1cW4xY2piNHVMZGRtWnFk?=
 =?utf-8?B?WmxoV3dtaXlaVU8vREVSc1FQOGJ4YmxLZWE3YzIvZUd4dkFFMFMzb3ZtWDVa?=
 =?utf-8?B?bUZZSHNyK1czS25NbVFGNXpMUDBnZWVPRmdkaVRWR0pWVUd5NWJqakxXZU9l?=
 =?utf-8?B?QUlibHBFdDdnU09SZ0FlNVNwOEtBbldwaldlQnFKUkx1ekpWQ0o4SVpQdEJ5?=
 =?utf-8?B?OXlCVmh6UWxaMW1oTmx4eEJveVplMFc1Rm1OajNYV2NZMjkwRFQ0N1RTSmh6?=
 =?utf-8?B?aTBOVmcrM0haSnNvUVVDd3Y4NU5Xd3kzb3FLeUNqQndsd3MweDBMNkhFYS9i?=
 =?utf-8?B?bTRUcGFrNmxXenN2RkVTVm1PdmxObzRNd0o0NlptcGRiZzBwY0dHRlNCUG1P?=
 =?utf-8?B?UnZIaVZoSkVhM2pwQXZaVVFkVEc4S3V3U2s2b2ViaXplK2I0ZlJYZTczU0xu?=
 =?utf-8?B?NjkvVjBVaytudUE4emduZTh4QUFBQ3ZyVTdjSk1DYnRKWUFaSGV5QWc0Q0lJ?=
 =?utf-8?B?ZDdmRnBvTE05K1U3MDRHdE5DRDd0RGYzR0dpck54M3B3U2FtSjRJYjNXMkMz?=
 =?utf-8?B?NEsvYzZDNklnTEtkL0hEemFJWWprdStUeGlGTmo0dnVabU10VCtiY0Y4cFdV?=
 =?utf-8?B?a0RFTC9FOGdxMkhFV3UrdnU3TVNqcXR6VTk5MVVhdmNVci82a2hKV2Iwbnc2?=
 =?utf-8?B?K0hVa2ZwcjRKUVcyb0h1d3dJaDVKckx0NzRJNUNESHBDYTExWkRjTTlBdGtN?=
 =?utf-8?B?Ym50L3VtWXZpQlI2TFVXemEyRDc4bG1jc0pvS09YOGVSUWdZVnhsZnZqeEI5?=
 =?utf-8?B?eXdyVmNidndBc1g1NWRiZ0NsN3BBbEVDcXplSHpUUVJaVFNKMDEwRlZva25C?=
 =?utf-8?B?cUo5VnJQemJxbWg1UDMrTytSWDh1Mm80VlNzT2JwRE1KNU81NEZVbDFOU1Q1?=
 =?utf-8?B?YnNNNEo0SU1hKzdpMExoc1VmNnhNZXNoUEtKcVMrQ3B2Z0FoZGRyRVhMODZI?=
 =?utf-8?B?OGNGazgzblA4OHJPZVRiV2FsZjFEUTZkU0sxeE5BTmpkOFRYRjdlbEZxVlNN?=
 =?utf-8?B?a2pKd243UlI5dEdjQ3AyL2VHaGhVb2Y3NUprOVd5VlR3M2duQ0dnNGVpKzV2?=
 =?utf-8?B?eUhBOW5MeG10MWdSclVXZHg1Y0N3RXAzTzdKYnpTa3FDTG1mMmRXMnM4Y0R1?=
 =?utf-8?B?OUpHSU1ZL1J3VGRUQjhFTDNUcWFKMkZCYThDcjNrdUlDUWROMThtdWM4QTlY?=
 =?utf-8?B?UnkwWHNDVFR3bmdGMGlDS0lKT2hmRWJOTFdpYVFRSUpjNjJnYWUwRmpNbDhs?=
 =?utf-8?B?MHdRK3NkNkN6QkdpeHppUGF6c1crdjVKR3M4aFZ5UVN1enVPV2xFUlFsVWNN?=
 =?utf-8?B?MndjZ1JHVUdDRVFHdTdCRy90a1lTZk4xYTFxWVNpNTVRRjBHUkdDMTVxczhL?=
 =?utf-8?B?TXlwTnR3Q0Y4dFp5N0cwR3VjUG5QOTViODErbjhwSjRDTjhQdTdYZFJDOUxE?=
 =?utf-8?B?N2FWMEcvM1Bpc2N4d1R0QmF3RDUyMWpxMmIxNlp6YlA1WVpmSzFwaStCR1R2?=
 =?utf-8?B?S01vOVVHNGxtYW9uTkhDaUo0bHBaVDBaMHU0clY4NXpoQzQyVW5VRXIrejVY?=
 =?utf-8?B?RTNBTzlFMjB0V2FiM05FRFd6R3Z5bHN0ZjB4RzB3QktYWE95LzNIanlGVVJz?=
 =?utf-8?B?c3EyUlUwTU0yZEJTUnVaa2ZpeWtIdVBpWVphWlI5eUt0bnp0SkFSUWIrRDVz?=
 =?utf-8?Q?yZmPQ5Eev5JLZA2g=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55419618-9e67-4300-cafa-08df56d86994
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:12:39.6275
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8Lk+AY+nJz0bYovOTpweotodPHHW7MeOB7ZbIFkise0CyTszCfAHgX8Lm0rzxdw8ghXzKHUzbR3bhyjndfAT6XOGNyJWqUnW/fSdtlafuhg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR03MB558401
X-purgate-ID: tlsNG-16d1c6/1796919163-F560A77B-A03A4EE1/0/0
X-purgate-type: clean
X-purgate-size: 345
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 1:50 pm, Jan Beulich wrote:
> Now that reserve_e820_ram() is noisy, we shouldn't call it when regions
> are already in the intended state.
>
> Fixes: b7c0ac446722 ("x86/boot: Force error checking for reserve_e820_ram()")
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

