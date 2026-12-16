Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E788606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=DdTza176
Received: from list by lists.xenproject.org with outflank-mailman.1534605.1715893 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqw3-0004UJ-2h; Wed, 16 Dec 2026 15:28:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534605.1715893; Wed, 16 Dec 2026 15:28:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqw2-0004UC-Vp; Wed, 16 Dec 2026 15:28:54 +0000
Received: by outflank-mailman (input) for mailman id 1534605;
 Wed, 16 Dec 2026 15:28:53 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xdqw1-0004U6-Eo
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:28:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdqw0-007rdZ-Ro
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:28:52 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b22ae33-bab6-0a2a0a5309dd-0a2a450a83e4-2
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:28:52 +0100
Received: from [52.101.53.55]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b22ae33-f2d2-0a2a450a0019-346535373643-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:28:52 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA3PR03MB7513.namprd03.prod.outlook.com (2603:10b6:806:39a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 15:28:39 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 15:28:39 +0000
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
 b=qqQ542th/X2C8LQKlgxeck/pvUr0a8QzC1wKbEKFjE8W+ZlL9f1mH1XAZIRktEzf16JJPxyYUAuGwXm4LDN4jO39Y0oT/gJIGNg2oa6+HYD6CaSu12JkdX2t9t16bsnmIAbcN5hzkC73NBLev8cf+ERsYQCtp6sTEqhYHtVo5rrn8wdh4CFv/t4infH/hiw4ULDPI3s4VSrDuSWumSGXcLXBE5HY+VjWEYtcKN8VJqOijmRGwaBflsYvlxelOZX/aUsy1HST/8y81ah5CmNFludDvlvApFgfu/qU+LK0xfVknZ3ONgnsrKEg1AD/I4H1AYFyxqX2aRy0PNEFc35VaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Ymk8hEBvH7kMwSZDnLf7RBz50LUgXim+lW8tUxvwBQ=;
 b=jsryqoXhOKkEF//Bji8IRTtRWcPH9t0L+GcXQ/xdkkl8MUzVgSYKP2yDWMc5RHUw2MXslc83IxYWOOLRdX7+lD5boDqc7lEIfsTX4yBwegfyJA8AdQ4KrmhCIE+gJ3AggZiEnz3D5Dr1wauXNlZGJl04r1uxtisvto6A+d99/41DPoQh0VM+5xuyiRpe22+9z927BY3m8kWbCZ587y/brX1bKdf0hAKyVBfpf6FP6qmAVaFBhuukHj/qcrugrDcJ6N7gtsG3dF2HkO0mvMwmiEYw43pEp6dYYJWXAn/ttBcYWNLLjOGlqQZLqhasmKqDWnTid+9vdYK54gqqafFitA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Ymk8hEBvH7kMwSZDnLf7RBz50LUgXim+lW8tUxvwBQ=;
 b=DdTza176f3OQFKlNOfBTLQgwaaM6A07JRMeIdvjMuVgrTdIcxbzvy4UpP5ZM2D+pD0MDzPNO58IFMsrHcwBNeLnFpmENNeqQl42fnaT/1cZ1QGKJcrgyxAaLSKYj1sG0FXzPqPkiPfLUky0+VR/2euVJNcWoSKtsAm7vVCPGvH0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <2e4994d3-c276-4e7a-9d00-7983b12bd801@citrix.com>
Date: Wed, 16 Dec 2026 15:28:35 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, anthony.perard@vates.tech,
 michal.orzel@amd.com, jan@xenproject.org, julien@xen.org, roger.pau@amd.com,
 sstabellini@kernel.org, jserv@ccns.ncku.edu.tw, marscheng@google.com,
 eleanor15x@gmail.com
Subject: Re: [PATCH 5/5] xen/sort: clarify comparison function requirements in
 sort()
To: Kuan-Wei Chiu <visitorckw@gmail.com>, xen-devel@lists.xenproject.org
References: <20261214172708.1971765-1-visitorckw@gmail.com>
 <20261214172708.1971765-6-visitorckw@gmail.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261214172708.1971765-6-visitorckw@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0126.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:192::23) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA3PR03MB7513:EE_
