Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DF2606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=HHY0QN9P
Received: from list by lists.xenproject.org with outflank-mailman.1514034.1705377 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQQM-0006RV-20; Fri, 04 Dec 2026 10:21:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514034.1705377; Fri, 04 Dec 2026 10:21:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZQQL-0006RO-VV; Fri, 04 Dec 2026 10:21:53 +0000
Received: by outflank-mailman (input) for mailman id 1514034;
 Fri, 04 Dec 2026 10:21:53 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xZQQK-0006OF-Ut
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 10:21:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZQQK-00Exuf-Ab
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 11:21:52 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b129429-bab6-0a2a0a5309dd-0a2a4504bc36-44
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:21:52 +0100
Received: from [40.93.195.25]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b12943e-b57f-0a2a45040019-285dc3198768-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 11:21:52 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by PH0PR03MB998674.namprd03.prod.outlook.com (2603:10b6:510:11b::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 10:21:48 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:21:48 +0000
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
 b=n14kLsGFC+9rqshKN/5hwRvdCeWqJ2+BwPYUyoshL4/7itdAfrBrItcRu269p3kui3pwhVLJ8jzD9w6feep5ifOJRwL7K7uXH3AhkMR+kAWzGk5zOUmN81j3B57B8F170JMmNt01DQ9dbfUGaiQ+8GBaSiTnqZ/aUQg2HQu9oK1wRaq2B2XixC3xq4oMcXccJnl3I2G7G0qfS+VibwARq5wHPyOBpgtOCmL/DN91yBim8SD1Vn1udPhZXl5k9UxUqiwJMhYeIR25AHuf7eZl9WSBv3d0EIYptFlTXsJLakL+Srsxe+lR3mlEvNkgSQZDMgubEd2Z6bIimsEsh3RJ8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QWja5R+PAvgafe4feMvXxLmqPoWpjyK6v0YxjNv3iMI=;
 b=aBXXws72YPND+S7tFXKCOFHCGc1Ptp+7bc80AbE5pkuSZho/lHqTfRbShEj6wyUqX6n6pHBvJpj1xDwsgDFecT3O32uTrrOh81UU0YmC4NccNjukiz+X2wE3bhBKAnTBR5jgQ8GGuMrjn9lxIrM8lKqIPlFiV6FzF8l1MhxL+rpBuxpgEfRZrYT0+sRcauFqbsAqqIo82Rtgvx4+nW9yH9bknkKQp4EC2ZsNOR8Zpb30aH9pUljelCsADsNU55r1rQdDYxHEyo877wnjEIE9c/xs+oS6n52nLz00PYF2+2R5ZWl5dpskG3KYCB0t8+FGDtRRg3+5pRf8Ph6r7Zx29Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QWja5R+PAvgafe4feMvXxLmqPoWpjyK6v0YxjNv3iMI=;
 b=HHY0QN9PiRc6p5Z4X7oaqGnFQkTpZsb8dgPK+vuRt2QYVsrD71eVn3jD5j2KcqA4ArMyR2nbrOJaEFmw8ZHou02+6DGYJY6r6t5ZhP/efcDw6GtDcwfwHcgO9s2olqvZmCTcjT3D8obBhQBOFdCCKCyAkPlQBX2HWt7kz79wLD0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <d00954ca-e28a-4502-8aef-00098820dfda@citrix.com>
Date: Fri, 4 Dec 2026 10:21:44 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: update my email address
To: Roger Pau Monne <roger@xenproject.org>, xen-devel@lists.xenproject.org
References: <20261204100959.84694-1-roger@xenproject.org>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261204100959.84694-1-roger@xenproject.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0166.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36f::17) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|PH0PR03MB998674:EE_
X-MS-Office365-Filtering-Correlation-Id: de506f42-c45d-4c69-b89a-08df51f0677d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|18002099003|22082099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	wcwq1zBJ4OqS9c5Qx0TVwBg9DUe16Diz9MEKuFdjzmtWPgOHjYzhPGYTPtBQY1GajVtmcnXLgzvKpsXwf+Hhc/ob9ljP+mXyHWiyqIMIAdqUirCN/Vz2C93gex66nuabI7iufmfm8hJ8OO6ueZkc+PQkHWm+R/iCY/DHMrx7JcUhFFXb0V76aykfZE8jgbp4IoLhsrxnnmepYG3nAXjZoaH/Q8Zgu/dMXOKaPr7M0dchRY3W1ZJ+wKcvbHEYyE4bBGGul3EXsH2INyQQ8PncyGeCAy+qWRi0bj69BZ1XJarcDYyMb9Xin8Y7DJh+tbAhBsGMEP+PCjW2ByFuxoPttx7gh7QN4HKtlCp+YtTyIEKO9aX7YhgQw8xTtVPAfPvnm2YzrM80a6WM4gsgkJ3nf8wxtd7yQpbu7pujJicT+BLYRy8PtLSqAWEBZ8jij6NeQ77KGx04XkXOu5KvRJn064DyQVXVs13OUaWyhBCE1ByXKCKOE5JhaE98q8bnY8/YBwaZ0tq5kOE0tLCbKGnIql9LQAQHQQgVP8TS6w8GLLp87jxhkDbxooPnuBcsrOHo04XqSLTrixCvMTWKWJmO0MZe1GrXJeauPc+ZmpV9DuQp33dIXjF+7FAFcYd9uuNBrqjaJAeVzajElNBahNbyEOvVo2RBgd+dV+4GQwD88yY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N01YRnJnVTVZZUU2WDZxUGNmYVJTSS9qUTNGZ21kbk9RZGVubkJrSXRKakwx?=
 =?utf-8?B?WG1PenBPeURxNnZTUUI4VXRnTy9sU2dkUnliRERkdXkxcDJIVnpHY0lwNG5T?=
 =?utf-8?B?UTQwdzUreXZ5NTFGRzJLOElTTUpyczhVY2thcklnUE9aL1ZBVVc3WXFBakZP?=
 =?utf-8?B?czVRam9JOHBDYkpEalExck8zYVRnd09yV0VVYVlzcTVsdlErNXgvT0hqQWEw?=
 =?utf-8?B?OXVEVHJlSGpwbExlVmNCMVh0OWdjNGhaTXpOdU40bUhaZXZrK0QyVGFOLzlT?=
 =?utf-8?B?aStxWWt2cnZVVUt3eExEbU1MUWxJTlNZYkcxU3lPYW5DMlIvMmhuV2IwTk1M?=
 =?utf-8?B?ckNqMkszUGdhZHlWdjlWeDRucmZyQWdFSzMveXlnVXc5ZEE4NW9oalA4UjdB?=
 =?utf-8?B?aU15VGV0UW5FYU1kU1VxcmdLTm9uLzV6QjBWT0JyYkVEbXNQMFYxa05MWklz?=
 =?utf-8?B?eDFZTWhTS3l2QzZGUk9VY25jUm8ramR4UytEOEJWQ2cwL25tUmI2RjZobndC?=
 =?utf-8?B?UWJ5bzhyczhmZUJ0UEVBRWg4eTBBVWZ3VFVBM01YUHNrUW0yWGRJS1dFM3Vp?=
 =?utf-8?B?RlpxU0lFQXI1bXU3enJBZTZCVTdGL1lodHVtTWUrZkpjcmhTcnUwWk9mRS9q?=
 =?utf-8?B?ZnR6NmpURWdVUWNWUHU5UGVBU3Y5dWRsV0hMVUFpOHFaSTh4VzZZdHVnSHAw?=
 =?utf-8?B?Qk9UZWZKSzcwc3FHRjgvQ3dJNldiVXJOSjNmcXlJVzdYU3VON084aE42S3Nh?=
 =?utf-8?B?ek81TE8xbVZEVTdGeVpnZHluRXlsZGQ5QnFiTnh6T21GV083OGFTdXBmdUJs?=
 =?utf-8?B?ZUZsL1RVR1NPRTlzWDhMSGVzZG1zRy8yTG1VUFBIRnJlRHRYN3haZzlJdlc5?=
 =?utf-8?B?MGdjOWlyWlYzdVVOQW1hU3pkZjFDNDFXQ1NtTnFhSFk2UEVuMnRRakVaK0JJ?=
 =?utf-8?B?YlUzTThPeGxqVjM3aEJ5NDlpWi81K0pkR3VJYml4NzhwU09wT2lGb2VIMktZ?=
 =?utf-8?B?bk5hVnA1bWhCazlKQ2t3TWRDUHVXSXErUGdNOXg1RUdHUjMzRXU1TzllTnRh?=
 =?utf-8?B?RnB2WEtXWmJjWlpDRXVubFJQZXQyN09XZTUzRFVXc3ZYNGZELytleWFFSHhK?=
 =?utf-8?B?Z0xFYnFXUlZaZXlqclB5T2U2ZVhJYzhwZ2lpVTg1S1Y2a2M4SytBU1BIN1dU?=
 =?utf-8?B?MnE0ck12a2twOXBWaDQ4U1plQnRiRHVDRXZRSU1QSVYvMzlhV3l4U3VZdFJp?=
 =?utf-8?B?UnU2K0ZXUjhqWnJKVHhtRGNYQjJyUUNSWjdKSnRGV1FyV0hReDY5L3pPYndJ?=
 =?utf-8?B?dVdnbXA1bHlYcVZxQURkYWFrUExTZk5wMytUcnoyaW5UbFBLak4xcndrZWNC?=
 =?utf-8?B?R0crN3loTzV6WHZUSk9VMmZjYWh0bmNBaEE2MDZNeTF4QW5Uc3hOc2pzTlVF?=
 =?utf-8?B?VWRQeHczR2xhTTdUMEcrdzhQa3NoY2VDMzhnZlVYYmJGNjdjYTdGUk9KK3Y2?=
 =?utf-8?B?SmhmQzRkM3gzWU5pYWtBcG94TGcwRDFCSk5GRU9HT0YvOGY3dFAwZE9GL012?=
 =?utf-8?B?aEJja0hyZENHOGRTenVpMVZxWWQrL3FBdkhHMFZ1di9FM1NPNmxBNks5MnlW?=
 =?utf-8?B?VFBCZUZXeWF0czFzNnlkYVBoSER3RlNOTWkxTzdwME1idmRSdGY2dGpVLzZX?=
 =?utf-8?B?Zm82QjJvL2pWZC83UXVhZ05qTUZEM3NncjRzSTZqdVpFVkNjQzRYNUM1WElX?=
 =?utf-8?B?ajd6eTE2L0RKMjBQUk9VdVJ5bXNRT21WNGs1VGRMMWtBTUlHWVFKdGVxeXo5?=
 =?utf-8?B?TVNlSUVFUUxFNWVxbEUxNzYwUFlqYjVDbHROZWVQWWViUUJVL3V3SXNGeUg4?=
 =?utf-8?B?OXZGZHN2S2JNMWRvcXY5MkNFYndVeG1LamZmbExQVE94Rys0dTVhRjBRNmFs?=
 =?utf-8?B?NW5DbnBaMEZmSHpuTlJKc3lwK3RneTcwcHE2UFZaYnhJRUJiNEdSTDk2WGdK?=
 =?utf-8?B?MjVIQVBNUDJOTEs4bmFTWHdFTnZEckdja0h6cFVZQk9Vc3dYc1dDMzlOdUYw?=
 =?utf-8?B?RDh2U2VmWXRaWlZ1NzgrbktxSVp6Q2FoOHdBOUE2T0UyYzJUU1BXT2t3dzdD?=
 =?utf-8?B?NkxBbXZPNnZXeVptNitrY2IyT1c4MHRVZWh3RWlJaVcxYytTWjJVZmtyb2NR?=
 =?utf-8?B?UjBFRVJmRDFtcHpxaEtXZFNKeHFkaXZ0OGIyTDNMNlNNTVkzSFMrajFWU1VV?=
 =?utf-8?B?L1g5TTNlUHZRMnhEaElmZm1IRC9Ibmx1bDVUdDd6VGRxWVNZdmhBSWU1TVcy?=
 =?utf-8?B?N2M0OVBadjJIZkt4bGRESHBLZ0Z1c2wxYUpCYW5Cbk5QdFdBVEs0VGx6dXg4?=
 =?utf-8?Q?DFgWtx/HrrxVio6U=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de506f42-c45d-4c69-b89a-08df51f0677d
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:21:48.1836
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hGCafATjhmAqgHftOkO56GFHRgDufr8FS90O4TNrXdPFgpLfinSXF5M664eSYXlOz4Baq/QZEB20LFQoEnxJ0Wh9Z96VQNov+rD38tienQc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB998674
X-purgate-ID: tlsNG-ebf023/1796379712-516D2B50-2147958D/0/0
X-purgate-type: clean
X-purgate-size: 161
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04/12/2026 10:09 am, Roger Pau Monne wrote:
> Signed-off-by: Roger Pau Monné <roger@xenproject.org>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

