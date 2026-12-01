Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEB5606A331
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iLwozikm
Received: from list by lists.xenproject.org with outflank-mailman.1508595.1701492 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYNwx-0007mz-IW; Tue, 01 Dec 2026 13:31:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508595.1701492; Tue, 01 Dec 2026 13:31:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYNwx-0007ms-Fg; Tue, 01 Dec 2026 13:31:15 +0000
Received: by outflank-mailman (input) for mailman id 1508595;
 Tue, 01 Dec 2026 13:31:13 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Michal.Orzel@amd.com>) id 1xYNwv-0007mm-BE
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 13:31:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYNwt-0081BD-H6
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 14:31:11 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0ecc1f-bab6-0a2a0a5309dd-0a2a4502b3c6-0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 14:31:11 +0100
Received: from [52.101.201.20]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Michal.Orzel@amd.com>)
 id 6b0ecc1d-4900-0a2a45020019-3465c9149db9-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 14:31:10 +0100
Received: from CY5PR10CA0008.namprd10.prod.outlook.com (2603:10b6:930:1c::15)
 by PH7PR12MB6907.namprd12.prod.outlook.com (2603:10b6:510:1b9::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 13:31:06 +0000
Received: from CY8PEPF00000054.namprd05.prod.outlook.com
 (2603:10b6:930:1c:cafe::ab) by CY5PR10CA0008.outlook.office365.com
 (2603:10b6:930:1c::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 13:31:05 +0000
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY8PEPF00000054.mail.protection.outlook.com (10.167.247.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 13:31:05 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 07:31:05 -0600
Received: from [192.168.31.141] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 07:31:03 -0600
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
 b=N7d/liKnRzYlTvBVuFT8Pj7siEUjHnNW+tyaU9AINQssOHeooRN1b9ehCRW0EAvUbR3Wp0N6WIdefbJDLZUpI5Urw0XEuCu+pfBhn4Gx5UpDmMlDLLYbGXeQ3LRjhY4KeGvlzkvC79Cgax4puoWA9dVsGLWtOWFTmMHoe3SrH7CGLvqRMVEk1UF47SSFQNSaUjDlIqstrkshpo74KOLgGugdVRIDRb7SvcQ6PRPCvFjgrJFPC0DbZEF+yPqGm/gGHyoS2GzEdXh1+hsi49rNYJ2XiBP07B6JNTZ1sxqbnDtXHxXa6gmna2DVK1OVRyWee7v+XG8hBQ5v8KcF2SoZqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VsNv//Nc3vgSyuob1yA9nH9OvW7hU0TO7LVaGdMOD70=;
 b=qbe4QUTcIEAmeoLeaB/YOE+HGO2tqYk/LfEKt0yNxJaL22GxE1vzGtDsXi9E9tW1D3Iy1APqRrGz/jSgDw/lB5iteF17IIEkfqDKkFWEaJC+wx6wNc5pg2deMSyD9I4V4a6XcqDMCLPfHJUN6hG3crTCaijemka3OPHsvrEoF/7iimQkoTCm025t5kP8d676tTG/v2Ee+UpYo8iL6wSOcdqNmX6lp6qvKCE3XenPIFrxL5r6EtfDeJ7ie4C+vPdaRiJO9A+GtgPtfXaB32bp8vEYTc05zhxsb75e3VByX8+uCUnRiTrh8S84a8IilKTTT8KZGKCkqolbcvHk+hhLZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=valinux.co.jp smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VsNv//Nc3vgSyuob1yA9nH9OvW7hU0TO7LVaGdMOD70=;
 b=iLwozikmcUbQEZ1awI15w6ZvlgTnWy01r1mLd6VJDr27trzG5lgUu41rCK/J9Un6h7T1+qWXoGJ1KgGLQyRLDspu50qgYp96o0vSfkLtaqn37t5De0kOjSYdL6b+LMhXzed8+mNE4icJosVxRupEHbwfEyzM39rTILJghV5VEOo=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Message-ID: <feb61c22-1bc4-401c-a4ae-c5a676fa4895@amd.com>
Date: Tue, 1 Dec 2026 14:31:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 5/5] xen/acpi: Do not pass ACPI PPTT to Dom0
To: Hirokazu Takahashi <taka@valinux.co.jp>, <xen-devel@lists.xenproject.org>
CC: <jbeulich@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261130065721.95202-1-taka@valinux.co.jp>
 <20261130065721.95202-6-taka@valinux.co.jp>
From: "Orzel, Michal" <michal.orzel@amd.com>
Content-Language: en-US
In-Reply-To: <20261130065721.95202-6-taka@valinux.co.jp>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF00000054:EE_|PH7PR12MB6907:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d1d2ff1-5ded-4634-493b-08df4faf59c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022113327099003|261022075727099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	uMN0P3BORZslXJBRpwNzixTWgP3wXJfX1qJqQzrHjqFP7F0LaH3JcSeZWnpkxHkiUHCiAj6bibiRqHDh2dGpyFT077wCqL9iQpqGfnWJ45Pi361/gjMXdTD4PNBTI8pkIm7nSnNUESjUr0oNgpS35DOO3NwbplcdvY2pCQeCEP5ZLlyj7bX7i7AwnOj2CZZYC4soRQYa1R3nlqtw5XM7W6bX5c98nG4yhvCnlHNR5Xe1qKatRkNfDYJs+/drFbYwxjVivybGtndvSCOudkwvjJMiOjueIEP0V5bUSRQLGWXEMZS2rZ3VMbgaI+4jG/ZONcZOmmrkNs629Li1LW5WVw9WljXuAJkVpTlp25N5HlzHOQCcfGtg3Whu+rm6H82bccn61vg9PWWoNU/3MCXDwp2lwmLzJzePOMg8cBB4C84uLyMtYSoOsCAoUXbsxErvlObaPK4kO2RrNU96Fs2+CeQpWFV4J+WhLRBH86V7C2F1fCkPIHM8km8N/IdFhq5e9KRKEuEktHIAtRg6Pd/1/xol4V6qFx0MdLLtvbtwsbTFvLNoEsGeWEwCF1LCj9meWDK06vj9/pUNurxzLIDN8NhGHpFeQ6pcVIzP5hJktviZUHAUtrPhqfd7pnBIKeaf9oGuIzN20S99RrkvB/YI0dZnTJ7AGEJmUourCkvFELbByzbTV8KUusZvfnxtbv2f/9p2TzenpBbCA+Iuo2DIcA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	T54N0IWcgW0/LBWYAWn+SvLyM9vM4bJ8oCBWxky8y9aVUn5kjqThzqmadXU5zZ098b/t5DeZzjtEgKghpfK9+xXXRcQAWtsbHOwuOrPF2VTfUKHS/aOV/gvolHWzcS+izhtYukQkdvTaJesGYekftrTC6el8N4YfvRVS3khZFjxHXcxk4mGjh6gE7TwevIR2+VPqzObOxwqCBAu0Oz8VqDrqQXazUQhnoIqK/PYC2KojCjfiKCo6q5/nUeIQiemgJ3JG69rBkNJ6yHYhbxaheriDyY3EwW7bbN73Rq136Z2MvWSIr9+dEdDT4jJgQfX36LRGb7/P9OkQdzBB0POnbuZZrDFCst+EtQUaZHelZxYjRq3KWBJ5ngl/jGVLR75UyuZHDlVyJy/77kAGdgrBS0OxQncbk9g1w5TkWs0rhH16H9iZur6riIstCueZ1tjv
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:31:05.2994
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d1d2ff1-5ded-4634-493b-08df4faf59c5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000054.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6907
X-purgate-ID: tlsNG-720697/1796131871-F33936C6-F1A1D061/0/0
X-purgate-type: clean
X-purgate-size: 2413
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30-Nov-26 07:57, Hirokazu Takahashi wrote:
> The PPTT received by Xen shows the topology of the physical CPUs,
> rather than the vCPUs used by Dom0. Leave topology-aware
> scheduling to Xen.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v13:
>  - Do not pass ACPI PPTT to Dom0, as PPTT does not represent the
>    topology of Dom0 vCPUs.
> 
>  xen/arch/arm/acpi/domain_build.c | 31 +++++++++++++++++++++++++++++++
>  1 file changed, 31 insertions(+)
> 
> diff --git a/xen/arch/arm/acpi/domain_build.c b/xen/arch/arm/acpi/domain_build.c
> index db16f7fa94..89c69e647d 100644
> --- a/xen/arch/arm/acpi/domain_build.c
> +++ b/xen/arch/arm/acpi/domain_build.c
> @@ -263,6 +263,34 @@ static void __init acpi_xsdt_modify_entry(u64 entry[],
>      }
>  }
>  
> +static bool __init acpi_xsdt_remove_entry(u64 entry[],
> +                                          unsigned long *entry_count,
> +                                          const char *signature)
> +{
> +    unsigned long i;
> +    struct acpi_table_header *table;
> +    u64 size = sizeof(*table);
> +
> +    for ( i = 0; i < *entry_count; i++ )
> +    {
> +        table = acpi_os_map_memory(entry[i], size);
> +        if ( !table )
> +            continue;
> +
> +        if ( ACPI_COMPARE_NAME(table->signature, signature) )
> +        {
> +            acpi_os_unmap_memory(table, size);
> +            memmove(&entry[i], &entry[i + 1],
> +                    (*entry_count - i - 1) * sizeof(u64));
> +            (*entry_count)--;
> +            return true;
> +        }
> +        acpi_os_unmap_memory(table, size);
> +    }
> +
> +    return false;
> +}
> +
>  static int __init acpi_create_xsdt(struct domain *d, struct membank tbl_add[])
>  {
>      struct acpi_table_header *table = NULL;
> @@ -298,6 +326,9 @@ static int __init acpi_create_xsdt(struct domain *d, struct membank tbl_add[])
>                             ACPI_SIG_FADT, tbl_add[TBL_FADT].start);
>      acpi_xsdt_modify_entry(xsdt->table_offset_entry, entry_count,
>                             ACPI_SIG_MADT, tbl_add[TBL_MADT].start);
> +    if ( acpi_xsdt_remove_entry(xsdt->table_offset_entry, &entry_count,
> +                                "PPTT") )
ACPI_SIG_PPTT

This patch can go in as a standalone change.
Reviewed-by: Michal Orzel <michal.orzel@amd.com>

~Michal


