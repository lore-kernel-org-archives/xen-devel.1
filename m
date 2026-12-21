Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815C0606A689
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=KPRvWo1K
Received: from list by lists.xenproject.org with outflank-mailman.1544160.1719522 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdZt-0007PA-KR; Mon, 21 Dec 2026 13:37:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544160.1719522; Mon, 21 Dec 2026 13:37:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdZt-0007P3-Hm; Mon, 21 Dec 2026 13:37:25 +0000
Received: by outflank-mailman (input) for mailman id 1544160;
 Mon, 21 Dec 2026 13:37:24 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xfdZr-0007Om-Su
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 13:37:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfdZr-003ACl-9M
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 14:37:23 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b292b83-8faa-0a2a0a5109dd-0a2a450ae92e-42
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:37:23 +0100
Received: from [52.101.53.23]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b292b91-f2d2-0a2a450a0019-34653517b516-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:37:22 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SJ0PR03MB5536.namprd03.prod.outlook.com (2603:10b6:a03:28a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:37:16 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 21 Dec 2026
 13:37:16 +0000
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
 b=cWgD11G6BD1IjvIFP7I5i7ImIX8ZuZQmvjNgrdXgjrJ3USObnD5RLcfpPDoNoWEXDeGDmsG9BPdh61uUGD7dmK5BiV5apwu20LKiPV6gMhc5Ap6JHwCFcsLErC2dpdJHBKUYO6r1mdKE0v0/pjHDQg8M47p7Z1IfrtCksZ2iV9fLiEslf6Wx7BTz2RksEzNDls4DUnta+2BYDmHhYsZnZWw/8dC6Q2MhtpDN5QDR1dSelEQcu33ba4O5y8IgJ/+JrLR8xY5j6bZb8Sc8m9Bj77eL+Uoaqb1i7PK28iImCxwFCeQVPK085a+jlb40DtuVNyti+bFcpBkOy0Uaj8mMzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5+2NUHJqtLd2SMzDxh6c588C20KveBvc+ckF0MtO8V4=;
 b=dKvVybmBcsBIT/NRH/CUUUa6DsOmJ+kD4s9t6c//m/6LAVrdI4/NxkKIstF8yfMX01ejd7fFcA/zFYjzU0Ytpyg7JrmTV3LsQx+RXhxzK2dQhMadH4sNjqgAKJ86o3hlko/n0nHYBfwO8cOboZri/cVaFowTnKGe5rOX16J3ju8QQd8HKb3OJB5KSyRFdX9nLuKLf7pMWWCOqFuWCvsneMaPYS3qp77cYUBIFyAN5//1ZC6aVinxUN+KruMmz/FbVlvdynC273aYsTm2GDiPSwCJMIQQQz9V8caL/Ri2xnSc7MxJMes5zYB5kgU0A+sylatm2NBNmOHOW21Rshl9TQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5+2NUHJqtLd2SMzDxh6c588C20KveBvc+ckF0MtO8V4=;
 b=KPRvWo1Kn6xPA8/jLS8KgFANo+zI5eu2M2UcZTUtn3PO8zfsNNTngeefld+FWE3mCV0zV63F4UQwlq3zyf0cg/3yNG7V4a1358mlSARIM+iopa5IEWKnAG3KPTkt6sko4zzazvzmwec3/AQq2MW5BxUhtNNlK25wAV80zcJ8+Lc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <accfcb20-4936-4080-a84b-c74134f3c167@citrix.com>
Date: Mon, 21 Dec 2026 13:37:12 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>
Subject: Re: [PATCH] rombios: fix the LBA CHS geometry of large disks
To: xen-devel@lists.xenproject.org
References: <1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@vates.tech>
 <859710e2-2a3b-46dc-8b2a-a1c58d965e30@citrix.com>
 <1797851234.8631fc262581453bbf619ec5b2062170.1a29848c22b0004c70@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1797851234.8631fc262581453bbf619ec5b2062170.1a29848c22b0004c70@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0664.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:316::8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SJ0PR03MB5536:EE_
X-MS-Office365-Filtering-Correlation-Id: dff60dfc-89d5-4f36-a541-08df5f6786e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261009223027099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	4jzfK2b5H+ZqIu5U8j0LC78m42x29EAM4pZpEWYMYfFnEmldBv/POHVRkVSuZtlxcYrht4AnVuX1JXq9baQSZGMsrWQN3+++3PTvRezzALo0ZwlpLgRMkkPGlLSHVD0oXxdCqQjUZIVxFE5/vMep8uW0DrM/sN7WV8n1FQknSwTikMfxoKi/bZwOPZ7wLG0w0v9CKb8iD3Mavy3s9CMEnhqeSL67XYGD9ZYE+T6fIjRXvxJRDUbAOmWlES9xmHW+yJibfPyZ/lGeWCM8Aku68h5YvisE60K8i5R9e0hVm8ICBvu8d1kMmqe/ClYRInTdq5kV+Gyhj49ClVL+itWAo2xy68UbHIYdcxnPN4fP32oYbWMhJGbg2VNe+NlxRNZXvASURSaHa4Q/hwu/B/yNeTNgAtvOxavGHmxAdlOx0UwyzmrRWLTxsOKD30l0gb6Nsj1mJwpIsgWCgw4DgEyfTRUmLLE+Q4K3Fu9jBX+gJK8sqo/8yoqwOj9B/azqMUbv98jsCXEOac1OuKv4j0+Wq3yaYf0JQObOMR7rDxC4D6MzUVoa7LvgAdhuchlziMa8dlSCS2/7OxbRHcPSE/qtWcya5yik/ZYeCTta/74TPw9ykn1GgvxOijiedvg1DXF+
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261009223027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cmNEOTVhRTRCSzQrV0d0c1lrSU5jdzZuMEpzdzc3T1FkV3RKWnZtMUwxWW1h?=
 =?utf-8?B?TWhXcmxTbnlhVytSUEFXT0tQbUQ2WEJZYXQzaUVlRnVzYXhyaGEyNWpXUGsx?=
 =?utf-8?B?MXVmZ1VaNUF4UkxybUZLRkljM3hyUFppa2ZPMGpkeU96b3F1L2J4ZnFsWURL?=
 =?utf-8?B?NDZqNTIrUWFreXpVdVdZN0diK2ZVYmxJN293M0hRQ0JrbVFMc1drOUFMcGZi?=
 =?utf-8?B?YXJGcTJ4SGEzU0tJSnl2LzFnNTlJM0dneWJ3VG54eUVXcHVSSFdZaDA0Ujlx?=
 =?utf-8?B?ZTNCc0tLdWpxTUJMQjlydUIyWExZVllwdGxUU1liTnZkQ3pnV1QzaTVxam5Z?=
 =?utf-8?B?NGlJcnh4QkdsK0FJMXFMT2dGWGN3c0xLM0Nqc0sxaHd4ZEY5Ris2ckVYUGF6?=
 =?utf-8?B?eVNjTUZSZDVIM1NVbzVOTGlzUUVQdGpGdis5UnlqWFBNZHBvYUpKTDl4VDMx?=
 =?utf-8?B?Wm5jdHI3NXVyMlhGdFJnSnNPcit6OFFQYXIvckl1T0xNSklzYXZHV2d4eFJS?=
 =?utf-8?B?czkzWUFlWTFiWXFmMDJDRy8rdW05bjB5ZGcrMW40bDNXMUZEVm5rR05kT2Fq?=
 =?utf-8?B?L2JVaGJnUzUwQ2pURXlIR1ArdWRRQWswZGRPbkF0eEQzR250dHIrNGpYa1Zx?=
 =?utf-8?B?V1VUM3FlUUx4NURKN3dlVUpua1VxZWlvcUZqZ1BEaWdYSUlMc1ZYRjI4cDdZ?=
 =?utf-8?B?VDZ0L2RaV0plTGV6TVRmZEpQRXV5RFVXNWN1Z2V5K3E5aCsvcDJnZ2Y4L3Za?=
 =?utf-8?B?ZmJRYjdQelFYRU1mdmc4akx6VjROT0tYbklpcDBtdWxzZmNULzBLS0QySTE3?=
 =?utf-8?B?RVEvSjVwTXJreVRKeUVEckdqMlFPSDJySDJhblNFeG5BRjQ1dDlLbElhcFJm?=
 =?utf-8?B?TStqbmdZODQ5TmZSQVdsNnE5VWllV1ByV256ZkhhUC8yU1AvTjViaXNjNHZ0?=
 =?utf-8?B?VnFaMFI5bEZnYWZWNG1ienVETm9vNFhXSFZrTGJTZTN1MFQ2c0hzWjZqMjVG?=
 =?utf-8?B?dlBWSmRYeFJRcFdEK0g2a2pkOG9jRVllYWZOMHFBdVN2UzBGMTdaL3B4cTJH?=
 =?utf-8?B?VEtwMEJBN05HQTMzbm9wNGJVcXhEajA4bWVlOGg5WnFub1dick9aQjMxdEZj?=
 =?utf-8?B?a1ZMQUcrN0lXaVJtVFJUVkZPbUlDWXZHOVdpYXpJS3hLZlhVbHp5ZkZPdklw?=
 =?utf-8?B?YkkvTzkvQkw4NGlVNWh1aElydDNOaUE0aHo2ZHBLYWRlaTZZbUxmclhWQldk?=
 =?utf-8?B?czNUVXplU3dUS2xvanVVVFd1UndPVVpLekwwNlJDL1M4OFlUODNJWW9yc1Ux?=
 =?utf-8?B?NlkyajAyL1JBZjZETThLaml1UDRiV0RnditKUEhJRUUxNCs0UWIybDBHT0hy?=
 =?utf-8?B?Z1JRWjNQQi9adlJkRVkyclZWMlFKRlJTcXFrRVN2V3pvRHpNdkdQRWJWc3BY?=
 =?utf-8?B?V2RIOEpyd3RTZmNXVjRkVk0vb01DSVE5ZmhsS0dZbERzSmxkdWZ2ek9yWkEz?=
 =?utf-8?B?anc1ZWcrV3hrU21uejVKaFFXOUlhcnJ3QzRWcTVIamJNcmdIZDlKUVVrM00y?=
 =?utf-8?B?aGFXbnBqb1BQM2lsbzQxMEZIZ0JIT1I2bVdxeU1qZ1htTXRxcXRPWEhrZFBm?=
 =?utf-8?B?S2JRbnBxQS8zS1dSUDhzNUU3UnNPMWVpcmNxZDMzTm40Wllyams0c0E5L0kw?=
 =?utf-8?B?Q2FKdEhLRWFXYmIyRDBFa1p0U0dBdk5mY1VUdWhETlBsbThKS0UwQ2g2L3dW?=
 =?utf-8?B?R2RhbkwrUjIraHAwdEZITWd1TGpET05ISnlLR1IyWlFDcjc2VTJtNzREaVVN?=
 =?utf-8?B?RXpwU3BUSDdpOGJFdEFkRHZ6UTJJQktjcFMwbUx6MHdCdldFdHlLaFNxZ0xv?=
 =?utf-8?B?K3BuOHRuSHdCejBUVThUSXNKVjI2TExDbkdUQVhORTNBV2dsQ0N1VTZpaHBN?=
 =?utf-8?B?bmZhVkE2dmVzaVpDb3Fyc1dnUW43c1NxQk9KZmcwM0JjNTJJVkh1WWk5Wk5k?=
 =?utf-8?B?RlA3SzJSdmY1a3NadXZGcmxJVHFianU5ZWxPMmo2QTBMOS91NTN0NVNFMDBY?=
 =?utf-8?B?N0ZmQzVVT29XSHB6RndOT0Q4enBteEJDNTF6MzQ2SFB0bG0wUnd1ZitNU1lG?=
 =?utf-8?B?elVWZ1ZjV2RQUkhTWlRrQ0ZpNExQY2RNZkhBblJIZUNwdGxFcEU5UjRraTlE?=
 =?utf-8?B?ZHFjejAyTGlTRU5lSmhMZ3Z0WEI2cUZieVQ4UU5lZnMvYXNvMHVEN05RUmxB?=
 =?utf-8?B?YzNmOHMwOGdBQXluRnZDUTkvUnVmdWxydStxbENSREFNNTFzSmhMaS82VTJW?=
 =?utf-8?B?enlQRTZNbmpsbHQ0T3Y0Q1liQ1oxSXFGSDQwRzFReHNlNGZ0elpRQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dff60dfc-89d5-4f36-a541-08df5f6786e1
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:37:16.0717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LAZwPOo0x90JqgIY0f+kQ96F3NozGyYGBSRDGRvAIwhZ0ZjwIkMoXaylf80nAN4k2ndvqhmSFMgpQqHWxR+KdKYZ38XPN6OqRAqHWDhLpdE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB5536
X-purgate-ID: tlsNG-4011c0/1797860243-595C3CFC-932B19E6/0/0
X-purgate-type: clean
X-purgate-size: 2614
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/2026 11:07 am, Emmanuel Varagnat wrote:
> Le 18/12/2026 à 17:22, Andrew Cooper a écrit :
>> On 18/12/2026 2:36 pm, Emmanuel Varagnat wrote:
>>> An HVM guest booting with ROMBIOS from a disk of exactly 2 TiB
>>> (2^32 = 4294967296 sectors of 512 bytes) fails with:
>>>
>>>      Boot from Hard Disk failed: could not read the boot disk
>>>
>>> The same disk with one sector less (2^32 - 1 sectors) boots.
>>>
>>> With LBA translation, ata_detect() computes the logical CHS geometry of
>>> an ATA disk in two steps that can both give 0 cylinders. A disk cannot
>>> have 0 cylinders: int13_harddisk() checks every CHS address against the
>>> logical geometry, and rejects all of them as "parameters out of range",
>>> before any ATA command:
>>>
>>> - the sector count of an LBA48 disk is a 48-bit value (IDENTIFY words
>>>    100-103), but the geometry is computed from its low 32 bits only.
>>>    A disk of exactly 2^32 sectors gets the geometry of 0 sectors, LCHS
>>>    0/16/63. With DEBUG_ROMBIOS:
>>>
>>>      ata0-0: PCHS=16383/16/63 translation=lba LCHS=0/16/63
>>>      int13_harddisk: function 02, parameters out of range 0000/0000/0001!
>>>
>>> - the cylinder count is computed in a 16-bit variable. A disk of
>>>    65536 x 255 x 63 = 1052835840 sectors (502 GiB), or a multiple of it,
>>>    also gets 0 cylinders and fails to boot the same way.
>>>
>>> The Bochs BIOS, where this code comes from, still has the bug. SeaBIOS,
>>> which started from the Bochs BIOS, fixed it in commit 1bb3b5c2
>>> ("Add full support for drives with more that 2<<32 sectors"). Take the
>>> same approach: give a disk of more than 63 x 255 x 1024 sectors the
>>> biggest geometry, LCHS 1024/255/63, before the computation.
>>>
>>> Signed-off-by: Emmanuel Varagnat <emmanuel.varagnat@vates.tech>
>> Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>
>>
>> I'm surprised that we never encountered this in testing.
> That surprised me too. That came with QCOW2 and support for bigger VDI.
> Only tests with raw VDI could have caught that if I understand it well.
>
> I don't know the process for that, but we would like it to be 
> back-ported; for Xen 4.17 at least.
> Teddy might correct me if I'm wrong ;)

Upstream, Xen 4.17 is security-only.  Xen 4.20 is the oldest taking
bugfixes.

https://xenbits.xen.org/gitweb/?p=xen.git;a=commitdiff;h=1f7994fdd5654d551b13abb2d4ed8ae103590d2f 
I've already committed the fix to staging, and it will find its way back
to 4.20 in due course.

For XCP-ng, you'll want to put the patch into the patchqueue.

~Andrew

