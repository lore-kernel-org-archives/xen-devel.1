Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45597606A33A
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=cNZzOsCC
Received: from list by lists.xenproject.org with outflank-mailman.1540554.1718139 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xebQT-0007RB-RH; Fri, 18 Dec 2026 17:07:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540554.1718139; Fri, 18 Dec 2026 17:07:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xebQT-0007R4-OS; Fri, 18 Dec 2026 17:07:25 +0000
Received: by outflank-mailman (input) for mailman id 1540554;
 Fri, 18 Dec 2026 17:07:24 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xebQS-0007Qx-2W
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 17:07:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xebQR-0010xh-Bn
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 18:07:23 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b256834-bab6-0a2a0a5309dd-0a2a450cc628-32
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 18:07:23 +0100
Received: from [52.101.53.44]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b25684a-f479-0a2a450c0019-3465352c7abe-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 18:07:23 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by MN7PR03MB714214.namprd03.prod.outlook.com (2603:10b6:208:637::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 17:07:20 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 17:07:20 +0000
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
 b=ZH5aSA0zQM4paHls3GCzf8BpI0jpDMl+7pQiMcZ/tJc47G1A3kOjRUkItALlR5hxd5pt71o5CtEmKTNLn2rA02szoHkifz7oLDJ7swQ0Gr3S2QqfeB53Vax120EBn5B9eI8Xa3Oo4JlPTuQdp8mCSJklfh2r/fNnKXoOgnp8jOx8kiSGWoTbgy8mVGY0dOIOqxTCRSFtufRChESaBdQGi8L2+iZDtWruncAatTnNLai8egD0oH2BSeZ5PeRPw/wGn1y8dXfw/5nTaPg7sOWr7x3BbY6LXk75ix+vALQoM9XE8DcswX8aIz7YV9kQW+mQopk0zOtrU7D9//GA2vt9hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iRAUU6BMa/mo8yIPTb9vhhMLf+4yuExJlNovjajeeuQ=;
 b=NQkGpl6tL85MMLS6aDrOybRD00q4XFxbK9vYjuqIn9kOnbLi0422245CvMtKm8GP5xQnZ6WL7JZbjS+m7QRkoGU01SCWU18lQ57JFnvJkd0FedKgQigOCiqXcRA4rwOxhzjIOuJL3snYv+ULV1u2KdfG6rET460FJcIWKalV9STmTPopVwertZL89Hk2zQBlN65Kg9U5jXDBy8FFgdE1gzAxatDit7zpC9ZlkoCYToMHIwrii5tPC+J8hNpQGQt3XQzQ8IUdtL5CtHJrcyAI5wt2Wb+mkO5FfEuLCgXTAFZIuSmu2rEKVANt9pqDSW7lbJKDAMQ9yIJulcD2JJZVeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iRAUU6BMa/mo8yIPTb9vhhMLf+4yuExJlNovjajeeuQ=;
 b=cNZzOsCCnof4nrAmaS6dqUABGYrq6feOsqqpN0QPRAQOrcYIMnQnQJYNHFNRuNJjkfVjD4WQa/Gdnxw3VNGQ2OaVSXb0bIRpOPpPFf8bw2mAaVveozLHLdLAW8YSr5kFlKrhjsZGstV+ohAs3uLsVHafrBH9K4XlmkblpHglIVk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <012ef0a5-dd9a-41c5-813d-3cf74f5c17f3@citrix.com>
Date: Fri, 18 Dec 2026 17:07:16 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH 02/13] x86/passthrough: don't blindly assume vCPU-s exist
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Jan Beulich <jbeulich@suse.com>
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com>
 <ebe22349-be46-4853-a142-ffc934c995ba@suse.com> <ayVl_ExDn4ppnI7G@Mac.lan>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <ayVl_ExDn4ppnI7G@Mac.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0230.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:315::6) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|MN7PR03MB714214:EE_
