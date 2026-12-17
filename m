Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B64F606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZM6AlNEQ
Received: from list by lists.xenproject.org with outflank-mailman.1538189.1717478 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaD-0004cz-VR; Thu, 17 Dec 2026 19:56:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538189.1717478; Thu, 17 Dec 2026 19:56:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaD-0004cR-Pd; Thu, 17 Dec 2026 19:56:09 +0000
Received: by outflank-mailman (input) for mailman id 1538189;
 Thu, 17 Dec 2026 19:56:09 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaD-0004UW-53
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHaC-00FI2s-I1
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:08 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e43-e002-0a2a0a5209dd-0a2a450ce90e-34
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:08 +0100
Received: from [40.93.194.18]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e56-f479-0a2a450c0019-285dc212d1fa-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:08 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:05 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:05 +0000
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
 b=LlO9mfKQPZ4lPF4snXoA747gRVii84qwP2zEAbIU8K2XW9yKTTraVBetnZXcrx0OJnVWueggTM/kh67EMzjKxDOubpOdrLEEf1bh7MT8FovbnklBp5z6jt14W0amTPqhc5iDt4VSMaq2ObmLPIysnbdewl7qr2Tmh16najgdWbz8ymkLuhN0hIy7JSy8DXh5EnEvaupwDBoaVxlZckoRrc1wC1J/IrW/4L02pOxaUJFeAk19gzIFtIJsAkjunweM9R2RGfssZy7Uybwzxg3PJmYRzT3Mr4Xsi98KMXQGTIev9/IuLt6C2tZx0FmRmHxK7hWqZacZWPxbD4vDO6hkfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4MNneOLQ5fhLV6YcsCsPmtw20l4fXv+hX1H5RW5KS/c=;
 b=bdXouWI/1b3wETFO2ldcwviLOQ3m6QMsuFGGuXNXSSlPPbDL3LuO5DojufRmBy999MKgsZy6mjvEqISJpaUq1Ts4Kvg4nZNxaLdyJu2B9GBXcrDYaKoRXp4rHIhW9to5LJND6Y48/EOe4sQJ4/hStnx2vCJjlGfSLeHwxkx+OBJWrWH8ooVdTf5wAHCXRGw63kEIr1FioDv/MHcQYbRy0IPngsWW5uFirHRSucTZRjTjx7tnGe2B32M2n2f0WWyArfFVoypRYAQq9zzWaW/Ei1DUHM94KPJ7804qGdZFgNMPeht79xYTtowC99PMFCjuNnYBAYPV20ZkdaOMEH5BDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4MNneOLQ5fhLV6YcsCsPmtw20l4fXv+hX1H5RW5KS/c=;
 b=ZM6AlNEQCytaeerpjBFW1zrxzm8Bah3yXn8z3P4/2f/1vbdOdFLBDW0FeGMP2X62RPjV7vFB+Kzcw+e2nD3K6D1Ux3CpD/pSUfr9wqyVkrTH54aXkW3a05SK5g5W5nxXuoZcWhzJ05Cs69gJ6T7yKTCZOn0GhryjkzUE/kVcePs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 26/39] x86/p2m-ept: set the invalidation mask when the TLBs are flushed
