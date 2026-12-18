Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F26606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ClHbjlgR
Received: from list by lists.xenproject.org with outflank-mailman.1540532.1718130 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xebH4-0005ae-0r; Fri, 18 Dec 2026 16:57:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540532.1718130; Fri, 18 Dec 2026 16:57:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xebH3-0005aX-U3; Fri, 18 Dec 2026 16:57:41 +0000
Received: by outflank-mailman (input) for mailman id 1540532;
 Fri, 18 Dec 2026 16:57:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xebH1-0005PW-Vr
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 16:57:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xebH1-00Dbzf-45
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 17:57:39 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2565fa-bab6-0a2a0a5309dd-0a2a450ce01e-16
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 17:57:38 +0100
Received: from [52.101.61.39]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b256600-f479-0a2a450c0019-34653d2716d5-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 17:57:38 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by CH2PR12MB4232.namprd12.prod.outlook.com
 (2603:10b6:610:a4::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 16:57:34 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 16:57:34 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J+d82EWM5sZ23HgGV5o8ETrCNH4fY66rYRFoE2xmIvZDTIbXdBQFYmVDSSpvd76i+NMghlkEfr+zfHEE6GbERscpSYasMu4QTrA80VBLTLRpw9Le//ZysIBH5FAU1zODkdRlbeYX8dPssRc3kUdnK7qnDox+N6CaDSSDynaiF1ie4MLYU+Sqg25NoCQ5jC5O9JozA8dL080pHYNlTMI8zU/lE4MPao8uaxUE4zCheDiPeP/lXpsOilBeslWXZBH3xTDqTzxShNhHTIqLYCnV9F4c7uRwUxSWYoebmaE/O42q4hgpEwoH+BAQ+ZI02RJgEGNPKF/0B4xt10rwfeH9Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IRx0wMPAnhiWcUw+lhLF32Rnych2/g+mAOPlF9Hiyxg=;
 b=njNR+BU41MsIV3rSriFUSmgagPKGkn1lecIUM4AWDtWt7sQ/4fiugJyv6MrkdBigqbHwq+zIhVPSkPhNBGdANzbOcMjVPHNXLV0T9PBBLdEeo1g3FwnLX6G1XUkxuI/gdb093D6OvxQ0ZaOio/bobpDHEx5vRNv/CqHDe+0ZpF8rmZ4unvalYDfIS774EI2e4ci/IEf/12Jd3O6tqjLpndxYiwau/1ANAJkBBR+dzmgCiA29MBwYL0vUlOpsNUYFLR9XDodm3BWVPvhF5Y9VeeIf+bXR4Fsi2farByvhRbeTvAVW8nIsNYc3X2VqQNup2wPLMTKjtbF3IA+alHBQug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IRx0wMPAnhiWcUw+lhLF32Rnych2/g+mAOPlF9Hiyxg=;
 b=ClHbjlgRNEZgnTwLXyR6w6UXiZBHkYzURSyFMMDSJp42hsE+B7MCSkqJ0Qv5yFeJmUN7z1/fCSxU7kKC8VZ5Jmkj1INq9Gc1QJOHfHh2dfJVtmP8EGeYX204T/5iLKPSe0Llbgm4rv5wecTrfoG29LdMB+20A8yJLihxOSD8XtE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Fri, 18 Dec 2026 17:57:32 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Jan Beulich <jbeulich@suse.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH 02/13] x86/passthrough: don't blindly assume vCPU-s exist
Message-ID: <ayVl_ExDn4ppnI7G@Mac.lan>
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com>
 <ebe22349-be46-4853-a142-ffc934c995ba@suse.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ebe22349-be46-4853-a142-ffc934c995ba@suse.com>
