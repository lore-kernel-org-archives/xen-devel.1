Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62D9606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=sD7Jm4F6
Received: from list by lists.xenproject.org with outflank-mailman.1509361.1701983 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdto-0003GQ-Pc; Wed, 02 Dec 2026 06:33:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509361.1701983; Wed, 02 Dec 2026 06:33:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdto-0003GJ-My; Wed, 02 Dec 2026 06:33:04 +0000
Received: by outflank-mailman (input) for mailman id 1509361;
 Wed, 02 Dec 2026 06:33:03 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xYdtm-0003GD-Rm
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 06:33:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYdtm-00Em5x-1J
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:33:02 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0fbb96-bab6-0a2a0a5309dd-0a2a4503b6c8-24
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:33:02 +0100
Received: from [40.93.201.40]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0fbb9c-fae8-0a2a45030019-285dc9283810-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:33:01 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by SA1PR03MB6672.namprd03.prod.outlook.com (2603:10b6:806:1c3::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:32:56 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:32:55 +0000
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
 b=vqrnz4/2KLBk9jWvANUG1XQ7F69NbM4SgUalFHUd5jS0so5CN3Xk0ZH8URARW9Ghl+4a8hJMpuPflFKaQU3vgbi9fLJZUue5uNJIWkHPafJtZ12JNeHTtufoyekyI6ea2J55obcWFwk/3wCKFUsoULFD82/ndM09NklskR9aabnA6YimbsLyScscjlglN6UBXhFTWtS0VTx5HHZIKH8Ba4siUkuTbFEYCmYpkK8NJH5uO8lz7RTqYk66XtyGfKe7sLbukhVxD+mgxrzdInPEscn8UG9dWybaq01i7TcmA0T4uDSLzFXZrk1IBUjGqTov/hx/fdLCFmInNbBjmG9BXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+woAJnWMp1RDaPm7XstOi8O4zCZTGpNEuNkQHL+XQnY=;
 b=ILmDwYg3GAZ6EMQfaisVkElHbbr6mNIeD6E55PM5YCwiEaoMjCSgYPaoh+J3oY8QobhiNx1GIKnreJmFJa/UzTazXXlvOLi05vqEveivKikSpnkaelue4oWslahcp8MiqyB9XS9zfJ65K0CYC+9F8mew7b7++DdimEImdXU0nn36GSqe4lt7ciG4aBi+JF+6Ol4i5mCALro+EbtaCw5TmquBQ7CvCZuQqr8ZHkR2RM2mcNulZ1lzuAJgh2Fjp41gKKQV1OXMhXFRgRIFohejlVcCdqRFqkAsUVqRq/Voyn9A/UhWh/sE0al4ZQdpMUFqKEo+oWa9D1Qb60f4d3Ltdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+woAJnWMp1RDaPm7XstOi8O4zCZTGpNEuNkQHL+XQnY=;
 b=sD7Jm4F6F0fHva8AF7w/gnTpNLlGQySjSQsCDPc+EOtHeDhyJ970czsRfMj3wXkoy3hzA3d6xlaT+r2uePOgNBey5YOtAxsKmMHAXDGw5LyAscWqk3G5nfmBtUYwTCGOfXDyBWKy6sgXp3FAP7nxgmkqbRhZOREUn6gZyFiDQPY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: jbeulich@suse.com
Cc: xen-devel@lists.xenproject.org,
	Stephen Cheng <stephen.cheng@citrix.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Tamas K Lengyel <tamas@tklengyel.com>
Subject: Re: [PATCH 00/13] make better use of domain_vcpu()
Date: Wed,  2 Dec 2026 14:32:37 +0800
Message-ID: <20261202063237.177336-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com>
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR02CA0004.apcprd02.prod.outlook.com
 (2603:1096:4:295::17) To CO1PR03MB7889.namprd03.prod.outlook.com
 (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|SA1PR03MB6672:EE_
X-MS-Office365-Filtering-Correlation-Id: d07a738d-97a4-46e3-87c3-08df503e190d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	WjGwdhlV4t7mpDmQ3GpIQrLW2vYXIAS6tqLvmrMWFpXsX6u5Yu/uWNRUSQ+N6Rxvv3ZOumrAXCnQUt2zbp+rn/MuKYnbuPNSMMmEA6+TvatJaHfL90AbulCm/vOd6dlfkeFsrjhsiFEyihOUODWlkNyq+3dWqCbiQQCiisR/+okXng7EV95bAxtXwhain0e0f370fK6fkMheztApQnze0LKZT5JgFkLiMSNCRE/pi433pHjTM8n26/XZn3SiOraBvdTtojQtHs3w0NP8ktFWVFL0chBuw7DzRlSJaGVIp8Jh2lmxATpU5+BdL7pDjPOjzbFqRilNIiRPPPZ3gGsx/3DHsGs2/yuLvyYTwcm+VClo/2I4kd+TZ4d0/vjKgukaaeYZ4ZQ5EaCOrVALbTGJuyAAWL5tgdgwv/nfzXLoO5CHClxRPv41WKVNoMyy5hDpEpOGx5vKJd4gBfhfmKYQ6iGr930uk5oyxmM1lrYV2+OyxlZOSFapEMOKABdGv+iM4MsRRjGnTxVYHUGZw6JvFwI/1gmKQW/YscE/Z9EQVR8xDb6t1KQUrn0rsfyjufeE5xy2F1B53xt8+FYGNoRh9eq7B17MCUMHw9dQteYiDJ6sh61RLokC64eSrv36pMo/miJY1ldwxcJA2lOCremY/HacaAU5n2SQ/SHARcu5gLs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MUZnNnJqRGFMYkF5UnRDc0lndkhiQ1Q4WFRqQVFQb1lhMjN4VFFjR1Q2M1RS?=
 =?utf-8?B?M0Q3SjFzWERzUHkzYWs2ZVVjbldNWjN3blFCOE42cWtMRWduVXpGd2hZa1li?=
 =?utf-8?B?ZjcwS1pXOGFUUUVEN0JXdy9VRnpNLzJlVHhBdjVuMXZ3VUdnVERGSlBocmNi?=
 =?utf-8?B?S1YxY1ZtektTaU9QcDZvMWFpQ05EWW12bkZSRlRkZGMyV0VEcmY5eTYzWGY3?=
 =?utf-8?B?aWJsZzRCclB6L2p0QU9oZm9Yb2NZL0ZwdzYzNkw5V3k4eVJRTlp2UGl5YjJE?=
 =?utf-8?B?N0haWXkvdXVDYzR5b3hpKzRRdUtDdWN0YWpFQkoyMkZia1YwSHpwcmcxZDJs?=
 =?utf-8?B?UlNDSXBhczE2ekNJOWpDdW1hNnZaVmN1Tm4ydjNRLysvelFmZWcrYkw5ME5V?=
 =?utf-8?B?SFd1WGRjZk1TYjVKYVczL0F2VXVVZEgxblBjdWN0MFM2aGNYT01CcUJoYWdT?=
 =?utf-8?B?bDNHYXF6amordDBFQnJpR3JjclZtalZaakxYUjFwMTJOazFWdVRWeXBUeGpI?=
 =?utf-8?B?bU04UUw5TndPZ1RvVEhwSGtBUUJNcmtrckE0N0pHckp6UmpORmROaC9wajZU?=
 =?utf-8?B?bDRrOTNhS0ZCNmV5MDNPZVJHRXZqS3NEWXVRZmNKT2JtOFdRZFY2NTVYdDNP?=
 =?utf-8?B?QzBtNThEZnlsUSs2RmZ6Q1FtOThQd0Z2dGM5VzFuTUlsc1R1elZFeUJwcWRZ?=
 =?utf-8?B?aEx3azNjNDB0bjI1WFZTR0ZGaFQ5V3oxZHZaUjBDSlVQbVZvbGVZQkZzeEdX?=
 =?utf-8?B?Vm0reGUzSHRxU3VHRW1CWjREeWVZUyt1d1pidTNpTllIMVFsbUJwS3RlUkRI?=
 =?utf-8?B?VDhvaXU5azh4Rk9lVVRHR25TbG1yQ1RJMC9rWm8zYjJoejFJOVl3UjVyYVBK?=
 =?utf-8?B?N05lQ0lMSlorQTRzcUZVV2FOQTJsby9iRXFzbGpoRHVFZXc2VSszRWlIWG1h?=
 =?utf-8?B?SjQ2QUFYQ2ZLVHZsQTB6alNmRlV4aCtVeXdBYmNJKzhQU3dPMkVpVDgyZHF5?=
 =?utf-8?B?eER5VzRyaW51Z2NBeURVNHFYalV5TXdKUFMzWkNxUFI0U0FrRm1MMmV5Nk1U?=
 =?utf-8?B?S09ld0pYc3prWXRjSWF4alk4ajhJMUdzZVc1WlRFQXFkSHBac0hvSCsxcWt0?=
 =?utf-8?B?VUZhQy9Lek9FZy9IR2JZd2w4MGhUN1ZNNE1weDZoTyt6VnE1bldzQUVzaWpr?=
 =?utf-8?B?YSt0NG5JTFpNY0xIYzQ2c0M5M1A4U3I2c0UzNnZQSFBMMEoraVRIeDlPTXZW?=
 =?utf-8?B?dzVFN2pzN1dpQ0RIZUVQdWJPWnFIbXpaaXRxYzR2Q2RCcGNJQllLaUhWOTZy?=
 =?utf-8?B?eGF0am1YNkNnSFg2RTVnai80R2ZjOGJtczJYYmhIMFZYdm9FQXdhYTFSbnNo?=
 =?utf-8?B?VWdDYzZURUdoMnErOHVRS0xMV1RvODh6Mm8xOXNESERHOUtYVWRObzhJM2J0?=
 =?utf-8?B?Qk00VzZoUE13aEpabTJRV010L1p1ME5wd2NSdkNkNGlCMCtqVElNTk1FYkVq?=
 =?utf-8?B?UnBIbDl4bnQrT200VGZKMExIS25lSHBoT2dlU3NGemVQUzZTb0luaDNkUzRD?=
 =?utf-8?B?NXJJdi9ZNWZiOXhUei9PeEZzY094Tk5LUFpDQ3pqc1psWDBBL29DZUtPMW80?=
 =?utf-8?B?a25GRG9hMkxVSE1WUWdCbGl0cHBXc285bVBWOVhIa3h6UFpKSTNHT3FmeDhm?=
 =?utf-8?B?Qm10eDA1M0p2c3BMV2pucFcyZExMWW9KeTRCbDBmYWREY3JKSFRHdGErS3dQ?=
 =?utf-8?B?ejUxdlp2Yk9QZ2JRNFJiWVVNWTV3Qk5SSnBwKzVYakhHbmIzdjFKWEh1aEVC?=
 =?utf-8?B?Vm1OVzZNb2dDNzV5amVvS29DRjl5N2xzR1hyQ1loSldQNzBGWGRtNU1jUXI2?=
 =?utf-8?B?dmRhZndINzl1TmQ1WUl5REFGUWVaamZESnpKeDAxenhaVFpuSXQvU29yM3NL?=
 =?utf-8?B?cDhRRkJpbWRmSGdleGVDY2c2TFQ4RGlVRXN2MUFoUTJWbS9HREtPZC96VDM5?=
 =?utf-8?B?dzZQWEd4Y3ZRUFBhNUFZd0hwMnpJNkRmcmNEQWhUQSt4R3BmRGtKb1Y2SFY0?=
 =?utf-8?B?bThtNVNJNEdUZ2duNGQwaFRRVlMrM0xidFFSSFNLRFpPbzdUb0FBUWQ2VS9w?=
 =?utf-8?B?bmorenlxb09sM2JMTm03UkZsZHkxNXg2S2VvNjBFNzJhSHduSGhiOEZQNURu?=
 =?utf-8?B?M3FGUjVlU0hJVVNxVGRJS0duMGNtTGgrTytBM0dVRnRIUTlHclJMN3AvYmIv?=
 =?utf-8?B?Q3FkWUFRNDJvVkpWbStXYkdDK21jMjY5Mk1jMS9kRmR4RG96djR5SFVXdFUr?=
 =?utf-8?B?eWFzakQwOGlqZm5nSXEzY1lPa2NKSyt6WGJmenNMajJEUk01N2puUT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d07a738d-97a4-46e3-87c3-08df503e190d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:32:55.1154
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MihgYJIgOJkx4OqoPU5gALkjHmXu5fzob70Y5jUWFc53YzWwER1UjKZufJQBs86YcmcB/aWp/oyibRAkBCMMl4gmvACtrgIVE4qcCgVz4qY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6672
X-purgate-ID: tlsNG-33051d/1796193181-758824E9-622B1041/0/0
X-purgate-type: clean
X-purgate-size: 1204
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/11/2026 12:48, Jan Beulich wrote:
> I.e. reduce the number of instances where we access d->vcpu[] directly.
> The series doesn't cover all cases, just a fair part. I think there are
> no inter-dependencies between the individual patches.
>
> [...]
> 04: domctl: use domain_vcpu() in XEN_DOMCTL_{g,s}etvcpucontext handling
> 05: vm-event: use domain_vcpu() in domctl handling
> 06: numa: use domain_vcpu() in domain_to_node()
> 07: x86/time: use domain_vcpu() in tsc_set_info()
> 08: x86/paging: use domain_vcpu() in paging_domctl()
> 09: x86/dm: use domain_vcpu()
> 10: x86/HVM/MTRR: use domain_vcpu()
> 11: x86/HVM: introduce hvm_load_vcpu_instance()
> 12: x86/vPMU: use domain_vcpu()
> 13: x86/domctl: use domain_vcpu() to handle various sub-ops

One small thing: 11 does not apply without 10, since its mtrr.c hunk
is on top of 10's change to hvm_load_mtrr_msr(). Maybe 10 could leave
that function alone, as 11 rewrites it anyway.

I checked 04-10, 12 and 13 against the old code. In each of them the
new domain_vcpu() check covers the cases the old open-coded check did.

For patches 04-10, 12 and 13:
Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>

Stephen

