Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61393606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=K022EG7W
Received: from list by lists.xenproject.org with outflank-mailman.1537773.1717144 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeEhl-0006DW-EU; Thu, 17 Dec 2026 16:51:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537773.1717144; Thu, 17 Dec 2026 16:51:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeEhl-0006DP-AW; Thu, 17 Dec 2026 16:51:45 +0000
Received: by outflank-mailman (input) for mailman id 1537773;
 Thu, 17 Dec 2026 16:51:43 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xeEhj-0006DB-Ij
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:51:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeEhi-009FvC-VZ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 17:51:42 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b241316-8faa-0a2a0a5109dd-0a2a45028e56-10
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:51:42 +0100
Received: from [40.107.208.8]
 (helo=PH0PR06CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b24131d-4900-0a2a45020019-286bd008b599-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 17:51:42 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by LV0PR03MB217792.namprd03.prod.outlook.com (2603:10b6:408:601::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 16:51:39 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 16:51:38 +0000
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
 b=BSUUbF/PHcwyKP5t6fnjVX9Rd7Hp1qgLwd9b0paxm3SH7+Pykd/GVuiDFGIvpAnEZSGQXEeub7AgIE5qO7q38L9UvXy6QohxqHRiKqzaZN7nv4movdDD/ySyGOnzHpssK9G9AHfYdAZw49hk1kVg/pw+0sZyT97YMl96xrnmolcnTW0ozkU09VUOBqOO1ZaUPG0Nmx9BGC+C+h5CQKhx3d6wxifH30kZC+hJtQyIagFpeMSYhf8Ou1pdZf//ZOZIdneAeA3xF8KAVqyZbPEqBU+v1x0jljk5cKqbkW9j6N9qFdX3Lwfbt4IZZJEPwPQPECvJEw40q/oxocob7z5PEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tgo0vsUgHxHEJ0cUwpI6uKDjtCfy0qc3k0tc6yVR+i0=;
 b=DC+uF5dZ9bp+YeIK1jOk6SGbSFFdrxdSebjgQXkA6Nft+4gkVi0EnAPkrxOsdwDzF7X0gdbVmbunIfdBP7SpJqlEQl6n7eL5EJi0B4SSSrslCNlXSp32NAp82DfyApKgWtd36pb/X731EhgagJOxnrIQD6tKHuqovFArdLdTsK45+8lWgcTvxjbbQgUa4qOaWT3nTIgDzd67e99NklSYsX01ZL8lcntHnUIDfMTxEjGC8iUf5idxodzvzQeO16lAaPKJLX98O4dZ43lhY9zd7DccjITod0J6B7Pj255INLUB4u1/gcICoECRlzhqRjGKi8vgsj+nYwmZdMfMLplCBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tgo0vsUgHxHEJ0cUwpI6uKDjtCfy0qc3k0tc6yVR+i0=;
 b=K022EG7WtWjbd9x0EWASM7SF74FRYuWlvTtNN+7YFNOLrZ5x4fddz2ZpxCuMF7xD0ADy2NVCrMe21XMc1tZxtrQX4zyZzcyPAdGGj7TZ7HRd57BF7XZzVWXv2pY+e0bKcl5o3u4o7xP7CLXBTS+jjmkPDYfmLnYOe5wppgSm8s8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <6909908c-4a0c-49b0-b6e4-523e6f558951@citrix.com>
Date: Thu, 17 Dec 2026 16:51:33 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 xen-devel@lists.xenproject.org, Jan Beulich <jan@xenproject.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Community Manager <community.manager@xenproject.org>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Tamas K Lengyel <tamas@tklengyel.com>
Subject: Re: [PATCH v2 00/12] x86: Reorder CPU policy against max_vcpus + FPU
 improvements
To: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>, Teddy Astie <teddy.astie@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <a92b40ab-6e3f-4f86-ba7b-eb83e8ab76e7@citrix.com>
 <1797517500.8631fc262581453bbf619ec5b2062170.1a284645fb2000b29b@vates.tech>
 <CABqoPO49nfVqdOyOptArRKQdin8ki4AcUaDpvNkTXzOFWhqMBA@mail.gmail.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <CABqoPO49nfVqdOyOptArRKQdin8ki4AcUaDpvNkTXzOFWhqMBA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO2P265CA0509.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13b::16) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|LV0PR03MB217792:EE_
X-MS-Office365-Filtering-Correlation-Id: 02cf87b4-b61f-41b8-5f17-08df5c5e04a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|11063799006|4143699003|56012099006|261009221227099003|261009223027099003|18002099003|22082099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	l6z+xyMElZQ0VztYCrzAb5/eBljve0pkzgXSnMqQl+VL0WlIRjxC8lmvu0Z/psDwvEklW0nVplJr7cp16sQSe7ZgctbYDp51fnNCT9bsv4r0gl9ovrKzT+2I9gI/QcanX/f15yzHsO9y7O5CQ0eN8j+bdpq/SeU47FYkU/STLyRc682N8n02zgL92xtL307dGLL/949tNfpqbx3BC6QdeG+OsnlPU45C7uici5jWqfdBsLSDzAfUJoPLG2yxGFxB2LX7gDUw0VONTxo6JuwjLGx5lGYpk8b3lH5UES34Ce6Y++0nvpvOl9LyCnwW9uR2a+pbvJ97ylNwJoa8PuhV/M6XefY88tuZ+tYUHWtSnYtg6ZMnokvRRXIhGY1Wj4tVglowcvaBwtof1CQgLO3/BzebRKtiGfgVRbZpP7cvgFqQ0Js9ALr2led6bJlkN1KYfWG4h0+TlaFXUUGvWU3do9YfeoR3GyaWbmAuG1q4CTbtm5JDhy+Y6J+KRn/qGWIqVs9JAspjeD3aANJUnA6lInnEeQ9Wo7w+/bkFWDoztmV72Z/fmtlJArgVXfxh3Cd3RiZY7kzp+pvtrI0CK+1NnrSSgdox9IGC9hnNSQlzFm1dmswHx+luLPNvyqdVWaKVAipDtpWtpx6G/2wZZR/davzPtvfp5xOxm5Ew+82BjYI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(11063799006)(4143699003)(56012099006)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YUgyUW03a1FIQVp0ZkRHS1laKzRUVFNHd0Q4Ritsc0RqSHBIN3pOTTQzL3VB?=
 =?utf-8?B?c0FTVlNpZGlYQzlGSS9SOWxVdHBHa0U1Ykx3SEwrZnh0QmpERFZydmEya1RR?=
 =?utf-8?B?ckE1a2JYcGxoTlBJY0daS29HMit0WmRJdFk5ZW81ZHlSakgxZWZiZGxKa0Y1?=
 =?utf-8?B?K3FYYTlCN0FhQ1IzZEJielZyWXNyYlZNa2wwNzRXaEtQVktUcFI5WHZMc1hx?=
 =?utf-8?B?Uk9URFg5TnFyRmsxYjJ2WGQ1RklvaUpvd0p3NFY5dDkzdHBpK0FkSy93d2V0?=
 =?utf-8?B?QlpzRE1XNDNrcVMwNzMxNTFYSmVYbWdLYVZmY0JUNEZYVjJJVWkxaWRqRksy?=
 =?utf-8?B?SllNQ3I1VnNtZTc1SHN0ZEgyaDJ1S1BzSDhYTWN3LzVJd0liTThNbHZrQjYr?=
 =?utf-8?B?QXRJZ3RNRHh4dHAwZEJvb2t6eStCeStMZE1TcVZJTStJNndVN0hUazRFaDF1?=
 =?utf-8?B?ZWNwM0dHNklSWnBBNFAxYllFMVdGSnJyRGpZcW1CNHpOa3V2Y0M4UmcxRHEx?=
 =?utf-8?B?L3FFb0RNQW91VGJpdlBKdHQyVEtBbkFENUVJc2tnRnN4U05FZXRZVGlSTTVQ?=
 =?utf-8?B?NTdCQTJDY25YRXlSaVZCQ1Q1ckpMTWMxVjNUZHRpMFpyRGdaa1YwRnV0RDN5?=
 =?utf-8?B?OFFVc2h1MXRLZkdoc3FZdVpQaGNrWUgyZTF0RmVsVnJ5djNjc3d3Rkh6cWR2?=
 =?utf-8?B?aTJra08zZ2tXeXJzY3RQbXgvYlFhZjZYNWk4TXptUHlFRmdIZUhPbEVKSGZ0?=
 =?utf-8?B?YkFYVkdhcG5YcHdPZHFobzdiOHRrR2huZUJwczhVSElVdzB3ek5VN1g0OFNj?=
 =?utf-8?B?YnMySjBzZm1TNXJWVk1YTnFYdjBET0kwQ2wzaGVoVHdlTGRTQWNIOVVBcHJD?=
 =?utf-8?B?S2g3VFR4aWM0WmxhTTNhNm9SbHdZV3J0NVVYb2tOU3V4MHU1YWxDdG85Skh0?=
 =?utf-8?B?dFBEWHF1eTVweVlvVTk4R2tUaWozWXEvZGJhZFRVSWl3THNPc1Nib2MvMUk1?=
 =?utf-8?B?N1RmMXVEYTlocy9OZml3ekNDWkVtVU5ja1FFNUN1T2Z4VFB4VUEweURPRU5P?=
 =?utf-8?B?dWZVQ09tSkNtWStZa3lWcmp4bUdUZWYySDRVUHVqeXdYMTVBQ295K0R0YnpE?=
 =?utf-8?B?ZE9CKzRUaU00NDUwSzEyL2Y5SGRqQi9RNTJqSnk3NWRWeERkSWIxZWhBSjJC?=
 =?utf-8?B?OHdFaFNqcFN1VnhUN1VoTXlMYVRIQnJmd1ZnYmJiMlpzNFRvL21MbTJnTWQx?=
 =?utf-8?B?N0RIWHhvTDNTMURXMnNGR3J6OUxTeG9rSm1qdjZSOWxlSUk2TkJJQ2dueVVM?=
 =?utf-8?B?bTB3N0sxNHZ1bUZ0R0I4dkE4ZGozM0VXQ0JOSEFhamZCZDVqVFp5b3JqTks2?=
 =?utf-8?B?cy9KVTdrV0NvaVBSUXZuN0RYbkw4eGJwU2xVZ1o3VXNVeXFpbTdzQjRyUlNR?=
 =?utf-8?B?ZEFaYlVIdFF6bTFybDZUR2NCU1ZMajhUdTdTSlpXM1lOTU9yMnVmRmdvOUxh?=
 =?utf-8?B?NGp5UHJLUk1kQmJ2Wm5SYWF1TDM1L2c0R2ZjMjdTUEZ3UFU4SFU1L2pvLzdR?=
 =?utf-8?B?bVhOektOU0xxMjhsR1NRaE9VeGxIZ1VMeUJoVGRuSUovbzc5aWF1WDEwOEd4?=
 =?utf-8?B?Y1NWcWEwbzJqMjdiUlBSTFVHUW5LMkNwS3ZJVzlUdUtWSk9zNGxpU0N5WVVK?=
 =?utf-8?B?d0Vrb0YwVU4zYXlzaW9Ta1o2enBKSmtQc0hxeWtNTk00Y2RUTkJERzROanNX?=
 =?utf-8?B?cHlyT0I4N1FkT2lMNCtUQkd0d1pKNkR4U1JzUVpDZ3dQeUpHcm93bFdYb0lS?=
 =?utf-8?B?NmJWOXlVRjFzRU11LzRoMnlWQWxZazlhY2gxeVZUK2lLckhtMFJBcFZiMHd6?=
 =?utf-8?B?RFVnVHREeWRmQUdQM1V4K25VcVZkNzVoWitCTm5HdlArcUh6dEc2dHR6MXhR?=
 =?utf-8?B?b0xGaGxDOUxpMU5pWDBvQ1ZFOUhKd3M2cC9NeTV5N1hVUUxwb0plMmxHTmh0?=
 =?utf-8?B?QU96LzVQbk4yc2Z3T3dtMDlUTUxrbHQ2bkJTeTR2R1FKZUppekFKd1Q3c2pV?=
 =?utf-8?B?SWVBby9PTFBScmlGZFNQVXd4NW1zU1dETHdaVzdpcDJlU2R4MlcwM1RqcWs4?=
 =?utf-8?B?TFl3c1FERUpQV0tWelp5TlhKN1dlZmVtdEcxY29yOUNCN29PczFKQWV4T1p0?=
 =?utf-8?B?b21Vby82WFZLYVloRE9PRUJkVjFLYVFIQll6YUYzVWVSYmJSM0pnL3dNN0Q2?=
 =?utf-8?B?OXFDVnJTUDgvLzU3UW5ZYkI1OS9NNTZoNjg1c3F4UnJ2aElYcDVQUU5jSStM?=
 =?utf-8?B?ZVZ2TEppek1uZTk1NHl3NHN1YVU1R0c2Nld2dHhDU1pNMUxWSFU0NlBIMUhk?=
 =?utf-8?Q?ExJ4WKpdKrHXHsqM=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02cf87b4-b61f-41b8-5f17-08df5c5e04a4
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:51:38.6362
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SjrFzBbFcc/29ij0QnrbB8aI/Zl2VrXCauhgZDPAZqm1icVso7wMAneVIW9gEnXZtyF4twaeCvZ2pLImikfKAQPAfb0IQqFFDrSa5eeFpHQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR03MB217792
X-purgate-ID: tlsNG-720697/1797526302-F29966C6-97C59FD0/0/0
X-purgate-type: clean
X-purgate-size: 1271
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 3:07 pm, Bala Andegue François Lionnel wrote:
> On 17/12/2026 13:17 UTC, Andrew Cooper wrote:
>> One stupid question (and realising it only after looking at patch 11).
>> We will want something to backport.  Does this suffice to fix the
>> Unikraft issue:
> Yes, it does for the CPUID issue. I tested your cpuid.c change on top
> of staging (c6e99f52654e), debug build, nested under QEMU/KVM with
> -cpu host on an Intel i7-7820HQ, with a Unikraft PVH guest:
>
> - without the change, the guest stops on the assertion on the XSAVE
>   area size in ectx.c (in my earlier runs, CPUID leaf 0xd reported 0
>   in EBX);
> - with the change, it boots, prints "Hello world!" and shuts down
>   cleanly.
>
> I didn't print EBX in this run, so I only checked the guest's
> behaviour.
>
> The guest doesn't include the Unikraft fix from PR #2020. That one is
> about Unikraft itself: on a CPU with XSAVE but without AVX, it never
> enables SSE in XCR0. With the fix, the guest also boots with your
> change. I'm not aware of anything else remaining on the Unikraft side
> for this.
>
> Tested-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>

Thankyou.   I'll put this together as a standalone patch.

~Andrew

