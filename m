Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDD5606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JdotlDFB
Received: from list by lists.xenproject.org with outflank-mailman.1521172.1708705 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbjG-0003O1-71; Thu, 10 Dec 2026 10:50:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521172.1708705; Thu, 10 Dec 2026 10:50:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbbjG-0003Nu-49; Thu, 10 Dec 2026 10:50:26 +0000
Received: by outflank-mailman (input) for mailman id 1521172;
 Thu, 10 Dec 2026 10:50:25 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xbbjF-0003N4-0k
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:50:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbbjE-002lTZ-DW
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:50:24 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1a83eb-e002-0a2a0a5209dd-0a2a4504849e-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:50:24 +0100
Received: from [40.107.201.51]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1a83ee-b57f-0a2a45040019-286bc933f695-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 11:50:23 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by CY8PR12MB7729.namprd12.prod.outlook.com
 (2603:10b6:930:84::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:50:20 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 10:50:20 +0000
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
 b=BpNG9UPEMMFj8XaF7RLli3hz3ChF9rPX+zpCDarl/EltKrFnSD2hrq9rBLUah7jj+hkvj8s76LKGdfjwqkBpxmjm/MGOxosp2AV4mqQMRZzGJ0egkQb0qIlglp1K098FuhX0zuoxdEeAlrcd0Zgi4/k7IFAf1+V8SlS4hVYMyGPBnsPMY7+v7nyldCbBzpWqQtpyVEWY+hGf/yRnsiA6m/4M2x4/2eMARGVwju7VskCLtwMB8Tj0Ohh8GpgGHEaILnSWS6Unbv6E8jgdB2UV5uxyv5ff8oKtqzWvXmgqGHdzYWbP9NiR6xK6uiDe41+NL21UfZx/oKkwzxnGNQYsuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tpMrwbxRMDaj6IBOrozN88xHZ+9Rr3FA5M+BdcMM4Qo=;
 b=hZgAiv3GD1AW1z7/SRcpXAGeHRhvl2T4ZkinGfiwqRGCBh7mT9mlzE+yfWudtmgNH5mPM3/C5B2sV4O9UbKj76ZDtrnDqmWIM9oI+JkfIpeQt8bo3wjj9pT1kQq1TASb4KCK/gS9x3DpJuWC5+1nNrxi134GZ7EjoXowjzasq+7Bu3CDxbRQvVSlXErFRm44VskWfZOu6SDNI2MMh/60JubsHlUwxQ2QfDDK8uSO82Q4Y+c1r1GXDDO64KMFcLkQhZ+Z17aWpjDbAaWKeTkR/7FPUaulOaJc2Q+8SCDtXNoQRMQFiM7wGVjEi3LJWjHrnMsHy5w1XHl1k3mV0n1TMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tpMrwbxRMDaj6IBOrozN88xHZ+9Rr3FA5M+BdcMM4Qo=;
 b=JdotlDFBkNbSPzw65qbMHCzYHCi/Iqvkr24AZhsxR8bsEYwloIQwbZLwzPbqG+lpKMIkJFEputROcthS6hZZ0Kl09OtzkeFnyNgJTJKVdkWFZBK6d9uvUILK4vPr6oEDZdcHYvnnWR49cSNC7M3ZPK0bTNM2fhdv6Y3rHwCp+Hs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Community Manager <community.manager@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 2/2] xen/mm: refuse to deal with special pages in guest_remove_page()