Date: Thu, 17 Dec 2026 20:50:48 +0100
Message-ID: <20261217195101.15369-27-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPBP307CA0002.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::14) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: 677df2f2-7cc0-43ab-2fea-08df5c77c8e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+86U9k7F8BqkNrIp8WfYx/g2N80rGh9HuMbWxmReNsORZ0cH7cdaaezghk/bDkZqNXH6BPia+Zyz58iae9d9ol3G9YN4w8HiR0tmVYWRdBnb9RTlClkOl6oYG99F206gLCCCRLlJy0noEk0USD+uZrfmb3Q2Fx35G6BlOQQwIpqLe1IGXIme180gPn4o67UPG89Ikhg4/YzLR6BQtuFNKY7HPdVcTb/ZAOJ+JFm4Fx6fA1rO6EhgMHtcwFhF4/f+/TdkCLohE8aau0BNig+O+jr4oktdCEHN6I357LijSn91f+/INW6GZ5HSMEgKRGTp3XbNzga5CUGsbixg2wnZqKRO85Fqhxka3s4f7sv2cXaKynWwzlcaTQOFXuUKO24oBI+vEzoAbMdtrAb4DxqyAupfU8QLTqn8i9DtIFwbGz+qtLVXqS4v3+gmimGMcw1R0mpwRyxaxLC73E3iP0pCkCfl21dCvw1tVo+o+wt7hhWC9bHhBTq2YWVLLlnSg1YSwIAP/bldnmVxOKbYrFoKAfdiOpgy6Sg7L2jxnPOcYwMdg6WUiDgv7yd44/G8PKNYAJGNZunQu0TeAM6Pc9avSwFUJUCGxR/iPkCutwZZuSoCXszBH+e6vopOSp4NX9FB5DF0E/3wlK9ZCfB3BJgbrhpQq2aZswglhTnJUvGNHXI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8tOWVjkRfM+v+u5DnqDkJJBKbAbkR5TKjzoPAIxVgryyUPls1eC0qU91titK?=
 =?us-ascii?Q?tmDPkObZuAWA0KJRJsOoyEIj2myzQJRIsRKbVtksrPDDhP89q7Aub4xemuZa?=
 =?us-ascii?Q?9RYd8jWDx3HzPXRlDi75uL6WvksNKaoIWXY5DxGICqKzNByDbNSaiA/l7fIQ?=
 =?us-ascii?Q?CzUELxcNgspNwzqPirBLtp4+HHrRVcNo/ntF9TW7/GBYP4I+Sx+LMpJJjyuy?=
 =?us-ascii?Q?1lMiY6Y/U6koX9gohVtlM/OFaAfPlrr+JAl3DRTSEU60RD7gV19rTgfkQKL7?=
 =?us-ascii?Q?jeVJUFxuTIGauXF1f+o+Km0O1RuCyF0eQr1erbJ7wfGNFRtVpOaK2DBLbcWO?=
 =?us-ascii?Q?pRK/PLxHLoz8tjC72Fwe+VCLT3raXqJZBf9xqDXduibV++MHn0+hSPiwvWP2?=
 =?us-ascii?Q?MbgZ14zoC1LOe2bTG2sZtTIxRJw1y8GHtizFqLP+2UjfAylSzUNmgL8FmOye?=
 =?us-ascii?Q?YA2pDkXhRkjlJpSzjPQfGjCpDxUAHm9JrgIqkhemJ8oRiiLDBHOv4OXyNDPT?=
 =?us-ascii?Q?guEnJ9Ro3RAKyuVdsfAP1dORX6sZBqJxeNBr8O2bwcCJRneZWDgpl83HiQPc?=
 =?us-ascii?Q?Or/j1fdKo4MToJYdy3mjYACAs3/u7pH+2y+MmZiW/OSqm3ao6ULyrVyF/6hQ?=
 =?us-ascii?Q?7nOZDKtxGb0ue+ERJx745Muiybf1rrT0i902I8lk5fXP6Yr0iOnbBIOP5dAv?=
 =?us-ascii?Q?FqpLCpNb5BDlUTmmYvw2Wl6JafLw8cBPAScRWIZqAh78TGfbswANZcn7ypoQ?=
 =?us-ascii?Q?drx4lWjn9aE75wWkbkDFRTiyLvUOYjgcIZicx/MTJLB3akMPxtGKBeTXtoFb?=
 =?us-ascii?Q?HftEbu/OEwyEuJ0Mm3BbD6G7U+x7V0Zwu8E1GmOei/+OjP7q9KBIHjNNzj5o?=
 =?us-ascii?Q?EzeMPfZagOeyrS2YOlDYt9STwaB5ws6Am8w+450/8WQVv2LeXjjQFQpVbT3Z?=
 =?us-ascii?Q?2hrGxbfR9l5t7iyjVIptCJzyHLDKfI9PcGxeEw2CMi2dejhQzntQyradkSJx?=
 =?us-ascii?Q?p34Ezyvnz8Oo0KpUJ+2zqS5PKyOpuHNFPVlEINxmB92eMmIDgbCUbb5e80u1?=
 =?us-ascii?Q?+PqxfrL6rn0OJXfvI/8pZrfw2GD6baVfdSgwUoNsjhiVLi5aBBpJ8qD8eC/C?=
 =?us-ascii?Q?0oYvHIF3qGh6ciPfP2xREFzHsqJzED9KiSFIv0HABtRW9/PKkwvly4Whdbh4?=
 =?us-ascii?Q?7nxQVygP8WsjYM6IoqgcnsdvFgPSCzKfsQw5g3goRghrDJRL3jKPQr8uTjk+?=
 =?us-ascii?Q?v/a4zpyXdgYhIgj0ZB1Oe3TdnjDc+K8LsV4SQRtZ118H1dA1a/V7jyRWi5iI?=
 =?us-ascii?Q?VNOhWQ0s+vUoiHAMFQQCTD9k02p5IMzFDrKHC+8Tlm9AWXvZ+GFmWDBRoSuv?=
 =?us-ascii?Q?MbRA3XTOkgvX68bh0s2kZ5EJY44/sMEbFrujuYF1ZMX2W/lE0+WON0ESesMR?=
 =?us-ascii?Q?ObA3WZD0jXambWcDq8nwRGNAFbd7YKj77pyH62nMSpETkvxBsJMOgVCKd99P?=
 =?us-ascii?Q?aDrvxDKDM16Ew6sYTrKfWHXz3zgVGOvWsWyprnT4gfzT/vbeG44JGSuono7L?=
 =?us-ascii?Q?PK0bv5zX7ehGNJ3g9XbNR54j6aqoB+XObB+kssmW29HfAhHBdFOCdSvEirEX?=
 =?us-ascii?Q?4b552qzp+YtAWBaSDUo2Pp/n05i0cwurSFb66o4yomKQcUfVpHLAC7xBSuon?=
 =?us-ascii?Q?5gUAHGEOZCTrc1n1vCViUb4FTBc4erViOfNsuy/lwPAkwi3m?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 677df2f2-7cc0-43ab-2fea-08df5c77c8e6
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:05.3118
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wLKIFmkN/HAbWjruHpdZxQbLbFpgXKfXNnUFMIyTFIMpmp5ef0KwYzKPVkp38qYYd8EoEa8wmJrB7lLyjXA/RQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-d25034/1797537368-50520A5B-01601C52/0/0
X-purgate-type: clean
X-purgate-size: 2244
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ept_sync_domain() marks every CPU as needing an INVEPT before it defers
the flush to the unlock of the p2m.  The deferred flush then only sends
the IPI.

