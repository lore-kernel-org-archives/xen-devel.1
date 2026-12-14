Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37331606A33E
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=xc6x4a29
Received: from list by lists.xenproject.org with outflank-mailman.1530198.1712885 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8HY-00043U-Pi; Mon, 14 Dec 2026 15:48:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530198.1712885; Mon, 14 Dec 2026 15:48:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8HY-00043L-MV; Mon, 14 Dec 2026 15:48:08 +0000
Received: by outflank-mailman (input) for mailman id 1530198;
 Mon, 14 Dec 2026 15:48:07 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xd8HX-000437-NM
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:48:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd8HX-00E5W8-4C
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:48:07 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b200fb0-bab6-0a2a0a5309dd-0a2a450ca4ac-16
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:48:07 +0100
Received: from [52.101.52.43]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b200fb5-f479-0a2a450c0019-3465342b83f9-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 16:48:06 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CHBPR03MB174813.namprd03.prod.outlook.com (2603:10b6:610:400::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 15:48:04 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:48:03 +0000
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
 b=r1JtayRPsdHPZMOSqKilF/JcSwcAWME1hYv8+Y8P644ki06XXveSGEr6aZkaTmamNWJP/TWFPEnp6ohxLqkkKq497gE2FtOI+VxhIbtK0ag3N0mlNJy+0+F+oThnGQX+VIan1zHtP4bqI0kGPMb/bfzzTDBvVxYmK8wjo6QkVTWU4fGGwsijyQ9GFr8OFb2Zu3Buwj+y3LNCfAVtFr9mO1ppKj9ldPNY4untmEfoI+VWlAQsk7cOlIdDSXiv6SuYhNOBwbReYkwgLfy6bzaL193ZYXa6Phd5m5vhUPOO0PcDHQ4kJoxlJ2/l0dyi2jsv6L9Lw0Pg/8lDLm8Z/sFVWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KK67ZAdk/VJAxvkzRG7dyegY685CIbSs+ByXKjIz68o=;
 b=pbghGL+YEi27NL8ZqVIe0VQfy+Q+ft3OhQqjJ42fY3ixZkfSYR1RLbhRHbS6ZTSNGKyE8uvSJIc+E8Zp7vW1Oql3pUtffhZasqjmrnOrP4xxIuot7lK2OsjepizK2MVjjOyhY/S0hCvYchjDkNNLtNOfaIoIiHw/qU1s8536sqmrJ14AkuvjBfybuiMYT5lgFOd16I0GxAppXBjkE6MbDDRbsog0ytYjmCNCbh5l7H1EyfSQcPd+aKGIxgowz0LBPChdY5A0gkp/NvyldCTXgWB4Ib5hjEIjMygwjMARcHpaC/WySr+/hWItQ58kipkFRyNI5K26cDgnJe2237wtqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KK67ZAdk/VJAxvkzRG7dyegY685CIbSs+ByXKjIz68o=;
 b=xc6x4a299c3GboHZMGKKcP9oQh+EblDQt5jO/hoot4Wd9Qf8OA9Oh5+gzfdBRX6CEeBvZ1/u1TCMH3JQJtBbMm6dAFZfTCX6gaZMrcjtvaO6aFqBfV9+CBQEs2YcjT9coJnz36ZJO8RW0LonY6blzbN0NcfEPGQER0ImF4XS5KU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <9d1ebfe9-3636-438c-ad9d-dd3bd2cd0b78@citrix.com>
Date: Mon, 14 Dec 2026 15:47:59 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH v2] x86emul: VPACK{S,U}SDW permit broadcast
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <b0a304d0-d75a-4674-8170-72c9ac4d49bb@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <b0a304d0-d75a-4674-8170-72c9ac4d49bb@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0345.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:39a::13) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CHBPR03MB174813:EE_
X-MS-Office365-Filtering-Correlation-Id: 21090b66-f789-4c58-707d-08df59f9a37d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	kvxqNGQ+R6d9K/9wmnMg7U9wDyfBrd91iG+CHEVROTeV13V3j1DwrxdlXq+PiqZ0uHW/fUcHI0T+0fnvicME4LQhuXjTru2qo3GKtjPLjFJiO3F8tuCl4NlTV0h7BsFG+2qPYIQHJEQRpzwVVgRhu+A8efr+kszgJtBTxSMrUo3DTvrFM2QkhL7bbGXcsRCugdVvKAKCcVpBg0CsNCH92edQsRNxHp13vkF0cR0PBp0Vp/v6WY82aPf/GTn1Rlx/aAkyIp9ES/EXzUdFTHm2X7rL89ytOvQzh+6BivHHJrySrBNd5ckGcJIDivsSXhB5ARjTGnNMaNVBXwDe5nrsDB8uueda2EaRl9nBSwMJDpumvVoMs0r4kseYHaKSP99CzC0rJJiczTozxL95PO/4lJjVEjWaprgdZQXHbwSart2+yor0DRzaU8rpE6R3igvOyESh7Zw8oVcjPQ6Q9iKof9Lq3D6wb9dKGx2P06zJJiGhsT17LL85mIwC4Zm5LsJj5pSTfg6w1p9wXEIZo75wiPfQApaz3XMf2PoL+7MRIsqDrh96jczV1qz8Lb7/h8uyYsdvJ49nh/7edeMgLyAEE+pTeBKvIJqqYiHzsF3VGfP11ssjEM8XI0O3ifOHENalfCWjxHahul/qzczyWPQpKHvu/Wju0y6VO4DzCYCijNU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZFdSUisvaEphdEdtUlY3TTd2RmRkd3BNeHBVeGxyTXBMa3RYb1ZJSHRnZytZ?=
 =?utf-8?B?QnZOSlBWTDExVGF3VGJjMDVVU0JwM3UrTWFGdzhSK1hYZzYvTnIwb0s1SWF4?=
 =?utf-8?B?RjY5ZXJ6SmQxeGxoaVVuR3Y5NFE1TzBxSW5kN2kzZURlblZIdVN1VVAxRjht?=
 =?utf-8?B?dWRSZXFubFNLVlFzRGc0QXhzT0k0ZmNhZ085QUlpa0p4cFlub2dyZGk1UXo0?=
 =?utf-8?B?V21aTlNjWEJQZk5TOTc0NnJKcU1saXpFNm1wMVRvdHhvWmZzN29pdXBtV1cr?=
 =?utf-8?B?QVhQelAwMXFBNlhQbG43NXYrMHRSSWdUaE55b0Rsd0VqbzR2Qm9oV2R3cmhi?=
 =?utf-8?B?SDRHZWN5TVRXWmtiMGpabzhNMlJPUkhsR0lJenpNblpGRmdKWU9mR0ZreThT?=
 =?utf-8?B?SkpRWXZZMjlzenVRQlFwT1IzUExvNllCWi9OMFhPTVBDQ2JWZnZFTG9SWW84?=
 =?utf-8?B?T0Rjd1YyR1djZ1pUUmYxaXE1RmdEY0x4THRxUEIyeTk1OElKanA1NFl5Z2ls?=
 =?utf-8?B?NEREclNMbFIvZmE3UDZuZTlZZHVwOFNzRU9UUXdMb0wyTU5tSnJnL1RFajZB?=
 =?utf-8?B?a21Cc2EyU3BQeFVTdHVtby9BTkk0NEpDbjUrSnpyd2RSTE5OTDBOSHVuNW16?=
 =?utf-8?B?ODA1VDE4a1dOWTZtdTl2MUZUOXpQcmxSbW5kR0kyaENaL2UvUmIwd2ZQNDNC?=
 =?utf-8?B?NE5KbWdWam5iRi91QVJYMXUrKzFMSC9lSkpIU3pSZktaNlluT09kelRkbDlX?=
 =?utf-8?B?bGl0a24wT2RrTFI0ZW5uQWV4UHNmblMrRDVLaVZDcWl6NFZFWjRXSDBjRU9v?=
 =?utf-8?B?Z2xWRW1nL2QrUldkVmwxZTJCblFUVTFUeWFLblhvQ0dEZXJ3MENITW5RQ1NK?=
 =?utf-8?B?SUNudHNENHJzUjU3dmsra211TlhOZ3FzL081ZmhsbTMrSzlKQ3gxYlBwTmw1?=
 =?utf-8?B?aUJTb08ydU5YNXpvR0NSUS9oVTNXVEpidmZGbzVpL0NTT1JUWkVQVHNRZktJ?=
 =?utf-8?B?TERZbHFwZEt2L1JZYnlDTXJEUFJhcnVzV1h2U04yMUo5MndRTWRnTE54STNI?=
 =?utf-8?B?aURFUk9kaGtNNXVlclJxQUhYaEc1ZXVUaEtCczJwcnIyYWZxQlNHVDBlUTFB?=
 =?utf-8?B?dEdYRVRSa2g5bUNYSkM4RjlhcmRrdEdzUktIcTJuRW85TFlhTmVtSm4wZy9V?=
 =?utf-8?B?QmhDL3NvR3BmZUNRc05Hb0REZWx6SFpLamtBYm8vVGF3a2JoL3hmYk0xTWFC?=
 =?utf-8?B?OENGSVBRZlppcFhwenl0Q2dOQk5iU0F3UXNjRGJiNi9kenJJV0RHWkxYeUxh?=
 =?utf-8?B?cVd4NGZnY2Z0eDNqbmo5bVBXSjZid2FjZ2VCWm1YTnptbXBIb1dSRmkzVmg0?=
 =?utf-8?B?K2ZvVi9ybVFJUytRQk1wZm1jQ0tIUUE4ckJhdzMxM1ErQmQ2ZjdLaG9Fbkh0?=
 =?utf-8?B?THNDem9IUmFQaXVQd0VpTVd2UkZYZnlRcFpqaGJIRFFGZEI5UGovSFdxTW5u?=
 =?utf-8?B?ZkExcERra096Q1g3VVZVMHBQYi9HeDhLazBRRXVQcU0zTkhRTUxkYTUrdVJQ?=
 =?utf-8?B?Y3pHZTVUaEYyV2MxWE41VUV5OWZ0QTlrSnRpYVd4VnRld3lXNVpaZTFaYWVG?=
 =?utf-8?B?YmFCMUFnZlVMSCszRVNuT3YwWml3WVZaQk1HN3lDNGp6Zy9kQmFmU1RaZ1dU?=
 =?utf-8?B?cGdUYmZ0NllvM1B1aksyQStweEdBckZqdlV2RTk2U3lmNW15ak1JT2V4TGtR?=
 =?utf-8?B?eExNeVV0Rk5KbVg5U3VNbnpySVRYVVp3NElkaTZKaVF6RkcwTElsL0ZSUXVH?=
 =?utf-8?B?QSsxSmQ2THVMRlBSMjRvRldhNkNHUmMvS1RxY3IrVUJ3Nm1sQnpHMzNaU0s4?=
 =?utf-8?B?eDZDT1oyVmUzTk5NNWtzdnFpVGwxaHFQdXZydk03dmduMkprV0xUMUUrZ3BW?=
 =?utf-8?B?bVlqUHErRnluWGdVa3JpY0VPYjYwSWxKM2M4S3hzN1JDdGpmMVNlOVcvblV5?=
 =?utf-8?B?RWVJeThsQUo0RTdSczIwMEc4TWc0cVFSUlZ1ZFVPZVIrbzR4bnZ2Nk9DQ3ZM?=
 =?utf-8?B?OXpvM055WnJQNW1WVVhFL1F0N2lOWGFERkdqS290dFRnUGg2bS9ldXRqZFp3?=
 =?utf-8?B?MXlFZmZpZDdyR2V0aG40Yi8rckR3ZzhpRkUxR05TUlVkd2x3VFN1dFNNZFpT?=
 =?utf-8?B?WEtnSzBhSWIxeFp3Nk9sMjNzRTBvNUJCb1FpUGdKa3RzS0pDOHVTNmlCRGFU?=
 =?utf-8?B?RG9oUGo5TGhSNDBmajFwTlhtL0dKa1dkSGJLZ1VSRFloOTNYUU9kSFpOUG5W?=
 =?utf-8?B?ZEw1UEk2dGN3d1kzMTdxVHdFTXB2M0oxcndQZjJUUWUxRGYrdGoxZz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21090b66-f789-4c58-707d-08df59f9a37d
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:48:03.5208
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1eXNSgI+Kw/8D2X227mwmMNr4k4sFGQZEN90yiZ82qEhU26hDsyjHznaGlgilnNk0td8b4KVD78I/RfyZsX+XzhAfHti/gDOYsNJRENgcW4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR03MB174813
X-purgate-ID: tlsNG-d25034/1797263287-018C5A5B-A20161D8/0/0
X-purgate-type: clean
X-purgate-size: 384
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 12:17 pm, Jan Beulich wrote:
> Unlike VPACK{S,U}SWB, which don't. All are part of AVX512BW, yet the
> respective check was missing here, too.
>
> Fixes: 7520e6fc2f06 ("x86emul: support AVX512BW pack insns")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