Date: Thu, 10 Dec 2026 11:47:15 +0100
Message-ID: <20261210104715.42416-3-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210104715.42416-1-roger.pau@amd.com>
References: <20261210104715.42416-1-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ZR0P278CA0100.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:23::15) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|CY8PR12MB7729:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a823878-1085-4c24-8952-08df56ab6290
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|10067099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261009223027099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	RkX83HIaWVZxeol8um0Taia9auvERyOdB0Ot236ocvDZ7YRv+AMtsSHqmzxMeb2MjVJJyV3XPpcQ8mW5out9KyTF0RtF/v0lNHAZAbRsEahXEhVtnWCDGw5RDIa1Hv0+WowK/ucnSYi2ZPaLU1oixvxAP3uobYJsezTqYgv09U5FOnXDEpJZbQXzMQGCBVu8TfJQJmzddcDwJpL5Qf5s1yVAqZ7VbOpUI1Sr4UNgeoJ6MnAkvUNvUZ81WRabIOi8h5Ox0SCCwptO2VlJvesSJbMwPpL922TBkAuW9b9WwmQXE93qYQj6kRqLhJozK/MYcvQP6mFe6MslXJcvukzufXIfHLU9Ixa1LzzXYbBlE0oNaIOA76jdfn9/nM5q8mw9QGUDNke1JnPA+CCIVMAHYPDEt7m4XNLUXuK1DGhmcmCuv7Dast/NLky8XnUCnjdZvUfnanm9wEj+1tN6D6lwKK/NKHN7VKEpGXhfWzWMQOrX/w+X/FJjrQU+ndasQarQuOWOM7SOnJ4N2SisSOW+TqxxhwNhElpvUxrwk7VxpaVKUdcxeL+5oV/jFzfb6iuzw9tQSieWXW3uxakmWvBCdQYEzbZZ4eV3OH7UteZRxYJX5pGXKve9yMGik6gAwsSX
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SkI2WEMvVHdCb25OR1ZhcExINWduQ05UQTNLKzJoYmhVY0lDZEVOcGE4dy9v?=
 =?utf-8?B?ZE0vR0sxOEtJeEJlb3Jid2RvMXRKS0F2RUhWSm1oRzA4aHVFOUljNnpRRVh2?=
 =?utf-8?B?MUw4UDlNVGp3dFEvZERZSVp3bzBYZVQ2bHhTbHYwK2F2cU9GNTJDNUJVbHlw?=
 =?utf-8?B?djdWYkNaV3JKMjB0K2JjYXJrdHZBSVJ2WGdrN2JqQlVScmdVMzg3WFYrQW94?=
 =?utf-8?B?VHJES0svTGY4cEwwM1BHc0F0b3RXN1JrUVVpMjRIU1h5OGRFb1lhSmZxYTU3?=
 =?utf-8?B?a0VIbTdPTDk5MHJjLzdIaWxpWWZEVlZFb0JWdDY4a0Vla0IvTWJTR242dWVT?=
 =?utf-8?B?Zng3VXJ5VERValZYZUl4UVdKcFZ0SVVqZm1XWGxHakZMcDNRZE9Kdm4wQTlL?=
 =?utf-8?B?V1dCYjg4VWV5VGR2YjYzeVcvRVJhQ0tCeGlhaVpFMmoxYlZWVmIrVGd4b2JD?=
 =?utf-8?B?eFgvc1BoOC83eDJvV0h1YlFESjZSbHB1dS9ZS1EybGQ3cy9VN0RlcnRTUlZZ?=
 =?utf-8?B?K2ovYlBPYTQrc1RVbjM0SFZEeFQ1SlVLVzhSL2ZzRWZYOVRESDhua0ZhRjBV?=
 =?utf-8?B?cmtvY29MQmVybnY5RXQ3V2toN0IrS1d0UzAwU0dEOEIzbUNxVWxFU3dBajFB?=
 =?utf-8?B?cmVYbkoxSiszN2tNTElsMjNxa0l3WW1GTVYyaEFqT3RKNUM2ZGpVSVhaNjh6?=
 =?utf-8?B?aHJVMmpjWHh1WTFiVmxpSXFVWVpnOUN3ZlpqbU1OLzk5L2JGZFV1TjhJNmY4?=
 =?utf-8?B?WnZoNUtCOUZ4Vml6RW1XTVpYVy9Jd1ZJL2xtd1RZZmdkR2V6ckZiSitucGJh?=
 =?utf-8?B?SXo0TXlYUmllczhRTStabXlWM3M0b2ZER0ZKM3IvSnNnajFwNHV1UnNLZXVB?=
 =?utf-8?B?R0lHNXNuajFJcUdKdUhGeGNlb2ZPTTFTejlVVkhIT2R6YUNVRys1bEY2dFdQ?=
 =?utf-8?B?b1lvREczbklTdHpncVRpMjZkalR3UzZ6ckZxSFJTM2ZsaDV0VzJ3TG82WVZU?=
 =?utf-8?B?L0IxUS9OZFZxMllJdjhSUUxmK1l6MzBGRjZrVDUzZmpCNm1VS01JalAxZXZu?=
 =?utf-8?B?MHg0dG1sbkNEQkRzWXI0TGVNWmRQdjNwUTRCUHNmVUYxVGtsRk5wVVZCZWVi?=
 =?utf-8?B?S3lZbWluMlRqc0RtV0FVbzNGOVc3Nm9NcW81SUJ3dkxsbXlJTmFkYjJBeUcz?=
 =?utf-8?B?Q0FDeUxzRGF6eW1EeFFvOEg3eEhsbmQrdjVlcGYrb0xCU3FlbVlYWkNRc1J1?=
 =?utf-8?B?dy9LRlJBVXNaMVRBWjVENmhpRkZRUUhMZitwclZQZmtzK2pBK280K0s1N0N3?=
 =?utf-8?B?YkVDTGtTbXp0QWtPV2lIRTZnbnJRQnlpVTVvRVdLVnU0aURNR3oxNjFlYjBL?=
 =?utf-8?B?aW1qMHBRK2dscHdIaDVFMjlGRDY4QXo4cTc2L1pCV3dzUnhkZkZwa1EzMis2?=
 =?utf-8?B?ZTVYUm9qL0Z3NzNuSTdhT1lBL2IvVU44eWxyUFNZbjVxZHFoMmkxTFRNeU4y?=
 =?utf-8?B?ZjhsR2dwa0dHaWg5MEZnV3hNWWhLV2pCeVdGOS81NnRFYWVWMlVrVHFKU2JH?=
 =?utf-8?B?dGpWNkpRdUhLZHNOWjB4dUVPWUVjSXFOUXYwVjhBZTJrdXNuOCtuRVVtSkFv?=
 =?utf-8?B?VEhxSWZoek8xMUh6ZlB4TXRPK25ZcGE1RXFZa1pWajgyQndvMWEzZ2FzZTVH?=
 =?utf-8?B?bnZpUUZ0cFpabFZza3pKS2ZiNDZNanJwYTdHekQzYVoxSE1kWWNXek1tcTRX?=
 =?utf-8?B?UEhVWTc2ZHdmYy9OWEYyQkFOMGZ2RVU0N2RDWHNLaXNwZ1ZueE9tb2JRd2hX?=
 =?utf-8?B?ZW9Sb280OURITUJQanFoTEt1VnJ3M3A1UTdRVWoxYWo3Y1hZdVlzNDRIbHV1?=
 =?utf-8?B?VmpXYjg2Y29adjMrL3BpMWFJR3F5aGZ0N2JuTFVNem9mWXMyZnhNMXNWMTI2?=
 =?utf-8?B?ZklveklVL3RlTnMxSDdtR3dIeEZEMXJvR3RiVGZOUi9PRXhBQ2cvQUdSSlVT?=
 =?utf-8?B?c21WK2JLSVBjTWI4L2N6eWVxMGR5WnhKMU1HZWpMMHNXNldDS013NWsyR3NB?=
 =?utf-8?B?aTFwTzQ5TXR6am94VGluSG9ydEFjRnJnS01ZU0ppUzRZSk1nVDR2RUw5L21n?=
 =?utf-8?B?cUhRbnNFMHhFcVo2K2U3ZUNNSWs3cFowdTVZSHNpZldieGU5RkhSVjJPZzcw?=
 =?utf-8?B?ZVEwdzNTQnhkam5KR3dCMHAyQzB0dmR5MXo0MkZLTzlSSnl5MG84dWtzTHlJ?=
 =?utf-8?B?dEcxWTBEU2Z3WDdUYmpRanIzNUhIMHdlRVpyMTBzZDJLVVdsaWlvRm9jT1Vx?=
 =?utf-8?Q?BNsASAhHU/SOh17vrE?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a823878-1085-4c24-8952-08df56ab6290
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:50:20.4783
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4YT4COtXZJyK5GptjHp2hIBCv7iBbEeyi3qD65ED+FAq0Oi8Apqk8zscPjQ++dJ2Xv5OuOMUf99lnU/+ircq1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7729
X-purgate-ID: tlsNG-ebf023/1796899823-585C7B50-3678B2C2/0/0
X-purgate-type: clean
X-purgate-size: 4071
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