X-ClientProxiedBy: MA2P292CA0007.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:1::11) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|CH2PR12MB4232:EE_
X-MS-Office365-Filtering-Correlation-Id: 2627e376-1e07-4c7b-883f-08df5d280332
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|56012099006|11063799006|18002099003|22082099003|261009223027099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	arJIVEiVq+e+dufGzDK07giqgN9gZeHyBMIG7RWmce7hYzgSoCjoi6NbAUjJDF2h6NqWP3BWx3KOZVwvb1YYMQX35vNYXMw/hbU1p3qhFJt+VYpRYPIi0iKMV66gqU13vwD6an24hrMPlHbURZQSpJRzrmenuAM7RkJOT4MkNjdT2mGH78VcaIFAlWgm+I8Z8kvjHsup4cxv9JPUlKGrD7f9coP6Q3lxdwvLU3oPqX7MQbOa13/3oyChsf4/fQIvMFr1nMUA7STbemzZBC/SV4snZMJRtQQ1TpWiXQADicYaqiUsnX2DPzZ1TJMy6FjqFWs608kFGjw2Ju0yg0c2x+OMbiovrYPT+b1tPvsrMosl9R1YYkz83v0hs6WE538bDUtSecBuDgjo4cLvz8L7aOkl4qgLithsES5XmdcCciuwh4BJzpsJAiSozK0JI7FAUzAjqRP1CIqjGGmiNipBBCMJXYIAz65Sdne8B34kfmwme6MLzx/QUhr33eMw8BRqcOkjB0CnZrio5E4t1Zik/Z+tMDJMq2aRWRcYUGnX5o0gVBEN0FO4bhTK6hkt980Ff42F0rRbo4WV+Nd3KKHaNipxH1Fa/Sn8+KToDpA2pzPb0PM2Jx2DGrcvHkqZipnZSSOrKioyseeZrdm6Ipq+ExC45btIjYR/jgezt05YTD8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(261009223027099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WE9wa0laQXJTbHNXMlBvc1NrN3B6Y2psczBCU1hjcGtPOXVkMnU2am40c2pa?=
 =?utf-8?B?WGVHWDhDekc5SWJTeVJTYzdVRTlDQ2xvU2VKN2FWYm41L2cxV0VRM09td3FR?=
 =?utf-8?B?NHZOelk4SFVTZEozR2RBbXJjQm1rRWxtWGY4WTRlNStuYXk0WU1kd2s1OTBh?=
 =?utf-8?B?SDVOTnN3cXJDcEdObVRlZ3RjMXlHWGFDclFUUUJJU3AzK0dpL2JLYkRaWEZk?=
 =?utf-8?B?RWk5MGx6ODJOQ0F5eE4waHcrUUJyM0J4S3hWbEhFVGFmdGlFdWVSZmpRTWVO?=
 =?utf-8?B?UlhaZ2kveER3Q1oyV0JSdWJoWGZObnRDOEU1Y0NJMk1oUnFDMUpOMnMwRVI2?=
 =?utf-8?B?REdIUnZGbnA4V3pPUzdYeVM3REk3U1FDWTRVOWd1cS9penpPdExDWEQwZ2l6?=
 =?utf-8?B?WFFhZlNQV1Q5eFZ0MThOQ1E5K1hmK2hhY2phbmExa2YxdVh4bXI1VzJiYzdx?=
 =?utf-8?B?V1dHTmVLdWVrTjlwbkRqVFVnMWUvK0lvWlI5MmlhQWNpaC9iQWIvRDhFQ3pz?=
 =?utf-8?B?ZmZvVncyVm1zRFBMb01PWlJ2WXhvWEJzZkdpQjV4VWU0dndsdDE5Q1Q3bzAy?=
 =?utf-8?B?WTE1d3VMakVwdjdoYVlGL3BteTFyZ1E2amZLSEk5TXVsalBETzd3WWhhblVo?=
 =?utf-8?B?OG9zQmEvSkdaK005WEZ4QXZXeTRFTXV2YjY5SkEzTXdDR0RDWmpPdU1idjI5?=
 =?utf-8?B?WkZUS1dvTnNXU1lkTi9Ya3pKNkd1MVQxUlJuWW5kU1A5K2MzV3ZQNXhmN2VD?=
 =?utf-8?B?b3h4QklQelZod2pqS2NHS0p2YmdkemVJTEp2cFgvUUliSTdkVllhVTNPQXd4?=
 =?utf-8?B?MURCY0NXQVQyM1JZdVROam5WRVdMV0c2bkhjRUQxOTgwbUlQaW5Xa3BmRVEz?=
 =?utf-8?B?MHZqbFFscXBBVUFWNUR3elZuYmlPc2Jkb2tCcjRSdnhmMjNVQVFNSGh4Mmc0?=
 =?utf-8?B?ZnVhbjkrd2crZlFRV2o3MmZkcmQ5TTdORHVlTnR0OEJtdi9wZ1lXTnprM1dZ?=
 =?utf-8?B?V29EalpLbmliQ3RvQ3QxL2RtS0N2czlvb2VnYnpqVFg2YVExR3pmNm5HQVBD?=
 =?utf-8?B?S0crdnh2UXJkMFJSZ0VWQis3Y1dVbWhRVUNzbm9IVUNGSU05T0IwWkpXQ2c2?=
 =?utf-8?B?MXp6NmFFcFkzN3MyS3RPMlZyRitVak5STm5GVnRONUcvOFFGYTZWMlJpN1RG?=
 =?utf-8?B?QWtscGpneEdLaU5NWC9QZ2cyWEdHTEU1RlF3MGFzb1ZGSVRzY3RxbDBNTXNY?=
 =?utf-8?B?VEdhS3BuYTE2d1huS0hhOWlHKzBLTTY3eUpjdnAyMnVkZ2pqVFNMMmJFUG9t?=
 =?utf-8?B?UGxBYW53QkFuR3hGRVN5NjZxbkdXOUJqNVRQMGhoS1cyZFNqMXB3ditIOTNV?=
 =?utf-8?B?MmxLb3ZNRHBqOEJKekozSnpMbE9jQm1STVYwZ0JRYXBDbVRpSzR0M1ZHcERC?=
 =?utf-8?B?UFRxcUJTOHppRkx0elRrM1lteDZNK0ZVREcwV3h4SU84SnVwN0pJNnhvbGdu?=
 =?utf-8?B?MFdqN0xUZkZZUmhrbnJJRGJZeld5MGhzV1JYcjVlQ0JqMDZhcHR2czNNakIw?=
 =?utf-8?B?S3MycnB4dDBLQ2tCakVtSHZrVERWa2cycGo0b2RRWDFUMXE3UmZnaFIrbUtl?=
 =?utf-8?B?eHJaTnBSRkZrTjVXQnNlR3kxQWFWRjZQMWJaamN0ZWdyQ2s2ZlhNSmRaRE5P?=
 =?utf-8?B?Uk5qN0Q2ZjZvamYrT3lQSUx5L2VSYStQQVJmL1hvMUVHNXd1TkxHaTR0ZVl2?=
 =?utf-8?B?UHlTbDFQMW9BNDNnRnMwL0lwVjRucTJiL2p4WkI0bmo3YXIxZUtiOFFMVHBq?=
 =?utf-8?B?Z1ZHTkNxVG93NGJDbUVLTGhvWlhNeTBUS3NEbk1aRVZOdHpETjk2UklrTzU5?=
 =?utf-8?B?Q0dsTFphT1l4TWVrZ2xGQ2pDUUJtZ1VOdjFlcngyY2JGbXpYaWgybWlxZURU?=
 =?utf-8?B?VGZlWjVxMjFTRnNEMEI3WExVZFV6UDJ5OE5yVDJtU3hwcG0wNlBVNy9hN3Vn?=
 =?utf-8?B?WlZ5NTBmNDBTK1gxY2xKRnQ5MFJGektab2dIcVpBb295NkhtdnFWUllBcTRh?=
 =?utf-8?B?RzZsUGt1ZVJSM3VMQmE4ZFF4Z0pZdFAxY09YMnJNTEppdSs1aTFGeTRhUXls?=
 =?utf-8?B?VnVNU3ZwVjByZ2UzdXNrS2lHamFFS2FyTDBHVXYzd3JtcTFRMVBoK1BGRnJT?=
 =?utf-8?B?c2xVRmtrcm5pWHVPMjMyOEZ4OG95MVN0cjVUR3pSRitPWGNVZlZUaEwyTjJw?=
 =?utf-8?B?RFVGYldqSWEvaitvckR3Vmw5R3Y0N3hBQ2pQNys2NjI4UkdWcXpETElXc05L?=
 =?utf-8?B?M09objV2L2xOVHN5UXlkUDljTGU5cW1MTjZmZU11K3hOVmxzM1NVUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2627e376-1e07-4c7b-883f-08df5d280332
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:57:34.5610
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jCcdvD6TiCDGjrZk0AAI2mLQ+TOxRTH8VKq+JSLLRiUePEZQYoh646vS6tV7n9UmBV6GSJCC7xMkmpzJ+eh6qw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4232
X-purgate-ID: tlsNG-d25034/1797613058-008CDA5B-932D1377/0/0
X-purgate-type: clean
X-purgate-size: 5579
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 02:36:20PM +0100, Jan Beulich wrote:
> First, pirq_guest_bind() really only needs a vCPU to establish IRQ
> affinity, and it already has fallback logic which can be used if the vCPU
> passed in is NULL. Have the caller pass in a (guaranteed non-NULL) domain
> pointer, making the vCPU one optional.
> 
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> 
> While altering pirq_guest_bind()'s signature also convert its boolean
> parameter to bool.
> 
> Further, while generally hvm_girq_dest_2_vcpu_id() would return only IDs
> of valid vCPU-s, for a single-vCPU guest it would return 0 no matter
> whether that vCPU was created already. Use domain_vcpu() when consuming
> the return value; subsequent code already deals with the pointer being
> NULL.
> 
> Fixes: fbe487b996b5 ("PCI passthru: VT-d I/O hooks")
> Fixes: 85715f4bc7c9 ("MSI 5/6: add MSI support to passthrough HVM domain")
> Fixes:  ("")

I think:

Fixes: 023e3bc72dc3 ("x86: Make assigned devices' interrupts delivery to right vcpu.")

> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> I'll fill the missing Fixes: when xenbits is willing to work again.
> 
> --- a/xen/arch/x86/irq.c
> +++ b/xen/arch/x86/irq.c
> @@ -1627,14 +1627,15 @@ int pirq_shared(struct domain *d, int pi
>      return shared;
>  }
>  
> -int pirq_guest_bind(struct vcpu *v, struct pirq *pirq, int will_share)
> +int pirq_guest_bind(struct domain *d, const struct vcpu *v, struct pirq *pirq,
> +                    bool will_share)
>  {
>      struct irq_desc         *desc;
>      irq_guest_action_t *action, *newaction = NULL;
>      unsigned int        max_nr_guests = will_share ? irq_max_guests : 1;
>      int                 rc = 0;
>  
> -    WARN_ON(!rw_is_write_locked(&v->domain->event_lock));
> +    WARN_ON(!rw_is_write_locked(&d->event_lock));
>      BUG_ON(!local_irq_is_enabled());
>  
>   retry:
> @@ -1651,7 +1652,7 @@ int pirq_guest_bind(struct vcpu *v, stru
>          {
>              printk(XENLOG_G_INFO
>                     "Cannot bind IRQ%d to dom%d. In use by '%s'.\n",
> -                   pirq->pirq, v->domain->domain_id, desc->action->name);
> +                   pirq->pirq, d->domain_id, desc->action->name);
>              rc = -EBUSY;
>              goto unlock_out;
>          }
> @@ -1666,7 +1667,7 @@ int pirq_guest_bind(struct vcpu *v, stru
>              xfree(newaction);
>              printk(XENLOG_G_INFO
>                     "Cannot bind IRQ%d to dom%d. Out of memory.\n",
> -                   pirq->pirq, v->domain->domain_id);
> +                   pirq->pirq, d->domain_id);
>              return -ENOMEM;
>          }
>  
> @@ -1690,7 +1691,7 @@ int pirq_guest_bind(struct vcpu *v, stru
>          {
>              const cpumask_t *affinity = NULL;
>  
> -            if ( !opt_noirqbalance )
> +            if ( !opt_noirqbalance && v )
>                  affinity = cpumask_of(v->processor);
>              else if ( !cpumask_intersects(desc->affinity, &cpu_online_map) )
>              {
> @@ -1710,7 +1711,7 @@ int pirq_guest_bind(struct vcpu *v, stru
>      else if ( !will_share || !action->shareable )
>      {
>          printk(XENLOG_G_INFO "Cannot bind IRQ%d to dom%d. %s.\n",
> -               pirq->pirq, v->domain->domain_id,
> +               pirq->pirq, d->domain_id,
>                 will_share ? "Others do not share"
>                            : "Will not share with others");
>          rc = -EBUSY;
> @@ -1734,17 +1735,17 @@ int pirq_guest_bind(struct vcpu *v, stru
>          printk(XENLOG_G_INFO
>                 "Cannot bind IRQ%d to %pd: already at max share %u"
>                 " (increase with irq-max-guests= option)\n",
> -               pirq->pirq, v->domain, irq_max_guests);
> +               pirq->pirq, d, irq_max_guests);
>          rc = -EBUSY;
>          goto unlock_out;
>      }
>  
> -    action->guest[action->nr_guests++] = v->domain;
> +    action->guest[action->nr_guests++] = d;
>  
>      if ( action->ack_type != ACKTYPE_NONE )
> -        set_pirq_eoi(v->domain, pirq->pirq);
> +        set_pirq_eoi(d, pirq->pirq);
>      else
> -        clear_pirq_eoi(v->domain, pirq->pirq);
> +        clear_pirq_eoi(d, pirq->pirq);
>  
>   unlock_out:
>      spin_unlock_irq(&desc->lock);
> --- a/xen/common/event_channel.c
> +++ b/xen/common/event_channel.c
> @@ -718,7 +718,7 @@ static int evtchn_bind_pirq(evtchn_bind_
>  
>      info->evtchn = port;
>      rc = (!is_hvm_domain(d)
> -          ? pirq_guest_bind(v, info,
> +          ? pirq_guest_bind(d, v, info,
>                              !!(bind->flags & BIND_PIRQ__WILL_SHARE))
>            : 0);
>      if ( rc != 0 )
> --- a/xen/drivers/passthrough/x86/hvm.c
> +++ b/xen/drivers/passthrough/x86/hvm.c
> @@ -315,7 +315,7 @@ int pt_irq_create_bind(
>               */
>              pirq_dpci->dom = d;
>              /* bind after hvm_irq_dpci is setup to avoid race with irq handler*/
> -            rc = pirq_guest_bind(d->vcpu[0], info, 0);
> +            rc = pirq_guest_bind(d, d->vcpu[0], info, 0);

You probably want to use domain_vcpu(d, 0) here and on the instance
below?

I don't think the switch to domain_vcpu() here is strictly needed, but
given the context of the series it seems better.  With just the Fixes
tag adjusted:

Reviewed-by: Roger Pau Monné <roger.pau@amd.com>

The switch to domain_vcpu() I leave up to you, maybe there's a reason
to not use it here that I'm missing.

Thanks, Roger.

