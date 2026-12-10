Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B071606A323
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cdiqgBJK
Received: from list by lists.xenproject.org with outflank-mailman.1520948.1708477 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZdl-0008CD-Ig; Thu, 10 Dec 2026 08:36:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520948.1708477; Thu, 10 Dec 2026 08:36:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZdl-0008C6-F8; Thu, 10 Dec 2026 08:36:37 +0000
Received: by outflank-mailman (input) for mailman id 1520948;
 Thu, 10 Dec 2026 08:36:36 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xbZdj-0008C0-Qg
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:36:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZdi-002B7B-DQ
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:36:34 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1a6484-e002-0a2a0a5209dd-0a2a4506cdea-44
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:36:33 +0100
Received: from [40.107.201.66]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1a6490-195a-0a2a45060019-286bc942052a-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:36:33 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by CY0PR12MB825472.namprd12.prod.outlook.com
 (2603:10b6:930:130::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 08:36:31 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 08:36:30 +0000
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
 b=ZvW/HM+feDBUb6fAGcHTM7TzMuRfTUYSWo4Lcu1OkEMmeLybGxDCcIKX1eg9t3UMIW/MHvZB/aQ/U1oChYTxxQYLcMtokF0Mn3olu9jgIrBLrS7RvIz+eHEB4tj+6yDXAJ6v2Q/6r+1gwvEB9RAAYGPyrXRZO5uaO7xyw1qiPAzPqv8sd4IcmP91f6JrVGtB89F+IRwMcAjsFTI/VGp2BwQU1C3f2esqzRsrvgzO704frViOM/TXJo6GJXhx4/CmHvID5BeBX7GW9SUPInGNddW8a4TwuJR4UA3LXstRnQti2zpyxKMdrS1/MAH6U2Dv1Ke8BLaiZUmRucBMh4J96A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kqy4Mc229GS1f5/eeshdqarkYhPEN4NTAmY2hvnGGoo=;
 b=NK8GQBbmRpL/U/2QW+D2RjDNbG6hqxAm+4ygGU52c/CNWj1heGdnikCXNcNwQancVugkYhyrMdshlgL5+LaIIhnb11lBZCSQ8YRwNuaWIKiOp+ca4BbEwtD7lPZDOdbuB97FUThy+BTZFFsaxU+jGJdt+WUCz0IKQipKxDMhNi7Zy5tpZOaZKLAGWtlepnGdsSQnmA4GzJLz9hya8VdihFuUCu01Ic+RMv62CaNIskymb+TgAIlbYlVmfQ8ECnAv+RM3qv8rhdlrO/d8uY7fuq7AMmNvEdwQdw8itJrZAoXyeDsjTNb72q9bBf7F7xtDsoDlBWcH+H+rRX401jXqDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kqy4Mc229GS1f5/eeshdqarkYhPEN4NTAmY2hvnGGoo=;
 b=cdiqgBJKkWJ5f6alNrADJQ+G4E42y5cwzERrPRZQT11kQ+eCooyntGz6p1j4Z9mUN5jbDG87rvUYzu5XvSr57oNbPKz6Omi2zdQcWwFV8JZJSA/FPOQA8xlNw769oHu1AJRwQWV4FYwhnac/uH7wI40jQK8/j9PavTkaGajcRJc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Thu, 10 Dec 2026 09:36:26 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Jan Beulich <jbeulich@suse.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>
Subject: Re: [PATCH] update my email address
Message-ID: <axpkihNMaHXlmEwz@Mac.lan>
References: <309ee21b-3d17-4a7c-8499-4e13341ec438@suse.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <309ee21b-3d17-4a7c-8499-4e13341ec438@suse.com>
X-ClientProxiedBy: MR1P264CA0175.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::7) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|CY0PR12MB825472:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e567ea2-fa87-4ea1-7d14-08df5698b0a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261026140227099003|261028144727099003|261022105027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	6AbAIm0K3rkoNuRbDLFwlsOfe2RHBYfm0yz/Dpct5iluTWsDbsYFvDsyL0dqwlt+odZYXwu8EELfV2ElBsmvwSK0ttBxOaBOi8+ovrpTogvC+DiZabYcDxNoxOEch6r02niJhAsPRcsPDopZo74AhSDtsdbB4DE4/+bRlynmhX7Vu02PKx3URrPFUpLLbJe9I1c3BttWJagsALMBC2ovfm2+auAMHtkA65dO2ztx7hAjpM62+nftBn1vHipX3VMwMMUvqtdiFqV9ZVKgc/Yy8glUpfSsPWqu5VSj8AtiTfynNw/tgkFRtFziIDclvlPhNs4sxTEl2LeTCyNVFeXnTm+J8/kVcO6Ke52s4l0g1VZzrk1iXlHJCCPSg6SL4t1mESNxzeQ5O0b/ze0CLZwFzhwGDIhI5QoIBxwW8h881MR2a42Km2OAfma9FB+2KHEyI4ogoUYXjDAeLgxUhpiBjBws52mXpTdXqrDAiOgikrl3SI7+GGpEuZo9FIjwWy1Q9kyLEWYNBD74gqqp/U59gprsPsAIhH8E4tdt425qZfeQnrPVTG/NAqvwHiGTLdUiw/Aj3I63vY1zmIFsb9oXGvEr8olUEsjo7kUTar2IWshoGafuToqoTSQxTCork8wHeEuOcrUHq8l2yC3EC8n+jjwoIkahFQM9hs3Y8B349AM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dVJQdVRuNlVVb3hWY0cvMW4zMVJ2RFI4RTlJUUFDQTNEdVR0azd3QUpvQnVy?=
 =?utf-8?B?Wi9sdlFneTFjd3BlT3Y1Q2pUcUJheWFSejhYYUxGNXlnMVFwYmlOMHRzNGN2?=
 =?utf-8?B?SE1nVnY4UHNYYkRJUkw3aGc1U0JtdnJYUkNrYXprL3NEQzJEbXdhSXFxeTdi?=
 =?utf-8?B?SFRkeEpOUDJqakNPRzB5U3hIakxvbHlWSlg1ZVlsM1YyOU54YW5YRm1Ib0E4?=
 =?utf-8?B?YlNjNzlIQ3ZEUklTeUZyMVd2TUg0L1RFd011R3ZCeStaSXF2aFRyeUpuUmc5?=
 =?utf-8?B?L0N2SzBDL1c0QjdZVzZZZGVUbldBT3kxZ2pUbzd5Y1d0U2JscytTbXdubjJJ?=
 =?utf-8?B?aDdnQ044ZGNuQzQxbW1vczdhY3VROWZSRGJmeDloajhiQzl1SDJoU2djQVRS?=
 =?utf-8?B?RWcvRTZSc2RBWUhTa2ROYzF4bE5ROXZsbHIzdTJ2djlwTUluTDZacTE0Mk1H?=
 =?utf-8?B?K0t2dXh3cjMzU0pYVUJ2Z2hOdW91bHB0WmlxUlVwRUFwZG1DdUJVNTNQYzJq?=
 =?utf-8?B?OHJFaExHc2RUdGpYRGtrN1VEYjlka2g2RTh3WHpaZ3NUb09aTWRPWVAxc3B6?=
 =?utf-8?B?NkNmNDNYNHZMaVp2bkMwbVFHa3lSMlRUd2tMOU4vMkJtcWZQTVh1TGJJZzVq?=
 =?utf-8?B?L3FHNSszWVI5U2t3cU90NkJ2bHE4QmpJS2JuM1JBZDBZYUFnMFhFMkdkaDNR?=
 =?utf-8?B?bkdqL2V6eE9XVmFsTG0wMnRuMDZzV1B6VXhzSFlHTzdEY1NvWUdtYXMwKzJE?=
 =?utf-8?B?L0tQSUdQcExGcUpoNk9IcHpHenhWdXovcXh6Nmp0eFlIbU5DM203bGRJeTIy?=
 =?utf-8?B?RlNiaEJ6NFdiRXhhREdWWXhXWEx5Z3lZVk15UUp4RnQzUVBxemxZVHo2Y2Vn?=
 =?utf-8?B?cFpjdUd5SFY2SWNDc3g4RG5GRzFuNUpCWUN4QkRsVHQwdThrN0ZyN2ROR0tE?=
 =?utf-8?B?dmFRTmE3Ym9yTDdsSGVDNXdQL0JzY1k3Sm0yWjBYOUdqRWRHQ2NDUllnT2RR?=
 =?utf-8?B?VjF3dGRqRWhhZkpwVlUyY29hLzJJanZxZFBnV2VEMmJIUVMyN1dEQWd1Z0tX?=
 =?utf-8?B?b3k5WHA1OUY5L09vWVBLNWlmQVpaaC9HdmtaeE1zUnVzOUJLclJuWWhKRjNJ?=
 =?utf-8?B?Ylg4S0ZBek50ejNaeERGTmNOWCs3c2hDc2dPUUpUUGZrQTViSHJNVWc5ck1J?=
 =?utf-8?B?VFpMaGRYQ1NWNWJGVDRsTTd6VXhyUFVBak91Wm1OL0lPYjQ0R1g4dTVnRnBF?=
 =?utf-8?B?WDRMUXhXTVpPdmhGLzFnZ3JTd3ZIRzE2OTI0RUN5VWkwWjNKeFNBZnUwd290?=
 =?utf-8?B?SkM3K1RVQ2RrVFMyczFnY0NkVXZLa0EvMTZzcHdkY0NsdWlKRXd0cmRkeHBJ?=
 =?utf-8?B?Um1GQkovRE1HVFZOL3hsUWM2VlhIZ2MvTFlxY1UyZWRBODNWaUFjN2xxQUp3?=
 =?utf-8?B?MW9TaityYmlubWsrb3VHcUdwNnVPRGZNdU5BVnp4UFdZd1ZSRUExZUtocVFJ?=
 =?utf-8?B?RjZ6bWJ3Uk9mV1hDVWxJOTFtSzhLbDdRdGlWSndtUnJuMVNwZXA1d0lYWmVI?=
 =?utf-8?B?Uk5OTzg2K2p1enA1WGUwbWw3YW5vbGxGN0tOOHlNQldIRmZTeUhMQXQwaUVZ?=
 =?utf-8?B?cENNMC9FVEFWWjVsVllKVnBtR2I4TGcvNTdkbFBxYW5IcVNwK0p0OEQ1ZjJp?=
 =?utf-8?B?TWFmYXV1N0h3UHJraEd5ZFVNK09nQWdtTmFDT3FHdHVXYUVtZk9VSU9MeWhs?=
 =?utf-8?B?UCtmUjhNYU9jYUVpcU8zQk1UNlZieVVoQXB3RTBXTzQ2bjByU3NZYVBTbnNB?=
 =?utf-8?B?OUlIRjlGbUN0dmxSMXF6L2swV29iaTJXM3YwMVdWUlNRKzVLak1Ddm5KOVBS?=
 =?utf-8?B?ZnVpMXVDdWlLSTVUUlhGZklDMG43NjBIWHV1bDdUVkF5K2tBdkRUNmtIRGI5?=
 =?utf-8?B?cjJsTlhLWisxT2loV3hrenNJUTVEdmdIMXRWSWpkUkNMV1VESnVqTS9TQ281?=
 =?utf-8?B?WW82VjFTVjNQYjBoeUFwTTNaWGFXZDRXdU9uOEtHT3ZvMlRyL3JjN1lTQXNW?=
 =?utf-8?B?UVJ1MTF0YW5MOXZPWUZuMEVrOFBmcFhzVmNYZkhwR2FLNDdNOXNhUU1SVnNt?=
 =?utf-8?B?NXlLdDd5dDZhZENOQStqYXVoNHZOVTB2RXBuUVRObEhYTWY5WlR4Y0pNRHFv?=
 =?utf-8?B?b2cxVkdSdS9JYnRyMHpDZ04xSXVNTWNOTWFiR3lEYXlDc0Q4NHkwRHEvdUdP?=
 =?utf-8?B?SFI3djMwbERVRndubU9PWEtBcUlnOU5PRkYrUS9oZUllVHd6elVSZ1VUREM1?=
 =?utf-8?Q?6KXFzg0gXfnIio1AN0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e567ea2-fa87-4ea1-7d14-08df5698b0a0
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:36:30.9308
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fra45ytDQOu3ZkZUuisUOO+pGRFtpoOmmQ57TGuvB7K6HWk/AGRu4McQVpT5ank2vwzpemrD7MNSJWTKZXeb0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY0PR12MB825472
X-purgate-ID: tlsNG-16d1c6/1796891793-1F8CB77B-96B6B081/0/0
X-purgate-type: clean
X-purgate-size: 254
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 09:24:42AM +0100, Jan Beulich wrote:
> SUSE is having me leave, so that email address is going to go out of use.
> 
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Roger Pau Monné <roger.pau@amd.com>

Thanks.

