Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D246606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aVqSinu1
Received: from list by lists.xenproject.org with outflank-mailman.1531763.1714184 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRE5-0008EL-IR; Tue, 15 Dec 2026 12:01:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531763.1714184; Tue, 15 Dec 2026 12:01:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdRE5-0008EE-Dm; Tue, 15 Dec 2026 12:01:49 +0000
Received: by outflank-mailman (input) for mailman id 1531763;
 Tue, 15 Dec 2026 12:01:48 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xdRE4-0008E2-63
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 12:01:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdRE3-00F2qj-9i
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 13:01:47 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b212c2a-e002-0a2a0a5209dd-0a2a450bac6c-0
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:01:46 +0100
Received: from [40.107.208.4]
 (helo=PH0PR06CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b212c29-b7e8-0a2a450b0019-286bd0043c2f-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 13:01:46 +0100
Received: from SJ2P221CA0009.NAMP221.PROD.OUTLOOK.COM (2603:10b6:a03:5db::13)
 by CY5PR12MB6372.namprd12.prod.outlook.com (2603:10b6:930:e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 12:01:39 +0000
Received: from PH4PEPF0000B60E.namprd21.prod.outlook.com
 (2603:10b6:a03:5db:cafe::6f) by SJ2P221CA0009.outlook.office365.com
 (2603:10b6:a03:5db::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 12:01:39 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH4PEPF0000B60E.mail.protection.outlook.com (10.167.243.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 12:01:39 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 06:01:35 -0600
Received: from [192.168.31.141] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 06:01:34 -0600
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
 b=jUmqLeZshtVW61voevCi+QnCJ44QCwA5zi8x419zhqKOxCW0dFEFXZP90WRRo/6tQ3wc2M9W9My3JrNHzJR8fzQzYJbhWzTy39SJfVepUm09Fo3IIDX1IhizraaKOjiUYMxbR7v+9hvaXv4/I3H4/p8CMG++HWPe1vCY7m8CL4iLI2sTFvzEeaw7gc9ucK9FUs/shDUFfJzGPenM/cK8PmpC5gcFxyJAKnBufo5o5cwEBtZqgiz4uSMU5Xl8EeHCm9K+7No6HoV+jODjF84w7g00qMXIsIEvPqCzpTlrvBlWSB8bG3biAh4oAbqD+HfolT9hSObruxWjGPj3qElA1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i5s0ohQ4mq+ZNVJxPKIUI+zo4mY7OsHiyDUlqv6/HUo=;
 b=ejKaJj8Eve5WDx/2wAIs7NPWd+eqCybLArWaORIdzW4+Y/zI21JtWVwQ9RciuHgzF4h82CF32QAvPM3Qb9G7GKl/6xaidlfpIzkhKcnm6CDdc8+zx+2HNlVVH3WyO9TOlJHVeBKOOvUVUhIId3TmV9MkLUdhbU6MDh+E7O3V+OGsuZtSPGpPakgA9viHFt7KCBt6pYSXkQa7IJ2pmO5s67kg/seDB5fiFmpIRdx9Xv7aR+64RBtwsB5RZiT9YS3+nj0Bx0Eg+RpyzkYho95decuzwzmYQwXxwvFoUm4wkZ26ZqGkgp+aVFKohgXakN/bcH4HA6ZGZPgeGdMDtohuyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=citrix.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i5s0ohQ4mq+ZNVJxPKIUI+zo4mY7OsHiyDUlqv6/HUo=;
 b=aVqSinu1nleSQmSxvRc/ozATOWZMEaIKuztLvr0C+JlHcgstmeuBnqOW3x3MV7aSI4PxK5x+8HoS5Np/wd87yD0ZxYUwhbJc5UDymVn8Ur9Wb9rEtxJmJuMi1h3tykm5gb8uydJFKLLRYMq9LsfvQCQDx/DpgXt82garDrAkWkM=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Message-ID: <ecb6e5bc-033d-46c0-9e0b-3984c12da3ae@amd.com>
Date: Tue, 15 Dec 2026 13:01:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARM/domain: Actually wire up
 VCPUOP_register_runstate_phys_area
To: Andrew Cooper <andrew.cooper3@citrix.com>, Xen-devel
	<xen-devel@lists.xenproject.org>
CC: Anandu Padinhare <Anandu.Padinhare@electrifex.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Jan Beulich <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
	<roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>
References: <20261215104504.1494303-1-andrew.cooper3@citrix.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261215104504.1494303-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60E:EE_|CY5PR12MB6372:EE_
X-MS-Office365-Filtering-Correlation-Id: 622e1922-31ae-4bf5-6645-08df5aa32d04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|376014|7416014|23010399003|56012099006|11063799006|6133799003|22082099003|18002099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PombjOSj1VBftq5zyrtuZemhVFDRuKt+aFT7nzsPMikBsYnPVIop6eTTuAOaOQlMfbwy/SI1rXKpswEMNb5prjNSZnUyMNN0ufYtNC+QwMb2AJjKCiP0UumlmVutIq2rSOLgT8LUyuZoNcjGOHBX62VvvJyM+2OvqkVKDUbiIZ8a7n9t64vOcwZEevxseEkOkRPd3liVFTavSw4YIBPKUM3wE03WBW+dgfgGeD826veFUsppbGsSKiOFC852LrK7QdXbXlInlKc3ZHzw9WIfJKEXeepSGWyjuIT4/moM83br+vtnZ+ftTPTwTJ7WRu4ALk3dB6QZfNL+FCdfXDJ3I1hT9SlWs815rbWLrb0XCaSMK2rH54B5nmSyry/f99AS/l20ebebQmaFF3nf8HW1uJM2/lQ+sXzPPwTCaFlwoIIhwkzsLp0F4bvQlT9KHkKhDb1m28dwVeDSMBR5+N8cWqEFt5mlLak+C4MXHl4AiEkXAk6MsJN3nh08/URrNF8+9hnIoJY0R2FH2BR3IfG53IhVyDujM81YwiSNFDDg2hXnTfxj9ctaxG9wq5r/D2KouegP9P+DmeSB/X5wT66qUrrCo3qKO31Qa8JgXZOq2h9mT+ANvD+/gVcIbQoXpakmVZCmbXKbbuzTqVQcgqwpRWvcdSpPC9lefXhGbt8+dMC5Ai8b65SIYePS2S0yueQr+zfExbuLaOb73oNpeBr8gQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(376014)(7416014)(23010399003)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1030xlDJoM9j5Lm84umUoWKD50ElUmUVLJ3YnsgiTninAg4qZeu+mUc8LpAU4fodcufla6VLDblhbMWV6xMEcuvNdBLxABhCz7uWs4CZBZqj5AAXE7VZnqjOpo3+yvaWbkCqtgEtEHOerqukBPanKQK7/o6dzhAdScR/rIimsI4HdJVVJOFZ3HOguR1FzPdM06r8SAmlJsnpVPIgTIPa4BAJ2fLOHSACJf2bOBM5B3hk3lMLScM0TAHpBsSzlMiQkyCCOl8YtC1m6aYPYCbNWV+WK4KxUGPerldpKGcvhkdVkzvWRvxXgU9gaTK99YfKOqKDlgxOGK/tMCvIF58Xc1mqUs5oe9fDdzNAPKve9mMyLD9uiq91CX+wF3S/LttBDDqopu81bcreQdFXxbX74gSQrdBbOdHWSANTr5ZeGGpimb3IYx/GbTXHhom5eMfd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:01:39.0677
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 622e1922-31ae-4bf5-6645-08df5aa32d04
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6372
X-purgate-ID: tlsNG-42698a/1797336106-AB2DC9EA-7F15C38F/0/0
X-purgate-type: clean
X-purgate-size: 3543
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15-Dec-26 11:45, Andrew Cooper wrote:
> Putting a case in common_vcpu_op() is not sufficient to wire it up on ARM.
> ARM's do_vcpu_op() filters before entering common code.
> 
> As a consequence, all versions of Xen between 4.18 and now on ARM advertise
> XENFEAT_runstate_phys_area but do not implement it.
> 
> Leave notes by both XENFEAT_runstate_phys_area and
> VCPUOP_register_runstate_phys_area.
> 
> Fixes: d5df44275e7a ("domain: introduce GADDR based runstate area registration alternative")
> Fixes: 48a3fd14327f ("domain: expose newly introduced hypercalls as XENFEAT")
> Reported-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
> ---
> CC: Stefano Stabellini <sstabellini@kernel.org>
> CC: Julien Grall <julien@xen.org>
> CC: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
> CC: Bertrand Marquis <bertrand.marquis@arm.com>
> CC: Michal Orzel <michal.orzel@amd.com>
> CC: Jan Beulich <jbeulich@suse.com>
> CC: Roger Pau Monné <roger@xenproject.org>
> CC: Teddy Astie <teddy.astie@vates.tech>
> 
> The other option is this:
> 
>   diff --git a/xen/common/kernel.c b/xen/common/kernel.c
>   index 499023fae6fd..c750337d53d6 100644
>   --- a/xen/common/kernel.c
>   +++ b/xen/common/kernel.c
>   @@ -675,8 +675,9 @@ long do_xen_version(int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>                fi.submap = (1U << XENFEAT_memory_op_vnode_supported) |
>    #ifdef CONFIG_X86
>                            (1U << XENFEAT_vcpu_time_phys_area) |
>   +                        (1U << XENFEAT_runstate_phys_area) |
>    #endif
>   -                        (1U << XENFEAT_runstate_phys_area);
>   +                0;
>                if ( paging_mode_translate(d) )
>                    fi.submap |=
>                        (1U << XENFEAT_writable_page_tables) |
> 
> but map_guest_area() is reachable through other hypercalls so has seen some
> testing on ARM.
We need that op on Arm. The old one has some safety problems, so your patch is
very welcome.

> ---
>  xen/arch/arm/domain.c         | 1 +
>  xen/include/public/features.h | 5 +++++
>  xen/include/public/vcpu.h     | 5 +++++
As Anandu pointed out, please update arch-arm.h too.

>  3 files changed, 11 insertions(+)
> 
> diff --git a/xen/arch/arm/domain.c b/xen/arch/arm/domain.c
> index 4c34f616e9a7..8ed4403971ff 100644
> --- a/xen/arch/arm/domain.c
> +++ b/xen/arch/arm/domain.c
> @@ -1174,6 +1174,7 @@ long do_vcpu_op(int cmd, unsigned int vcpuid, XEN_GUEST_HANDLE_PARAM(void) arg)
>      {
>          case VCPUOP_register_vcpu_info:
>          case VCPUOP_register_runstate_memory_area:
> +        case VCPUOP_register_runstate_phys_area:
>              return common_vcpu_op(cmd, v, arg);
>          default:
>              return -EINVAL;
> diff --git a/xen/include/public/features.h b/xen/include/public/features.h
> index 880193094713..95fb96a5dcec 100644
> --- a/xen/include/public/features.h
> +++ b/xen/include/public/features.h
> @@ -116,6 +116,11 @@
>   *
>   * VCPUOP_register_runstate_phys_area
>   * VCPUOP_register_vcpu_time_phys_area
> + *
> + * Note: On ARM, Xen versions between 4.18 and 4.23 reported
Is the range inclusive or exclusive? 4.23 is current staging but I read this as
4.23 is also impacted. Also, what about stable releases to which this patch will
also be backported? Such sentence will be misleading there.

Other than that:
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


