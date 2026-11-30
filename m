Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928DE606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VsqnMyY1
Received: from list by lists.xenproject.org with outflank-mailman.1507948.1701004 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2tP-0003BH-0r; Mon, 30 Nov 2026 15:02:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507948.1701004; Mon, 30 Nov 2026 15:02:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2tO-0003BA-Sr; Mon, 30 Nov 2026 15:02:10 +0000
Received: by outflank-mailman (input) for mailman id 1507948;
 Mon, 30 Nov 2026 15:02:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xY2tN-0003B2-Mb
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:02:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2tN-001NNu-2n
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 16:02:09 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0d8fef-bab6-0a2a0a5309dd-0a2a450385a0-6
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 16:02:08 +0100
Received: from [40.93.196.35]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0d8fec-fae8-0a2a45030019-285dc4230a9b-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 16:02:07 +0100
Received: from BLAPR05CA0010.namprd05.prod.outlook.com (2603:10b6:208:36e::19)
 by PH7PR12MB5829.namprd12.prod.outlook.com (2603:10b6:510:1d4::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 15:01:45 +0000
Received: from BN2PEPF0000A895.namprd04.prod.outlook.com
 (2603:10b6:208:36e:cafe::88) by BLAPR05CA0010.outlook.office365.com
 (2603:10b6:208:36e::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 15:01:45 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN2PEPF0000A895.mail.protection.outlook.com (10.167.248.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 15:01:44 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 09:01:44 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 09:01:43 -0600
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
 b=kD49s7Ltf/yjzvJBuWVSOUQNzj2LpnBDSEf1P4vXRNOSVEQY+qXMKeGfKosUmct14HsiDH1lAhxV2IZns7FV0wgzYMaxC4BmOC5hv17duLmgU957ZzXQzGRjw0/WROvl3IN9NV78gqpKxe8atr7U9jmoVdsZ40t7+VggKP0gdf+r9GuweZQDI1zVMsEzZoeHDDmjSQtimAZnwbCbz5AyLzu0uHsv8HINknwbAoXcB+Sapf1q4iJYhUD4dW3mn50YJiuF2qHwIGkZq0w1lQ9QCD29F3azvQsp7OcmpWITQnyZpwDxUWYljqDhT8+r4aBk3NJtM82G1SilysS1Ip7crg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+qguNZAL8VbUb3jDa+0LAF9mInaNmN2Hc3cWa6oTsgE=;
 b=GBOyX+TmfXsV3dMOxGJHbhNBEB2nH1mpDT8BlWsbhoq31msrMbgiunB/wu6K66xrVUvi4LNj44aDxR3L6YoA52ttO2Fu8P4XJM4fsBVFCwZ47CGcpFbvtvNCDa5Phof5Au6XUaV25qWRT37SmMGtkEX5fA6179hdV1TI9zlqE0zot754XUJ2UkTEHbnyG7UnpRZmwcYE2UjtN2Vs7ej9+ZVekHn5lpE5SOk2brcXu5LCn5JYgYLPinWZotVOKQ+ftJbkgJFZ+0qPvDZDfdkIxuvzU/NilRiXKW5z8JD547B0a2ofrhMgg9qLw8mtXoFwQs9vhi1opY1tvzZDkF/mMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.xenproject.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+qguNZAL8VbUb3jDa+0LAF9mInaNmN2Hc3cWa6oTsgE=;
 b=VsqnMyY1S4AwvLujN12Xx+kL+8CDZRE5QiPVz0rGap7SnQPQ1DZPHM47EvPKV4wzXviC4uFoj7do0zt9o2/O71ZnUJ6eMXU6tOnrFolnZJlpLM67yAZ/+0GuvnJKh/c97W3d6YgwFPNDMhgKGpoCwhrmjzHW6dHFU9xPH4ba8eU=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Message-ID: <93b2d668-2e57-46ca-87de-8ab9908cac8b@amd.com>
Date: Mon, 30 Nov 2026 16:01:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm/gicv3: Fix deadlock in gicv3_set_affinity()
To: Alejandro Vallejo <alejandro.garciavallejo@amd.com>,
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "Volodymyr
 Babchuk" <Volodymyr_Babchuk@epam.com>
References: <20261126163828.4051516-1-alejandro.garciavallejo@amd.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261126163828.4051516-1-alejandro.garciavallejo@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A895:EE_|PH7PR12MB5829:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e0104e5-8664-4b74-4ff2-08df4ef2d997
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|18002099003|22082099003|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	ozOvJrUM1IRDsIS8NBXB1tgRvsa6gc970TDAKEEOoSXFITcaz0eQtvNWHLHj/+lgeZ6ETvsKVHWu3lUrr/4vElsfkEBpWt2IAKQ93c56dfvFnf/tLbaStASTVw5eys1Su8FNZhy/N5i9GmLL7gdzaLGE17lvhU/1BNtF1Zf93Pw0WzmaUIfvSQLT15mPvs59VVNZu567X2Eq+Mf4AIIQz5g01JCKDJFOdD2oqn5SvbJPJuHG94z1wtMji6gZu/oa2A2lrofy4xTVN9NJvOa1W6adL243hpHNYTxpbZa/rhWaN4P3XaV04GEp7oXS4nbROLX0QhdIQIkW4T4ePcuyIF+WDVQyPCBZdO7T4P4GYed5YbHg3TWpuwVbEWMRKMHD/md78cz18HohT1H4oZJNT4kWRL/vWsei6vf+CKzjdkxu9GZ0YICWA2TZ/kT8SHT0jZfPmtraWHyVFqmWrNdWRG1k0xrqlEKOmayPdlvFvhSbzox6qULvQT2JF5sIx5LZkGRVQkVXZsjyqECHlbvzh93TE2ksCQLLhBuHYA0GBc8e9eVMXy+AuaaT9Ppqa0t5/NytXgmITjqd5XI90Mvq+s0oD/OQc9BVhDSt5k+BfPs3WB4MsUcdRORe+Qr8cZSvf9jqAJvfYRjEdRYK26EfV54GUscDNLGDX256Qs2wZjtPAUqM82Phu0HQ7nnevDr+bECjLghTkbyYNiBC+Z+7rA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5svy2HvvZGkE0u8TD7CqpLsYRJG3DgS8k/ci0JcxFXBHjDog0KsSBIYhsZQSnvV+mZeQZwDHa5diBrubJBPdcFi/c03Va8vBtWTjKOQjgH4fx8pWVrrc9PlAfXa4BrtmHXTCXKYSlzj0Y8v11AzkM8Gjszo3KrhPQ3Y2W/nsUC07eZw97fnvfopaOkGMaAlgL2aGvw6c+1MCKVY1w3qv+dQPwq2wrG39yqPO2P3dcVR0Ked1ZUe9zyXyBVj1gK7FCoHyeGDFSJ7qQRB9vKsPnWnAUTvPul+WyUjE+ceEb2YdmaaPn1mZllsH1Qpu5OVCHRuOPqcxPBg0gDOiwQE1Z7oD8v+VdoHwuOz4+11C62xhATlpZPJ15Ga9t/JBKPHkaHF6V+Ji0omiN0DNsxNk399IbWMBtIsKjLOioA4uIdXmdRX7a8CFq9gvnaQhciyJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:01:44.9087
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e0104e5-8664-4b74-4ff2-08df4ef2d997
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A895.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5829
X-purgate-ID: tlsNG-33051d/1796050928-6C2E04E9-9A6A9AC8/0/0
X-purgate-type: clean
X-purgate-size: 2306
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 26-Nov-26 17:38, Alejandro Vallejo wrote:
> gicv3_irq_set_affinity() acquires the gicv3 lock with a bare spin_lock()
> with IRQs on from arch_move_irqs(). This happens when a vCPU with
> physical IRQs routed to it changes pCPU. The same function is called
> with IRQs off from vgic_migrate_irq().
> 
> If the wrong interrupt arrives while moving IRQs, Xen would re-lock
> the mutex, but it'll never succeed because it's already locked in the
> interrupted thread of that very pCPU.
> 
> Have gicv3_irq_set_affinity() use spin_lock_irqsave() instead to avoid
> the deadly embrace.
> 
> Fixes: bc183a0235e0 ("xen/arm: Add support for GIC v3")
> Signed-off-by: Alejandro Vallejo <alejandro.garciavallejo@amd.com>
> ---
>  xen/arch/arm/gic-v3.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/arch/arm/gic-v3.c b/xen/arch/arm/gic-v3.c
> index cca49d2a2a..ec1e341f2e 100644
> --- a/xen/arch/arm/gic-v3.c
> +++ b/xen/arch/arm/gic-v3.c
> @@ -1463,6 +1463,7 @@ static void gicv3_irq_set_affinity(struct irq_desc *desc, const cpumask_t *mask)
>      unsigned int cpu;
>      uint64_t affinity;
>      void __iomem *addr;
> +    unsigned long flags;
>  
>      if ( desc->irq < NR_GIC_LOCAL_IRQS )
>          return;
> @@ -1473,7 +1474,7 @@ static void gicv3_irq_set_affinity(struct irq_desc *desc, const cpumask_t *mask)
>  
>      ASSERT(!cpumask_empty(mask));
>  
> -    spin_lock(&gicv3.lock);
> +    spin_lock_irqsave(&gicv3.lock, flags);
>  
>      cpu = gicv3_get_cpu_from_mask(mask);
>      affinity = gicv3_mpidr_to_affinity(cpu);
> @@ -1481,7 +1482,7 @@ static void gicv3_irq_set_affinity(struct irq_desc *desc, const cpumask_t *mask)
>      affinity &= ~GICD_IROUTER_SPI_MODE_ANY;
>      writeq_relaxed_non_atomic(affinity, addr);
>  
> -    spin_unlock(&gicv3.lock);
> +    spin_unlock_irqrestore(&gicv3.lock, flags);
>  }
>  
>  static int gicv3_make_hwdom_dt_node(const struct domain *d,
> 
> base-commit: 1208df803530bb885419627ab36a43313b98ce5c

gicv2_irq_set_affinity() has the same problem.

Shouldn't arch_move_irqs() be fixed instead? It is the only
irq_set_affinity() caller running with IRQs on. All the others hold a lock
taken with irqsave. Fixing the caller would cover both GICs.

~Michal

