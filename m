Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EA7606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dhmLZnUm
Received: from list by lists.xenproject.org with outflank-mailman.1530567.1713209 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdB72-0006yy-3S; Mon, 14 Dec 2026 18:49:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530567.1713209; Mon, 14 Dec 2026 18:49:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdB72-0006yq-02; Mon, 14 Dec 2026 18:49:28 +0000
Received: by outflank-mailman (input) for mailman id 1530567;
 Mon, 14 Dec 2026 18:49:26 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>) id 1xdB70-0006xx-2M
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:49:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdB6z-000nbx-FO
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 19:49:25 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>)
 id 6b203a15-8faa-0a2a0a5109dd-0a2a4503e59a-48
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 19:49:25 +0100
Received: from [52.101.53.51]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Alejandro.GarciaVallejo@amd.com>)
 id 6b203a33-fae8-0a2a45030019-346535333c67-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 19:49:24 +0100
Received: from BY5PR12MB4999.namprd12.prod.outlook.com (2603:10b6:a03:1da::13)
 by CH3PR12MB504971.namprd12.prod.outlook.com (2603:10b6:610:34a::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 18:49:22 +0000
Received: from BY5PR12MB4999.namprd12.prod.outlook.com
 ([fe80::a890:d230:e0a8:6740]) by BY5PR12MB4999.namprd12.prod.outlook.com
 ([fe80::a890:d230:e0a8:6740%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 18:49:21 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t+YFOqhSqmVvYafbo+16pWMaVwHJ9PRggduBGmZFyPv8YK2OiwtQBt5RGwKvkqdTAxhFoEqpftoDLYL15s8KU5bLeZgU8vuvtpKomxUwjZGVenGFKDI0+E0G6TTsgIGVUnJ0BhUBv3ApgroAeZeXbGn5ZYY0eA4Jn1q6zoOvIxjh12BriheeIxH8SIfL7ND8xK6OMpC6gpmYZAvrHrdLSb853bm9Yy6uE3mdyUDCNja7DDWIuLFwP/aPjfWraZlKL7rjtP9+wV1uTm6BErkfKZYAGgA1BEGabp6JIDwM84qfU4eS0nycx1g8Z2RE0kWWlAPlujs3V/XuaEE/KUfMAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dINNMTZEBjHG69abfjuiopjCgx4M/n0YxCbG5kXLDRo=;
 b=ixANV/11zZxagxetMmJMPowlZROeBwdAGAgeXBVb7FRdVS87sakzWMlUapTrc5MMcX4h09GU6dgV90VA0NJHSygCaznb8dUw25zSIUwYRP9QDNK1IL6XFS/zEYClOFMRekY550VGS4SVjj0cz9rtKH+7Mf6BeFJnGHdExzkl/iHjx4Z0csaEK8Wv9N5Ka5xK3CvGS09i5Yo9WiNHJ7Pq/JuXwtlcTBmY8yUMfk/Hv/XCaLASiFOz6F3Vd7rzf5AHwf2zY5dYOIhw9mtF42IbXJ5w9SjNA6/EsEZ+7gHt5WWC0m/elY0jUxAeKHqc09tsanQzTBdU7WsSt2H1PwrqVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dINNMTZEBjHG69abfjuiopjCgx4M/n0YxCbG5kXLDRo=;
 b=dhmLZnUmWkpthusN2bWoDzeZh8VwTGAu4qUHRpTWONRWjTu8A6CY9v3676ZYAFvgZcj0hFU2SLpFVN5yJbk5FbelDUZRJIHijiQT86qh0P7DxvTr4yoA3jj9cQ7zUmsK37qPexHWB07o7q/vr1C8qqSsRrZ30P3AQ3YZ6gKXleI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 19:49:18 +0100
Message-Id: <DNKOIM03AI6O.33HXRXCY8TX9X@amd.com>
Cc: "Andrew Cooper" <andrew.cooper3@citrix.com>, "Anthony PERARD"
 <anthony.perard@vates.tech>, "Michal Orzel" <michal.orzel@amd.com>, "Jan
 Beulich" <jbeulich@suse.com>, "Julien Grall" <julien@xen.org>,
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>, "Stefano
 Stabellini" <sstabellini@kernel.org>
Subject: Re: [PATCH] gnttab: Ensure page refs are kept while holding pins in
From: "Alejandro Vallejo" <alejandro.garciavallejo@amd.com>
To: "Alejandro Vallejo" <alejandro.garciavallejo@amd.com>,
 <xen-devel@lists.xenproject.org>
X-Mailer: aerc 0.17.0
References: <20261214184057.237871-1-alejandro.garciavallejo@amd.com>
In-Reply-To: <20261214184057.237871-1-alejandro.garciavallejo@amd.com>
X-ClientProxiedBy: MA3P292CA0039.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::8) To BY5PR12MB4999.namprd12.prod.outlook.com
 (2603:10b6:a03:1da::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY5PR12MB4999:EE_|CH3PR12MB504971:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b3d6676-b99c-4e3f-fa33-08df5a12f75f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|22082099003|18002099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ft7EppvQk4gkBiRzwvtMJLC7fKRpcWli/5OmPMgPjgE8RugE4ZEOQ9LSvljCCtj4KL0PY62yz8AGQxMy7lvHFoawjdr/6hAlJG2CUuSi3CQ3EHG3LUvSPhCLm8L+x4REDhrKK4Tg+altn7uauL8Z4hb2ejAhYI3YKIA9fKYQjyRQas4bxxDUlORpXaEKJWF7qao/ilVIjCoLVVCN0L9GhQsVCMDNWofWXYf4YKk+qS8x2MjdysNiwvfF7c3C6EN3pE9EUXh9F3MNJfD91H2YycyEYh4A8vRGdkVhVsd570bF/NGvT8wiQlbQkR6zd8WNSRENJRH2oEbp1HDrTN0Yp+/egxvr06Jf3V9yvwyFJTl8MrlVOhsZ826iKRavHASN8gLoS79fgaxeG5kMVl8chUQxLqISSuNTFraVTc1CLE/+tTIZwXZjRUaBUb+D1wELj8zdSunh3icxkQfXVeMUNZltCYJPXWj/dz2lpTvEsM6nXTVoJUztZ41UeT3le+B4HYZC3HiD8Fn1meHqL5e6l3H6XyPHNRoTkMi94ET1l4DozDEk/S+eS4Jdty30CFm9FTv2sx4TFDq0hi+8pqOWyUTFd1UEf0L6QWCTVYHi7+xkKcO9RR8U2ektGYWGH97YkJN1jDSb/wGRsjmw+q++8cb+LiGAlX7gmP/NEFsbJFg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY5PR12MB4999.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SEJLVnFnWHc1UTRrYlRYZDllVms2aEpCSGpRK3ZMV3FzV2FtUXUwdVJIYTRG?=
 =?utf-8?B?SzRDZkc1bGsrMVBOdHpWTW1QdzFmQ3UzRkZpeUZmUDhnQnZJZUdwZ0ZCZEFa?=
 =?utf-8?B?Tm85bllFM2k3eWFJU0NQUFNTYW1mVHF0em1hRFpVbXA2V2JBY0dPYXFyUmw5?=
 =?utf-8?B?M0xWb3BiWnJxZHZEdDRMSVRDeUZZU081cXJlbUtmM1o0RS9LckV5bXpsRVFT?=
 =?utf-8?B?T2pzZTBaVi9aVnluV2RZSGx3MkJ5dVRJaXJKQjRKcEFDUEFXWm53VnUzMXli?=
 =?utf-8?B?VkhUcVlRR2pSelVaSWNqMDdmOXIvbG9LOXM0K3dvRDI2RmdDMEhpR2w2RVZD?=
 =?utf-8?B?aGNxbHFwRmgxS1kwb282K1dqQVltMURzK0J2OExTL0RUa2VFdU5VZ2dncjFj?=
 =?utf-8?B?ZXA4NFNEZVQwMGJsVTB0ZW9nNVM0K1NVR29wS3hnRGtLbnZXcS9PUS82S2Js?=
 =?utf-8?B?bEtQOS9jWmVCYUNnSWkzNVFLREliQ1hxNXV2SzNiTjVoVFg3OXYzSWsyT294?=
 =?utf-8?B?TmQ1c21ZMUhEaFpmR2FDRnpDaVhHLzVVUm9nSldCY3ZFUGRtV09HRVpjbmIw?=
 =?utf-8?B?Z2NlOGlXVUhrTENGS0hDb0k3WHdYc29NZkxDNEpRcHBja29kcy9zVGJLK0ZC?=
 =?utf-8?B?QmVIWnAvdUh5UGZyckhZOUVFcUpFSTNScWJWNUtLaTc1Z0U0eGozM3RtQnJF?=
 =?utf-8?B?cWF4UVJsaklsUVNkTlZBZDdmZGNDODdZajJEa2t3aUZwVUN5Rm84Rk5qTHhX?=
 =?utf-8?B?bG4xYmVjdGRKUXBMMndUKzQ5VUFUbDhSMG50MkFjdi93bVh2Sk9xb0tNTG9s?=
 =?utf-8?B?VmNUb21vR3VDb3ljc3haajM4YXdhRUtaVDRQRHA4UEJWV2I1RFRnRno5UW1m?=
 =?utf-8?B?ZVJIWFBWWkxkbmsrY1pGWmZ3Q2JJU09WTDdaWEoxU2pQQ0FhM3hvRGxUcVd5?=
 =?utf-8?B?ZFMvZ0FHTk50VFlqV21QcDhFZW81cGIyRzZvQXFqdytKTUNldXVVay8rMzRu?=
 =?utf-8?B?YWpxVDBzOElBZ0dsaEpsZEpKc2s0UVNNMzE4MTVyNU9YbkIveU14T1p4WEFF?=
 =?utf-8?B?YTBOOHJhUEFtUzRCWlcwY09tUzd6MXkxOWVnYmtjYVVCMXRSRDllZCswVDZH?=
 =?utf-8?B?aDBCVEtpSGRqOXdCT3ZiUi9VRXE2MS9TSGpKMHhGZlU0aGlUOUgxZlBmMG9Z?=
 =?utf-8?B?T1BwbTY2b1VpcGMyZWZES0NPTHFud21WUTN0UERpUllMQS8rMGQvZ0pDSk8z?=
 =?utf-8?B?UmJLaXZWRm80WmZzZDc1bDJibHRaYUVqTzk1Y1l5L0t6S2JaNElGQklBRlUv?=
 =?utf-8?B?OTg4QWhmelFrM2NsS3BkQzN1RzcreDVJaWJQQ282ZHNuM2xUODlEMldnN2ti?=
 =?utf-8?B?dEtYdGRBOE9UMTFMV0xYMFc1bjc4bXp0YjJQZUhRUlZTNkEzWFUyRXk0R3NS?=
 =?utf-8?B?R2Fxcy91cndvUXdGRXZoVnVwU1ZxM0hlbjVhdW1PMlFCOTVHZ1pWa1NnNjJo?=
 =?utf-8?B?cC92aG1CTGxsZlU1dzdHUWpXNDRRS3c3N25Hc0tQQlQ1ZTQwT0tldzg5S1VU?=
 =?utf-8?B?QVZGUFZHaktDaldBYk15emFJNUFQOWJhSjFPUWZjUFZPdHAzSGVyS3JocFFX?=
 =?utf-8?B?TE1HTWlpL2lsK1ppYkh5aVJpcEcvL2ZwU21tY3BkeENNZnh3VHIySURtS0ow?=
 =?utf-8?B?UytUeDFuRVVIOEZSUlBLb2EwOFBKWDlnajYxeVlhZGdKUzVqWTdQaVJKTTVX?=
 =?utf-8?B?endQT0JvTEQvY3dPWkh3b09qcUJRZC9HWDF4d0M3cTZOc2lTcmdHbitRR3RE?=
 =?utf-8?B?R0xzT2djNnN5bWp3Z05aV3VpVXBOTUlrWUxQYkpBTUNWZk94VXBzdzVJcmdY?=
 =?utf-8?B?bG5Hb1preFFla3pZS1lZYWc3N3luY3FBcW45VjZYbTBYdXRNc04wQ3A1Wkp2?=
 =?utf-8?B?UVNjaEVLenRmRVVlbTM3SzI1ak1tMGdhbWtlYjNkaTlJWUJQbDBSclM1WG5h?=
 =?utf-8?B?cWRHYldSZlZFQlk2Z3FLNUVmMmZ0U2FrNnpzbHpKOFhVb2tCMW5oUlJmdi9k?=
 =?utf-8?B?T0NpeWtENTFIRmFEL1VWVUdJQUJ4UE9oT1dCdjArb3daOHlBM3Q0RTNSSjVH?=
 =?utf-8?B?UDgvMlN4UVk0dnJEa0xPNnFEWFd2NzM2NHd2S1ZJM3A0U1l1V1I3TytrVGQ5?=
 =?utf-8?B?dkJKZFBtc0xPNU4xaGdpQXBqVWFrOTdrYVVCVlFhbUZoSEJrS3dJK1VRUS9I?=
 =?utf-8?B?Wm9xL0RGQ2NkMzE4R0t0VE5LNE9qM0JUeG50NG1tRFZKSDA1aWFTZDJsbk9R?=
 =?utf-8?Q?U5X8RxBFFGWT9tSM7Y?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b3d6676-b99c-4e3f-fa33-08df5a12f75f
X-MS-Exchange-CrossTenant-AuthSource: BY5PR12MB4999.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:49:21.7370
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F3m3jhOkKPNc8S6B/ILKKhtowMkhPUY9rpFrU83waoDkjw0admFhM6eDa6y/WBDh5y9d273EYTC7/craiM4VnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB504971
X-purgate-ID: tlsNG-33051d/1797274165-6F4C74E9-656673AA/0/0
X-purgate-type: clean
X-purgate-size: 3764
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 7:40 PM CET, Alejandro Vallejo wrote:
> This is the map_grant_ref() side of XSA-236. Commit e008f7619dcd ("gnttab=
:
> fix pin count / page reference race") fixed gnttab_copy_release_buf(),
> but left map_grant_ref() alone while noting it can cause the same race.
>
> Take the page reference of an already pinned entry before releasing the
> active entry. The error path has the same gap the other way round: it
> puts its references and only then drops the pin. Drop the pin first.
>
> Signed-off-by: Alejandro Vallejo <alejandro.garciavallejo@amd.com>
> ---
> I can't claim this patch leaves it 100% perfect because the code is
> quite involved, but I'm fairly sure it's better with than without.
>
> I think it's all benign, but a mind bend. The difference is observable.
> Consider the following interleaving: domain G has granted one of its
> frames to domain M, and domain X is unrelated to both:
>
>   1. M/v0 maps the grant. The entry becomes active.
>   2. M/v0 maps the grant again. act->pin is raised and the locks are
>      dropped. No reference has been taken for this pin yet.
>   3. M/v1 unmaps the mapping from (1), dropping that pin and page
>      reference. The entry stays active on behalf of (2).
>   4. G frees the frame (XENMEM_decrease_reservation).
>   5. X allocates the frame (XENMEM_populate_physmap).
>   6. M/v0 resumes and takes a reference on what is now X's page. The
>      owner check fails and the operation goes to undo_out.
>   7. X frees the frame (XENMEM_decrease_reservation) before M/v0
>      reaches its put_page().
>
> The hypercall in (7) succeeds, but its postcondition doesn't hold: the
> page stays allocated and accounted to X until M/v0 gets to its
> put_page(). X has no dealings with G or M, yet their hypercalls on other
> pCPUs decide when X's page is freed (which can be observed by querying
> the current reservation). It isn't inherently insecure because M/v0 WILL
> terminate, it's just very hard to reason about.

I mistakenly sent a misrebased patch. It doesn't change what the patch
says, but that's the wrong base. I'll resend as "v1.5" correctly rebased.

> ---
>  xen/common/grant_table.c | 19 ++++++++++---------
>  1 file changed, 10 insertions(+), 9 deletions(-)
>
> diff --git a/xen/common/grant_table.c b/xen/common/grant_table.c
> index fcfd6592f2..a6e40f008d 100644
> --- a/xen/common/grant_table.c
> +++ b/xen/common/grant_table.c
> @@ -1159,9 +1159,6 @@ map_grant_ref(
> =20
>      cache_flags =3D (shah->flags & (GTF_PAT | GTF_PWT | GTF_PCD) );
> =20
> -    active_entry_release(act);
> -    grant_read_unlock(rgt);
> -
>      /* pg may be set, with a refcount included, from get_paged_frame(). =
*/
>      if ( !pg )
>      {
> @@ -1175,6 +1172,9 @@ map_grant_ref(
>      if ( owner )
>          refcnt++;
> =20
> +    active_entry_release(act);
> +    grant_read_unlock(rgt);
> +
>      if ( !pg || (owner =3D=3D dom_io) )
>      {
>          /* Only needed the reference to confirm dom_io ownership. */
> @@ -1363,12 +1363,6 @@ map_grant_ref(
>          gnttab_flush_tlb(ld);
>      }
> =20
> -    while ( typecnt-- )
> -        put_page_type(pg);
> -
> -    while ( refcnt-- )
> -        put_page(pg);
> -
>      grant_read_lock(rgt);
> =20
>      act =3D active_entry_acquire(rgt, op->ref);
> @@ -1382,6 +1376,13 @@ map_grant_ref(
> =20
>   unlock_out:
>      grant_read_unlock(rgt);
> +
> +    while ( typecnt-- )
> +        put_page_type(pg);
> +
> +    while ( refcnt-- )
> +        put_page(pg);
> +
>      op->status =3D rc;
>      put_maptrack_handle(lgt, handle);
>      rcu_unlock_domain(rd);
>
> base-commit: d60bc156962341e01164e60f7a4bdbc24f48c3a6


