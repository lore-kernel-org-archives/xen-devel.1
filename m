Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEE2606A325
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=KSqcP/je
Received: from list by lists.xenproject.org with outflank-mailman.1507675.1700710 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY27i-0002nM-9L; Mon, 30 Nov 2026 14:12:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507675.1700710; Mon, 30 Nov 2026 14:12:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY27i-0002nF-5g; Mon, 30 Nov 2026 14:12:54 +0000
Received: by outflank-mailman (input) for mailman id 1507675;
 Mon, 30 Nov 2026 14:12:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xY27g-0002n9-Mn
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:12:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY27f-001C3X-KU
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:12:51 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0d8450-e002-0a2a0a5209dd-0a2a450be5ca-46
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:12:51 +0100
Received: from [52.101.193.8]
 (helo=CH1PR05CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0d8460-b7e8-0a2a450b0019-3465c10871b1-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:12:51 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA6PR03MB8000.namprd03.prod.outlook.com (2603:10b6:806:42f::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:12:46 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 14:12:46 +0000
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
 b=MtkhjSofVi7VG7FBtS7VjkboXMI/kuQ7HZOhRbrfFjrCur9mm08mCGC4A/ycLTjWEppEL1ouuPn2hQClUSJzGQUE7/+7cC1YFjpns2cTkXhj1wiqzb48g65ikjrVfHiXi4caKr/1FGy0iy1mChrDvZOWpS3aJUclOCRPKTvoEcSy2Q6VmMK6m9iOKN55xAoObvulu1ZPuzxXivEcJjR0pY5KoIJybZU9TJsZXdwfNB9IP8M+20s6lRE6p8lr8r/1I2Vwv/UK/ZIln4kFoXnfQh2GdzqahI+8JGwW2Pju6JY1UoLyEo/deOc6uVrCv89e6xn7/W7oHo7s5XmQ6Y62fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PJEa1E12p+P82P7K4vosFWJXNcxAdtlbAafxWm+5UDs=;
 b=HejBiAWwZzFhoHZjmAT1mFJj4nsluwCz5iMQkDugyJdLMUYtq9+myjVebPuYHDg7/zE3xd0JSw3s/N8gWVeuRVON29Hwnen7HH48o9cClgdzqwWWnMj4W7jhEMG7i/+gtwlJz2BkHMcjj1ABxQnaA9ARdE+vNjzN4mD5zGW5JocK58ybD9k8AR5wQ+vJS1zUe7JZcY9yEwIh7XKDIZ6HotiY6FeqzGCNtsYrcnl6qBXD7cNyfGlJ/jBhId0sgmo64v/qtJf5ptebblAtN2NPMYEuLCPe+uy70jTcQuB8sorLttP1y14LrEcR5cxfRaYdVe/gcUYthdo1IuQg/X0WBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PJEa1E12p+P82P7K4vosFWJXNcxAdtlbAafxWm+5UDs=;
 b=KSqcP/je9YG7Wz49wReQgTO5WJsCMtYAamfX3FXqIs5rwnGITxzDBsXAEuM7M7ZgZP42FAaSlC1xNRFwStMRv0qxbtZdjSmkRM35H7Evv7ntr0kI4WpGRQe616s72sH0pQkZL3IWk0PMS0Gulu3ADW4jJaVHp1b0MywVBcjmOWw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <7b1d4b6f-766b-4e74-a8b9-4b0360328057@citrix.com>
Date: Mon, 30 Nov 2026 14:12:43 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Subject: Re: [PATCH v2 07/14] x86: type-correct last parameter of
 map_domain_pirq()
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <3c118229-c591-4f5a-afe5-7a2e95fbbdac@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <3c118229-c591-4f5a-afe5-7a2e95fbbdac@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0145.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c4::7) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA6PR03MB8000:EE_
X-MS-Office365-Filtering-Correlation-Id: 67467233-f9e3-4152-7034-08df4eec0221
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|18002099003|22082099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	VCc1dFuO/JOy2RBDGMCOHMabVJeUbYkZKyizaOSgrrizkcd4/ldZ3pjVmskC1CN3WIIN4MlL8kKZ0udwyl/aadqK98Ruph6Ix9l3/zW1D/tf/MslAZTdw/KhMpOLfYbhY3z26pK9j8CDiRlqkS123ghf13HgbkFts8R4Z1rDvP6C1QUrpzU3QVK+XC5LarQuyPTTdAKpbIDV+eVwqELDVvi1tH+hdkri/ZjE+zres1bv6yJoo9QEyvMS/dnJlZ3Nn8LjDlIAv65dAN8xFHElu2Vw5wRD4m3+ZleBJ5YSu0A/fJm9r1dGHhnnwheJPuI2wcSoFtSa9GGXthuJGn7lozrvTvHQ7d6yBpQFXv89EWPKHY/BlYq/8jCDvZMMQn5yjF60BQvwwewOXmH/Pk4aRQUw4GVgbxmhzTsbe0QBNf8GUNXVcNVXhGbb5Q2ebTI0+H9/g0I5vsh3iYzJuivOetCZGcbYOEKgBZUZ4W5THpZEccdDvhU5mgNhLAXbdPUfmyWxmHGFLjzkTgt/4elhfhFdPKqQb/x9tG8UBgUdz0B8WLJ1tQn80bY0rfGzh1qiXk9UQZiserQzKiT0ia1aWKckGgptHGP9/UbXBMIjaZFmeJV46lb0Yfy5oIY1oRDJCiEpRQVKLxLMjnOi76CtwrdXzBQtvYoLRougx7TeFjw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(18002099003)(22082099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YzdpUG1XempYUTFobmRJV2lTYzJpNnVUMXhTekowMU5xak1vSjkrVXJ1V0tB?=
 =?utf-8?B?QkpGU2s1eEh3QmVQV0VuN3ZkSGZKQjl1MjI3MkFiM0tpczQ3TVQ3MklUOG5G?=
 =?utf-8?B?dllBU3FJVVF4cm9HaTNxbmZIc05tUmVyQXJwWkI5c2hGMy85L3lNVGRVcWIr?=
 =?utf-8?B?RUFUL2MzNDRZbXVvL2JXYnR4V2lobHB1T2tjS0pHby84SU5aTzR6ZWdQLzhU?=
 =?utf-8?B?K2U1ajY4WjlDU2htNnFFZTVZeVQ1R3VjTTJ0bytWM2JQd21NZlhRS01keUl6?=
 =?utf-8?B?R3cwQ3dFYThNT3FycWFkbUU2M25VcHpBT1grTXc1QTV3V01laWJ3WFdJS0VY?=
 =?utf-8?B?c1c5ZndQQlF2WkV5SU5lK0dzU0hBVzNYbnR0SS9WQXd1NHBOMmVZQ3FQKzFs?=
 =?utf-8?B?Q1VUSzFSbEt1N0UzSExaWVh4WFhqUlIxc0JrOGg2dTlGQW5xWGxFZDlHTVVQ?=
 =?utf-8?B?UzhkMm1MNnBaQUtmSFNuVTRFcm9jTzkxYVZlNDQwSHAzb1k5d3dleUdCTWFV?=
 =?utf-8?B?RVhGanY5dkpLazF3NDFqclVyWGF2K2xlbDhDQjIrc2FncW9QUzZrN1BxQ2pN?=
 =?utf-8?B?TmdGbFZMbkV4YVFMOVo3eURGdUt2cDhFNndzbFdCd3hET1B4c2RwYTYxaWJk?=
 =?utf-8?B?RkxEeHYvRWpRK01GbW1TRGdYdGJYenJsUEw5dGlCay8rVTVHNWpoZFZaQUZF?=
 =?utf-8?B?RmF2K2M4K0tBSWkyK2dhTVVQNHA2R1Bab0taS0EwUkpyT1pGd2VUQW5IbmxK?=
 =?utf-8?B?MXRPTWtuOVlVMmtDM21JbGxENVhCclRjYnp5Y05XcE5iZVlYOVFpd2d4NU5J?=
 =?utf-8?B?cEpEUUVxVEo4eGpjOVFCbnBhK29ZekZhR3BCRmF5Q2FoaEtnbmVxK3R3djNr?=
 =?utf-8?B?MTNJU0s3YjhQcTM4d1FUeDlnZlo4MC9ISzFWZm5CeWVRWm1QZGhEd3FJQ3Q4?=
 =?utf-8?B?QXJKeHpSa1AxcWtsTUtWRnZlelFZVTQyLzNMdHAzQk1xd0N0MEY2b3NaU1B0?=
 =?utf-8?B?clVBTnl0WjhtOTFnOWZYRFY3NC9sRHE4bUEvV2puUVBlUDFnKzNlS0lFbEtE?=
 =?utf-8?B?SUYyczBVL050NDU2SW5IWWQrR3NuRVp5cllSWFhZMjFFOXNxVHcrbHlYYzRk?=
 =?utf-8?B?cVZmMk0zYjhiTUJ3UlZzU3RhT1kveTNqZEdXaFl5RGhGV2UxUjErTnVkWGRT?=
 =?utf-8?B?YTdFNTZ0S0JlWUVNUkcwVVdiMlZ0RU16UXFOMSt6WGZBRE1wWkJWL05SUzhC?=
 =?utf-8?B?WEZhS1Vub2daaW5RV1FhcDhBYTlKc2ZIdHdyeExoS082TXlRaTRUQkV3NllP?=
 =?utf-8?B?M0tnaTJpWmxPUjF2QlphMjhKT3d5MkdDZGpGYWpjbVV2WnRuTm41UUd3anVH?=
 =?utf-8?B?NENvdWsrY0szelRSSGpnZFg1TlRSNUhieE9sVlU2SEpDeThrZThCNTNGMGxP?=
 =?utf-8?B?eEJFcXNST0EyNE9STy9icmdmVyt4MDVqNkhTZnhDM0duZjR6MG8zb3dyNDVK?=
 =?utf-8?B?SEpGbHpockExRTg0eVZoOENsYUc1Y1B4RXVBUi81cGw2YjBBR3hmR0JyYTB6?=
 =?utf-8?B?TjNoSGdtVVJ2UU5mci9WUW9SbzB2UU0xcXZqZDFWYXV5UkxMM2tESExHVFMw?=
 =?utf-8?B?aE9PZUp2QVIrNDhrRjdldlJEL0xJYkpVdlFMQ2VtK1VzMmk3aVJFOWFvaEsx?=
 =?utf-8?B?WnF6UWlpNDV2ZWd5dVhPcVNCcGROUjFHZDdEaEthSFhIektZQWhIdmE3a25J?=
 =?utf-8?B?RWloVGlXRkd6R3lsTVBYNnJNc1BKWldJL25QZTMzZGY1ckNqRFljMHF6TUZE?=
 =?utf-8?B?Smc1MENoRGdLMnhQb3l0VnpuekF2ekZ5Wi8vNC9UajNUQTZIdWRjWmhuakUv?=
 =?utf-8?B?VVc4aVhaQXNxUktMN0RaWHpXY0w2VzhEdFhNQkVoYWVVNUxjWmV1Mk1nQmdl?=
 =?utf-8?B?N2dyUUJoSjd0N3ljc0lkNXR5VjZ1RG9aWDgvbGsrOUVKYk5oQXVEL2ptekp4?=
 =?utf-8?B?bGVTUDhOUkRIK2Z1SWNabVk5eURmL3lGdW5DR1Yrd1E4MjJzanlCSUVNaERJ?=
 =?utf-8?B?OVlBSEhQZGFqMHVDUW0zMG1aTkhTazNwZ04xaGhBcVBTK0NBZWRzWFlURWgr?=
 =?utf-8?B?OWo4VWl6OGdubm95enhBUnJHU0tMRDFuZTBpVnRVN1V3ckhCRU5SbitiMHRi?=
 =?utf-8?B?N0FJWUg3WGFqOEdJL1Z2SU91c3NIQmFMcGxrL2w2NzNTL3dYeEo2Y0N2VSs2?=
 =?utf-8?B?bEJia1ZqWCt4K3NxQVI5R0k5MGxCTE5LcEw3NE9ETzFGNlNHaWRPQmJOWC9a?=
 =?utf-8?B?V0ordmpoZVpiTE16Vk1vaVNBVVk2MEVWSlBtaTBLOEpwcGZLUmRBVG5GSGkv?=
 =?utf-8?Q?zO4qSQeMBs5+syj0=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67467233-f9e3-4152-7034-08df4eec0221
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:12:46.6619
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EZ0P2hRQqHvzfQe6SnL3l2P22JmVf6/IyAdlpBMGzaLi3xc0WLrHpCzG6cVpZj2CpuW/0my7hWUP1H4sKD6m7Hkk0tJQg2hyvNoOBm5oOqk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR03MB8000
X-purgate-ID: tlsNG-42698a/1796047971-1A2C49EA-550177BB/0/0
X-purgate-type: clean
X-purgate-size: 536
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/08/2026 9:54 am, Jan Beulich wrote:
> This was meant to allow for non-MSI data to be passed if necessary, but
> the way XSM/Flask uses the (propagated) argument that's not going to work
> anyway without further adjustments. As no secondary use has surfaced in
> many years, switch to using the correct type.
>
> Leave XSM alone, as that'll be changed subsequently anyway (to then also
> no longer use plain void).
>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

