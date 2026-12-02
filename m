Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD358606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=MIYirASv
Received: from list by lists.xenproject.org with outflank-mailman.1509717.1702324 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgYR-00060R-6K; Wed, 02 Dec 2026 09:23:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509717.1702324; Wed, 02 Dec 2026 09:23:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYgYR-00060K-3b; Wed, 02 Dec 2026 09:23:11 +0000
Received: by outflank-mailman (input) for mailman id 1509717;
 Wed, 02 Dec 2026 09:23:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xYgYQ-00060C-02
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:23:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYgYO-00HHha-PO
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:23:08 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0fe37a-8faa-0a2a0a5109dd-0a2a4509c856-10
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:23:08 +0100
Received: from [40.93.196.57]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0fe37b-be1a-0a2a45090019-285dc439c77f-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 10:23:08 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by CH7PR03MB7833.namprd03.prod.outlook.com (2603:10b6:610:249::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:23:04 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:23:04 +0000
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
 b=eNBd7hM+QqHmeTS1fnxk8ULHb/qNpwVoKH1qp6SgP3pOpQHNO5r0B89w98kDN4wSf/6cEBanWj2KiKUPtCRtVTEATIMUVQOdrSdvwKPOFdQ8+HamV30wKzhQfEuA5uKoyZwcDBtVVCMdezbdlwCF5uAl7MInrvVk42Rx5kpbgBMXwjrtxgJCypAYV/9l1qx4fRIfq7kjP068885I3jVrD676Z7cuixONwobJDbT9SakqzW+e3yh63Iy+BCvuFUf/qiVUOcZfj91dEfkCLF3ubpu4BCNJTL/1VcJ136dfcMLn+ojBKe01nTR368vNsxjPrf32mgek9/Z/V9yei0K39g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x0swJz0mrwVQ7gqh7+wtXx2RIb87r/kBQ395YfYPMDQ=;
 b=RSo+82U8oDemNHQ81amMp6pDveFUGMoHxNCX45MHS6HB5xeNItFMwjR6rORtOl/s/uVYdrwZ2uCgsARtTH/+KBqQDJnxBxME0ZjprO2eysJqE0SxSaDMorIS9gGK/3q9uiVtV1rvubBNJ8v6JDArT1Su/7rxp1Cu5F3uboAZWPSdHiwPh8paz5Io3I/EI+6xOTq8VG4O0B6ia12RySRUuPu7HzXdn9+GOjETM6WRElvC9zQLWxEOo92Vav9M94ByNd8FzEMeRmJIZO5lg44H3LNVSsHVnkil3fD/2TdvORYkUAKk3GOkT9WU8BxqTZ3ADZsEky5uTNq474pAfQayaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x0swJz0mrwVQ7gqh7+wtXx2RIb87r/kBQ395YfYPMDQ=;
 b=MIYirASvStRNgU0iNlUwfR6+G9EwwL6qZV4+8h5yI43Y/Q+qax+sLZayiZ/IVicBrSV42FA64QLMBYO/24wiZWQpbsFsbpDfQDl+R0t1IY+1fK7D5/wHhi5zJOsyaBK47ZEKuUSm1LW4PZo6ik12zE98yd67T1qu+9YL5sUgk64=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: Jan Beulich <jbeulich@suse.com>
Cc: Stephen Cheng <stephen.cheng@citrix.com>,
	xen-devel@lists.xenproject.org,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v2] x86/AMD: check divisor in amd_parse_freq()
Date: Wed,  2 Dec 2026 17:21:34 +0800
Message-ID: <20261202092249.197855-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <0619e546-20ff-4824-9878-4a5a4487cfac@suse.com>
References: <0619e546-20ff-4824-9878-4a5a4487cfac@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: JN3P275CA0041.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:ca::16)
 To CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|CH7PR03MB7833:EE_
