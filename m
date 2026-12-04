Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BFC606A32D
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HLOmguLb
Received: from list by lists.xenproject.org with outflank-mailman.1513794.1705253 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZNzy-0007tb-Vh; Fri, 04 Dec 2026 07:46:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513794.1705253; Fri, 04 Dec 2026 07:46:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZNzy-0007tU-Rr; Fri, 04 Dec 2026 07:46:30 +0000
Received: by outflank-mailman (input) for mailman id 1513794;
 Fri, 04 Dec 2026 07:46:29 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xZNzx-0007tL-LG
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 07:46:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZNzw-004Bd7-J9
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 08:46:28 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b126fc8-8faa-0a2a0a5109dd-0a2a4503d9d2-18
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:46:28 +0100
Received: from [52.101.56.22]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b126fd3-fae8-0a2a45030019-346538161b56-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:46:27 +0100
Received: from BN9PR03CA0773.namprd03.prod.outlook.com (2603:10b6:408:13a::28)
 by MN2PR12MB4344.namprd12.prod.outlook.com (2603:10b6:208:26e::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 07:46:23 +0000
Received: from BN7PEPF0000009D.namprd04.prod.outlook.com
 (2603:10b6:408:13a:cafe::8f) by BN9PR03CA0773.outlook.office365.com
 (2603:10b6:408:13a::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 07:46:23 +0000
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN7PEPF0000009D.mail.protection.outlook.com (10.167.248.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 07:46:22 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 01:46:21 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 01:46:21 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 01:46:20 -0600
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
 b=fbNXc0Sa5T5BanS5qamPd7darOvEVLutqr/5/oWaVRhRw7ZwzWllrOeyebZqPxr427VwICoJw/fupjZ2rtCQVSsUzpJ3o7h6HSLahY6Mb5b1IsdEwuxd/d3uTsPGzHmaKKs/PUxJ67/tca+UTjoQel5byzhwRh5fE3hs6XMb5l3wsV7di/QyCpXG2MqGKnjY0v4E37RM+ZojthPkJrZN7xzGQ70Osxb0ZhFbhnS8NmJk/+N81Q9/aoTtzAWggEva7KcRvZJv55zGqfCEI5K91CfEbsZjJp25s41EV3kJ8fKarDDwlUye2RyIUjaanDT0cDXG+VTiN46q79JXklNlpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4pwcszPqzPJ3lRprHrhKmVmntIw1rU9YAQ1NVzCiTxk=;
 b=KvHWFDuMMlF2GoV6wr4NLACl+vs6j3EvajsVrCHs60ulqtJW5VeQhLcHXV7AoqvS3LGnfRsDSDL2STfu/Q6roF7ogPUi4b+9FV0HbEens5s7pfyMpIA6WsjRvdXCMSnZNYXub7mNaq+nqVCeCsvfW1GOqSPp40ddGkMpLbJQU0yZpJAphyma2xiXrUy0amJ9Irj4t9BGeU3HNjn9WHoInK0Ok9ms9hNg+vJkXvaP9hVGVNwp8xx7YCKXfrBhncmf871O4KDFGYGMmJTXoFmBs7F8hhcrw7cs9Gjr/Fs93IaGuFaXwz8D/GmHZN1mWTVA6BMtYE547Ykzteh0jFsVhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4pwcszPqzPJ3lRprHrhKmVmntIw1rU9YAQ1NVzCiTxk=;
 b=HLOmguLbpuMXrdy8k4WZDcgeJwQM+lp+qcyH230SeaWN5Iq5hSQP6mrEUdtgaiCDMR+o4Skci/Uszo0yw7WbnWbZ9atITHVetHfH0TV31A+62jMo9Ae15eNaEjLRAPNTp/7r2GY17+PHwDnFpYgqgqdWNdQJok8EsJalgKBReAk=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Message-ID: <037689dd-c4d6-471e-a78a-aa76b23b6755@amd.com>
Date: Fri, 4 Dec 2026 08:46:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/arm: vgic: ignore SGI bits in GICv2 pending-register
 writes
To: Mykola Kvach <Mykola_Kvach@epam.com>, "xen-devel@lists.xenproject.org"
	<xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "Volodymyr
 Babchuk" <Volodymyr_Babchuk@epam.com>
References: <20261204001627.193748-1-mykola_kvach@epam.com>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261204001627.193748-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009D:EE_|MN2PR12MB4344:EE_
X-MS-Office365-Filtering-Correlation-Id: aae9203c-472b-4c3c-103b-08df51dab143
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	shfLZi4e/5Hmguhee8ZG7TlXtzcmPFXbaLs21Z8bQn+9OHUD1S8QSOLiisUphW8N2aAjvwCD+MIvNCdzUJ+BJLXscYMJRPqATNQfRYs5fGKvrUcpPCq02AfYf36GoNZpM4yvt7DnGnXjkL0V5tdV5wJYbx3s6ClmXSEAQt1tQa1yDaGwL+oQxKINWttn3Qd5qwK5+WFWzIUQoBWG9lhW2hAsw+Fg53yAqMla/E+zcCJRjQGW25LoQlK+v5taqTQAZfJ4NNWWPRMQhE1AxwoDVfHnYAgd24k0mHI0xPZdhmu2NveXUsVI+08afK1BiQhcXf1y7i8zeVgP6pVOBLnSlaatShbjHzNrV9WTjee0mnsCdKPrbUiAtyDIjF+/wFVr8HgVy7RMSfsVFSzacE0pDOTwMYcUVWK8QlC0Pd2WkXzhyZwB1Cj1OqcKavFYe7O01ffVIKOA4Zot6Qx+YkSfBBpSkcZYngs9noRiNsIZFtYAvaPGPMORcJV3MctyCZvsc+JJfiAYRt95rl6x2lHGZ65yMaJcbV4wyDmBD113fIRvMNWKuGmWciQ5n2TURimWe/hCgNDCuXlwCBaGollYIuR5L852mo8hsn92WsUqsunlhyDC4roE9RbH3Y92RSjkCuyAWQrSn+fHa6wcc/1puFew8X+k21F0n/XAtgVGSdVoS6ySCYOcjkcaguBm9Lcv95NtlhspBnRDw1iP5/1Muw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bz9TZsFh1eP+t1Bitb4FVuNMuWIHiKLRPYBi1mB4oOwlpXQpFWOjm18CyoZOn0r4+VtUB+FUeQ+N4iCJEL+/1/tzeFmN9hJv9l6i0xDlCWEAZ0j44vK4mdfHMlj0W4eWOSkRkalGzGPB3pCb00IHI63T0P/ZG/kNRNNs+j8+UiL5MZrhUndJ4CuTP9H+vqBJ+zltCZdLAe9T4rAsLTMldZRqdpual7Ybz+0aPgdsAGcVt0frgUXypBKgJAtWyRLwPLFO6/k8ety4BPCMHMzuuBrxztVDNSB10N5n98K0oOHCdJ9XQmCFaV5IO2haEOf/R9z3zehvMzGstDLJV4RWqXO7rzrB2jGhCtqpkBF3pEdQGEoXrlCMxjOm7jNGrcQLW9cZZEcBcdydJXV8W/LkFfJkRgCuLzE3tuHuZey10q41uBtkdlHJFMdaG1cmSowb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:46:22.8154
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aae9203c-472b-4c3c-103b-08df51dab143
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4344
X-purgate-ID: tlsNG-33051d/1796370388-6EACC4E9-69CA41A0/0/0
X-purgate-type: clean
X-purgate-size: 2531
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 04-Dec-26 01:16, Mykola Kvach wrote:
> GICv2 tracks pending SGIs per sender. Arm IHI 0048B.b sections 4.3.7
> and 4.3.8 (see also section 2.3.8) specify that writes to the SGI bits
> in GICD_ISPENDR0 and GICD_ICPENDR0 are ignored.
> 
> Updating irq->pending_latch there leaves it inconsistent with the SGI
> source mask: setting an SGI bit in GICD_ISPENDR0 queues the SGI with
> irq->source == 0, triggering BUG_ON(!src) in vgic_v2_populate_lr() and
> crashing the hypervisor, while clearing an SGI bit in GICD_ICPENDR0
> drops pending_latch while leaving irq->source non-zero.
> 
> Mask the SGI bits of the first register before updating pending state.
> PPI bits in the same access and SPI accesses retain their behaviour.
> 
> Fixes: 4feaf88d32b8 ("ARM: new VGIC: Add PENDING registers handlers")
> Assisted-by: Codex:gpt-6.2-astra
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
>  xen/arch/arm/vgic/vgic-mmio.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/xen/arch/arm/vgic/vgic-mmio.c b/xen/arch/arm/vgic/vgic-mmio.c
> index d2bcb32cd7..86658a5e77 100644
> --- a/xen/arch/arm/vgic/vgic-mmio.c
> +++ b/xen/arch/arm/vgic/vgic-mmio.c
> @@ -185,6 +185,13 @@ void vgic_mmio_write_spending(struct vcpu *vcpu,
>      unsigned long flags;
>      irq_desc_t *desc;
>  
> +    /*
> +     * In GICv2, writes to SGI bits in GICD_ISPENDR0 are ignored (Arm IHI
> +     * 0048B.b, 4.3.7); use GICD_SGIR or GICD_SPENDSGIRn instead.
Here and ...

> +     */
> +    if ( !intid && vcpu->domain->arch.vgic.version == GIC_V2 )
> +        val &= ~GENMASK(VGIC_NR_SGIS - 1, 0);
> +
>      for_each_set_bit ( i, val )
>      {
>          struct vgic_irq *irq = vgic_get_irq(vcpu->domain, vcpu, intid + i);
> @@ -232,6 +239,13 @@ void vgic_mmio_write_cpending(struct vcpu *vcpu,
>      unsigned long flags;
>      irq_desc_t *desc;
>  
> +    /*
> +     * In GICv2, writes to SGI bits in GICD_ICPENDR0 are ignored (Arm IHI
> +     * 0048B.b, 4.3.8); use GICD_CPENDSGIRn instead.
... here: "use XXX instead" is advice to the guest, not something that helps
reading the emulation code. These parts can be dropped on commit, so:
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal

> +     */
> +    if ( !intid && vcpu->domain->arch.vgic.version == GIC_V2 )
> +        val &= ~GENMASK(VGIC_NR_SGIS - 1, 0);
> +
>      for_each_set_bit ( i, val )
>      {
>          struct vgic_irq *irq = vgic_get_irq(vcpu->domain, vcpu, intid + i);


