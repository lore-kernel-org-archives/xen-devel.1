Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5C1606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=BLN6I81Y
Received: from list by lists.xenproject.org with outflank-mailman.1544548.1719765 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfke7-00029Y-TV; Mon, 21 Dec 2026 21:10:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544548.1719765; Mon, 21 Dec 2026 21:10:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfke7-00029R-QY; Mon, 21 Dec 2026 21:10:15 +0000
Received: by outflank-mailman (input) for mailman id 1544548;
 Mon, 21 Dec 2026 21:10:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xfke5-00029J-RY
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 21:10:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfke5-002yaG-8S
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 22:10:13 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2995a6-bab6-0a2a0a5309dd-0a2a4502dfbe-10
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:10:13 +0100
Received: from [52.101.56.20]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2995b4-4900-0a2a45020019-34653814beea-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:10:13 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by LV2PR03MB449088.namprd03.prod.outlook.com (2603:10b6:408:3a5::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 21:10:10 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 21 Dec 2026
 21:10:09 +0000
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
 b=ZGFb6LmHNyqtHe9/QuOb5HZwx3duVc1ftS4LJMirEb8daF670Hn3SZoTZZAHlczQrjL67OmaVo7u8gbnGO2daJ4RwM63Phorz0IYNI7pmauVi6CvRHT3GrUxrrS4GquXXxDr9rjAq8GNeR/QzsoTUR4z5T8dJashFo9TZKGFjIBQfWeFEiNlX5qeEpdVJUP1ovP+Q3KTSsCyv4fKDlNHlDroIJYHmfuLvsHdKGRvri6mS5ldB98skSJO3X6GfVN5oUZbuKfB0pstZHDlh6izJhz0SKZZkgQj3JN3YSeB7n03KffLzjOIo88g2Emp5N13pUaWCVjCCqbpeI4lp+OorA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UsEU6fYFqtfRsD7KGA3xCaW1boc94ePLzAopRynlLyM=;
 b=yn019ABXQwgKFVkNcDhrN0MDuUorgZ1l1mTmwBbBuQ3Il+Ho+kG4v+xjJfcSFdTXUEPK0tGJKw1c+aj9/fnho29WLufoZCrnTx9GybRSalBtVjdvjNkhZrnwm37Fe5twkb00aGIvDoyF4SMj5KAsUV9g2QA+DHE9u4YabI/3CZ6SlGnvVnZjVrVYp2lvLKfPB+ZJci3M6TLaVcBcR8+CIWW/uMTqZiHUpXxO+bc2AUOEq1ukZRcCcrA+auaKYYfgynb/ygrPAJfdvaZkhhUDqJPw7sRZrJDPloVx7uFRjn1ciSd/cblaH6h7qNlA/RZhpJpMTgwFv88Fw8NausbhgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UsEU6fYFqtfRsD7KGA3xCaW1boc94ePLzAopRynlLyM=;
 b=BLN6I81YhMFzHgeGgU8qbVREr5mMm5XpRNDG3+Wyah75DAHGIqdRG0G8nMXn7x2WYYiyhoqObITEKeRdLfeEI5cMatF4uY8c14iur/Ep97TTfX5IlXS7DQYmza2Eg4crki9hGgEvQ0snXO6b/EpbMSFa51WXNWhgQyilt3y5lz4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <973e831e-be15-4cae-aa07-eea6c9fd885c@citrix.com>
Date: Mon, 21 Dec 2026 21:10:06 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: VPBROADCAST from GPR has no GPR destination
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <1c36d390-1f1f-4789-932f-4da20702dc52@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1c36d390-1f1f-4789-932f-4da20702dc52@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0023.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:151::10) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|LV2PR03MB449088:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f1734e3-43c1-4e45-83d5-08df5fa6cba9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	CgWTIo7QF1UVgRFasw5MlyjUaVcyjA8zAC6rC9I+5Q/LP0SORQ7JcroVaaiAfsXRsmybu/LQsLVWad6YjeTlIZKAuxCg+TrYiH1PzQHdRSm3kyye1TWVIwgZ2iMsecStuGFBxCqX72JaDA5YMadPLI0lyBxqfBQJQyhz2WSRtJ4aQc+GFO84gKLtwPiqwhW8sUhiHOzHW21qP5qVFOBk18byJH38urFGRkt22hwBnoBcSHY+DgpaVz5G5bvUjiIXdQdcQWRLvpi1FN0yH8RpQKON5DJ6gFREs3mCtbEan+Cs4xz649Z5LNRt/BKbn0X8zVDGRaDEGz9zuCmV7cWFdfp0Vn4o3LQPV0VqzH/Nj3/lLmeSvzHDv0AlxO3ecdgBRVdBmDPTmU9PPz/PQdOCDVF2z0I8k1LisAw5AAfTRwNnR9v5zOBsHOE1f3myj/2Dxn5rDj1qVA6QIyHQ/gsb7PBiM0mzpf8LvvvNpGmvTfYLbYXC5EDKnY3wmvDiy+pqsIAHWia0CY/+yThybZC29rAaScK6t2f4ImudZrXFOu4MMuDS5t9mKtXHnUBv8+GL/aHPquga/7NQMAeG+JnsGP1Tjb0Ef8kwgaUwz8/Yg7pzCKu+vnIdPXyRFWkQhbBZlSzKhBjh0VBhYkbv7rnV8G849W1POFilS/6bhtHS0QQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WnVlaVJEckx0bS93VHNpQVJLVHZOZ0lIQlFTbU9qUEVac0paWUYvYWozd0NL?=
 =?utf-8?B?UE5neVhremFFV1lDemxOWllMdnV0eThKMkFFb1JqdU1xdUZzRW1HbUJ1dWUw?=
 =?utf-8?B?TTl2Wi9TU0xqM2RPaWl6aFh5dTdQWUMvUlhkcW1ub2JZR1ZTOFhuTUV2Y1g2?=
 =?utf-8?B?TDBjNm14Z0tucEhWQTcySGJzRFFNRWZuTGVldXdubDdVRWdhNy9oWDRjK0Z5?=
 =?utf-8?B?WlptZDhmNXA4RUR1WDYvUDJnTFU5dzFwOUUzbFIxU0NISlNudi80UlpyOCtz?=
 =?utf-8?B?NGZ4RU5CTFphVk9XdFVjMzBJZXpJMDZEV1RidTYyUmNtd29BY3E3WDdDZWRT?=
 =?utf-8?B?N1BLYnVrdXNUOGZ4YjhWTVVQd3Y4K2RCZnc0SFRHRzBzTWhteGxQbTd3VXJp?=
 =?utf-8?B?RFFwa1VGOCs4WG9haE4wWXRKQWhVTGlWckFJeFVjeURobm9HUi82UlJEZVhy?=
 =?utf-8?B?RGNvRjdVZWJCSG5UdnJQZ0tHdTVjbzJWL1hyY3JtSDNHT3o5SFhrTU5HYzl2?=
 =?utf-8?B?cUtEVWxvNU52b1NQMDhVbDgxS0taMlVmY0NmTDVMcWZnN2o5UWxGa25oMXZX?=
 =?utf-8?B?Q1FoTmhncVByajk4WmNBRUpFNXdkMFEyVWhObFE2dnU4TWJlcUhTMVR1OEpZ?=
 =?utf-8?B?TzB1a3R0RXVLYnhLWmhJWnJpMVd0TFVwcTh6VGQ0MXQ0OXRGSWcrRGpweFZL?=
 =?utf-8?B?dkZVZ3NIYmVoZTFiYzRMZktEYUc0Q21kSStscmpCMS90SFpYVktRNlZuclhB?=
 =?utf-8?B?R1QzZGlza05uanE4bkJ5TElzRW1ITGpaaS94QjR0OGpQQmNnaWtCbzBVK0hp?=
 =?utf-8?B?Z3o5YkhDOEpndHZTRXFJQmREUEkxdjFqb3JwS2d2dHJhb2dLRmFBTlVPeUdE?=
 =?utf-8?B?dGdIRW5Wd1JUS0MwTFQvZ1hRdUd0TDg5c3RKS1hjNVF3akJtY0ZVa2dwT09Q?=
 =?utf-8?B?OHUrZWhaTm9ncXJnQ2xEM0dxS3dQbG9RaHpJaEhRR2xvNmpnYVpZdVNpS1lD?=
 =?utf-8?B?RzJQUERKdy9TMnJibkFaNUV6aWdJMmVPeXVhZWRzOGc0bEJaUkV3VjNXdGho?=
 =?utf-8?B?b090ZkQ5S1g5eVVXKzhuZ0lvUklPRW1EVDRGdkFTb2hDcjdjYnU5ejVaOTBr?=
 =?utf-8?B?SXN6cksyekpkb0tMbk8ybFVpYmZGMDdydTFMNnhYcnk4MUdGa0duUGova1F3?=
 =?utf-8?B?WlRxTXliQWlWU3J1a1pkWTV2d09hUlhsZTlsTVJVeTJkUkRSWEM3OENPK2E1?=
 =?utf-8?B?OEZod0oyLzQ5eTdOMzI5Q1dYWmY0T2c2YnJJSGNJanQ4d3RFb0lNekNXODIz?=
 =?utf-8?B?NnpFMmZaSnRrakpVZDIxUVozUlRZUEwydVBtSll0WTAybkF4Yi9qZ1JsYzdk?=
 =?utf-8?B?Ky85cmRnbS9MMUpPRmZsRXc3WktFSm5Lbjhpa2F2M24xNCtXbERiMWUvL0lp?=
 =?utf-8?B?SVZJZGdld0R6Ly9hdGVLSlpWVE9Xc205eHA2RHlGYlgvTmpYWERIbW0xY2h3?=
 =?utf-8?B?RjhzWlJDZGNqNlBHdVBFakl0Z3pxTjZEM0V6cGJCZGQvU09KWEpnSVdMWWgv?=
 =?utf-8?B?aGR4Sk1UQk1WN0pjaFA1NFExT1lqMHlaNFAyODhORE9vdXJBcWVmd2JXSEM5?=
 =?utf-8?B?aHVaTE55MXI2VjFWdGs2SVlOUkhuc050aG04WVYya2FwemhYUUsxRnlMOE5y?=
 =?utf-8?B?UGY5b2VFNEhUZVNFb2tYRHY5U1RGaEkyczRVOU9DZEMyYXF3WWZNd3BOY1dL?=
 =?utf-8?B?RC9nMU1yVW14Q0M0WGVBNjdybjFGcDlsS0NZUEpmNytQQTZ3S2hsTlpQUE1r?=
 =?utf-8?B?Qkc2Y1RkNDErMjR3cGN5RlNpRjdPQXdkbHNXQit3bXBoUmdKVkpZM1ZsVGNY?=
 =?utf-8?B?QWNMRWNLNnFBMFZvUkpENDBDRmVhU3g1ZFRNcUpDSVQyNlNpRHVIQyt3MXB2?=
 =?utf-8?B?c2VBRGcxc3RLOGMwbGhhWnY1aUtoYlpxam03Yy9BNjZEYk9ONGNNUXkzdC9B?=
 =?utf-8?B?VXZuNEhNYldyWUNHaGdWa1hFWHlFSlJUV1E0NW5iZGlURmQza2JCVW9tb2FR?=
 =?utf-8?B?VnhrRUJUYUFUQ0FQUGJvNkRYZ29QSTdoTTExZzRyN0poRVlsMlJrUjh1bjJJ?=
 =?utf-8?B?NG9qU3hmTUJ6SEV6M3VJbUg2MUNJSkl5S1pHQlptbVhDcGRYMHNoUmlSZVNj?=
 =?utf-8?B?KzZyZVRNa2NORjFKRG15aEFzaHBGZzdTalZyWkpZMkY2a0pYeDBFeHBWUFg3?=
 =?utf-8?B?R3VXaCtqc3BTT2ZaZm5rK1N2VTVLbEU1a2cxRmtZZjUwV1JDUUhkVk5jN0l1?=
 =?utf-8?B?d1BWeTdIQ3FMcVJMSUJ1NDZCS2xIWFJKbHNvRWVCYzhlamh0V2xpZTE2RUVj?=
 =?utf-8?Q?3fBAVb2gux5Hqyd0=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f1734e3-43c1-4e45-83d5-08df5fa6cba9
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 21:10:09.7550
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pEtx9JGPm8a+o2m/ZIeAtggyRmCATN6RnFtpUJQrsztlGNiLmcUaWgbcSEeAY1jat+8QJOTkwxlXybeTK/flvoeD4utu2lw1WRUiu8djTeI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR03MB449088
X-purgate-ID: tlsNG-720697/1797887413-F03BB6C6-86128148/0/0
X-purgate-type: clean
X-purgate-size: 528
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 7:18 am, Jan Beulich wrote:
> The ext0f38_table[] entries use simd_none to have source operands handled
> by generic code. This, however, implies a GPR destination then as well.
> Override that to DstImplicit, thus suppressing the writeback to an
> unrelated GPR.
>
> Fixes: a6201de76c97 ("x86emul: support AVX512{F,BW,DQ} integer broadcast insns")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