Mark the CPUs in the deferred flush too, ahead of the IPI.  A request
under the p2m lock then only sets need_flush, as with NPT.

This doesn't make stale translations usable for longer.  The vcpus that
are running use them until the IPI in either case.  A vcpu entering the
guest on another CPU before the unlock no longer does an INVEPT there,
but that CPU is in the dirty mask of the domain by then, so it gets the
IPI and does the INVEPT on its next entry.  The page-table pages that
are freed and the pages that populate-on-demand reclaims are still
preceded by the whole flush, as p2m_tlb_flush_sync() calls the hook.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-ept.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 598f9aefdc54..1a34803c27b7 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -1198,16 +1198,21 @@ static void ept_sync_domain_mask(struct p2m_domain *p2m, const cpumask_t *mask)
     on_selected_cpus(mask, NULL, NULL, 1);
 }
 
-void ept_sync_domain(struct p2m_domain *p2m)
+static void cf_check ept_tlb_flush(struct p2m_domain *p2m)
 {
-    struct domain *d = p2m->domain;
-    ASSERT(hap_enabled(d));
+    const struct domain *d = p2m->domain;
 
     /* Only if this domain has some VCPUs to dirty. */
     if ( !d->vcpu || !d->vcpu[0] )
         return;
 
     ept_sync_domain_prepare(p2m);
+    ept_sync_domain_mask(p2m, d->dirty_cpumask);
+}
+
+void ept_sync_domain(struct p2m_domain *p2m)
+{
+    ASSERT(hap_enabled(p2m->domain));
 
     if ( p2m->defer_flush )
     {
@@ -1215,12 +1220,7 @@ void ept_sync_domain(struct p2m_domain *p2m)
         return;
     }
 
-    ept_sync_domain_mask(p2m, d->dirty_cpumask);
-}
-
-static void cf_check ept_tlb_flush(struct p2m_domain *p2m)
-{
-    ept_sync_domain_mask(p2m, p2m->domain->dirty_cpumask);
+    ept_tlb_flush(p2m);
 }
 
 static void ept_set_ad_sync(struct domain *d, bool value)
-- 
2.56.1