guest_remove_page() logic is designed to deal with guest owned RAM pages,
that are freed after unmapping from the p2m.  Special pages are not regular
guest RAM, and hence should not be subject to guest_remove_page().

Otherwise the shared info page can be unmapped from the p2m using
XENMEM_decrease_reservation, which drops the allocation reference and
leaves the refcount of the page as 0, with just the PGC_xen_heap flag set.
With a reference count of zero no further reference can be taken on the
page: for example the control domain can no longer foreign map it.  Grant
table frames are affected in the same way, and PV guests can likewise drop
the allocation reference of such pages by passing their MFN.

Return -EPERM for special pages, as is already done for p2m_mmio_direct
entries.  Special pages must be removed from the p2m with
XENMEM_remove_from_physmap.

Failing to take a reference to the shared_info page in
arch_domain_soft_reset() should now be impossible; add an
ASSERT_UNREACHABLE() to the error path.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
 CHANGELOG.md          |  2 ++
 xen/arch/x86/domain.c |  3 +++
 xen/common/memory.c   | 15 +++++++++++----
 3 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index b6c3193e139f..110925bc748f 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -10,6 +10,8 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
  - XEN_DOMCTL_DEV_DT's, FLASK_[GS]ETBOOL's, FLASK_CONTEXT_TO_SID's, and
    FLASK_DEVICETREE_LABEL's input string sizes need to include the nul
    terminator.