X-MS-Office365-Filtering-Correlation-Id: 19da0d58-a11c-4827-804f-08df5b894294
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|22082099003|18002099003|261026121527099003|10067099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|6133799003|11063799006|56012099006|4143699003|13003099007;
X-Microsoft-Antispam-Message-Info:
	5Vx4Ac+0YaYJEM1m4GZqGdoZhGlBqKcaOOd38MPkwNWYuGKp3ACplkasYddkOE8UvWUp98nTZaweuR4N7atz5uaP2dSjp4lGlQ1F4mv5URkaas63YDSKMdKw5fyWaQzK2cf+mfN7PkM/3S9FDW0oC1QY7by1LeQkfJK/qkmqbRW5xUl5u7harVDjZdaVw3eg2/O3qDDyF0VYDofz4JMBAJYSwd5ICHpqe5OjDQuolxH6nIcJa4/HCd0iy05c5T/s5zvtnFF+rRyMXTNC/ML9fWr6Quk9BIW6BiIhUWcCBdQ1POpMG8sJtRF5TcRnQCPVBLYOU7LK2w6ygD3K9it2uzb6QluxecIRnwGObJrQM5F92xVbNQv3AeFHe+rNMHjIQ7N283MR5lsoQFw3rMPAbIfbm9wIxTRxxtLjve1m8Zu8SAINEcLvGQl14QvFVMldRP/yuG7SfNu/apOuNCgvC0HxAeuyU0W/erqRMoDBN+CQbFimvLm6rkOSDL3kLBfKSsi0ttIswhThVtDH+zNwQLRpCDO67UcdtoHREb+IsQC4H0QIMsvLCvqyyIWJJhSCV+dWR5/3DoXUvCs8UTOi1/uEJGQx5C63G07U4ZXIlF8VnbTLY3uWJxfhErU+ggk1
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(22082099003)(18002099003)(261026121527099003)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(4143699003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bGd1VC9XYnR3Ukh1WndaQ3lINE9XT1g0MUFYdWdCSG5McUcrVEpQVGFtLy92?=
 =?utf-8?B?YlFhOFNyTnFQZW9aMGg4MVF5UVhraXhESVQ3MlQrQXdVeDRBNVRoZUU0aXlN?=
 =?utf-8?B?WER3eE9XK25KbFRMM1cwdkROM0QyYksrRi9jL2tITzlrcWdRdlRvMER1Sjls?=
 =?utf-8?B?aGZUL0xaLzlXUWROQ0F5Z3NCNFZHbzBId0NocG9YK3JYRzFYbUZNVVFFeVdT?=
 =?utf-8?B?RFQ4dzNKbEdEWmVCSnhiemlYeUJZbGJ2dUc4Q2xiQ2MreWhla1FpcitSMDM5?=
 =?utf-8?B?K2RLbmM2a0l5RlFLdEtzZEdxaytWek1za1RkRGg1eXBZaW9yZnQ5OWU4dThh?=
 =?utf-8?B?QW4rSzdkOFJpYUxnSVRsNE4yTGFvdkl6UjU4RXRZQUlHZ3l5UDhGTGc0NnFU?=
 =?utf-8?B?MUc3T0I4K2FQTUdRMnZ6SjVWMUU5TmJ3Q3B0ZUI4NGUydmhLWXV6aEFMT3lQ?=
 =?utf-8?B?NG9ySllXcnRPRS9ITGlZcG1tdkdyYlMvb1hmcTVod0ZGdGJVWmUvaDB1NldL?=
 =?utf-8?B?MjB1dTBHQVhZZjhPay9PdzVhRXV1cWZKa0Rmem1va01jMUlhSXJUWkE1VXBw?=
 =?utf-8?B?QiswM0pkclpOdVovUHY3NThkV2xqZmV1ZUtlLzNia0dZdUtWck42ZUNWalBU?=
 =?utf-8?B?cGV5SUhZQUdMbUg1ZzE4Nmo0a3ZJemJmRWNQM1dhRHFtWW5KRERxSTJyMlZJ?=
 =?utf-8?B?U05JMDNObUIyRnVlcHhLbmJxN29EZnVzNUhCNkpidVQ2VGZqKzVWK1VzN3lt?=
 =?utf-8?B?WEhvZ3VSWWY1SzlRaytEM2tpSy9qekt3N1NORWhyazlrYnlMeGRHM25jdUV5?=
 =?utf-8?B?bWEwMitoS1EwUEVncTlqVVE5VHJIMU8zelpqRmRERDEvNkRYaFdkckJiZk9P?=
 =?utf-8?B?bUtlajZNanZ5TE5KRmJrMytlVElmT1R2U3M3SU96STJnTjc0aXVqSlBTSXE4?=
 =?utf-8?B?cEIrN3NuZmowZ0kzdFZHNERhZU5Ga2Ivbk0xMjhYdXZsRFBQelhnaDhCY04v?=
 =?utf-8?B?V3BUZ0ROcjEyZkpsYzhaVGpGUHJ4NWhEY3ZySzY5ZjJEQkRETVVSMDN1Q0h1?=
 =?utf-8?B?ZENUa1VKQitkODBMdkFnU044WDlmMGtWb09kU05BWnlGVTJKNm1vQW0xV05x?=
 =?utf-8?B?WGRMd3ZzYm51MC9nd2VseWhkSzJCSWV6N25NbWFUbXhFOGRhYnowZnUvZ05Q?=
 =?utf-8?B?Z0NhQ1A1eEZWaXlCbWJrNU5rTS9Dcjh6UGR2R1hZSFluQ1R0WDRXVVd5N051?=
 =?utf-8?B?YlJMRjJmd2VDdW5VTDNjOVhiL2VnNUNRVjJoUG56bDVxeE9Fd1ZaREpYdnVp?=
 =?utf-8?B?ZHVWS3NVSHRaM3Vud3puN2dneUNTcVNDNHFUcTFBUkJTVEVsZ0prVTRwTEVM?=
 =?utf-8?B?MXFhNW9lQ0t3TU51VXVyOTZlRDdRcEtnWXBRYmdXVVlGQ0gzWGRjbnVqclZm?=
 =?utf-8?B?alpqQnViWkh0NzduS3NEOEZOM0xMRzM1K0orSThBRUJ4TXZIQzdnbHpRRG1i?=
 =?utf-8?B?ZlBLOTlqYjAxc1BOZkVuUWxVZk1UWXVtTHlvUTFHSjR4ZHRJQUJ0SHR5dHZO?=
 =?utf-8?B?aE5BMCtsTFZCUFBiNFhheUpWTVNTN0owRnVYK08vbWhGVStrWUpvNVpYbkVC?=
 =?utf-8?B?cEdOTEkrSEhIUTZVSXhrbWxXNUwxZldiTmQ0UWVtTlFheGVCaFRVMHg2K1cx?=
 =?utf-8?B?L09sMTlhNmp4ZjRpTDM3dzY3ZVhnTGUyNnJCaWlVL0V1U0hYWm52UGdkRzVD?=
 =?utf-8?B?RTN4a3ZvcU4vVmxFNUs2Z0gzallkSlI2aFg4WXVPMExoNXBYUytUVnNFTnB1?=
 =?utf-8?B?ZGxZMU4rcEFpQVUvcU5lQi9ueVNrQkVJVGI2OTBUNVdHd1lqS0lyblI2aDBW?=
 =?utf-8?B?WWlTc2x1ZVdGcm9kUHZvMHlzVjJqNHRHN2FGbVY0a05SdGttU0YrVlFlYkFy?=
 =?utf-8?B?TFNPQmM3OFlkckpVdlRnbjRnV3VTTmpTR0hJM1NsMU5iSEUwNE5aOXExaGsy?=
 =?utf-8?B?RFdTdEFXUzc2bHhYekp5c2NZQlU1QU92QXl6bGIyMmVKcS9RV2ZUb0pZWDRx?=
 =?utf-8?B?Y0JwTnlMRlVjNDBnSWlqdkNXeUdna1hSNG5KSSs2ZElVRTBOR1JvcWNueXB0?=
 =?utf-8?B?OXlTMURPK1c1Q3Z3SjFLaVQ0VE9XdUZqVkswbmVNZVhQdXVzaXIvQWs4Ujdz?=
 =?utf-8?B?eWNXMDcxRHFpT05RTTRBaUZOd3Q4eUlXN0kzd0lSUXNrdXdBOEd0SGlUakNR?=
 =?utf-8?B?Z3oxbytRcHRPSGw3bGpTSjR3YTk0VEVNWlVaR00yZmk5eStnQzdJSmkrVmdG?=
 =?utf-8?B?dGpKUkJGMXhpK0I5bW1CMzduanlDWUhGeHBRTzg1UERpUkVVdG9mUT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19da0d58-a11c-4827-804f-08df5b894294
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:28:39.7401
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MDbOHZsn8Jtg1UnBgWdLHu79qaJJ+nJIpiX/3Wpow/uC60QlfzdiznaPwQk1AFu9dQtBvyGvW8P22GuHNPd00W6hE4/ZxtB5xpkylh7PpKw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB7513
X-purgate-ID: tlsNG-4011c0/1797434932-4ABD8CFC-6FF1D5D5/0/0
X-purgate-type: clean
X-purgate-size: 2528
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 5:27 pm, Kuan-Wei Chiu wrote:
> Patch series "lib: clarify comparison function requirements", v2.
>
> Add a detailed explanation in the sort_r/list_sort kernel doc comment
> specifying that the comparison function must satisfy antisymmetry and
> transitivity.  These properties are essential for the sorting algorithm to
> produce correct results.
>
> Issues have arisen in the past [1][2][3][4] where comparison functions
> violated the transitivity property, causing sorting algorithms to fail to
> correctly order elements.  While these requirements may seem
> straightforward, they are commonly misunderstood or overlooked, leading to
> bugs.  Highlighting these properties in the documentation will help
> prevent such mistakes in the future.
>
> Link: https://lore.kernel.org/lkml/20240701205639.117194-1-visitorckw@gmail.com [1]
> Link: https://lore.kernel.org/lkml/20241203202228.1274403-1-visitorckw@gmail.com [2]
> Link: https://lore.kernel.org/lkml/20241209134226.1939163-1-visitorckw@gmail.com [3]
> Link: https://lore.kernel.org/lkml/20241209145728.1975311-1-visitorckw@gmail.com [4]
>
>
> This patch (of 2):
>
> Add a detailed explanation in the sort_r() kernel doc comment specifying
> that the comparison function must satisfy antisymmetry and transitivity.
> These properties are essential for the sorting algorithm to produce
> correct results.
>
> Issues have arisen in the past [1][2][3][4] where comparison functions
> violated the transitivity property, causing sorting algorithms to fail to
> correctly order elements.  While these requirements may seem
> straightforward, they are commonly misunderstood or overlooked, leading to
> bugs.  Highlighting these properties in the documentation will help
> prevent such mistakes in the future.
>
> Link: https://lkml.kernel.org/r/20250106170104.3137845-1-visitorckw@gmail.com
> Link: https://lore.kernel.org/lkml/20240701205639.117194-1-visitorckw@gmail.com [1]
> Link: https://lore.kernel.org/lkml/20241203202228.1274403-1-visitorckw@gmail.com [2]
> Link: https://lore.kernel.org/lkml/20241209134226.1939163-1-visitorckw@gmail.com [3]
> Link: https://lore.kernel.org/lkml/20241209145728.1975311-1-visitorckw@gmail.com [4]
> Link: https://lkml.kernel.org/r/20250106170104.3137845-2-visitorckw@gmail.com

Wow, this is particularly mangled, even in the Linux history.

I'm going to clean it up back to what roughly what you emailed out for
Linux, rather than what eventually got committed.

~Andrew