X-MS-Office365-Filtering-Correlation-Id: abf50d71-0e8b-401d-1c29-08df5d296077
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|4143699003|11063799006|56012099006|22082099003|18002099003|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261009223027099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Im5v4/XWtdrVWgRX9Oq3Y8scRwd92b2akdb/Rc28B8iq2UfjugXAtY+wa9x//FQ42IqtXmXg0vNWQqV5VVfRaL0+xJPGO9PENGA06LLJpTN83xLshS7enf9CI+YmQuRmZ1s2ha7I7wjmoCXRNv8LDD4gK+R0KK3ufHpqo033guR5cORLYR48klhevQQyy74onPSoxunajsVclNkabzNLt9X1LJJr5L/H90UNJ4ETtLo3xhIx9AaPzMjByZbBaG5zBV3maU9CgIgBGHX5ZBPlN8zQc14uDMMh0l2a24MopmVqz+9D8WC/HRvtHuJL4ffzmb9zrFBiCcyAkHPnvETD5QNodEK1wJA/7AR+b1sr0CrHbwGhqbBh7+HCD3I//HhyZLsCYw/2KgU4OutwwyvOIFJl2d62U+ULfvgfdP2XEiVWWxVYz1pKIUs8r8Vn4f1fLRtbyOwUBRhPCnrlu2JF9JevIlMuIOsCtbE3kOsAaisLMCzDR+gu5kAqzpBWXw/Zq9sOZn0q8h1TtP9RsZhHaoc9KQkdUSC3dJUchUnVDUmIoiBbxSVk7eDbmWj81pkHkI+BjbAspDAlgBAe0xrYZsam5lJuQ84l9SJf5c8NnECzCg8U6XCPf3LcE3XEFMwPW2I1Dbx00Jj4NeNoGRVgyG96xKpBpmLx77zAOXSSp+I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261009223027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OGdVWHpuWSsrQkhlaXFibzUyUTRZaW9MZjVmL0I1ekZDeHFLUXRPbm1jOGJj?=
 =?utf-8?B?bDlDQ1I0WGpGaEpBdEcvM2MwL3FJeGJOSzFiamw4djhtN1lZbTV2N1hjdUNE?=
 =?utf-8?B?ZGsyUGFWdnN3TmEwWEdZWFFpVm1WbUdCUTlaZDlyNFFpdklVTzROOUdtd3lQ?=
 =?utf-8?B?SXUrVFpZaGprTmZtekJsQXpJWklFOE9Ca0FjY0duS1ovRWtYa1BKTVdkMito?=
 =?utf-8?B?bWZhL2RBRnhlUlh3alo1MkZhS1FVdmp5ZEV1eTQySVRIaEdiYlpOR3Q2dkJJ?=
 =?utf-8?B?TGI4MjBnbFFCOXdSbjcydU0yR1ZyZEh1OXJrUnA1ajA0VVlQOEtMb2lyeDEw?=
 =?utf-8?B?WUs5Q3VkNlFxbUdUMEpjQW5XTXBYNmV5dERXMzFLcjROYmtYVjVBOTFKWE4z?=
 =?utf-8?B?RmQvMGZIekQvdkV4TWJucGs2blc3eGxTOGJZWmhKampuN1VaVGQySGNXVGtQ?=
 =?utf-8?B?Wjlvd25sNkxmbG5pSGU4cXN4eGkrQWFFbGd1Rlcvb29NL0V2VGtNNHdFQlA1?=
 =?utf-8?B?UGlZNytyVVdKTmlTMUFCOHBsL2cxSERLZm55dGxRaTBZNFVjYlpEbVRRaUFF?=
 =?utf-8?B?Rm9LL256SmJ1SmtnOVg0alpKQUx6RGlhYldGTUdUam5Zb2hwSVRxT29xbGRz?=
 =?utf-8?B?RE5vZzJMbFYvaGxsZHU0SGI3S3hWR1dSb3pYRXVMWGsxUlNieThFL05TcWNZ?=
 =?utf-8?B?WjJmazBsV0lYei9SN3o2eERDUFFJenFOdmFwY1JVZ3BjSlh0VGhjejVYN1JW?=
 =?utf-8?B?cXZrc1NCTjgvMXZkVElySG91Wng5RGhmN1RBd0Y1VXM4ZFh1QVhkc3M2UkJ1?=
 =?utf-8?B?SnEvWkRtVkhzU2NvazFkdGpmM0MzRUwrclB2NnpzcjNIenZGWW4yWTlmakIw?=
 =?utf-8?B?Qk85OVR3NFZJbDJhUzVzVnAyOE5EVXBPMTJNeEdPeDJFYlRpdXBDS25jNWMv?=
 =?utf-8?B?L0NScFpwOFVraXVpallMMXRLREhBMWlBdzVEQm5VZHV3MGIrbFJIUkhVS1lT?=
 =?utf-8?B?UVFqV0pzUzhweDJjM213OGkrOUdROTBhVlN3ci9sSngva01xU2JnT3d0amdD?=
 =?utf-8?B?NG5jb2t5VThRcmUyUE93ZkU3d0UzRUsxYVR1STIzcjNpMm05VG11N0EvWEo2?=
 =?utf-8?B?OEd4aThhMVhFWTBKa3VXRmpBdzQ5bHQzYWNDd3l1OTRsdlNqV1BjTFFUb01T?=
 =?utf-8?B?SlFQSTZLazVEUXlpdzh1R2VSVXBMNWVTSVZGcWxKUSsvNDZvRWtxUEpaOGZ0?=
 =?utf-8?B?SWRuNUo5MmxHZjViUDRDK0REUC9qeFNOcHJMZnN2QTN4T1gvSmZubWNMTVdJ?=
 =?utf-8?B?VmJBQXg0Lzh0dHZZS1AvaWNjdXd1WksvMUx1Vnozb0lrL1ppeHRLMk9rZTRu?=
 =?utf-8?B?Zk1rZmFYMURjSXB2Y3FvRXlGa0xFeENvWlNUYWRwM0VzT015a09nTnJQamhG?=
 =?utf-8?B?M251Q1lYL01MUy9wbklLdDRwRE5KVG9SZFduTEw5TzdFQmtleHVIQk9pQUd6?=
 =?utf-8?B?SUFqc1hYSXRyVDFVa3JDMVQ5c3JoM0c2S2ljOXk5UlRZN0pHRk9TRnVNNnJT?=
 =?utf-8?B?V3BxWkdGM09HMGJHUUMvdzFoNnkyZWd3cStLWDlnU1JZcThCUFdPWGM5ZFJ6?=
 =?utf-8?B?NDhEOWRuM2w2RnNFWnRoQStpK2VlOHF5Zm5oeHJEUUZDa3IyaU0ybTAwWndF?=
 =?utf-8?B?K3JCbi9pdHAzQ1ljeHZCQkV3aWVld3diM0lmb1pOZU5XRkZFbm5jWmh2Rllo?=
 =?utf-8?B?eGE0TnZ3Q1RFTXV0VUhxYkFjSGhZZGdMaTR6d2gydmxVeVZPRWZLRXFtU2ZD?=
 =?utf-8?B?a1RzNFJnNnFGZTN6alg0VVJ5V05LSStjSC9xV2Z0d0lZL0pjQXBwUmhWeVZm?=
 =?utf-8?B?eVhCOHMzZEEyeVpUdWt0N3RYczBYa1MxcWVLOVk3ZE14dCt4SEdmNis3dlFZ?=
 =?utf-8?B?NktXdkdYcS9yb1NUMkw5eSthQk5WR3NiMmlpbjJpdEU0bytna2h5R3ZndzVO?=
 =?utf-8?B?STJVVko0QWVJS0pYQVpxN0VoQTJuV2g5NEhBMEpCdm9OVGVRQUlYTnhDTmps?=
 =?utf-8?B?UXFpSDlWMVVIdzdaMnlvTlhLeCtjRU11SHVJc3puTC81ODlJb0VyZlc4cGlB?=
 =?utf-8?B?ditoUTEzMW9wV2FtRVZVR2ptUFdSMkFBOWhOOUdWT2ZYekhiWXBjajNnWEtN?=
 =?utf-8?B?dnY0TGdoZFh2dnBvcHplM3NUWUN4Nm9jdW9heTVIeW5acWUwdkNxbVU4Wkh4?=
 =?utf-8?B?T1MxdTIyUFlsU2t6Y0JJT1BMQ0lETi9Wc3dlWTRhTmM0RC9uY3I0dytpdFZ4?=
 =?utf-8?B?d3RCQy9CR0w3NzZGMDFmZUUyWWI3S1prVkNPQ2FwYzdDOG8wZk9YQjdwMnpu?=
 =?utf-8?Q?3Ia9m7RKFfDOnD0Q=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abf50d71-0e8b-401d-1c29-08df5d296077
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:07:20.5149
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YWi5dE6EY2eMuPNd4fO+hUOfwf5sa6nmFhIQ/KaaEtuxVgMlDnXNppi2q31DBNjMn06APt/9hXnN8pPlvvBWz0umNfyS1xG7wt18399iO+I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR03MB714214
X-purgate-ID: tlsNG-d25034/1797613643-50D3CA5B-FCAA0A78/0/0
X-purgate-type: clean
X-purgate-size: 6146
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 4:57 pm, Roger Pau Monné wrote:
> On Thu, Nov 26, 2026 at 02:36:20PM +0100, Jan Beulich wrote:
>> First, pirq_guest_bind() really only needs a vCPU to establish IRQ
>> affinity, and it already has fallback logic which can be used if the vCPU
>> passed in is NULL. Have the caller pass in a (guaranteed non-NULL) domain
>> pointer, making the vCPU one optional.
>>
>> Reported-by: Roger Pau Monné <roger.pau@amd.com>
>>
>> While altering pirq_guest_bind()'s signature also convert its boolean
>> parameter to bool.
>>
>> Further, while generally hvm_girq_dest_2_vcpu_id() would return only IDs
>> of valid vCPU-s, for a single-vCPU guest it would return 0 no matter
>> whether that vCPU was created already. Use domain_vcpu() when consuming
>> the return value; subsequent code already deals with the pointer being
>> NULL.
>>
>> Fixes: fbe487b996b5 ("PCI passthru: VT-d I/O hooks")
>> Fixes: 85715f4bc7c9 ("MSI 5/6: add MSI support to passthrough HVM domain")
>> Fixes:  ("")
> I think:
>
> Fixes: 023e3bc72dc3 ("x86: Make assigned devices' interrupts delivery to right vcpu.")
>
>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>> ---
>> I'll fill the missing Fixes: when xenbits is willing to work again.
>>
>> --- a/xen/arch/x86/irq.c
>> +++ b/xen/arch/x86/irq.c
>> @@ -1627,14 +1627,15 @@ int pirq_shared(struct domain *d, int pi
>>      return shared;
>>  }
>>  
>> -int pirq_guest_bind(struct vcpu *v, struct pirq *pirq, int will_share)
>> +int pirq_guest_bind(struct domain *d, const struct vcpu *v, struct pirq *pirq,
>> +                    bool will_share)
>>  {
>>      struct irq_desc         *desc;
>>      irq_guest_action_t *action, *newaction = NULL;
>>      unsigned int        max_nr_guests = will_share ? irq_max_guests : 1;
>>      int                 rc = 0;
>>  
>> -    WARN_ON(!rw_is_write_locked(&v->domain->event_lock));
>> +    WARN_ON(!rw_is_write_locked(&d->event_lock));
>>      BUG_ON(!local_irq_is_enabled());
>>  
>>   retry:
>> @@ -1651,7 +1652,7 @@ int pirq_guest_bind(struct vcpu *v, stru
>>          {
>>              printk(XENLOG_G_INFO
>>                     "Cannot bind IRQ%d to dom%d. In use by '%s'.\n",
>> -                   pirq->pirq, v->domain->domain_id, desc->action->name);
>> +                   pirq->pirq, d->domain_id, desc->action->name);
>>              rc = -EBUSY;
>>              goto unlock_out;
>>          }
>> @@ -1666,7 +1667,7 @@ int pirq_guest_bind(struct vcpu *v, stru
>>              xfree(newaction);
>>              printk(XENLOG_G_INFO
>>                     "Cannot bind IRQ%d to dom%d. Out of memory.\n",
>> -                   pirq->pirq, v->domain->domain_id);
>> +                   pirq->pirq, d->domain_id);
>>              return -ENOMEM;
>>          }
>>  
>> @@ -1690,7 +1691,7 @@ int pirq_guest_bind(struct vcpu *v, stru
>>          {
>>              const cpumask_t *affinity = NULL;
>>  
>> -            if ( !opt_noirqbalance )
>> +            if ( !opt_noirqbalance && v )
>>                  affinity = cpumask_of(v->processor);
>>              else if ( !cpumask_intersects(desc->affinity, &cpu_online_map) )
>>              {
>> @@ -1710,7 +1711,7 @@ int pirq_guest_bind(struct vcpu *v, stru
>>      else if ( !will_share || !action->shareable )
>>      {
>>          printk(XENLOG_G_INFO "Cannot bind IRQ%d to dom%d. %s.\n",
>> -               pirq->pirq, v->domain->domain_id,
>> +               pirq->pirq, d->domain_id,
>>                 will_share ? "Others do not share"
>>                            : "Will not share with others");
>>          rc = -EBUSY;
>> @@ -1734,17 +1735,17 @@ int pirq_guest_bind(struct vcpu *v, stru
>>          printk(XENLOG_G_INFO
>>                 "Cannot bind IRQ%d to %pd: already at max share %u"
>>                 " (increase with irq-max-guests= option)\n",
>> -               pirq->pirq, v->domain, irq_max_guests);
>> +               pirq->pirq, d, irq_max_guests);
>>          rc = -EBUSY;
>>          goto unlock_out;
>>      }
>>  
>> -    action->guest[action->nr_guests++] = v->domain;
>> +    action->guest[action->nr_guests++] = d;
>>  
>>      if ( action->ack_type != ACKTYPE_NONE )
>> -        set_pirq_eoi(v->domain, pirq->pirq);
>> +        set_pirq_eoi(d, pirq->pirq);
>>      else
>> -        clear_pirq_eoi(v->domain, pirq->pirq);
>> +        clear_pirq_eoi(d, pirq->pirq);
>>  
>>   unlock_out:
>>      spin_unlock_irq(&desc->lock);
>> --- a/xen/common/event_channel.c
>> +++ b/xen/common/event_channel.c
>> @@ -718,7 +718,7 @@ static int evtchn_bind_pirq(evtchn_bind_
>>  
>>      info->evtchn = port;
>>      rc = (!is_hvm_domain(d)
>> -          ? pirq_guest_bind(v, info,
>> +          ? pirq_guest_bind(d, v, info,
>>                              !!(bind->flags & BIND_PIRQ__WILL_SHARE))
>>            : 0);
>>      if ( rc != 0 )
>> --- a/xen/drivers/passthrough/x86/hvm.c
>> +++ b/xen/drivers/passthrough/x86/hvm.c
>> @@ -315,7 +315,7 @@ int pt_irq_create_bind(
>>               */
>>              pirq_dpci->dom = d;
>>              /* bind after hvm_irq_dpci is setup to avoid race with irq handler*/
>> -            rc = pirq_guest_bind(d->vcpu[0], info, 0);
>> +            rc = pirq_guest_bind(d, d->vcpu[0], info, 0);
> You probably want to use domain_vcpu(d, 0) here and on the instance
> below?
>
> I don't think the switch to domain_vcpu() here is strictly needed, but
> given the context of the series it seems better.  With just the Fixes
> tag adjusted:
>
> Reviewed-by: Roger Pau Monné <roger.pau@amd.com>
>
> The switch to domain_vcpu() I leave up to you, maybe there's a reason
> to not use it here that I'm missing.

We want to end up with no manual d->vcpu[] references, so people can't
skip the checks.

The other half of the patch which introduced domain_vcpu() (i.e. the
half of the patch not yet committed), also added a domain_has_vcpus()
predicate (which is domain_vcpu(d, 0) and a comment explaining why this
is correct), because I found enough places where this was the intended
check.

~Andrew

