Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C6E606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HkY4+Es0
Received: from list by lists.xenproject.org with outflank-mailman.1523041.1710002 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xboh9-0006Ds-E2; Fri, 11 Dec 2026 00:41:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523041.1710002; Fri, 11 Dec 2026 00:41:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xboh9-0006Dl-9m; Fri, 11 Dec 2026 00:41:07 +0000
Received: by outflank-mailman (input) for mailman id 1523041;
 Fri, 11 Dec 2026 00:41:06 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Jason.Andryuk@amd.com>) id 1xboh7-0006Db-SS
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 00:41:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xboh6-007NdY-W9
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 01:41:05 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b1b4630-bab6-0a2a0a5309dd-0a2a4502aa62-34
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:41:04 +0100
Received: from [52.101.52.35]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b1b469f-4900-0a2a45020019-346534238850-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 01:41:04 +0100
Received: from SJ0PR03CA0170.namprd03.prod.outlook.com (2603:10b6:a03:338::25)
 by CH3PR12MB8075.namprd12.prod.outlook.com (2603:10b6:610:122::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 00:40:43 +0000
Received: from CO1PEPF0001885E.namprd02.prod.outlook.com
 (2603:10b6:a03:338:cafe::a) by SJ0PR03CA0170.outlook.office365.com
 (2603:10b6:a03:338::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Fri,
 11 Dec 2026 00:40:42 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 CO1PEPF0001885E.mail.protection.outlook.com (10.167.249.247) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 00:40:42 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 18:40:41 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 18:40:41 -0600
Received: from [192.168.19.2] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 18:40:39 -0600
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
 b=n//VPl72YCrIUieuOGiLLlftmb7z3DRGYaSsXylk9FX7TgUbFegAiLYoynudJfC6zrhPHe8rFfJwIs2NliVR9B18lDxrCWrQAz7jcTeuyX2eC0zrhx4QNSTkq58o4vVJo4hp/6icLBuaw5n1kp7YRdPeNamKjzXp1b3P1giowHHJbThWvLX6Ds+L+nssxM8lhLTjHzvlxZGarAr3AWRXPjlLSH5NGVEGhOUThWkc6rzsOfGrgOMLPkfs0kz4RjOIKnSonrLgpHU7lPFUoGeOM9BpJG9SM7dLA04TcAwgb8c4n55tsikj9baVm0DW0zKZaokjuHu29W19frq33UHacw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4o3RmHKaNd+57ixzA4n1YSkXzvV8duoT3OC4fKsk7Jk=;
 b=vkmAimIllFUM9vQMK7ZUJ+tQiOt7Mk6U0eAxQLB+fY2H7ByBpqbQTBNnisfzUcqu3i8uEUGrkPDVQO7a1qH8v1Z700thyMhmMCEOp7C38dox/EQKcsks4OD76ReLva6/5AIuks1+/3HJHZ79xKkN7DaGLMFkypc03DeS2NUMwEFuD+4BOPRDdqYmMsQWH5cJPW9QMXYClFJJ//9HNMhGJ65T6j8K6b/63RtssvzWjWOOBUQ068gsK7pdKuatq/vO4xzf11tqwMr81RNFoBxGxWQkzlICJjJ21Xm6ifoNJpeJ5mfJW4CsZnmxe/lrJYqk9B7a1+XqG7/7/SMlpfKi4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vates.tech smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4o3RmHKaNd+57ixzA4n1YSkXzvV8duoT3OC4fKsk7Jk=;
 b=HkY4+Es0H7Be2Gx0vmzOvP6u0PLe8P4T8i6W12Bh9FHea3XzP/FEFF5tGT1ecGZeM3xu56aEC38ML/5QBQY7O86yLsL+FgawpXG/1NDVx/FSfoplxeIB+hktObHKtGUauceBuDgtc1aJdymYIjcoAj9PMZCN9t+ni1AgjvUiIFI=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Message-ID: <471a1d38-ccc9-435f-98d4-9233bbaa5501@amd.com>
Date: Thu, 10 Dec 2026 19:40:39 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] libxl: Add emulated TPM support on ARM
To: Anthony PERARD <anthony.perard@vates.tech>
CC: <xen-devel@lists.xenproject.org>, Stefano Stabellini
	<stefano.stabellini@amd.com>, Juergen Gross <jgross@suse.com>, "Stefano
 Stabellini" <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand
 Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Stefano Stabellini
	<stefano.stabellini@xilinx.com>
References: <20261106231526.482418-1-jason.andryuk@amd.com>
 <20261106231526.482418-5-jason.andryuk@amd.com>
 <1796316832.8631fc262581453bbf619ec5b2062170.1a23cd3a147000c7df@vates.tech>
Content-Language: en-US
From: Jason Andryuk <jason.andryuk@amd.com>
In-Reply-To: <1796316832.8631fc262581453bbf619ec5b2062170.1a23cd3a147000c7df@vates.tech>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885E:EE_|CH3PR12MB8075:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f4c1cd5-8c78-4218-64d3-08df571f62d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|30052699003|1800799024|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|261021121427099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TJ3NdI6Eim8OUJUBGkk5r9wqYyFu4EydnvySoojWRsEXz45QtDhCrEIbnxlBtC5j4THHmd1uk7KwnwBbucVPiy7H16O0oZEJCq/g84Mf0I101l+NA170oODbB2+cX//7VXNLdLij6CdAZcTKYhI6nvAIxckS6sccskGqAU6Ic92Tstbar585Y7qzNsVwR3Chaav+fYoPdAZmsmVY19M/eNHB+8WM7qy9dtnvr3cgkxG+7mz2XPP+B4bx8Q1L4DfiLSmIlzE22nofTrbwx4fkzn76yp0oikpou3tj/h8Sa60JwqEaLBFV3cWgIExBDF+fH8Yx0elxKwuXoQVftactcEMtI+PjcJTn6BL7U9Wvl4Ri+aHVW3RrmZcfSFOSuDHUXGvSyMusQm4dDCnCV+RxfNhQ01Pmeox1/9FgfgFpyTs+zlNWTz4EFZ6b+AfzsmRg1ci0C+dFXCYbWK1X5NCsCwyVsg71LghPtK6cW4DFt+G3Psqye4QNMT/PqNRZq7j2W5CEAqyIVulmwz09eOKlfzSN34BVEXQL32AwBOm8wZb4BkhpdsD0OSarZ7Gwa9xhXRjan67OS72OjeQp3s3oYFVA/GMLc0oFp77Jw8Bm04un69MESygP++iuV3Xr7z8z77Sv8YwlBlht97/3pWjVgwQUlflp5qMKJa9ZRpETJ2VEpoa7MbWfWRbZFn72eizCZHez2cjrMJpJ4XgN3vf0wg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(30052699003)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4V9GP3Zxhbdw+gRds5+ynm3fd7I/Benrv6HfqlWBGMrtAeNmoKTmI550I/WwMkshopBO91oKz9vsagC4A0CSwkCcy0yYLCX7WOb2rmIBwP+U54TfQOoKIsqYZ2ORiej4CsL6LSN5QgPIIcjgUgNYJ+zP4s9xMdQaxDDiOUQibdpNRNL7S/TU2Zmr1OhUn9JB+3kQqaZLn3wmwhIo8kpRRBU7n4LemYDWwcpZSPgjHRe7No/3QtBdyK7rN1a65F6fCyz+BwTaFE0C8UxcEsobf31VAjsfoX2I39a/1dR+yk1ZTqN0iWykIEBuFmNGabAitOYy14ni0dKjiJkxEbJuHiPPaCIGKUSZVgim2LWzjAERvTY/5F5kR/noFozjvNyfaWYpVVPz2dvBVS3L4CivXq7clqKdzPWL2WoYpkndHy/ioW4lQ3agMRz56JytQwQm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 00:40:42.3074
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f4c1cd5-8c78-4218-64d3-08df571f62d7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF0001885E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8075
X-purgate-ID: tlsNG-720697/1796949664-F1F896C6-32769DAC/0/0
X-purgate-type: clean
X-purgate-size: 5938
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 11:53, Anthony PERARD wrote:
> Hi Jason,
> 
>> QEMU's ARM "xenpvh" machine runs as an IOREQ server and, when given a
>> "tpm-base-addr" machine property, instantiates a TPM TIS sysbus device
>> at that address connected to the "tpm0" TPM backend.  Hook the existing
> 
> Could you add a comment in the code about "tpm0"? To me, "tpm0" in the
> previous patch is just a random string internal to libxl, which could be
> change.

Yes, good idea.

>> tpm_* configuration up to it so ARM guests can use an swtpm-backed TPM.
>>
>> Reserve GUEST_TPM_BASE/GUEST_TPM_SIZE in the ARM guest memory map and
>> add a "tcg,tpm-tis-mmio" node to the guest device tree when a TPM
>> version is configured.  The xenpvh machine has no CRB device, so TIS is
>> the default and only interface allowed for both TPM 1.2 and 2.0.
>>
>> Add libxl__arch_pv_pvh_machinearg() returning the QEMU -machine argument
>> for a PV/PVH guest.  x86 returns plain "xenpv", while ARM uses "xenpvh"
> 
> "xenpv" and "xenpvh" aren't equivalent machine. And, they aren't arch
> specific. Both exist on both x86 and ARM and have different purpose.
> I think all the PV backend are only available on "xenpv", and are
> missing on "xenpvh". Feel free to check and tell me I'm wrong, as I'm
> not completely certain.

xenpvh does provide PV backends.  More below.

>> and appends tpm-base-addr when a TPM is configured.  uint64_t tpm_base
>> in ARM's libxl__arch_pvh_machinearg() is to allow PRIx64 to print the
>> value.  Otherwise the ull argument mismatches PRIx64's %lx format.
>>
>> libxl__arch_pv_pvh_machinearg() also handles PV guests.  This keeps the
>> extra_pv handling identical between PV and PVH guests.
>>
>> Signed-off-by: Stefano Stabellini <stefano.stabellini@xilinx.com>
>> [ Merge ARM parts with new libxl_dm implementation. ]
>> Signed-off-by: Jason Andryuk <jason.andryuk@amd.com>
>>
>> diff --git a/docs/man/xl.cfg.5.pod.in b/docs/man/xl.cfg.5.pod.in
>> index c12d2dc4db89..e5952d7e27c6 100644
>> --- a/docs/man/xl.cfg.5.pod.in
>> +++ b/docs/man/xl.cfg.5.pod.in
>> @@ -823,11 +823,16 @@ value is optional if this is a guest domain.
>>   
>>   =item B<tpm_version=NUMBER>
>>   
>> -Provides an emulated TPM to a QEMU-based HVM guest, backed by B<swtpm(8)>.
>> -The TPM version to emulate is either B<1> for TPM 1.2 or B<2> for TPM 2.0.
>> +Provides an emulated TPM to a QEMU-based HVM guest, or to an Arm guest,
>> +backed by B<swtpm(8)>.  The TPM version to emulate is either B<1> for
>> +TPM 1.2 or B<2> for TPM 2.0.
>>   When this option is not specified, no TPM is provided and the other
>>   B<tpm_*> options are ignored.
>>   
>> +On Arm, QEMU's B<xenpvh> machine is started as an IOREQ server to emulate
>> +a TPM TIS interface, and the guest device tree gains a
>> +C<tcg,tpm-tis-mmio> node describing it.
> 
> That feels like implementation details that aren't useful in the
> manpage, especially about the QEMU machine been used, which could be
> changed without impact of the tpm feature... The part about which node
> in the device tree is been added might be ok, or also implementation
> detail that a user might not need to care about if it is standard. You
> haven't say anything about ACPI on the x86 part ;-)

:)  Sure, I'll trim this down.