+ - XENMEM_decrease_reservation no longer removes special pages; use
+   XENMEM_remove_from_physmap.
  - On Arm:
    - DesignWare PCIe host bridges use iATU window 0 for config space by
      default.  Use "pci-dw-legacy-cfg-atu" with hardware domain kernels
diff --git a/xen/arch/x86/domain.c b/xen/arch/x86/domain.c
index 8665116d2559..1b60046627da 100644
--- a/xen/arch/x86/domain.c
+++ b/xen/arch/x86/domain.c
@@ -1055,7 +1055,10 @@ int arch_domain_soft_reset(struct domain *d)
     if ( owner )
         put_page(page);
     if ( owner != d )
+    {
+        ASSERT_UNREACHABLE();
         return -EILSEQ;
+    }
 
     mfn = page_to_mfn(page);
     gfn = mfn_to_gfn(d, mfn);
diff --git a/xen/common/memory.c b/xen/common/memory.c
index 3abdf27d2d3b..8f4561cd2dc6 100644
--- a/xen/common/memory.c
+++ b/xen/common/memory.c
@@ -441,7 +441,7 @@ int guest_remove_page(struct domain *d, unsigned long gmfn)
 
         rc = guest_physmap_remove_page(d, _gfn(gmfn), mfn, 0);
         if ( rc )
-            goto out_put_gfn;
+            goto out_put;
 
         put_gfn(d, gmfn);
 
@@ -452,7 +452,7 @@ int guest_remove_page(struct domain *d, unsigned long gmfn)
     if ( p2mt == p2m_mmio_direct )
     {
         rc = -EPERM;
-        goto out_put_gfn;
+        goto out_put;
     }
 #else
     mfn = gfn_to_mfn(d, _gfn(gmfn));
@@ -480,7 +480,7 @@ int guest_remove_page(struct domain *d, unsigned long gmfn)
         if ( rc )
         {
             mem_sharing_notify_enomem(d, gmfn, false);
-            goto out_put_gfn;
+            goto out_put;
         }
         /* Maybe the mfn changed */
         mfn = get_gfn_query_unlocked(d, gmfn, &p2mt);
@@ -502,6 +502,13 @@ int guest_remove_page(struct domain *d, unsigned long gmfn)
         return -ENXIO;
     }
 
+    /* Special pages must be removed using XENMEM_remove_from_physmap. */
+    if ( is_special_page(page) )
+    {
+        rc = -EPERM;
+        goto out_put;
+    }
+
     /*
      * Since we're likely to free the page below, we need to suspend
      * xenmem_add_to_physmap()'s suppressing of IOMMU TLB flushes.
@@ -529,8 +536,8 @@ int guest_remove_page(struct domain *d, unsigned long gmfn)
     if ( !rc && !is_domain_direct_mapped(d) )
         put_page_alloc_ref(page);
 
+ out_put:
 #ifdef CONFIG_X86
- out_put_gfn:
     put_gfn(d, gmfn);
 #endif
 
-- 
2.55.0


