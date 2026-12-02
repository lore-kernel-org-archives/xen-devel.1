Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9E4606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=CtNbbRQj
Received: from list by lists.xenproject.org with outflank-mailman.1509368.1701991 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdzW-00040t-Ce; Wed, 02 Dec 2026 06:38:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509368.1701991; Wed, 02 Dec 2026 06:38:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdzW-00040m-9u; Wed, 02 Dec 2026 06:38:58 +0000
Received: by outflank-mailman (input) for mailman id 1509368;
 Wed, 02 Dec 2026 06:38:57 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xYdzV-00040g-0F
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 06:38:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYdzU-00GSz2-5p
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:38:56 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0fbcec-8faa-0a2a0a5109dd-0a2a4501b354-38
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:38:56 +0100
Received: from [40.93.196.44]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0fbcfe-5bcc-0a2a45010019-285dc42c5829-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 07:38:55 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by SA1PR03MB6672.namprd03.prod.outlook.com (2603:10b6:806:1c3::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:38:52 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:38:52 +0000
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
 b=VQri1ARUcw8nTIkTTz9bm17ThFbrBYJWjdMiaGg3HLE/RCD4CwWKWqZ6/ntdpqVXwWciQAYQEbu6rjb4RolH2YEUGy3vXTPWMewNTpJwdAnmLu6pk/2Rmz6toCm7dzlorchBM4D7aHs5BJj9+hHL8IuBOh/DTEqZo58gge0P6xEfL7+2djzzyweIA5OSVsaCdXG6q1xQtl9C9ufAXYVV7NWv6q0WIIYVuGPqiEZ+aC4Hy8PwKem73S4IYBGoGZj1m1GtIZn5dOFubA7MGiWFwI4Z7WYMsZiecP8Zg/Yoc66HCRcwYJYZJND24uf6KchLTX9tqyxscqELaDjlM/cN5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jat4nVnpS9Hnb0iLJmYk7uoLEqZarOtZMhkFnEdKO4A=;
 b=pFajm4M2UUKmJzr4NHCy8w4UPnPgMiTW5P0D6iU42nA/8DAQ30YU0VBkOcbfw4KWkOIm6bTF29WRVeykZDg8W9J28T1cjXh/P2nzsV0dHfBx6dlp0HfU6XkuyByMxDyyrz3aTU5r2zmRHlUGONxlF9H6yaWJAW+2h7Nb31jVVKvMNpVjz16tK0sBvugNzkT++2wdsvNUl6msF46g0mHQg8hP1uOhcYFoqROiuPbmga+Gh+CjZB2juIjOCCdzsurI4NPT9h1RhryJtXESX4VknCFoeuwfKB5OCIdAd0WjVymWALoMYh+cmnHdd702GBtQYyBqUkqFEjxRTCrOBsxL8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jat4nVnpS9Hnb0iLJmYk7uoLEqZarOtZMhkFnEdKO4A=;
 b=CtNbbRQjRmjShym9XhJ4FRdO6Oeh9SKz6G/ojAQFDMWPHLApPZmAfgP06RYaVZheeF/zf3/ZFj+xxHv/4Kz7p3Fn0C5wKZs4TRTWGqTWsa08Wb8t/tKPvRmNkf3HiQnEvIa2GhJD9UVbMrn8NQhKUVnr5CiVMs1PPXxiA7HFhuc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: jbeulich@suse.com
Cc: xen-devel@lists.xenproject.org,
	Stephen Cheng <stephen.cheng@citrix.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH 03/13] x86/altp2m: don't blindly assume vCPU-s exist
