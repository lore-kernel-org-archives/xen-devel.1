Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F19A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=xkUUM1KN
Received: from list by lists.xenproject.org with outflank-mailman.1521001.1708518 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEb-0007N9-74; Thu, 10 Dec 2026 09:14:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521001.1708518; Thu, 10 Dec 2026 09:14:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEb-0007N2-3f; Thu, 10 Dec 2026 09:14:41 +0000
Received: by outflank-mailman (input) for mailman id 1521001;
 Thu, 10 Dec 2026 09:14:39 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ross.lagerwall@citrix.com>) id 1xbaEZ-0007Mw-QK
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:14:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbaEZ-000cEJ-6u
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:14:39 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d7d-8faa-0a2a0a5109dd-0a2a450ac052-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:39 +0100
Received: from [40.107.209.53]
 (helo=PH8PR06CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d7d-f2d2-0a2a450a0019-286bd135d7d3-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:38 +0100
Received: from DS0PR03MB8272.namprd03.prod.outlook.com (2603:10b6:8:28f::23)
 by SA3PR03MB7304.namprd03.prod.outlook.com (2603:10b6:806:2fa::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 09:14:35 +0000
Received: from DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654]) by DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:14:35 +0000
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
 b=jHnrdtNk3rnxQv3TWHf5G3bYJYVlGr2ouGSGrx+tZitm1uTh88ogHW3dvATTzOL8Vkpp/le7XC81A494OR0YKymOlcVoNucdcF4tcS1VUjMumOfC2O/CVYvIR3dpCliu6XvQV4J3tWofcNuk5YiHL8glo85/m4+/VE6iMSr4Hlvk+sunH7pvFOPtQoW1VLlLQMvMN5Mlxv0zAGQdivXM0XqPi9PAMVrD408ssPICKIzJiKpfoRy01WwpKRyhVa9pJWaEuQNZsB18EIhpysgkT0GjiFoaypNhVCXTB91Z2HlSTj4I8FLgWo5NsLncOIBtpBxhMPkcGCv0yuAJkHOk7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3RdyjiryTwdOMXyvL2asTt7iEufrHOZL1qXNAmUMOtc=;
 b=Blr1Loa9DI3XK36ouC/EwehVb0a0qpENxbpesQIq/uEZxCNKEO9TO5rX4z9BmepJjFtMwQwwIugEkNu1M+hV2TEXD7ZpxZA21UKPFLtflw58YCGdJ2L/XfB5avruWEQfhSuT2xkMHgOTOaOHqYJAdT2qAsaPGEvAznQvZd1JC45gfcQXQO2OM2XX43ChrV8hyfMeDZMHSWthJ2ugRXaSXR7izRmZnl605/uVWKWd5nguicEOH524TVL+OXFjqAKjugsk9vckopoYE7TVFn5HbDrxgMlTj1m4iDsE/mvBnZMRJrauJTyBXV8RGgQZzgNzjypl4oaEU1An02cv/rvICw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3RdyjiryTwdOMXyvL2asTt7iEufrHOZL1qXNAmUMOtc=;
 b=xkUUM1KN7RN+kyRLhmMnoptpWOGLAAjE79sJMaQ+o7YQZlnA4XmaSN6YE4lw/8DqKR0BNk3f+Nvowl8vITv8R5AZqp0oDa24nnSvwLvp8vsn9hqXjqLwhhKdFs71aIoP4bP5nbvPXGN+nIdScm4XuXb71PXJ9zFYC7FexJE4fUA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Ross Lagerwall <ross.lagerwall@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Jason Andryuk <jason.andryuk@amd.com>,
	Denis Mukhin <dmukhin@ford.com>
