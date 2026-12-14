Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7BA606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1OdzrMlj
Received: from list by lists.xenproject.org with outflank-mailman.1530915.1713487 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdEPd-0005sR-RF; Mon, 14 Dec 2026 22:20:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530915.1713487; Mon, 14 Dec 2026 22:20:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdEPd-0005sK-ON; Mon, 14 Dec 2026 22:20:53 +0000
Received: by outflank-mailman (input) for mailman id 1530915;
 Mon, 14 Dec 2026 22:20:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Jason.Andryuk@amd.com>) id 1xdEPc-0005s0-93
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 22:20:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdEPb-00GoaQ-Eu
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:20:51 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b206ba2-8faa-0a2a0a5109dd-0a2a4502c7fe-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:20:50 +0100
Received: from [40.107.208.47]
 (helo=PH0PR06CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b206bbf-4900-0a2a45020019-286bd02f4d33-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:20:48 +0100
Received: from BN9PR03CA0352.namprd03.prod.outlook.com (2603:10b6:408:f6::27)
 by LV2PR12MB5799.namprd12.prod.outlook.com (2603:10b6:408:179::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Mon, 14 Dec
 2026 22:20:42 +0000
Received: from BL6PEPF0006C3DE.namprd02.prod.outlook.com
 (2603:10b6:408:f6:cafe::f) by BN9PR03CA0352.outlook.office365.com
 (2603:10b6:408:f6::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 22:20:42 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL6PEPF0006C3DE.mail.protection.outlook.com (10.167.249.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 22:20:42 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 16:20:39 -0600
Received: from [192.168.19.2] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 16:20:37 -0600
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
 b=As0JGbWcO9hJVTFwCynwMLg0CXtlyKwMyYysItt1dwAayKpM+vzQEvHoIWRkTxwwpveRk5OvBG3cAVEovevBlKDUMbk/SKqtQRA06VMXeCRkzAPif/TjDHMwIyxhM8kiC70Z2SxF4SYUsVKasHHnQ3ZcPiPf2sw93LYgtxGVpNCDv1SVOEW/3gxYuJ3xn7PdEIciQ5RWCF5Cjz6G2ft1BRlGPriiWip3e0UlmajSw0rqloGjhHvTh700tx35fm3j/LMRNV41tdraeshvKzSM85HavxjjrDopNv3ABfAme+7nnTlOpkADPJkUDxX0Eac3yFK8YJPBCm7RfJmXSykcLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cz6jgRQwR3CQ7dlq/rvZR3ra2xj2Ya+b4o772PpgiTI=;
 b=C+9sYD+TvKCS5ZefjiPTHy6N+eUM8iI3j6xZet08LfQE+TxH5kMoSyWKxtkA0OyPMqdthmJy48HWtjnsTGaI2WCi4F8ErqluSJvB1xGYCh0fXAdDW/nfJlUYOqHCpQF2vbLrJhye4eYnLAvmzkaCvGYGGess3EfjVMySPWB+Wp2ifsSfeCoOgpIQfZ13nU0Cjqwlr2UlzUGHxllXe03I9BA85SMFNX/IWN5Zl5NvFBYIREipepkecJCYJhwOfjDw0krvchz7ZUi9uCaIjmDdRZ6afkDOODewxUPxSwbSM0gwzf/VnNS2STd3ch+/9wPgeEqXvJTigFJKqOj1xJ491Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=epam.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cz6jgRQwR3CQ7dlq/rvZR3ra2xj2Ya+b4o772PpgiTI=;
 b=1OdzrMljyUnOpuqJt17OTb7AfOXomrvHeWZXJpAksbFvhvO1nWn1jeozUp/i+U17+Qo9ly5Y2OyA/a0unGGprW+CYqj0B2Ac/ktMKZ9hcU8unTY25HaJ7OPXEnNkgfPBUEE5I2qYq8dNFlskN1R18tEI6ByjKW6J+CGbWZoAzIA=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Message-ID: <810c6112-4355-47ca-86c3-86b3409fed85@amd.com>
Date: Mon, 14 Dec 2026 16:38:48 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 21/21] AMD/IOMMU: address Misra C:2012 rule 13.1
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Jan Beulich <jan@xenproject.org>, Andrew Cooper
	<andrew.cooper3@citrix.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
	<roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <ba7fb3c4d9bf12854a3ffbd75ad8c379501333b1.1797276215.git.dmytro_prokopchuk1@epam.com>
Content-Language: en-US
From: Jason Andryuk <jason.andryuk@amd.com>
In-Reply-To: <ba7fb3c4d9bf12854a3ffbd75ad8c379501333b1.1797276215.git.dmytro_prokopchuk1@epam.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DE:EE_|LV2PR12MB5799:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c14a6bb-090f-420c-0244-08df5a307db1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	mp3dNNmj4X7UH/1xBCkAAh7tmLJI51Py2tri+zqdSwlHLzZLZNbaCMcO/hZax++fonmKwK3uTFKTXXInudN356nVU/Zwv6HIitgBdRzTi71qUEbmRvgPTsZ7LVPPR95A9psJfSpiCcU9FG0cCVF8KuYzosKqffRMEuXmCQI4VdPOaI92CYzycr8IKmVquGKe3V2LZIuxnpTilXp/5SJQDL0ywtBZxEW8RjIvU5FsmQxX61MK42xMHFzRzLnvFEwRPCArB5tLSwv9ycLXQkzla4XHr4KzFyTZTI9/H3lqYZSSUDvixurLNaz0XUuUuMw9Zie82/r4TiKSAJO7XCEsBlgflmjPosZ65uFlpdCnnSH6v1rPGB0lQU+lRm1sfjJdurPBJoMFbYWtizIj+zS2VMR416Skv0rDC3I9zDVtEli5pVMUEQtp3KADMItFLc3zQKkTJO3QOwDHOCShdmNAoGfn+C8f/E413F1G4dZgUL2CDpLZRjz/dieg82LdOhdfJQ5Ykwimp4jrPu/Nsr8mPYj43K5i/HTEXWkLhvG9T4OvOjVWCl3wUkdcYY8cypvixm7zy4PC6lxGyqLrm6O+QaWbJqJ7rtKUJkzaFptcXGVLdFgVBmV1CJjebjSoF4Dk44eY5ue1McIHqG/FRKNgbtgshuOIG6FKlR9FS/jOcK9J77MLVwZvEPIVmRg27+u8BglptcbCrOdH6QbvgwC2/g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TITyfZNj0gYLP0i6kGL8T/VoCPo1RWECrSti8X/RASVdRlgHyPGdwCC0PCgeaMU5UsaA05i9R3G88SAs/keL3WcBtK5bd65P4t01KviWoZ7uUrxo4R7beRQNYpAxgWaNUHVPYuWf7v18GN3dwQoqNSWLiJ/rHJJArVkCfmWsB0ppy2XtwGTJ9aZLpVNgsVCBq9NsEq2Ivmn4xH5b4VFBgeFuBdF0rNACm9ZGRrzcW05xFjOUQwnhejize8p4Pg0XugY0PCI2DHCGPX27QiJ+z5//U7Zm8GydmJ2tJHO+Gvh43musJvJRlr0hlBDyB6iNEt5zuPVa0wyjtLd/kZzt929a5gXGv/jSZr+TjY2PnmS/h+wD1ZDjcCN3nvdbscz6ohN6ELKbQDal3w7s7P6qfON14FQckpIMZo4JZOLrOXopjXiMxtsxKtb6c+86PKZh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:20:42.3139
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c14a6bb-090f-420c-0244-08df5a307db1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DE.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5799
X-purgate-ID: tlsNG-720697/1797286850-F1D886C6-70E24750/0/0
X-purgate-type: clean
X-purgate-size: 424
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 15:05, Dmytro Prokopchuk1 wrote:
> get_intremap_entry() calls get_ivrs_mappings() from the
> initializer of an irte_ptr. Misra C:2012 rule 13.1 forbids
> that persistent side effect. Look up the interrupt remapping
> table first, then store the pointer.
> 
> No functional change.
> 
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
Reviewed-by: Jason Andryuk <jason.andryuk@amd.com>