>> +
>>   One of B<tpm_statefile> or B<tpm_statedir> is required, but not both.
>>   
>>   =item B<tpm_statefile="PATH">
>> diff --git a/tools/libs/light/libxl_dm.c b/tools/libs/light/libxl_dm.c
>> index 843b8e29ebd3..ebdd05586efe 100644
>> --- a/tools/libs/light/libxl_dm.c
>> +++ b/tools/libs/light/libxl_dm.c
>> @@ -3892,6 +3898,12 @@ int libxl__need_xenpv_qemu(libxl__gc *gc, libxl_domain_config *d_config)
>>           goto out;
>>       }
>>   
>> +    /* QEMU provides the emulated TPM, e.g. via the ARM xenpvh machine. */
>> +    if (d_config->b_info.tpm.version) {
> 
> This needs the "xenpvh" machine, the function is about the "xenpv"
> machine.
> 
> 
> Overall, that patch confuse both QEMU machine xenpv and xenpvh, but I
> don't think they are equivalent. They both exist on both x86 and Arm.
> The x86 xenpvh machine probably miss the TPM but that could by added I
> guess.

Since posting this, I implemented x86 PVH TPM support with xenpvh.  ARM 
requires the machine arg to specify the TPM, but x86 adds it with
-device.

But I do see your point about conflating xenpv and xenpvh.

> I think that Arm guest which both try to use QEMU's PV backend (like
> for using a qcow2 storage) and TPM wouldn't work. If that the case, we
> might need to start two QEMU, or update QEMU's xenpvh machine to
> initialise the PV backend.

xenfv, xenpv, and xenpvh machines all provide PV devices.  They all call 
xen_bus_init() which starts up the PV backend support.  I've used the 
x86 xenpvh machine with a qcow2 disk.
xenfv and xenpvh also register IOREQ servers, and then its a difference 
of the emulated device.  xenpvh does not have emulated devices by default.

At least the naming of libxl__need_xenpv_qemu() could be changed. 
domcreate_launch_dm() uses libxl__need_xenpv_qemu() for both PV and PVH:

         ret = libxl__need_xenpv_qemu(gc, d_config);
         if (ret < 0)
             goto error_out;
         if (ret) {
             dcs->sdss.dm.guest_domid = domid;
             libxl__spawn_local_dm(egc, &dcs->sdss.dm);

and another in qmp_proxy_spawn_outcome() where libxl__need_xenpv_qemu() 
could be replaced with libxl__need_local_dm().

While both xenpv and xenpvh can provide PV backends, the logic can be 
expanded such that xenpvh machine is only use when the machine is PVH 
and an ioreq server is needed.  That would also help with compatibility 
- if an older QEMU doesn't support xenpvh, we would want to use xenpv to 
remain functioning.

Anyway, thanks for highlighting this.  I'll work to improve it.

Thanks,
Jason

