Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C1C606A32F
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=tgF7qRqH
Received: from list by lists.xenproject.org with outflank-mailman.1509736.1702360 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYglP-0000JV-M2; Wed, 02 Dec 2026 09:36:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509736.1702360; Wed, 02 Dec 2026 09:36:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYglP-0000JO-IQ; Wed, 02 Dec 2026 09:36:35 +0000
Received: by outflank-mailman (input) for mailman id 1509736;
 Wed, 02 Dec 2026 09:36:34 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xYglO-0000Iy-BH
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:36:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYglM-00C1ED-Vo
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:36:32 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0fe697-bab6-0a2a0a5309dd-0a2a4506a58a-44
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:36:32 +0100
Received: from [52.101.52.67]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0fe69e-195a-0a2a45060019-34653443429a-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:36:32 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BN9PR03MB6187.namprd03.prod.outlook.com (2603:10b6:408:100::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:36:29 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:36:29 +0000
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
 b=FijrvfM4mdYa135LUwZHwEWByYdzCuyo/9zsENkgHMCNQ66eYHg1qyU2YsKXPNrbkObEScy673wKuAfrUotQNrsn4U6rEVaG4Ps9AUlwBV3RSz2uwKfCCCTPwtJZkgn6aTIww56HXU2NcplZP3I8ZyUiVSsIfccsgBA060f2Zrad3QF9WD67Q8aOrjz6bCV+NuDAZbi0OdYUHgxEQFwOw9q83512XPF/kuiD695jAznVpOZIlSCoZ8zCvsZBFSjnT5bm8jgBWQx9cH8BZlk1J5Q/PplOLwc/YPv3vGvjwVNx58ZZJGeveLb0JDpnwtOC+GBvtwRbmG/tiAQWGw3FpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kl74iDrC2fWFBqJ/oihLAN2MjflgVxQWla/st44xYe0=;
 b=f6VMnsSQsKPXS7s1NOzm9dqy9AjgLp1Dv4bqL2eYXX+rll8o/qKCouM5+eUxJA1P30Ebw+8ldi/xaT9SuWdHYOOFhDw5yIYEDzH4OOG6MLZJKd+TxE/VJAVnS2MLMGsxfq3FNIqUt9cFd3WXNgSpB0v/mjHxkMDGUvBufuacYpsAVH+Xv++bq69os7UxrRWoo84FaZtmhrFGiE7xyVHRx0LiFacw6U9mMkJ8tHJOuUZwLYTBEP9qRvjG+KdVGmMxTERl8sUahZd/PrGhbTCKCVOReKyAi6Ajziwk6k3Clc1DznGYlz2HEBybKKemyTFVWGEPBpfzn+bodv0DD9AYmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kl74iDrC2fWFBqJ/oihLAN2MjflgVxQWla/st44xYe0=;
 b=tgF7qRqH56B+ZYKhsjt+M+TjPsxODvI+h0UD3UrIBsCBVGqf98avIo/TqWgfig3f32MVmuFbJHNJwyefWw2U9xMYK/TB/oE1SYj2LVIQZlwcyZfUnoryGqoOOLS1PeFs+DfYOSH+MB5t1NnN3wvxS+M5599lSW7764zwqo1KTEQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <fb84df33-8f43-442f-ba28-ba2f52f10c6d@citrix.com>
Date: Wed, 2 Dec 2026 09:36:25 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Subject: Re: [PATCH] gnttab: correct XENMEM_resource_grant_table_id_status
 handling
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <8b528f87-3ea4-45a4-9286-2b2fcbc983ab@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <8b528f87-3ea4-45a4-9286-2b2fcbc983ab@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0289.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:196::6) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BN9PR03MB6187:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ec8cc77-07aa-418a-c2da-08df5057bdff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261021121427099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	EyTW5FUsLhy0sryLjVu5hHneRl7lp8seF0IgjodhZQU7QWlkOGUG9bTwB4fooQAGW8LJXQecrkWsTAJEEpZn7gGejlt1T50HVmMZZOhDfVMz14lfV+Xpi0BADIMDzFCKtnJ8WoWzHS9UlAA02g6LMsjxq7cwxkzZeQ560vK/kH1gyFkZ6PMyigL18nOgTJJ5p9njqxvr2CtS5RaFOKIFWMquIrgqbauueCyPoyiB3D2oyJ3WLdkjO8TZ4RUIhVrLfYFJb6rdwwhHBLsbSGbaSCeR7gDACJtT2P3w+5XIUFUKTu6ctOxDX9s4i/czgZMVSWjO2b6obuB3+D4e2Y3vxj9bUHkW+H8bsJ8ZgsDZ++MDZwl43CCTZLI+6ZYmu9/xD2t26xLPPXyUTFOLfUchXDnr6WYM8ccQXhWRaIgdqMuWDAMAYhon+9Bl3Z4K0TTAzZdNJG8Vums/B4Eouz7d336rf/QY9phy+1elPSjqcQnwvUXJWswjk6g1wkPSM6GjINSZi+gBIbZ846ol8FcpbkjY9tAZkBy6rj+rZ0W3I3jYyeJFTZMp55B4MaHbIE6NxchhxYMwvagGpVxQXu2k8xPat8q3qSkP6S1CQJsRRdLH2epe6DyGW8Wae01CLDSJu4ooYNzO/7+7RQ8x0/JhR0qc1z5QaSn0AwjJp9EKsow=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MEs2YzZaRlJpeEFhVzhZZlRFbFlUcjJCWmEzc0NyU09NRlMrdThCNHhvWHY5?=
 =?utf-8?B?ODlhU0lXY1AwSkltN290ZjhXa3AxalJVTEFudVBqeDZuWVJPalc2blF0ZjBL?=
 =?utf-8?B?UkR5alUvWmVnZjFoRkFSalYwa3daV0pib1pLM3NPbmt1YTRTNS95RlFOVWo1?=
 =?utf-8?B?dXVwS2h6Z2ZjNFhnUWRrcmhINDB6U3ZmZk5OZEFNM0JwNWdxSXVmQmpaQk1l?=
 =?utf-8?B?dU9PNzNHdzA3UmtKOFV0a1RjcEF1T09NSDE2Z2g4Tm5QY2krNjd2eGtPQzlR?=
 =?utf-8?B?T1BuMGRuR2ZObnZXWXFCcVhRWlI4OUZLUW9oV3lldHVFK0dNSkpCZTBGUnZt?=
 =?utf-8?B?NFJBVnBBaG5xa3FuZzV0UkZodHNXcUpTaVB2UE51L2lqbEtmOW44TmpwQVFE?=
 =?utf-8?B?c3pvRE9QejRrRmFPNmxtK2JXT1VkOThRVDlKTnRSRW1XQ2E5V0Rid1p0RDgr?=
 =?utf-8?B?Unc3T29QM1B5b1ZFOFVkTXBwUmtXRFhRZ3VKWDZZOTE1ZTVRQVlScjlOSGNh?=
 =?utf-8?B?NnJLRER1UEY2YWsxUUtQMmlOcWQvTlRJMFczMDFEMnNGVkxXYis2TCtCRHRi?=
 =?utf-8?B?Qy9HYy9KT1hKeTBRR01GbEJZME5iRHB6VzRUclNBejZGOEV5K2xRVTJXNXQy?=
 =?utf-8?B?RHlVV1F6dUdyZEtiT296UENWbHQ1VUFFSmNoT05hNmNMeWlvSU0yMjl6eVJG?=
 =?utf-8?B?WXdIT1d6UVp4a0dtQWsxLzNOK1JDZDZxVlV2V3V0NGU2V1JlVmtIdTRwN0tK?=
 =?utf-8?B?dENqR1ZkUEpSdmk5T0k3QUwrNGU0NTBuSE5Bb3FER01CZUs5RjlHdkYxUFc3?=
 =?utf-8?B?NEszU0c1YzNTMzdZRTF5RkpteTRrOUdGKzcwTGVhS2VNaUx2NlFySEY3UkFn?=
 =?utf-8?B?anZaMXhSUFVHa243ZnY3L3lOS05ZUXNZcTczZ0c4UUdhT0N0WGF1Zi9UMDVo?=
 =?utf-8?B?djZQV2FCOVhrOG5JYnBWK01oOWlrd1dFY3E5THh0VDJVMFA2dzhzcHVPMHFQ?=
 =?utf-8?B?YjJqVEppaDJFc3ZHRCs5VW0vSXZIdytjblprTG9YempmSmRDd2h1aUE4R0hD?=
 =?utf-8?B?alpycHByQkkrL3Y5OHRQS1pGRU1BRkp6d0ZjYUFMWjdDMlM5aGZPTGo0OFhz?=
 =?utf-8?B?cVAzWjA3WHB1emNyRllHUTZ3VFdHbXNVbHhXMHdYRS94d1N4L1JNWG1rZnNv?=
 =?utf-8?B?UzZsaS9sYk1NMUxGc2Z0dXJMQjRLdFd4dnVSUytiSUY1Z3RtenhDdUFvY2pF?=
 =?utf-8?B?SXBTYndPNlhhYkszZnVtcTFtRHpKZWFxcXZWZGVGLzQ5R0ZhUXJpSkNZd1N5?=
 =?utf-8?B?U1R0THp4UU1RbXcrTnl4RzBNWjBjL0dvcXZpSG1oU3JzNUN0dFBYNm9KV0ZT?=
 =?utf-8?B?ME1tQXAvenp6S1Q3VkZzL2ZscEZMUHgzMTE1Y01WTE9NTEpkNURRT2hyTFdp?=
 =?utf-8?B?NHlxUU9Mamg3dkoyY0xwRVQvYThYTmVzODVkTzQ5K3lRRUVKWGdOaFFHWnJr?=
 =?utf-8?B?RlhyWlVsSEU5WkJVSEwrYkxSLzNGZTZaUHUzdjNZcTd0aVFUbUhNY1lWa0Rh?=
 =?utf-8?B?QXVPVFBVYWF4Qk5NMmErUlNJSkE4elQ4ZGJuNitmczYrYVlvVm5FR29IaHpp?=
 =?utf-8?B?dlZCRlVwMEVCVXdmekNtREc3Y2o1Yk5DbXh4Mkd1cDFBNTNhM0NpUXhOTUIz?=
 =?utf-8?B?UVFXWHdhdENsdlpaR3NHaEZsMnRLdy9xTW5uUDZ6WW85UmtvUFZSbWxVWW1Z?=
 =?utf-8?B?cHh4SGxwbS9Xbk9ScHovZWNQWFVTWEY3NkkyV2pvQUxTSytvRll4YWJ6czZj?=
 =?utf-8?B?blBTb0dvQWRYRkVSZTVoL2xlNDk0MHBKY3YrU3QzalhpQ3RWcUFyWkpKOTJv?=
 =?utf-8?B?ZzRlRStHYUZ5T2QwNmF5dmt6UThaS0MzK2NVU2NnaklnWklPR2RualFKY3NV?=
 =?utf-8?B?VnZnNDVyZ1dvTlhNOVMyMnM3RVBhWVZVQjVnK0Z6L0o5V0lHRklWM2NPRjlG?=
 =?utf-8?B?TzRZNEtkRWJBOTdnOUQyWEtmNlpiTUJRaXVPZkxjWTJESlhseU82K1lWT1pi?=
 =?utf-8?B?b0ovbmlVWDh0NWpqZ2c2OGtTYjVaUmhiSy9qekRKSUVHeGtrbytLeURxdVB6?=
 =?utf-8?B?enI4SXB2WGtieWw4TDZuZXpCdFBzZ21SMzBMcm8wcW9EQjBCZEhxU3BGSmx0?=
 =?utf-8?B?NUVxYm1BTTBGakZjVkxuRjk5MFpqZnhaOVZEM3pNWlJ1VmRuZ2MweHVoUUdF?=
 =?utf-8?B?dE5PcHluajV2WDVwL2tJT3c1NUNYbW9pbmg0Tm53SysyQUtQM0FNczFpeFox?=
 =?utf-8?B?Q1NlRXovRkNCbHRQTGc4ZEs2Zllaa1lCbVlWcXYrK3IwbFNnOTRpUT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ec8cc77-07aa-418a-c2da-08df5057bdff
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:36:29.0684
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iq8cMFhyRTlr+tbIl73VhD90OIoNGSkC7WhSsk2LVxv6P+etxkQqUWJScE7fzjo1qULCTBKOL4ZU9zeVVe+7S5GAMIUtFInzZsA00OuVA1w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR03MB6187
X-purgate-ID: tlsNG-16d1c6/1796204192-F6C7777B-93905503/0/0
X-purgate-type: clean
X-purgate-size: 1522
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 9:10 am, Jan Beulich wrote:
> GNTTAB_MAX_VERSION is solely the default for the maximum permitted
> version. opt_gnttab_max_version needs using in all runtime checks.
>
> Fixes: 9244528955de ("xen/memory: Fix acquire_resource size semantics")
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>
> --- a/xen/common/grant_table.c
> +++ b/xen/common/grant_table.c
> @@ -4274,7 +4274,7 @@ unsigned int gnttab_resource_max_frames(
>          break;
>  
>      case XENMEM_resource_grant_table_id_status:
> -        if ( GNTTAB_MAX_VERSION < 2 )
> +        if ( opt_gnttab_max_version < 2 )
>              break;
>  
>          nr = grant_to_status_frames(gt->max_grant_frames);

Sorry, but this is buggy ([edit] latently).  See the comment beside
resource_max_frames().

The result of all of these *_max_frames() functions *must* be invariant
across repeated calls.  This to prevent a class of error where tools
query for size, then try to map the size returned only to be told that
it has the wrong size.

There is (or at least was) an attempt to make opt_gnttab_max_version
runtime controllable.  We appear not to have taken it, but the variable
is still __read_mostly.

If you combine this change with moving opt_gnttab_max_version to be
__ro_after_init, then I think that ought to be good enough.

Subject to that, Reviewed-by: Andrew Cooper <andrew.cooper3@citrix.com>

It's probably worth moving opt_transitive_grants into __ro_after_init at
the same time.

~Andrew