Date: Wed,  2 Dec 2026 14:38:44 +0800
Message-ID: <20261202063844.177751-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <ffc99af3-01e9-478e-af05-a1fe7b45fd91@suse.com>
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com> <ffc99af3-01e9-478e-af05-a1fe7b45fd91@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0022.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::18) To CO1PR03MB7889.namprd03.prod.outlook.com
 (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|SA1PR03MB6672:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b3bd5a2-aacf-4ddb-7eea-08df503eedf5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	mJNCI4dhK9n8Vkk0xwHzJG2nxf9hgse9sSlo6cRE8+SRSSHWSU+MWfljbbO6YGftmbOFXeKx7HbQaEhBcvCCddevi1RqfydrzVXeNC8L+MNV25okL5lRHcn6LMIjJ+CkLyM5aJO1ybC4nOgbyHPmp67QeF5nRfAXCy/WSgYSxVZZvru6U8iYRk0llg6HH5UPMKZtj+IxKF44NFJf4Sh0jxqAW2y/pXNTWPjCJCJrgl9J71pyu4dhDNbL5YMZPp3uc34A0FKe7pmNZNacCcNyHxDBsd743+L5MNSf/aFccooCZMm/RNkVdhrzPMA8RuBEppvqOP+8L+V1mx8JMOWYwuKh+06EIpv1CAI1U8JByCkFBrZTcLE7dxOC3t9soo1LwaeZRvCvtmz1eeT7gmUBbCbGc0bKVYcDirMDClYYGDOoq5dd1sqTeCaho+OnxKQ2upvAosyOlk41SkrEci+6i95of49NHAEEg3hpJJRJO1hqtS+sQ0Pmh7/xoKtkdIhHd7aNnumHV1v38udR2bzKkUG4e7kUDg2ynve37ggoQ7qECLJR8hPsCHBNtbs43CNwpNfydI8egrR6l/MHDHAK2DgWDWch6Dar0A3LcUj2TebfgoSHU6oleHeNgliVQAAW56Qq5G+LxZHWemzdhieNE0LAYhUzKnj8HZeEH5nEYC8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aXlWT21GSkUzS3dtY1dmMThMYi8xOGk3a0FDald1Q3ZobzBrcDY2QTRsOVFp?=
 =?utf-8?B?Q3ZKbHNac1hrVGZQc0RyNDBNUjFqcHYyMHZXbTBPUytNNzFwaTU5QVlGL1Y0?=
 =?utf-8?B?Vk1Wc3BjYTZiTnpIQ0ltY0JQVzdCNEZ1VExYVHNmVlBjVlkwVjh4TGNYVklm?=
 =?utf-8?B?dDB2dkZzalFvSmpmYWhoNzRjUU9UUFI1VmV5YS9CNnE2bmVrMmxMUEdGdUlO?=
 =?utf-8?B?V3ZoS0RzSi9GL3JzYXY0T1JBcmhLRWR1YnlIRzhnR2M0TnNvcitSVU9JaXVE?=
 =?utf-8?B?K3ZEWkdSSmJ2MmNmNVY5UG9LUnZsWUVwODUyb0xKSXV2WTV2cUhCZm85NVFa?=
 =?utf-8?B?cEFseStPa3l6T3BwUzE1VWl3WGd5MDFXY3pMaHVCQkhDTUtZV0V1N1Zqd1Uz?=
 =?utf-8?B?VWpKMW5kU1dxb0xDekRRNWhlMFhFT1laMGVNZ0Z5V3NXMEZPeUI0dkJDNGdB?=
 =?utf-8?B?dkNzTmVWcVIrakNDRnhUeFJHNDNIcGFsV1RxeXlXdDMwWkNQaGhReW13MGdR?=
 =?utf-8?B?ay9jVVBvYklhbEhVS1ZxOStMdE5PampjUWZRdDViWXV0a2tobCtONWxKUlFP?=
 =?utf-8?B?WnhZSUREaVI1MXE5WkJrOE9EWm41SGVUQXpPWkJxc2NXT2puZVdGYmtHYUZh?=
 =?utf-8?B?UkVibFpIaS85OGxJdUlaRnBJU3ZwWCtsYUZJenRXOVNYWjhiS3REZzk5SVRm?=
 =?utf-8?B?R3JtOXFUYVBIQlUvTGxaRk4wVVBHdlVESFVNL0xXbmZkQ3dTNWhsWEpWUDJk?=
 =?utf-8?B?V1NmaS9DNXlFNFFKRFo5VXpHcVJ4c3labHkxdjVxYXFZNEpubTh1TSsyaHpU?=
 =?utf-8?B?SEN6ai9zODFjbENIV3NxbERaTWNNVmpNN21ReGtNL1N1eFZIQzlwNVMxczE1?=
 =?utf-8?B?cGdKaG1UWnQzdy9LYk45bE1uNEVJWkl4NGRudFcydkJnQXVXY2NwbDdZaXNS?=
 =?utf-8?B?cGFyQnJFN0VJSkVOWVVCZGV2MGJmNE1xWFZ5V0dHRU8yVy9QLzBuaVNnOUwr?=
 =?utf-8?B?b2NpMFlBcCtLNEo5aWpRMUdkZVRhRUFvbE9rem50VklGQkRaODhYcXlHbUZU?=
 =?utf-8?B?Mmc1N2luZkt0N1BGRXlTQUNmNi9vWE9RbE1kZ2hHaDFXc2FyemtKN3drR2lJ?=
 =?utf-8?B?alJvdXFPOEFMWVc0Z2dzNnpKbmlZNklPcmNka0VJMU1BWVNmUi9EdmpjbXg3?=
 =?utf-8?B?ZXp5WmtBbGZSOFNOK3gwQnNROHBlRHJsak1sSVN2SkdLUlVhYzZnNFgyUllO?=
 =?utf-8?B?bUpOSytwWjZrSW0yazZPYkorcTIrUXIrS1dRVjBsVVZ3SmlIa2FuM2xaeS9n?=
 =?utf-8?B?RDdUMGZIdzE4M3NRc3UwNjZnblc2MURORnorUVlhei8vQm9mZFR1MXZiVVVH?=
 =?utf-8?B?VktMdGVSSFpLZFQzdkhOcjNEUk9INjJjMnBiU2JjOVJGbkRLUGIyTUhXbzJN?=
 =?utf-8?B?aTFmYmptVHl5eWpldXRFRm4yamlGZk9VWEdZSTdDeW54UkszenBhUlorMk0v?=
 =?utf-8?B?UWJpR2FHMG9Jay8zV2F3ZTh1MEFweEVNeGpZdWZIMXRyNXFSeGR4dytMT3Fk?=
 =?utf-8?B?RTRLbXkxbHZFUlowd0xUVjN6eUV4V0UrR2FpcWhlVGhRcjJEaE1qQWllVGpw?=
 =?utf-8?B?VTgxZ0MzRmFmT28ySXYyY25qKzl3aWVENDRoR2NoVUszaFUrZ0pZdGZJSDFS?=
 =?utf-8?B?a0dFc2lib0xEdnpvcTVQWUxtTVEySVBRTXVKK0kwd1B4dnN2NEpXak1yd0tV?=
 =?utf-8?B?Qit0Zlc3blZiekFoZGlsZzNzYlREZ05OckdlYkMxYlhjWmZWaWVETEZaenlj?=
 =?utf-8?B?VU1QdXBGVHVoQ1ZMbGpYMldpcEpFMTFGQXFvcldreEQ5OHR0R2wraXVRL09a?=
 =?utf-8?B?RUdtd1Bvb2d5YWJuOWVncDhKK2tzOTlSbWNOcTZyaC9nanJ6OWdtbVN4ZHV0?=
 =?utf-8?B?bDlMNEdJMENxbjVoaFRCRXoyNk13NVpwbnJLM2ZVeFRERHRrVncxc0JYUURl?=
 =?utf-8?B?Y3FMK1Zqdk94aUd2Q2I4QnI0T3lxYmxuUHk2cWVWdXdPdTFsYW1HeG5rT0lG?=
 =?utf-8?B?blB1UW05UU5mOUwvbFlMZzdpTUE1RHQwM0xHWExwdnlsaVA2NllQZW5MT2xw?=
 =?utf-8?B?cUxWVVlnR2RZb2R6MlFnNUc0SHBwM2w1WXBIYlljdHBoS2twUzQwbjJPZ053?=
 =?utf-8?B?U3F5OTVGUENtK1pvS0hLVGlsVmRKc20zRE4xTk1wTzllTStnRE5JWkVwSkps?=
 =?utf-8?B?QUZZTXo1bjg0cHIyNGNzSUNRR3g2NTc3bXNOUTI0R2dRK3dKdGNycUt4NEJn?=
 =?utf-8?B?MkQzNHR2Y01vOW5oVTJnZ081NkI2Ly84a0QxN0JmMlBIZ1hCYlpVQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b3bd5a2-aacf-4ddb-7eea-08df503eedf5
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:38:52.1512
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TydnGQZvCETc8IyVEzLFDqbC55ziUeXJOTSF6N5VrJWKIwgYKhljTKy84cXl2GEZuJctq8c+WEXNvhqHUOe/WnA22OxzJsUgJP8jAqMLt+M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6672
X-purgate-ID: tlsNG-d62444/1796193535-BEED25FD-3A161CC1/0/0
X-purgate-type: clean
X-purgate-size: 473
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/11/2026 13:37, Jan Beulich wrote:
> [...]
>      case HVMOP_altp2m_vcpu_disable_notify:
>      {
> -        struct vcpu *v;
> +        struct vcpu *v = domain_vcpu(d, a.u.enable_notify.vcpu_id);
>
> -        if ( a.u.disable_notify.vcpu_id >= d->max_vcpus )
> +        if ( !v )

I think this should be a.u.disable_notify.vcpu_id, probably a copy and
paste accident.

With that changed:
Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>

Stephen

