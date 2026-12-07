Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4051606A33E
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=L8wUuQcK
Received: from list by lists.xenproject.org with outflank-mailman.1517608.1706410 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaagF-0006YK-MO; Mon, 07 Dec 2026 15:31:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517608.1706410; Mon, 07 Dec 2026 15:31:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaagF-0006YC-HQ; Mon, 07 Dec 2026 15:31:07 +0000
Received: by outflank-mailman (input) for mailman id 1517608;
 Mon, 07 Dec 2026 15:31:05 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xaagD-0006Y6-Nq
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 15:31:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaagC-008QJQ-3d
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 16:31:04 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b16d12c-bab6-0a2a0a5309dd-0a2a450993fa-40
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:31:04 +0100
Received: from [40.107.200.17]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b16d136-be1a-0a2a45090019-286bc8112492-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 16:31:03 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SJ0PR03MB7049.namprd03.prod.outlook.com (2603:10b6:a03:4ee::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:30:56 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:30:56 +0000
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
 b=TdbaIaZji/Zj5IQgWmmySgworxJmugp5Yo+VpVYItwJbmXpAN/0ddD0QmB7iz6Fh5Ko2zFT3cfnyhgjDjN3W+z7sNy7j9AmFLzVdMcfpsxPldE+FfBkWd91hDuyp3B/QuF4goGclACve/CApMpu0wDHofp6SJR5QUG3v7I7pvEvJTLdm8Kizt2nKZeTi6vdOzN6sWvef5M2UTkz19yZMFWNBfEoWKqlqxxkkkcTs8fsyYbx5jVz7lyI5cVfMKPDJ8Bc6abIHrN3/kX2jQQXp9VhShh6w5+DH5xLdEHBdAK87Z3PAKWZX2AABy5vlYIT/N/rM3jr3R3GILc8JnuSqEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lfam79tN0n3aIj5WpgnzwcO30/TpOErWrVOGXBiErqU=;
 b=b7noyrLNyuVfjf54vVLdoaELasjaBeVtvFHNzIoikQMAr8E7Yg/IKdekC4L7qk4kaRad+RnOecuTZZOGn03xYqKKWAgCCZLmgubYC+u7+zQEqzX/R6OrydExeY95E5Y01j6kAw8pjDb79YgVCWcxB4dS6gCgkz5tm/CA1xaSIABHzp68/wRHlxeHZR8fGzQA5m7TkwYGv+z154era2WbiCdbCKgoS+KTMo+XcMi5bkwLA/H9ijNLKVoNbhlseFYxBm+7DzHbjEPFmZbRRIKfoSw4IPJo8Gri0TZufrHVB9cjKf/KHx3cjRGLxZJuWtwoPGtM2VLR8rbZ7JPwz9vfxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lfam79tN0n3aIj5WpgnzwcO30/TpOErWrVOGXBiErqU=;
 b=L8wUuQcKORTk235z/T86cvleBsJxhCitwqo9n4IDuPvCo5VejDrmpxtUnKPXe3pl4H9rqCnAs15hBNo0b/TOuuyquTQHXkhuoqMfyx37LXlvk1vvBAfQCvqktFVuAqZeKgtj5V9O1ee2q0L1iJqhwsu9HFlzzNmyeCKdNX+77og=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <c0cdac38-1855-46ab-8439-14dee4bcb8c6@citrix.com>
Date: Mon, 7 Dec 2026 15:30:52 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Subject: Re: [PATCH] x86emul: reject clear EVEX.V' outside of 64-bit mode
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <c99b8810-416a-4f81-bae5-63c9ede74e08@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <c99b8810-416a-4f81-bae5-63c9ede74e08@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA1P190CA0002.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:102:4d1::30) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SJ0PR03MB7049:EE_
X-MS-Office365-Filtering-Correlation-Id: 82685188-00ee-404d-ef5a-08df54771640
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	EsGbLluSaOEiZ78nhbK7/yLqxMWCwb/iPhUfCQhyVmomsTx9OKemjGUliiet2MypmknL/PPB3WZ58khsL99wDPBYtEYmPmMgpluR4STVTtKe7xCOGNY79U7m+V5zISCQ1BNLhT3ZJ4atIaic7ZHfAJymsoDB662BCUE4nVz6nKUUuCv6hPz/sNHKAluBeouTOv4Jvi3P74E5O1MFeYw9z2lxFgs4wIlsCkEIpxKq5A4tyyRmtXDLkSlz5IX0dcLetX2QHm6y70NyZ1+GQh2ARuIQfis1ThnFsNz766ah+6AQpMCfBJSqmF0w4ghpz4oU86+KVsJmBImJTH7h/a4e59FVYw30Pyh4VltHK8j/mkpexE3czUuPvERLm3Bu6fKHL6wuvWgU+sb/6UTlPG9PpnTDx/0Zoko/upFbvIWWREyWe54bhIayqXnck7nUIaJuDEqJei63lxTnwkw48v60H9WbN7c+cZmZJLwtSEMh7eJVS3L5cFQPTxVzYL5mm8J1Z2IVBBGW3Z3+mtx8HyZl1BwCaphO0IzVLnuPGt4DUFUtrwT7ZpOpqBLjgjZe467SvNHjm8sIV0hQ+zqXNgcwQX6pCO1RVNqq1YLtK59DC95MUIvfnQXDyHd+fJ9EufwatyJCZRtyG3UPBrs2wW2VFWLk/JFiaq13JcpGaob2Mh8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dmVVNjZBSkI2TDZkWlplN3RGR3ErNml6d3AxbVlpZFdRNXc0U0V1Vy85blZP?=
 =?utf-8?B?UE5DSWh4aTNiTlJITHJaVXExMXNHZDRLMlVjRy9xeVdYTnZWeEw0ZDdQblVt?=
 =?utf-8?B?WDNIb3duaHhwYkdWdC9Ibm9rWkh4MnF6RHZkV1JBeDlLanFDVjJDUVVMS0RJ?=
 =?utf-8?B?Ky9valBEUnk0WjQ2QjJmTk92VEdUeUtIV2dBakZQS1pxVDVJWkw4akNhVUFi?=
 =?utf-8?B?c0djTDh0eDlyZTZ6bTI0KzBTSEZTT054TEVzUUZ1TFZLNi9SRzJvQW5UaGcv?=
 =?utf-8?B?c1hvWDR4WXA5U2l3NWIvRDY3MEdiVnBGbEpwUVU3WUlIam5SSnpBazNMMXN0?=
 =?utf-8?B?RU9DNjFCM3h0WE5Jc21lMHNkdG1tSytTZTJUTXU0NzYrV1VqNzVadkZBeGhC?=
 =?utf-8?B?YnZaeHZzRDFmNVZ2SGNpcXJHeEhYaU1IelljTnAwcWt2aVNIRkpuQ1NaRnZ1?=
 =?utf-8?B?elNraG5GemlrTDlYNHQ3NXhDYU9GcW1RYTI1K2hXVmp1ZENSczkzZDd1ZFVZ?=
 =?utf-8?B?YzhLMEZpWm9PY0Ywc1hybVB2S2JsZHNBMThJaW1xV0JKdjNMSHpCVVdaYWVT?=
 =?utf-8?B?QStlSXkwNG9BQnoraDdoQ2tsVWl5QlptK0FxY3B3ZXA2RWZnL3RaNXVWVWFU?=
 =?utf-8?B?V3lSK1BDa2F0c0VET3V0eEZYMXNESjhRRTdkODFPdllDZmR4TDMxNkJ5MHkw?=
 =?utf-8?B?aktJb3NPYnNqWGl2MjJHYVRJdHRWQXYxVkYyQkU2aHpEZFh1cDRzY3VqWDY3?=
 =?utf-8?B?c0psbitTejVqUVhscis4WldqNEZ1WjR5UmI3MkVNVHlDU3cyYmJ4S0hqUGgx?=
 =?utf-8?B?NmZMY1p1MVBZYVNKSWJ2MHBHTlFmdk4yaEpobVNNMElYMGlCOGJFL2g0TzFP?=
 =?utf-8?B?VTZ2bnN1YlB5MTYxb3JvQ0U4Zm1QcEpsQldreG1yT3YrV05iOVNMWGNmc3JE?=
 =?utf-8?B?eUNNZVZPdGVnUmNnckYrNEJGaVQ5eDg4TzdOSjNReXRnSElqQm9NQzFEZmhj?=
 =?utf-8?B?eDdRTitCc0RZTzFjQWxIcHRUWWpxUWxDL3FtMElwNmQyMFNmb2lSQ0svc3Bl?=
 =?utf-8?B?bmtZY3FFaGhOcVRyNmJ0NWkzT1kxckczeTlhWGtOelBlcUpveU45TDhUWW41?=
 =?utf-8?B?SW1ZL0R0eFJsT3p0K3VkTHd0Z1Q0bHpUalJ1SGJOSGU3bHZSSnVkNml2NmFz?=
 =?utf-8?B?Ympib0w2Y2w0akxXOXcveHgvSHREalc3QkYvNjJ1anNHU2czNTJhczF2TjVy?=
 =?utf-8?B?dGtFdEw0Mis0N2lvV3RZeWVLdXZRbERQWGZLNGVwMHIrVU8rcG1xenNZOU8w?=
 =?utf-8?B?TGF5K0FhclpIM2I2K3c5M3dpamo4d1pxS3QzOWVwZlF4NDRYY1VtWE9hRUxQ?=
 =?utf-8?B?cVlLRXhWOTFkeWlFMGRVc0FnQ0pOVlhJdDZaSXZ4WjQxRDR4RkxLbkw2dTI5?=
 =?utf-8?B?MFY1ZTIxcUZRU1BrSGpMTFNWMU54LzdrMkdZNmQ1QzllVVErMXBFMFFiZ0ph?=
 =?utf-8?B?Yyt5MXBNVkxZWnJ4TkhTb1VQajhIQUVxTXJ6U3gwL2x5YTU3QThJU0QxUEJJ?=
 =?utf-8?B?YyttR1VoVEpCdTJScThQeTlxY0tOb1JHMVBXa3ZYZVlzN3ZiQlFVcGZYeUhm?=
 =?utf-8?B?SlFkZUJLdzlMaGVWVWZiQy82Y2ZyK3YwYVUwbjU0dVpoOUtmRGU0MldFdVg5?=
 =?utf-8?B?blhIRHBVemlGSHdkQjU4b0laZVpYTGtsT3dRL1dQUkhZbHJmVVltN2xoNjB0?=
 =?utf-8?B?ZzVubUhIV2ZwcU82bldLUCtENXJWSy90UytiaGNnbkt6ZVFYVUhEd0lBakVk?=
 =?utf-8?B?VzM3OEZSYXg1eEFzSXhiNFlxNVI2TUhSQWZIclQ3UTdpdjFicGMvdTYrMHBk?=
 =?utf-8?B?QnlUaWMzTEF5N1BnZ01lMnRmVGNudTByMnl0dURVZkZpTEt0bnl1NWtWODkz?=
 =?utf-8?B?UXBEb1VJMjlKTk9mU0tYR1JoLzlIT3BDNjN4MmFVZkZKV3lZU1VEYXhabnQ5?=
 =?utf-8?B?UW9MNDhvcDFhbjExRldtQ0w3UXZtTFVGTWM5Z3NqbjFKU0VJZkRVd2o0YWM1?=
 =?utf-8?B?NlVNUDFOeVNIOENlSkF0VDhxNGcyU1YwZGY1V1lFOWJGRVNEUVkydEhWR1RP?=
 =?utf-8?B?WFZHZ3BHQ1dlZnNBdWlYSnFoZ2gyYnc0blArUkxzSGpwT1MxdlpxMlZGTVhE?=
 =?utf-8?B?QUdEd0g0bWJsWWNVODUzYzg0TGtkWHBUeDdoNy9PTm0xT0gwSlE3cVJaNitR?=
 =?utf-8?B?OHY4bjl4RWlkOWxtMWUrQ2NRbFBEek9YL2p1cWpVbHJMRkNFY2pTaUpmNjF4?=
 =?utf-8?B?Wll3ZHVtU0Vzcmc1Y1hjZTdNaWxHUFM2bHcwc2lKZVVKVlUzUFViUT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82685188-00ee-404d-ef5a-08df54771640
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:30:56.2338
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uIDsTs8mIwu1JzwjGKi5VSAJoG8ilQNX3jUZPP/8s/Wd16jS7IdGuMynomLJJp+Dj+/4p9pfd49MzBcaf1kFdy7E2u9eas8Eh3gXUz7hfUU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB7049
X-purgate-ID: tlsNG-bad1c0/1796657463-3BCD7034-9C698B13/0/0
X-purgate-type: clean
X-purgate-size: 538
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/11/2026 4:09 pm, Jan Beulich wrote:
> This bit, when clear, uniformly causes #UD in 32- and 16-bit modes. This
> is unlike the top bit of EVEX.vvvv, which is ignored.
>
> Besides raising #UD, also play safe and force the bit set in copy_EVEX().
>
> Fixes: ae9bfa9bc1a0 ("x86emul: support basic AVX512 moves")
> Fixes: 5d91b689dde4 ("x86emul: correct EVEX decoding")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

