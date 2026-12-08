Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A0B606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=i8Y1kp43
Received: from list by lists.xenproject.org with outflank-mailman.1518355.1707131 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauep-0001Ss-Lr; Tue, 08 Dec 2026 12:50:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518355.1707131; Tue, 08 Dec 2026 12:50:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xauep-0001Sl-JH; Tue, 08 Dec 2026 12:50:59 +0000
Received: by outflank-mailman (input) for mailman id 1518355;
 Tue, 08 Dec 2026 12:50:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xaueo-0001Sf-Ef
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 12:50:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xauen-005eRT-Nr
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 13:50:57 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b17fd24-bab6-0a2a0a5309dd-0a2a4505ce72-46
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 13:50:57 +0100
Received: from [40.93.196.19]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b17fd2e-4cb1-0a2a45050019-285dc41364eb-4
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 13:50:57 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CH0PR03MB6083.namprd03.prod.outlook.com (2603:10b6:610:ba::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:50:50 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:50:50 +0000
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
 b=rQeXv4EyCFcmn2itIN9OXJSCF2Lk2SyBT4gWr1E5cz5uexxmGawGXpPjS+xW3HP3U3CXMo1/6YAcTN/fN48kdP4uuy+wQIKDpyqnThux5zQPs/FAmxkUUztOPC3yNFJxNM+XT7hll7ccOsL534kCineZh4w9RX0dWRCHhQJyR5iAsQDRvqCQyGLQ74/f7DXYMuEHzFOJ0xEJk7o8v8U5/S2St0NqNRJV94CFUqWgwWLip8icVB/msIlBhIo9hM6+i6EbAqlhx5ISD2A7+DCh5KrRcREkWX+Awjlg1A1v245CPbSf2WYyqexciUoa20N1vu0eRkmxHcYr+IsCN/B5fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S8ESsU9QStrdD2E0yaVttd80AE7WOss/PBsgicjemQs=;
 b=ShAD8cU4ctrOskGMVx9BRgtgdikK45oCZAOyeVJuIFP5FzLaAttLr4FvflDKyS75sMnduiOiVog36zFOqJ3/00yPYMx4qEq4UsyCDFiLvwYU6DmSyRlGK/X9qneTXR5EJE1DAUZus2t7JSTWSqSCcqNzsm7WkyGH2Gru9YLYbi1RjxI99SYdvVoMNRnUyC53oghZ4Hpf6uAoCgTRkwqexY98+oPujWb/6Dm6CngQPL3WNzRkE8jo8auXL8FaWNaSVOzZbL02uYU4lu+1rn3JetVxf3kKCFDceyPNJde+8pHtx6PfwHCvVbOOcHRyTGe98JYyW+/mEKKgWXGfno/U5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S8ESsU9QStrdD2E0yaVttd80AE7WOss/PBsgicjemQs=;
 b=i8Y1kp43g2FXIhUmf4HTaqxtRxFhryStwDEQu5f8w4jvmaUZDwNDtAPqHrlH/QAQvjiWvi6caTVdVciiqk83IfJpqanC3O3hksMG0ca/VuimCdYuYzE+5D+ZzTfQJnpoxz0fCCYqqyPOuS2hsCNIHitx7nsl9pSb/ijXuIUGf3E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <4b50fd66-f1d3-4574-b3b4-05a22c13c369@citrix.com>
Date: Tue, 8 Dec 2026 12:50:46 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
Subject: Re: [PATCH] x86/shutdown: Move out of FRED mode for triple-fault
 reboot
To: Jan Beulich <jbeulich@suse.com>
References: <20261208104958.1250888-1-andrew.cooper3@citrix.com>
 <99f33c8c-7da5-4192-8825-c46d023a7a44@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <99f33c8c-7da5-4192-8825-c46d023a7a44@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO2P265CA0482.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13a::7) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CH0PR03MB6083:EE_
