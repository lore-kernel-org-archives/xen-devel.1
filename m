Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0CA606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=SESbBHUD
Received: from list by lists.xenproject.org with outflank-mailman.1518560.1707298 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xax2a-0003Qs-Pj; Tue, 08 Dec 2026 15:23:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518560.1707298; Tue, 08 Dec 2026 15:23:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xax2a-0003Ql-M6; Tue, 08 Dec 2026 15:23:40 +0000
Received: by outflank-mailman (input) for mailman id 1518560;
 Tue, 08 Dec 2026 15:23:39 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xax2Z-0003Qf-C2
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:23:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xax2Y-00E6EI-Oo
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:23:38 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1820f4-e002-0a2a0a5209dd-0a2a4508aa0e-30
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:23:38 +0100
Received: from [40.93.201.5]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1820f8-f659-0a2a45080019-285dc905d1e1-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:23:38 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SACPR03MB356437.namprd03.prod.outlook.com (2603:10b6:806:541::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:23:34 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:23:34 +0000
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
 b=ikIKV54y05M/dy/f0IUxo7mbYjDnVBWs4758pAN0svhD5C/NrS5mnd0tEy78migNrQ0jHvypML9JgZJDZNshrWEjBBRDrz3NhUzJ9oPWlpzgK074bdN3ZvZgK9xct14qTx9qS2GTQb/XGgRHODQyB1a8DdIe9LjufzqZGQvCC+fCRVFKCYbKWrYOG3lWf+xM+2qBpW11RC1GzrZS2QUjcVx/l96gfkjAOJtFcYJTayuxUWw2qEDNPT1X3+KoRDh7cmvl0aFSHJ7WxfLIT/uH6jyjv79KkWIYUeFJoqL1qI/+kGJRiPGnDmkasvRQ8KlEyCdQyM38g6JWKeAzuPvJVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sDvRwZJcK5hBGmfFMoZQYz+Px/TRFebX7h7zBM/NB9k=;
 b=iy2s+aZfIzSHPqgot5qOhZQG7ypn5FzDjlVFGV5wX2iynwVv3uH8Y5lwJhxzEj2d7oojs22hh6gace+kkOgH8hebHObzBh+X5doniSU9ZZFLeG2SSIHY6oYfv8kKTO2APyMBtRyrFuDmjxXJg14TYNPQAEvf94PFfeoUsQrAF2x5FR+XgSxyxUbONTFhQx58Hycv92zsRamVIo3qNsGoluV5v3SK7Qjpm+oB/57JY9a8xesydTRz2ydnNfpIL73Ptv0fPKNHwt473gVYdlA1kovEbqsF4bxfcQCrOSnJFYxCOBZU+easEb/K0NZaHVdu1UU6rU02ySsQAvVdFnMfEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sDvRwZJcK5hBGmfFMoZQYz+Px/TRFebX7h7zBM/NB9k=;
 b=SESbBHUDN14z33abqlJZSU1MvCvWlgbbjfjY8/ePUv2OjoO+5Lwo0CCwnZxFCkT+O8tcz4qNn4yjLOYNY6JQRsIAW01mLM1n0c7dj+4lao3PwPO2O6cHRnAI2Jlp3laeQCx2LH86VIskkXAN49odEcSbddi8UOwT05wOWIYZO+4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <56518d74-9302-42d9-aeff-a556b6a4d138@citrix.com>
Date: Tue, 8 Dec 2026 15:23:30 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Marcus Granado <marcus.granado@citrix.com>, xen-devel@lists.xenproject.org,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Frediano Ziglio <freddy77@gmail.com>,
 =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>, Teddy Astie <teddy.astie@vates.tech>,
 Jan Beulich <jbeulich@suse.com>
Subject: Re: [PATCH v2 1/9] tools/libs/guest: reject non-zero reserved fields
 in PAGE_DATA
To: Anthony PERARD <anthony.perard@vates.tech>
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-2-marcus.granado@citrix.com>
 <1796740733.8631fc262581453bbf619ec5b2062170.1a25617d917000ad91@vates.tech>
 <a2fb69da-0b8f-44cf-a9ab-1d5a2d03d56c@citrix.com>
 <1796743164.8631fc262581453bbf619ec5b2062170.1a2563cf342000ad91@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1796743164.8631fc262581453bbf619ec5b2062170.1a2563cf342000ad91@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0003.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2d3::17) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SACPR03MB356437:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c7a2bd1-7a71-48a9-9cb9-08df553f399a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021123027099003|261021135927099003|261021121427099003|3023799007|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|261022115727099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	47mzk92jfKwQEcVhmzDOhzMNe64Nxl2b4spoamP6FyHlDyXM0hvVAakVGF7WCwhpoNRrSw75QecnfJaNYNV90D8b5fvU8GB9pBLpeRd70T6h5Ie0QXsidI6jIZoUpMpYAVk1A+qYKQZ+LnCixBspJYhyojlOuQOBL5HvfvS9ecVkYN7XTGRe0ra79JeTuafa7qBhWCLB9bnDlMu2Pt3aDyX1nDd/2Y8u0LDxKG9m2su3iloV9lyfoG7AZLpNLoSaBNB5PJr0zCnuNMwPB1CmRIJm7+bo7EZDCWjnKylPM+Fv3oSmvIDHANnFBR9aeCNzWAdLmmVFvcaFq/UbI9qjz3zWtd+PLS+hNL6swMi3ZipCF9QjZQvJpQocP7ite3RFXywXHBZP0kyq6xDRgYJmYuP2A5q4vr0o1FcaFnJ8obEk/2z/sRR9G2ObmWO74kr7fMgq9K4/q6Nh961OfzJCZhA1x0E0xGOutXNSNeoH+d1CzygxkYb5dTJWhzSqJulZXh3k5Zaiqh21wr4u2ZBJ5Y9PzYyRqfbWb4I/F83JP1YoRnYrgsvNGK3JwNAeXYDmMJXoiPh7MQkCgg1ENK6N3Lp6GtgQjXL3tjWFSpXMCLCKaOMhpUzNjBOps2dr8063crqFqtInednAH6XZtAqwtuco/D0bg5VuqJV4suFcEfA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021123027099003)(261021135927099003)(261021121427099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261022115727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S0pncU4yeGl2RC9wTUEyTmZCUk1wMXRVbm9mZmFmL1MyN2lEdS9naFEvQ1Zh?=
 =?utf-8?B?UjYxemE0aW9oWk0vSmFFU2hyN2dnUGh5SEZDa0JoL1VsU3ZXRU9DdVQxMW85?=
 =?utf-8?B?NHJlSXZxbWVNY0szditqdDVhWVlrU0hlT2o4QWwvTjhvS0xtblJMeUJlT3No?=
 =?utf-8?B?RFZkdlJpQkFtdWtZZzArOW8vOGdzZmlCSDlYb1J6dzJHYkQ3b0V1a0hsMUdr?=
 =?utf-8?B?T0gzME4wbE5mSDkycGdwZkNxMjNZSVZWZ1R5TXl4T0kxVVA4YzBJNVdiYnpY?=
 =?utf-8?B?bU5UN3lzR2IzNFlNbGU3bDAxamZxK3ZLcGovTUVQZklDQnFObU1iTFhaTzY3?=
 =?utf-8?B?VW5GWnNKL095NHB1T2VQS290cjNXNFd4VitYWkZBREh3RTBPSkdDK0FVb1Vp?=
 =?utf-8?B?YUxaQjRnaTFZR25tYTZjcFgza1RXY1pQQXJiZ3hoSFlsSWIzM0t1aGRtQjY3?=
 =?utf-8?B?NHVjWG9USW54ZDF4R1BjQkNYYkNXTmtpdm9XUm1pY2tEVG1BbkJGMmhBU2Z4?=
 =?utf-8?B?dkQxWDNacFZIOUFZWkh6djBVQVFnakx5TytQdTluTXNlUjVYT3d1VytxRThs?=
 =?utf-8?B?cG9Wa2Vlb2VrdmVHOVdtTmhvUStxWWhmM2JteUF1TUM5OHlTYU9OKytMc0ZI?=
 =?utf-8?B?M3orVVk3QkVGbTM0VFg4VU4vNFFWVXMzc2JITUp6bkpJdWFKUzRyQ2kyb2F4?=
 =?utf-8?B?cE5TMnNxMlo3YUpNNGhTNVFFQ0V5NmVrbVZzSzQ3WTh1YURaOXJNTFNxdXRi?=
 =?utf-8?B?M09jM1dhQTFVakFQUDJrR2VYNmF4Y1hzVDJXSEdBc2VlVERzdHErN1J1R3kr?=
 =?utf-8?B?SGVtUnhNeXdpRk11QzlNdHRmaXdzZ2VidlZpdEdPTlZVOHpGb3pzNHdGekFa?=
 =?utf-8?B?aXdEeDhyT2ZiUnd4Y3VMVnNlbzZjNW50ckVOUjFOSzN1cUUvM05VWWhKcmRy?=
 =?utf-8?B?L1l1WlRJYzVYaWxBR0RleHJIOXZoVWlRRTV3Q0l1dDVoZ2s5MGVMSDl0WXYv?=
 =?utf-8?B?UTJQWGxUaDJ2dHdBckdaMllGVXcrQW5TV01PdUp1VkFLUWNLRkhvVEo4L3hU?=
 =?utf-8?B?dStiR25WbkNUWHBWQVlhTDZCVVE2dXVjcHhXc3ZmWDhaME1rcVgvYVJPMWNo?=
 =?utf-8?B?OG1Wb2JhU3ZnZCtHZ0dZSDB4ekhUTlVyK0ZvVW4rSTJSNzdZT0E2aFRpRVRu?=
 =?utf-8?B?SmxEU1Z4N1lhS3R5WEpmMkRXS0dPOWNaQXN3eGpIWkRwemorcS96MzB5d0dh?=
 =?utf-8?B?Y0gvWTg0bnFCZ2Q5YktBZllRZHpMcDdiSU04aFZwSGliVkExZThsY2toUFJO?=
 =?utf-8?B?Q05VTWt5K1Qza3cwd1VGSisxY2YvV2pINDdOcHZReEtBcUw0VEpWSG5zM1BQ?=
 =?utf-8?B?dmluM0RBa0hFY3dlVVNnNU9ISGgxbHM1dXUvemMvRFJ3SnhxMFFSR25vL25F?=
 =?utf-8?B?MVphZ1ZFck5RZU8vVC94WHFmT0ZvNFBzRlNkcjZiZXJmc2F6bkdtTVpNb3lJ?=
 =?utf-8?B?aXR5UkhnNmk5ZVdvOGpsYVM4TmM0bDF0T0hTb1JYRzdabDNtY0crWHllN0p2?=
 =?utf-8?B?aVllVDBrbnFGMnBLLzhRSWVBWlFhaXN6SkxSNy9nV3FxeEI4Q1BzZmxOaGRl?=
 =?utf-8?B?QTZtaThqb0pOU09HNGJzZ1hzMDNLTTZTOXdMeXV3RzQ0eDhDMDI4OEh1Z1ZQ?=
 =?utf-8?B?c2krWWQvNDlYcUlpN2w2ai9nR0RDTGVKeE9BaUJVcFFGdkdENGZzTWxTM3RW?=
 =?utf-8?B?TXltMnI3dFh1dnhJRi81ME5FSDNxRzZKQ3c4OVMvTjd2V3VyVlluTEFqYnJw?=
 =?utf-8?B?STJxbVpTVUJkWkVKaFV0V21EcW5oa0g1QkxxR0hsMnd6OU5uRHQvdHJOcTBk?=
 =?utf-8?B?bFN1ald5MEhua2tLZVF6Mzk2SFIycFFyV3ZWYTRnbHREZlZ2L29wYXB0MHR1?=
 =?utf-8?B?QzJxaVl4R2Y5dllBMVppeWFlZXVkU1dKN3JaS25WTzYwZTh3ZGJmbjhTMS9O?=
 =?utf-8?B?V3Z2Ky9oQ2FiVFRoU1FpbUJURGsrRjhLaVdFWnZVdFZpbDBuWUFkck1qUnZp?=
 =?utf-8?B?K3Bwai9scVBmUEZubVd0UUNuQ05xKzFBZnJXM3I2d3dLU1ZxWEc1RXFXbUlp?=
 =?utf-8?B?ZWxFMmdDNlJBbit2ZENBT1ZUc3FRUVhGV0s5L0VtTUFEUnVxb05leHJiUmpK?=
 =?utf-8?B?am03b3kvZERxdUhYM1o1NXdJYUJUN21WZEpOWXU0NHhPcEVRN0I4cUp3S2RY?=
 =?utf-8?B?Y0M0N01qYmtLM2NaTTQrZ1dVYytXUDF6ajVEei9sem1oc1dBQk04dm1iVTNm?=
 =?utf-8?B?VWFDWStwSnBzMGl2eklNdzliQXJVNzZHMkxJVmFhNHhSQ1FsWXFIVi84SW56?=
 =?utf-8?Q?x/PS4YpRdHBCH/7k=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c7a2bd1-7a71-48a9-9cb9-08df553f399a
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:23:34.8632
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0d6H1PQu0GaP/Bmut8OgAy7r+sIKqTe9+fMM24bqFVFzVFq2NPiptsEofi8GydOAWQ0abY64ll9teLhV3lO7Bjf6J9Ci6LItx+eiN099UUU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR03MB356437
X-purgate-ID: tlsNG-c1860d/1796743418-D674387B-C19E009C/0/0
X-purgate-type: clean
X-purgate-size: 4088
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 3:19 pm, Anthony PERARD wrote:
> On Tue, Dec 08, 2026 at 02:49:37PM +0000, Andrew Cooper wrote:
>> On 08/12/2026 2:38 pm, Anthony PERARD wrote:
>>> On Tue, Oct 20, 2026 at 09:02:29PM +0100, Marcus Granado wrote:
>>>> A PAGE_DATA record has two reserved fields: the 32-bit field after
>>>> count, and bits 59-52 of each pfn entry.  libxenguest ignores both on
>>>> restore, as the specification's general rule for reserved fields
>>>> requires, while the Python stream validator
>>>> (tools/python/xen/migration/libxc.py) rejects both.
>>>>
>>>> A receiver which ignores either field can silently misread a record
>>>> which uses it to change how the record's contents are organised.
>>>>
>>>> Reject a PAGE_DATA record with either field non-zero.  Qualify the
>>>> specification's general rule so that a record can override it, require
>>>> rejection of both reserved fields, and bump the specification's
>>>> revision.
>>>>
>>>> This deliberately tightens restore.  Every libxenguest since Xen 4.6,
>>>> and convert-legacy-stream, writes both fields as zero, so no stream
>>>> they produce is rejected.
>>>>
>>>> Backport: 4.17+
>>>> Reported-by: Teddy Astie <teddy.astie@vates.tech>
>>>> Assisted-by: Claude:claude-opus-5-5
>>>> Signed-off-by: Marcus Granado <marcus.granado@citrix.com>
>>>>
>>>> diff --git a/docs/specs/libxc-migration-stream.pandoc b/docs/specs/libxc-migration-stream.pandoc
>>>> index 1319ce1f1e..b1c81b5d68 100644
>>>> --- a/docs/specs/libxc-migration-stream.pandoc
>>>> +++ b/docs/specs/libxc-migration-stream.pandoc
>>>> @@ -76,7 +76,8 @@ All the fields within the headers and records have a fixed width.
>>>>  Fields are always aligned to their size.
>>>>  
>>>>  Padding and reserved fields are set to zero on save and must be
>>>> -ignored during restore.
>>>> +ignored during restore, unless the record containing them says
>>>> +otherwise.
>>>>  
>>>>  Integer (numeric) fields in the image header are always in big-endian
>>>>  byte order.
>>>> @@ -298,12 +299,16 @@ Field       Description
>>>>  ----------- --------------------------------------------------------
>>>>  count       Number of pages described in this record.
>>>>  
>>>> +(reserved)  Set to zero on save.  A restoring side must reject a
>>>> +            record with this field non-zero.
>>>> +
>>>>  pfn         An array of count PFNs and their types.
>>>>  
>>>>              Bit 63-60: XEN_DOMCTL_PFINFO_* type (from
>>>>              `public/domctl.h` but shifted by 32 bits)
>>>>  
>>>> -            Bit 59-52: Reserved.
>>>> +            Bit 59-52: Reserved.  Set to zero on save.  A restoring
>>>> +            side must reject a record with any of these bits set.
>>> I don't think it's safe enough to change the meaning of a field in a
>>> record like that. It's not going to prevent restoring a image in a
>>> previous version that didn't know that these bits now have a meaning and
>>> should be checked.
>> This was my suggestion.
>>
>> Yes, technically, it's not a "safe" change, but all known producers and
>> consumers of this protocol are in the Xen tree.  Even if they're not, a
>> producer would expect to write zero.
>>
>> It was an error (predating my work on upstreaming this, in fact) to have
>> these fields as unchecked.  Especially as this field was intentionally
>> earmarked for compression type in the first place (yes, the compression
>> plans go that far back).
>>
>> We could take on yet more technical debt to work around a bad spec, or
>> we could accept that it's a hypothetical corner case and do the easier fix.
> I guess we can expect current consumer that don't know about this spec
> update to choke when trying to handle the record with the new format, at
> least when checking the size of the record.
>
> Acked-by: Anthony PERARD <anthony.perard@vates.tech>

There are further changes necessary to this patch.  The verify-stream-v2
python script for starters.

And as you pointed out, the wording in the document could do with improving.

~Andrew

