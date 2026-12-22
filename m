Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE3E606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=tJY1vpfV
Received: from list by lists.xenproject.org with outflank-mailman.1545199.1720303 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0z6-0000qg-Ak; Tue, 22 Dec 2026 14:37:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545199.1720303; Tue, 22 Dec 2026 14:37:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg0z6-0000qX-7t; Tue, 22 Dec 2026 14:37:00 +0000
Received: by outflank-mailman (input) for mailman id 1545199;
 Tue, 22 Dec 2026 14:36:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xg0z5-0000qR-B8
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:36:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg0z4-00Gi3z-OH
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:36:58 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2a8afa-e002-0a2a0a5209dd-0a2a450aabcc-24
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:36:58 +0100
Received: from [52.101.53.31]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2a8b09-f2d2-0a2a450a0019-3465351f1053-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:36:58 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BL4PR03MB8051.namprd03.prod.outlook.com (2603:10b6:208:58d::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 14:36:55 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Tue, 22 Dec 2026
 14:36:53 +0000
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
 b=swtVUn/Aj+ZM6/7t4b8kCBqdRnZ7FS5tjaJc9UJ2zhAEzH+Ly9jm5y+Ng2uNskAkEXmUf7dSe6sRHmOLxUNHwQ59zNrJiOLMojafwnTNOykP7/CtfIF7oPwpugFWJxElo8dC9m7Dx3mFejhF3qJ+2pAjt4WFY8EsdoG71ttp+E6mpGl9IapAsnHSM5yIn50Rhu6rNwRzec8R4j+azW89ekmb9wPT83ic32PrpzpKJBAy+cHtaO0Rggh9KoEuJpOm2m7QM6OdTnI5sCsX3aW/pcstqbxZwbIvRCpb44lbyHWDAsVsEUFJfOVrvZo/+XNNVX9KRrQkqrukxCztSWCFtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zBhSmYmDc/mSLfiBFZKKcaYV8tF2jAAXFauVJ0iy4T8=;
 b=wSR5zN5iwySlFcu0RU7WZnfZ7kBpi28AjT9tmRgeqO3r96p3mcS+bC6ZRlCXij3rnqtq74EuQE1NWIM4KLiNx2bSDWI4p3edpE8iFXfluRCRrsh/gSW5BeO5s9INy8E8kkNepNnCEzE+q/rJMzRT9m9M203PJ8Nlk8CO8jOXr+7+ojay6igy5wVI+r7FE2OMeIUUl9I+fe5Q/+ikwQkFUxxniwJsVlbiicVpkEd5Tj9OPOJ+EBoTTBDesiO/Daw4OAWstl4VQIYU6u6jdpuACPgwywRdhNCDGSjuLImkva4dELMGfmZ/yiLYvXhhO+T/GzHzfCaFHS0Ri4zPDc6XrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zBhSmYmDc/mSLfiBFZKKcaYV8tF2jAAXFauVJ0iy4T8=;
 b=tJY1vpfVOnE/9RjrzsJsaPJKJaMruS7ltAEzznZn8AQJEbeZBtIT1enFXzW1ahJU43iZfstb1d4QM1kNM44vyJfft8FKR87x2wTwu+xtkxqudNScEPNQqKXIzOMRroMWg1b2JmtaD7JVe+u9L8zLbgzW/iwRMUqz5qEaKfcHp2k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <8e2fa915-c8ad-4d7c-96bd-28c8afcae8f4@citrix.com>
Date: Tue, 22 Dec 2026 14:36:50 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH v2] x86emul: add feature check to 3DNow! PREFETCH
To: Jan Beulich <jbeulich@aol.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <82a04962-4844-401a-932b-4d17050fdf68.ref@aol.com>
 <82a04962-4844-401a-932b-4d17050fdf68@aol.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <82a04962-4844-401a-932b-4d17050fdf68@aol.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0570.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:276::14) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BL4PR03MB8051:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f528f0a-d014-4f1f-259e-08df603905d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	dZ7CU5DAxsiyUOIXQGm7wGDaqP4GdnnkYMBZukMjoJAErlGSohUsrJuu3Ptd1CAYnfpbF93WfMkpHAahHK9pDLc59gAUYbwWSiQbTwEEJSVLECq30Q4SC2NJZ/eww7QA1hQ+NT0iGJXa/KV11ZKYGURFH/x/TlqYzwmwdTw0mJp721S3ro+Igh5upDVaQvAp8qYXe6RiyjbFutXDA6lH3NksD7ocNyFJjSgu30AelwvrrOfW5C0C+FoOCtzuH3jQtHZdIH3b8C3H+btsqOgnz1vaX0cQwgnu/5rXEjGN3+7I58C/mlhv25pgc4fEcQv73BilttAZYPyctliS7y8Oro1jPt4Hzqig3K6mb4yVUsMvjjQuWE+QhqAmyfGxg/iL8OFhb1VuVVrPq7iB6I/WRIxZ4j3flelON8iKQYNN8R/OnxULTpGx8gwHWVWc7GwEC/KZo/08ABy9K3N7n6jQAgVF3OuKX2UyAK+4a+PVh3dWCW83bgafNZqWRzjDsR69nvFdBfRJ9/qqlaxJtGMj3zZj2WtQibvdi9FT/DwCje4zZorXs3DN594xe2o2P3Dk+l0U4S86r1VbpSQSO3L9+zF2Xp4OqvW8wkCDx0Fuj3ccOhHDItpjaiKe1APg9R4Wyj/t3AIm48xjFDaZ2eiqv3s7UOclqBfizVM7Wux6UP0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MWd0VWYyb3pGSlN6LzI1bkVXa0E2MkJrVENuMVdJVlJXUGloZXdlMTIxM2lv?=
 =?utf-8?B?bTdvY1dJTjhURVRxZGxhak95UDZ4V0R2ck1XZ01nUFhkcVRsbktZOEo3ZG8z?=
 =?utf-8?B?REUycW5lYzJiNWFlS1Fmd2tzL1MyNnFGM255ZTdoOUNHR1NJTmtsVFRRNW1z?=
 =?utf-8?B?NVdpSHptREdCZ2xRb25PUEYzKys1RS9iZHFLUzllNGxOc3NBVVN1SVU3MWl5?=
 =?utf-8?B?SWZUaGFKNjN1ZkhhOURMaFFrRmtDRU1EN2NuYjRLelhuRWgrRDIyMVdzTGlM?=
 =?utf-8?B?MXcxbU5ZZXB1NTZUeWxSUDl1bDBubEV0QTZNMkt3RWl6NDNJdlJlMWR3TlVp?=
 =?utf-8?B?TGlpdWVjRHdJTGtlYmQ5aStmNzIxYjVYZ2JLbElkQUpYQ1lHeDcwUXhCcDdq?=
 =?utf-8?B?Q1FjdGUwbkhWczllR2NpQ2laclFya3JxSnM4OWVmcUprZm5BR3BEbVdiWDZF?=
 =?utf-8?B?OTRzbUYzSUhFclJoOWdodjRNdEYzNnFHTlQ5RHNlLzBmK0Z6Y1F0RHVHdU1s?=
 =?utf-8?B?UWxoWjRSN1dydUVRdWttd0IvWVQ2N2tjVUNqV1lPNnZ1S0VQLzRKV3FsVnk0?=
 =?utf-8?B?b3dwSFV4OEVyTUlRUFJhclNLL1J3NytnTkpmemxQR2xxMWZjekUzS3FiUUZH?=
 =?utf-8?B?dkN6a3FKRFVTTTdyNDdQYlZybDBwVjlHUnYxMWFpM0VqSmZMd0t0SUxEdndO?=
 =?utf-8?B?anVlNG13VUJDT05wWnc2VEpDUnE0QzFWYUQ2VW01RzhNdEYrVHo3RFJ4SEF4?=
 =?utf-8?B?RmI2UFJpSVY2YUI1Q0xXVkcwMnMybkJzbVo0SUFDbHFGcG04VlV4ZjhVZ0F4?=
 =?utf-8?B?Vnd2WWppTXduRDBWSjNBVEtNM1JJTnFMQm9oVk80ZkVhanhGSTVSdGRPb1Fh?=
 =?utf-8?B?WVk3Z2xBbnhkMGkwWGYyMko2QnFaYUxyTlpWTGZST1h5a3l3MmE3cmFZL2tr?=
 =?utf-8?B?T3dqNG5WOTV5UlFKalNXKzUvYW1rc2ZOdGR5VTNIZ1hsQzJ5bjEzekRsRzFJ?=
 =?utf-8?B?ZC9ldXBBZ1RUcy9HS0ZtYWVnY05Ib0w1RVdYMEJ2M2dHeG5JdHBOSlkxdWN4?=
 =?utf-8?B?c0NmbldyZlpJdXBuMUlndnVValJ6Q09XcWFId2ZVZ2g4QVJRWWp5eFpCWWJx?=
 =?utf-8?B?VHRjdjdDeGZiTkJ1bGI4bDZEaXhxRTNmKzVnRmwzK0hTc2RNVHdMRXF2VUwr?=
 =?utf-8?B?aVo0eG9NL3JIR0pTMjJ0QWFwSloxRlUvRjQzNTNDeDh0SDV2TVgramk2dkpC?=
 =?utf-8?B?NDFwc2xnVHBQbGw5QTR3VXRQY29VWlF6OXhnKzBQVS9tU1NUTEVjL1FBVXVN?=
 =?utf-8?B?ek40bDNQSllzS01Jcy84N3hKS0ZIVDQ4YzgyRWhHY2kwREZ4blFFZnRNSld6?=
 =?utf-8?B?SDF5SUhGMzQ1MGZhNXNISlJPa1dWWkZZUVMrdkx1R3A2ZjAwRUN0blpzYVFZ?=
 =?utf-8?B?cDQ4MHFIbmYrRlp6bVd6bk1VWGxGVlVBbUp5cVB4MjRSZW1FVnFmNFNYUkIx?=
 =?utf-8?B?d3dpQlkxK3BFZS9Mc0w5SGVyVjNXRHIvc0dBenkvN3RRcGU2UnZ4MS92am9n?=
 =?utf-8?B?Zk9aUzdKc3JLMytxeXNPS0ZKQ3NRR0w0K2pUeHRYeGM0VlMzdVlJYXRRR2Vw?=
 =?utf-8?B?MWw4TWVla0gzd1UrbHN3ckdwYkFlY0dYNEx1MlpWbEVUODBDK09sK3h0MVRR?=
 =?utf-8?B?YUYxR0g2VFdNWU92Z2lqL3RiN1BiTzVudmE3UFRhOFNDbGRLSTZpNThReU9K?=
 =?utf-8?B?cWttMmtlRnRDWUk2SlhFQVdlaTVzM1U5KzRHWlNhb25yTEtBLzJ4cnI0am1q?=
 =?utf-8?B?ZW1YSkNzUjFFQkszVTFydnZEYTV6aldzdTZBVHpGUnRRd0g2aXNTOUpqNGN1?=
 =?utf-8?B?THQzSzFWL3V3TXQxbS8vdjVQVEFQZFlZcUwrclNtRlZIM1M0b2hXN0FCS2lE?=
 =?utf-8?B?ZVovOTNwOVBDVENWWTl2bE1YRkttZVprbzBleHVVMjk4UjFYVVBXOWNMLzdl?=
 =?utf-8?B?S0RvRGhaTUxaWmQxVnl5RW4zYVBKVWdXbFo5cExSNkhFTXAwYjlkNXBvazBH?=
 =?utf-8?B?elVTV2s1YXJ1UUtGV295TkZYY2RZa0RDUHI2T3hSdFp0d3ArVVp1a0RySWpp?=
 =?utf-8?B?ek0weVp4RmdIZnEzejVIa0VPbUtCWGViV3Q3S1JaaWpRYnVGRE1XMWlsTGxz?=
 =?utf-8?B?Z3ZmSnI5dFVLNzBDSFhhU2RERjhpNEo1ckFxVnE4M0VhT3hwNWsrbTJNdDM0?=
 =?utf-8?B?ODdLeUlUaFRsWmIwd1dZV3hhSkttR3MrNWF5dlVTRVc1d1dscVd5dWRZOUda?=
 =?utf-8?B?K2RESFZvOWo4SENZUi9ITTdTZ3doSWp1bUZnbVBSdDZaZ3VEeUNpQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f528f0a-d014-4f1f-259e-08df603905d2
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:36:53.7833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xXIjUpab3yePLeUhv8Vg8fNroG1Du5qywG03QOLK54LnqUaKYGRqGfT5SvzeiBLpT3cBMR3RH1iIbBBcyK+5w1Iw3eqjA9skWloiySk4SPc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR03MB8051
X-purgate-ID: tlsNG-4011c0/1797950218-536D6CFC-4B7FD4EB/0/0
X-purgate-type: clean
X-purgate-size: 356
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/12/2026 2:35 pm, Jan Beulich wrote:
> While we "emulate" them as NOPs, check availability nevertheless.
>
> Fixes: 4c5eeec98349 ("Begin integrating new instruction decoder and emulator")
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> Signed-off-by: Jan Beulich <jan@xenproject.org>

Reviewed-by: Andrew Cooper <andrew.cooper3@citrix.com>