X-MS-Office365-Filtering-Correlation-Id: 34ee556a-debb-4567-174c-08df5529e327
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	Q3UFZkk8jbIN2fhrlLAOGXxKhGMsZ3mq/Lvjk/tZP8iydfR7rpYMLfGYZtO/8b3te8LpcFKE0RdobIt8cf6B+olB3IX4OhyLCnwGKVNRd7K/T5ttdqQH0GAFkz2jk7CRivGfRWgmsCRvplHUah7bOZoNv0Zj5dfbg3yH46lr0TIAu2wdtKi58lA+kZvjPTFaSLEN0DPoATmzhBNCVthLXFFHRWZe08i/d/JEfaw/4d5LLQ0PJDadta0yA7/WOaDSejWUKw1qVZVNMlQZi7G6rWhJx7T0aA3qYFO7E672vfkYFsHiMVxmO0wyaZwcFhscK+TcqqOSXf8JAP3Epd+CWhLizJWpBuINGR0GI/PopiJwR9zlLnmdHiyad7xi5W3UuytKWXradPZnzA39312Lkr+DwXIGrrkDb+ARSo8nf90PBXkMcxKC1t6xnx96m83daEbLaugsosuLzZxKfDMOoNrpQ0Pmjq5EwuU30xAsh/bhjF/wQWvM5AIMlhRl07atUzRECYD5g2G9ohglJxxPt06NKUdN8V4MLVZKsN9YCO4mjLr2pGomi6XhZhRyFvGtCBCSP9y4Mh5lbRt9d+W4K4gShA8XXJXon8hp/Qt1Z/im7BC3cIVCD2Ja78VXKtHdqn9ZjqGXdNqPOPLblN12z1xnSCSQdxLDYbHUlxX/4Cc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a3VtRVdlS2pkenJ5OFhFRWpoM2k0dEh2Y1VNVThwdEZxbm1FT0lCQWFOR3J4?=
 =?utf-8?B?WkZHaE9MNVZObTd4M3Z0NFhIQXBwVzl2UlVKOFBsMTZpWW1uN2M0c3BESUwv?=
 =?utf-8?B?SERXRzE4N0V4M2hUaGJuQjFocE9MTG1veXExbTVDWGs2cVB2SUhMcmJWcFRJ?=
 =?utf-8?B?bnRzZEErbnExcGRpMHpLNEdsQ1JkZ1NFMUlSaFhOZ25OaDZNTEdoakV0clRC?=
 =?utf-8?B?MGw1SFlHeWZ5dSt4YWdXdG00TzQvZjNtN0dGWU8rV3IxTHRtZkRET3ZPTTlr?=
 =?utf-8?B?VFhzdnFIZTFmeDB2dEluUEtwNVkvemxVb1dzOGt2a3RYMVZYcFFrdmdURURF?=
 =?utf-8?B?N25vOUdVTTZqdUdxMXAwL2NHbDNPM2hEQXRPb0JuOGNqM0ZhNkJ2VmF4UmxR?=
 =?utf-8?B?N3Q1bzJ6YlVHYTVnUkhGbXRLMExYR09iKzdscVJnTTAwOTNnNFRGdnQ3VXZt?=
 =?utf-8?B?a3FGRURBb2srd2RYVUJnSy9hek5XVmYxSUx3N1p3SWg4aTI1encrajJaMm91?=
 =?utf-8?B?RFAyd3dLME95TExtMHRCZWltdWtJOUdYdXhJSVdRbUREZi9OeVJ5MHhZM0Nn?=
 =?utf-8?B?Z09LVmhocDFFbFA1aHYzMUtYdEhpM201TVBFdWJ1aVREazcwajh6THVBcERr?=
 =?utf-8?B?bHAxbjcrUnNqL1AxYkVERW9KZzAwUEdaMUNFRnQyb2ZHdHpVK3phdU9aSFRk?=
 =?utf-8?B?QjhjUElxemhnQ3BscHQvVmhYQWZzYkNwMHJpUC9tb1NIUlVLelNPdHBPaXY4?=
 =?utf-8?B?eGJUUWlxcndLOVNUV1Q2bmpUOGVHckhvVG50d0FvcXVtTUl5dENGWUxVUnQw?=
 =?utf-8?B?V2VaZzJiUXQzY2Z3N3Q2d1dHY2hLTUx4cG5XaHJtcXk2TXlkTWFiT1NBbFFn?=
 =?utf-8?B?aTd3WVVVcUI1bHAybDJlRElrUERWd3VSR1VxVEVtS3Y3UnQ2MVlmYWF3Q2lp?=
 =?utf-8?B?Ny9CVXdKa05Zc0s0VEd3SzhYY2h5eDZQdkJnSDMvaDVWdmxYblh0ekRVWWJn?=
 =?utf-8?B?bkRVVVh6YmVOSk54cUU5YXQ5L3F4Y21IUDJDb2poT3JrSmRHSGJVeGhENm5Q?=
 =?utf-8?B?elllK3NuMkRKanIyTzMvZGE1WnRKRm5SclZ5Y0MyL0IvZFcwNmNPcVRNRXJs?=
 =?utf-8?B?bysreXBNZ2RmYk4wczkvVVduMkVjcnQyVVc1ZVlHTjBYR0pFd1U4MGJiVjhO?=
 =?utf-8?B?eWY3Mm9STDVWYVE1dGd6b004NVdDVTViT1lxc00wTDJPWC90UW9PRnFKTTR3?=
 =?utf-8?B?ZE43Y0w3c1F6SHM4dzZOdTZSK2VCODRKZHdRQXZ6S2N3YjdLMk1Xejk3YVp6?=
 =?utf-8?B?SSt3RE5ReUZGL0Y5Q21Tb1ZkZFk4WjRNaE9yWVdodmlUQkpnZVdKT252Vk5O?=
 =?utf-8?B?ZkwxWWZzdUN6UUdWZjVZeDlibXJ3UkJpOHdvUUN5dW1FbkVpVkIyUXI4UEs4?=
 =?utf-8?B?Uk9xcmFpblk5ZGNDYTVZMHZWcy9xSnlaUHV2OXMvUHhWa3p0anlUUDZ0bGdE?=
 =?utf-8?B?bit3Ri9YQWVFWjFsZXIrRGFLZHBCdk9udVc5VVdLenMydXlZSURxanhYc2Jj?=
 =?utf-8?B?dXVnWiszMFo2Z2VjYXZKa2NUclpXRVhncHFwbDlQZE12U2FSRlNPN0JMVWRp?=
 =?utf-8?B?T1RuaFNma1pya1pOZTFEcjc2MUg1Tk12VFkvMndZRDgzRk92eTBGTGN1RWU1?=
 =?utf-8?B?TVN6cFJpMG4ybU4xZG1RYXdTK1ZNeXR4T3g1K1NiV3RQdDBmNmNIVzZKVjlz?=
 =?utf-8?B?YjF1WnBaSHBzTm1JRnNYZTc1d0FOVEVoT0srcDJjN3NJV0IzazgyTnR3OEpD?=
 =?utf-8?B?UTNIVzNhVWFYcC9oMFNTWFJFNGxjS3RTUXhYU09BMGlWUjltdkhnTEJ3cXMw?=
 =?utf-8?B?NGpJajhWYjM2dnpqY09QWXZBNzk3K0NLYWRxZnBwTFlpaExXUXpEOVRKVUIx?=
 =?utf-8?B?YTNXQi83QlQxVjNzSy9kSXc2WFJHaisvcnl1K1phNytORnY2eHREKzJkQWQ2?=
 =?utf-8?B?bURmU21OM2tMUXlweEZUdnJUQi9NOE5sOE9QYkNHVnc4TzZMVERZTHBEOEFy?=
 =?utf-8?B?YjQ0S3dtblBndGhtTjAxMVZQUDJ4dU9pWkFvNlZVZHFyTEpnc0dFR0RHcUkv?=
 =?utf-8?B?T2p5bXlUNzYrN1cxc2hWUC9yMHMydk1CdkxXRjhpaUVvRDdBanBXMVROTHJE?=
 =?utf-8?B?NEYvbkdoZGVFZ0RqNENsNjZCa1hjVXRWT3hlL2xva2hoZjlRcWxCZjJTdC9j?=
 =?utf-8?B?dWR6b21XVm9xMGh5RmZPckJ6TTdzNFRIaFhvaHUwUDJlaFBRSWo5TE9XWDVV?=
 =?utf-8?B?akNtejljRVgxUkhldFhRZkx3UzlUVXBiekxabVp1ZWtCNEpaZUpTbU03SE1n?=
 =?utf-8?Q?cof6QntjtenRb05k=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34ee556a-debb-4567-174c-08df5529e327
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:50:50.3845
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7GZrdg2U/BqfnDKf7f7piTfdbH13aFSFKeJkRL9rSh+33gxTdYLUyb6BrG8nKpCNKETFhVKYxCHRPsqrXcS9SiNVbgbCSYPoAuFh3CyLRCE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR03MB6083
X-purgate-ID: tlsNG-c201ff/1796734257-F56AD2A1-3EDF4FE2/0/0
X-purgate-type: clean
X-purgate-size: 1058
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 12:43 pm, Jan Beulich wrote:
> On 08.12.2026 11:49, Andrew Cooper wrote:
>> This is ineffective when FRED is active.  In fact, FRED removes almost all
>> source of faults other than bad pagetables.
> Hmm, indeed, but ...
>
>> @@ -603,6 +604,8 @@ void machine_restart(unsigned int delay_millisecs)
>>              *((unsigned short *)__va(0x472)) = reboot_mode;
>>              break;
>>          case BOOT_TRIPLE:
>> +            if ( opt_fred )
>> +                wrmsrns(MSR_FRED_CONFIG, 0);
>>              asm volatile ("lidt %0; int3" : : "m" (no_idt));
>>              reboot_type = BOOT_KBD;
>>              break;
> ... can you rely on opt_fred (alone) here? We may get here before its final
> value was established; it may in particular still be -1.

That's quite unlikely.  But we could turn it into wrmsr_safe() to cover
that?

There's nothing we can use that's perfectly correct here.  Writing
MSR_FRED_CONFIG is non-atomic with writing opt_fred, and we could take a
fatal pagefault inbetween.

~Andrew