X-MS-Office365-Filtering-Correlation-Id: 682adc32-1f38-479f-bdda-08df5055de64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	EHBR7NJbsURFIvagF8K6WFPOBONZ7OY0Ka4qVxvcehyfWssTmC4li+tyXxTV/zgtWFyjctGf7nRw5LWNO0QFlle7IO3Qp8m99T0wWAFenPAmF9yIW9HZDVQTV5J9iskKYSRH56bkJI1/Fi3AqRc5ZTYdzD0dGYqU2PCB5mHzTuF/A84Lf9mkFUkoeAuKltjeeeswrDXXAxwR38KoMM9F5L0dI6WKHlQyaoNmOn2KfMi6QaS8IwIvnHoMFgU2dnWXGGGHiO8gaFSVBLErIIHNcAaAHhmQOZ9q+QW0e9Nm2QFjHq4l32OgrxTX/LgvljY14CscXmtJMyV5BpokFRI1jEvLO5cRv0ILp8wtbYhIhlCXBonJNguihEVKHhHA66RtOqq/RmBtETMoaPBpuQ3g0COCoVJl6gGApeGvGMvtnpVTzeCj2EYfSVqIvDvu/jtODtflfZaFkd/U+gEZsZDFIydGzPQ7Vn53p74hrrqx1BSbLfyOhz88YXP7p/e4mvxY3D0mv+QbE8Og3SpxftKRO0hAC3qUTH9wZXfM8gf69+GT/R7VLj/cj59JubD9D6aAEZzWFS82+lTlnSYnwdyxSVWgI2p22Mb3FRNwHQgGNnFArE8ATuV53Llerw0WpUTfv5bDLVQLbw+YDxEv0SrdwU9dA8XGV/i1pci6tsMdozE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eHlpdUIyM3VvYzBnK2NnZzVXTm1qQ3hVODg1N0FBeU5IbXRwdE9ta0lyQStX?=
 =?utf-8?B?SmFoa3AvaXFIWHdpUW5TdVYxc243cCtGYjZ1aks3Smc3RDdobjVKQmFYWDg4?=
 =?utf-8?B?SXV5ckI5djJaZUgxMWluVW5pZUgzT2NHRlVmV002V1drYk9ETnNkL0p5TDJ0?=
 =?utf-8?B?Nlg4c0ZCYmNvRHZSQVRnK0tseVlFODByQTdSUEhoQTYrNkhJcm5nQ3BNaVdv?=
 =?utf-8?B?K29IL0VtK2x0YWpMK1ZqeEYybHl0cUZCUHNnL1RMMXlyTkw5bE9UMXMxdit4?=
 =?utf-8?B?YjRmd1ZlaWdsbzdoK3hzTDlTV2gwOVBxSTlJcnk1MUszeVVtWWh1eFcvQjZ4?=
 =?utf-8?B?VkJpVnMxTUdvNW1URlpqQ2pwNDFiSTFCMFdJblA1Y0x5WnowSkZxM29kalB4?=
 =?utf-8?B?c2hSZW9wbmhIU0tqTlF4V2c0bU85bWhYNVoxQWhJa2FQU3JmU2NTQlVVek9J?=
 =?utf-8?B?MmNvVEdxS2JzRDFLM0dYMkZsZzBwUytzOWtFcjlVRk0vNm4vUXJzbGZTNXBY?=
 =?utf-8?B?dlNReEt5TzBkY3hDeElmbzNTYXFKQU9PMzdWclp3bVFPRFhySGRwSkxpc3dh?=
 =?utf-8?B?UXJlOXgxeEIwZjd5RGp1Yzk3bGp6Z0I5WVpHV1RQZ3lPd1VZRTJmbXRMc2NL?=
 =?utf-8?B?L2pETmhvcDRaZU42RTBKdWErcmdSUlJaai8wODVRbkI2N0V1QnJZYktTNTZL?=
 =?utf-8?B?cmlCRnFFNnpVbkJ5OU5xamU0OEpFYUxZQzJnQjRqcDdGcUVXUm1wL1REbTRl?=
 =?utf-8?B?U2JvbzNDU0x6VjlZYWlxRGZ5RkVnUWJMcDdpYlZPTm1PYzY3VFpDa3VFakky?=
 =?utf-8?B?Yk5Tekp5MDhhaVdYVHNPSVhGRTc3WDNrTEU2V3hhL29zL296cHJSOXJsSUpO?=
 =?utf-8?B?SlB1MGFSODVUQWhZajVlbjB6bEpNQSttaC82K0ZGR2hHQ3RCeTNiaGdTbGdC?=
 =?utf-8?B?K04rNjJrVEVGbTQrSGRFc0VKeXRTYVV4NUFtdElaeGxDV096YkdwWHFOaWJK?=
 =?utf-8?B?bGg0MjRjQ2t3MjQvK1lndm56RWVTaWRDbUx3bDZqSitFMkFDUXQzRWVIZnlF?=
 =?utf-8?B?Zk5mdjAzZVNUVUpIK0xzcjdPZlp0Yjg2bTFxYlpUTkY3Y1YwV2RxcnhiSHVE?=
 =?utf-8?B?VnpCN3liUnlhZFhKWWZuWGd6ZWZSYU14Z2pOWlJGZ1AvNkk4Znc5cUpMdnJW?=
 =?utf-8?B?SzN3M005aER5OFhoTnN5SEhObFJEcHhLakZ0R0hrYjlRekM0YmZGNHhTWFJ0?=
 =?utf-8?B?TEdLQ2hRcDU1d1JnMXE3U3ZOOVE0VXlkZlQvYXgyaVloLy9wRTJtWjVIN29U?=
 =?utf-8?B?dUZ1amFhSXJpeVVsMzBaZzUwVXNpeWZ3QlpqV3NkZTE2TlNWeEN0QzRJUWtz?=
 =?utf-8?B?dmVlMm11Vko1REpqdHNia3ZoczZUVG9PRTFJeXlQdDRIU0pWWGlsVmNFbkJn?=
 =?utf-8?B?NUY2cktFQm1yTjNqVGtCR0JEOC90UEYweGhMZ2Nvck4zZWIvUXdQd1lDdWNP?=
 =?utf-8?B?bTlQRXh4cDFkZVJ2YkF5aWFRWVVVcWVwSkNNc3VvKzM2Q2p2L29DVjY1NkNH?=
 =?utf-8?B?V1haeGZyWkV0ZmxkOVNvdFZSSHdFN0NFZVNYSy83VXNSclBQbjNQM0w0TWlv?=
 =?utf-8?B?MXVaeGFvQVhOci9samkrNDBoYkl0dGhwdFpVVGwyanRpakxqYS9jZE8wTTlB?=
 =?utf-8?B?cTMwYTc1bGF6d2xxTXJ0MEVzVmVIa1hSTFFYMDMxVkpHWUZ1LzBXOENNeFRG?=
 =?utf-8?B?MS9sS3ZOWUZQOEh5ZnhwdVBRRUgza3VKLzFuVFpjaXV1Rm16VngrM2U1clRi?=
 =?utf-8?B?M3BFd1ZPRjFKeXZPdG5FR0V5UkhFWFY2amJLQlZ6WWJwUVlFTEx0UlhQdkQy?=
 =?utf-8?B?dC81cWw3VDhTS0J4amU1K1Fib0pnODBEL2tWYnh1elZSdTJjSlVsVUdqNlk5?=
 =?utf-8?B?SytqRUdFRnlUNytPYTVTd291Y2pDSFNXZHFPL1VkaE4yOWl1SS9jL1AyQjk2?=
 =?utf-8?B?VnZlMWZpOWdGZXlobkVFdkxJRVhYWEpLRUxzeGxLQnVlNHc1SmV5bGVmb0hS?=
 =?utf-8?B?SXlpb2E5bjZRVXJCLzhuNFVqd3ppVVBsQUtvYVhXdkNicldLc1NPWWpCbXlR?=
 =?utf-8?B?cXRWdmsxNkVkZHZ2WHdNUXBGL2VabWdVa053d09Rc0xQOG9oUjMybzFhd1dq?=
 =?utf-8?B?dWxyQ01LMHBsOFJ4N3NDTEh0aStmNXFkOVVxRldYZjRhb3pRV0VneWZYZjdt?=
 =?utf-8?B?a0VPMkNnMUFxRHR1aUVHUno0a0ViK1pFdU1KcWtxdGM1b0l4QnZXbi84NWZh?=
 =?utf-8?B?dUpmSXBzdXk3dDNncC9sR0hBQ290cG9vclFTUDkzcjdCWVpSTnk2Zz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 682adc32-1f38-479f-bdda-08df5055de64
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:23:04.4773
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P2k3NB+SUjuq5uMNS357ng6abYrOxGU1STb+BKGx4SpOMwT/iWHEP84vWEGs4uHpGxEOA2lRCF8yri21lAhJZnYtjHVP57wgQO/+X7TuwJo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH7PR03MB7833
X-purgate-ID: tlsNG-bad1c0/1796203388-FDC6D034-427ED4BD/0/0
X-purgate-type: clean
X-purgate-size: 402
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 10:10, Jan Beulich wrote:
> While firmware ought to put sane values there, let's not risk failing to
> boot because of flawed firmware.
>
> Fixes: f6b6517cd5db ("x86: retrieve and log CPU frequency information")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>

Stephen