Subject: [PATCH v2 0/6] x86/svm: TPR bugfixes
Date: Thu, 10 Dec 2026 09:14:21 +0000
Message-ID: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.56.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0131.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36e::20) To DS0PR03MB8272.namprd03.prod.outlook.com
 (2603:10b6:8:28f::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR03MB8272:EE_|SA3PR03MB7304:EE_
X-MS-Office365-Filtering-Correlation-Id: 4254c1bc-260e-444d-11da-08df569e0253
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|11063799006|261009223027099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	T/qQmkVd4VteAdqfDix/foEcQ3aiFd3U4MPfepwgaDN0gwxSCHqgwTXs2ZdjRNfYuJqlySyUjRrF1I6d/gOnyM9nM6vGp8nXKqP08AaZx4fNOnr8yyo+xZwnBn8poJOb8XafxAErqHj3CgZTuqKR3k6VNMH/q0Z1hGPvYQZv4TllcXakyxP4UnppBPLEAGx0k/4uttMhhZiXM1e9zMjbkM2OBANJWtl8RSj6yhi+acrZP6IarVH5FyK0jLulpbp0Mj3TlyveK+GEfGB/QC5iVQ1LoVaCS60E1SaN30tVuT90qIEvQjwCpPcsMjTfjlfxAq5M9YFIsxciPDpFuvgTklBVw4LnvvVpNu8DbDPPtESF5aUjh7e/MKoe7UaeGTAbTECC3LVKXXww9bgXf7OnzKd/W8jqDqTZXmh4SZqJanTI9x1EmkAQM8QEYZVtlX60EDtjY7+zoi8oG34LQzXU4eznyD2M3WrqqpNbCdSg4SnL44G8j7kHveyM3AtxEBhi/5BigAPf5m8XDYazFZpz0jA2oGxJn/h2iWIPzKHXS3r7WgGmiBBVy10+jmtRCzWQfHa9z4FJC9ZDtVU3pzcW/uor4PF1r6L4RzTkvEF7Li8pELIPmwTtWq93AmPVuK9v1kBXBjGkhJ22h+LZkhuDG2sv4Y0BV8Y0Upju4/MfZg4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR03MB8272.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(11063799006)(261009223027099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aUl3RTQrT2YwVk1KMFlMQmdPVDAzeS83R2xMTHNLUXdhb3N6bkdXRitnM2FM?=
 =?utf-8?B?VE56VlBhQXR0cTQxdmY4UHMyZFN5dDg3WlZsUUlISTV2THo4L09HLzIwNkt3?=
 =?utf-8?B?ZFBENnZlTldzN0dRQVJkRUwwT0E0Q0huSmYrSEtXVEMrMHN4LzJ1MFJ0UktR?=
 =?utf-8?B?eDU0QkpGSUdDK2FWRzVsU1FRWjlrZVdzNzV4WWFsdDhYcHVPd2FkcldIN3hC?=
 =?utf-8?B?elJqM1N1b0l6eEdSV1FjT0QrZFpINGRkak5PeEdseUdMSTJJQVdnRjQxYzNQ?=
 =?utf-8?B?Tk0rR0Jsd3V6d3Y5WFlUR0ZCYTcwcGdEZVFiUm9nL01WZUFYOGdlNDZLKzNy?=
 =?utf-8?B?Nzd0NmgzZmZGVUlRcWlqK1lrYUx6RVJLNk1rM08xTVBYd24yK2pyVTJVN0Q0?=
 =?utf-8?B?ZUlNbnN5NGNIRTNTVm9kWGpoZUwwOHRJQ09idnpPMTN3R1RNU3ZkT01LRnJQ?=
 =?utf-8?B?QU54N1p6WWxpNnNtRVdDRkZEZlhjUklGdHVlbmFubmdoaVlESEpDYm5FUmla?=
 =?utf-8?B?QzM3NVh3Y0tXSmNmV1FBV0FFVWxOYkYyQWpZVTgrNC9YcVlwcjFuR0NOQ3pV?=
 =?utf-8?B?VFpWdzUvY3FLbzAxSS9iQndDYzNSMHQ1M29RUjVEOXFnSlpSQjkzUWQvTXRR?=
 =?utf-8?B?UDBqeThEbTg0M3NCT1RkNiszS2p6R2E3QjdMUTM4MERPWURubEk4TXNtNVhG?=
 =?utf-8?B?WFdFV3BGVTgvSDNrbmtaanlrYmwvK3J0cnFoUFUvOW5DcFgyV0JkQlE1ZlBI?=
 =?utf-8?B?U0RzN3dQVHY0Um5nMGZqaUVLdWxiK3QyRUNYTU1EM3U2WkVTR1BiZmxCUi94?=
 =?utf-8?B?ZVBseXZ4U1lFQlhNRWhJUTNsSDVUSmpUQU1DRmRXTHlSekRPU0JhNGhCclov?=
 =?utf-8?B?TTN0blp1bWkyQXUyUFVaUDFSZFh5ZDIrU3hsUUhUb1J4UHVFZTdoakxwWEpR?=
 =?utf-8?B?RXEra2ZvWjd6ekxYZ05zZTZZa0h0OHczZFNNSVk1cnl6Zkt3eUNLc2NYZWNO?=
 =?utf-8?B?TExpeFdNMWZCRU1HTlVGd2x1SmpTcDFlRkRnOHZac3dSd2FSdm9seEwwUnkv?=
 =?utf-8?B?NVQvWnFYdmRRdkRCWFdJb2syNjlpRzY4MUl1SWpoR1d5bmg0R3RaWGdDRmw4?=
 =?utf-8?B?cTkvcWZkVXIrRGd2UjhCWGVVdFRpcU1SZlZ4YUdCYW1zRVJPelVTUkRhcXkz?=
 =?utf-8?B?TGxCdjNWdnU1bFpWTm5xN2c1QVFaSEZENlZzOUcxODd5RFUzaU8wNGszR1JK?=
 =?utf-8?B?ajhoSnZaTzJCWkpPSlBtem5ZeEIwMFBneTc0TS9BR3IyOVBSZnIzcWVjSHhC?=
 =?utf-8?B?WGthWXl1UDZEUGpSYmliK2x5UHNDam1Yd2EwTzdBemxpQzhuVXRuUzNiUXNB?=
 =?utf-8?B?TmZMT01KcGo1YlNsQTcwQnZPa2o5cm9pUjFUd0N5YXNScmxhRlNGOTdyQjI5?=
 =?utf-8?B?cVo3RldYUFlFZWVrTTFNeFJ5dUZhUXl4U0VjQ2Q2R1JPTE9UK0tpNGIzOXJE?=
 =?utf-8?B?ektOU3Y0VFI3dGorcGlYNHpFQ0FKVzdTUDg3cDJkMEQwK3JHQ3k1ZU9obTkr?=
 =?utf-8?B?TXhrR3BiY21najFnektyTEYyVnY1d0xiVG54TkxISGtWRkU1MzNQU3c4SUNZ?=
 =?utf-8?B?TlBKa3JKNFdyb1RiU3lYemNzNmtJekV5WDkxbkpDLzNlK2xQY0xoVVlIS0Vy?=
 =?utf-8?B?YVYvT0IxcWM0VldBejA1ZVkxUkVaYlpSbGxHZGh0cThjYjdlZHZ5Vk9Wb0VS?=
 =?utf-8?B?SGNsbUY5bE1CQWl1a0ViV0NJRmZJNjNQSlhnb3dwRGV6clFkK1loblhDKzMv?=
 =?utf-8?B?U0lZWEJueTF1MnlvWkRRVXhxc24rZFdXSmdKVUMrYXBEMnYvMS9idTZOcVdy?=
 =?utf-8?B?TTU2b0lEcTFpVnVFTCsrb3dPRkNqVlkveE4rZnJGSU1OTm1OblNVMk43UlFx?=
 =?utf-8?B?eUFqT3lIbUtBb2lOVHNrOU94ZHdrcUFZRm4rMHZxb05pSlFGLy9QejcrandE?=
 =?utf-8?B?WlJJR1BrMHYyNUpNZ2VIY0hFTGovV0cyMGV3OXFGVm10SDIvMDl1bEJxZlIy?=
 =?utf-8?B?TjQ0VVl0Z2RnVFhLaUJFS1k1ZnZzQ0JzeG1NR3RjL3lXbUg2eEdUZ0lzSFlP?=
 =?utf-8?B?N3RoOVBHMWhNOVNnOStlY2FuRmRNWDFtVHYrM09yNE5JeFhkYjhKSElueS91?=
 =?utf-8?B?UGFZaTdPNGxlWk1mcEhlUlNneThHU2IzbUNpdndnZm5JdVZLZUJyd3JLWkx5?=
 =?utf-8?B?alRiRGx3L3ZpY2hybW9ybkVDLy95YW1WM2pXM2JXMk9nK1BZN0c3c2dPYXFZ?=
 =?utf-8?B?dmxNVW9ZaU93a1R0NFFqbWFhM0dMUnVMeFVvOXVRQk9sYjhtdkNSZ1dWcGNG?=
 =?utf-8?Q?8rAUJ/IlPnfUNOpI=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4254c1bc-260e-444d-11da-08df569e0253
X-MS-Exchange-CrossTenant-AuthSource: DS0PR03MB8272.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:14:35.4563
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7mjIXIMoBQD9Dr8t141cAqmSdTxMcXP9WAYDUaNbiwF1dxecYyrMgeMcsPRvvXYRAuSctHTKLUjhCrChDJ3js6Cm12REX1R+hrJqgGK3rbc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB7304
X-purgate-ID: tlsNG-4011c0/1796894079-524DFCFC-C11C7ADA/0/0
X-purgate-type: clean
X-purgate-size: 2795
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is a follow-up to the "x86/nestedsvm: TPR bugfixes" series as well
as issues discussed in the AVIC series review and elsewhere.

First, how the real hardware actually behaves (at least on modern-ish
AMD and Intel systems):

On AMD:

* CR8 is a register separate from the APIC TPR storage.
* A MOV to CR8 updates APIC TPR and clears the subclass only if the
  value differs from the current CR8. Otherwise it’s a no-op.
* An APIC TPR write updates CR8.
* APIC TPR controls interrupt delivery, not CR8.
* Disabling / enabling the APIC does not reset it.
* CR8 writes while the APIC is disabled change only CR8.
* When the APIC is then enabled, CR8 and the APIC TPR may differ until
  the next time either is written.

On Intel:

* CR8 appears to be the same storage location as the APIC TPR.
* A MOV to CR8 clears the subclass even if CR8 does not change.
* Disabling (but not enabling) the APIC resets it.
* Since CR8 and the APIC TPR are the same storage location, they can
  never be out of sync.

This series fixes several bugs around TPR handling for AMD.
I've decided not to fix some aspects:

Virtualizing the separate CR8 and APIC TPR storage is difficult because
with SVM V_TPR controls both the value of CR8 that the guest sees and
VINTR injection. It could be done by intercepting CR8 only when they are
out-of-sync. Since this is an unlikely corner case, it shouldn’t matter
performance-wise but it's probably not worth the complexity. It is
simpler to just always keep the vLAPIC TPR and L1's CR8 in sync.

Unless CR8 is intercepted, the guest can write CR8 and then write it
back to its original value without a VMEXIT and there is no way to tell
that the subclass should be cleared. I'm not sure that the subclass is
used by anything so it probably doesn't matter.

Xen's APIC reset behaviour doesn't match either AMD or Intel hardware.
AFAIK Xen's choice is still compliant and matching the hardware exactly
would add complexity without making any practical difference.

Thanks,
Ross

Ross Lagerwall (6):
  x86/vlapic: Assert the vLAPIC always exists
  x86/svm: Sync CR8 to APIC TPR even when hw disabled
  x86/svm: Update V_TPR on APIC TPR write
  x86/hvm: Move CR8 handling into callbacks
  x86/svm: Fix TPR subclass behaviour
  x86/nestedsvm: Handle CR8 accesses correctly

 xen/arch/x86/hvm/emulate.c         |   4 +-
 xen/arch/x86/hvm/hvm.c             |   4 +-
 xen/arch/x86/hvm/svm/nestedsvm.c   |   3 +
 xen/arch/x86/hvm/svm/svm.c         | 105 +++++++++++++++++++----------
 xen/arch/x86/hvm/vlapic.c          |  32 ++++-----
 xen/arch/x86/hvm/vmx/vmx.c         |  12 ++++
 xen/arch/x86/include/asm/hvm/hvm.h |  21 ++++++
 7 files changed, 123 insertions(+), 58 deletions(-)

-- 
2.56.0


