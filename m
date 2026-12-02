Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA78606A337
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=u4VfXRaG
Received: from list by lists.xenproject.org with outflank-mailman.1509325.1701948 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdEP-0004KD-0I; Wed, 02 Dec 2026 05:50:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509325.1701948; Wed, 02 Dec 2026 05:50:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdEO-0004K6-Su; Wed, 02 Dec 2026 05:50:16 +0000
Received: by outflank-mailman (input) for mailman id 1509325;
 Wed, 02 Dec 2026 05:50:14 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xYdEM-0004Jw-HE
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 05:50:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYdEL-00BGvB-Cc
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 06:50:13 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0fb18c-8faa-0a2a0a5109dd-0a2a450385c8-20
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 06:50:13 +0100
Received: from [52.101.52.49]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b0fb193-fae8-0a2a45030019-346534310bd1-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 06:50:13 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by PH0PR03MB5768.namprd03.prod.outlook.com (2603:10b6:510:43::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 05:50:09 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:50:09 +0000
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
 b=eaMcl6+vTe1Wm0Ug09lunU+2lqYmfAoEXoL2J4nVRbO/+lmLcbbQ3sTbtSC3yDXBvUxue/n2OzkmNThmUoymxWcFYSyl+p9/pyWiV3W+AfblZ2rAFoZBPkP8T9/Tg8RBsn8Z7Xi6gE+wa8P6ggOTuBjTPsiogqM7c+f2dVcRJ1YjicU1Gaih6Lm6Njn/0WbSb0T2wHA3I+4IlRPoALh18XliKa0pNYetMt4ErlGep9Glmo84WNEwImkad370RW6eSDTPnlsBcaSdpr3fTPEqk5Mks9xUICVN7DrIeXVv8SRi7zxlfOzCLN/jQV971SOJqNVDfLWrh/eL07GWEMW+9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+S6jLrYZy1Q1aStyOfMSUUMa0Dk0FNTPXpNIU9TkYTE=;
 b=OeLkA8/detgk/2RcuW6anx+nzqGiIQEpxGT4ez966Mgk6o2PjY9jGmCoPkMwhejSzIi+hPLkSZhN9IKg0iPr8QAOUfikHAalY6EIXu9ywRlrzgj9jQXQXtuHS7PIwqWsE+ocJSe6abKNcIeKiJphOYOQFxRUo5SUpB64Bq7RF2gEFRbHozVCKdwot6v6ecku+/2naYEbOuFUyO8FiGcEpNPtiPc3/v0elt2SQ1++U6j135xuakmDBc+0OERMwMsZ1TaDnd3+dXv5n93V/NG9aLiAByetbdHt0xf4Tq0//6q7aqHKyqGqlX6Qlc9/7XfpMoAMX0lSZTJkka8cr5vNxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+S6jLrYZy1Q1aStyOfMSUUMa0Dk0FNTPXpNIU9TkYTE=;
 b=u4VfXRaGFr7pL4ojyllWLK01Bk2NEufps/W4yHODZr8KYNXW2mzcBzjnbyA2ZvGBv0Y9IEHxeeESiwlBWDJr+Skm9DEwWH71RIp4Y+cO2aDtNE2U+Wc24UIQXvUgjy9R2ygWHz38LEh2GXSwVDNjDSwsQIVhh4Jyyk06cOO0Kno=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: jbeulich@suse.com
Cc: andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	xen-devel@lists.xenproject.org,
	Stephen Cheng <stephen.cheng@citrix.com>
Subject: Re: [PATCH] x86/AMD: check divisor in amd_parse_freq()
Date: Wed,  2 Dec 2026 13:49:57 +0800
Message-ID: <20261202054957.165824-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <b63a5688-6bd2-4857-9ceb-7b799e67475e@suse.com>
References: <b63a5688-6bd2-4857-9ceb-7b799e67475e@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0012.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::17) To CO1PR03MB7889.namprd03.prod.outlook.com
 (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|PH0PR03MB5768:EE_
X-MS-Office365-Filtering-Correlation-Id: 993d4c6f-3a9e-4a32-16ed-08df50381f9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|56012099006|11063799006|10067099003;
X-Microsoft-Antispam-Message-Info:
	EGExnyGdmOcuwsNSeiOUw6zfoW+rhxkRD+HrBa4/cDJstNj0LPtgATiT06tny/4OR3ZeNwA4H6S95SLbp/BIHbZvKKac546FYBTfZ89OLnNwJHtvY8FZCs/QSF584ZHmkwroXSKGdhWlBhxaK6Ruj44HDYTmi5rScOQLMmlKdtPaTY2nbD7DvIRBJAozJsWNobdv/zSPWotkiN4SSIIZ1b1pXymz6L+GQQzVEY5kI8w9XCv99cibQZTXvi1hbx6JArvJmtRy5YZlSNfA8gStR5OVj9Mz8B5s1mz52vHLjIVJKvZe0eCkP+snp5eEBwMBSCAYBsKdLmP3dA5A2C4pBnk8yA5H2k4XbGGYRJuwwLrFfdvHB25M6l6QL6+OMabavl+i0k/YHrpWltaln8JoYRyNQf1/Fh5YaK0spLV2rJWv9gRNTaNx69j4Rz9w2eQVdXep/TmYL6NTHpKdL/CS/gna8bt60r6+aHhh2iFle018wxAWI6vC1en0PFPBMeDEVICtIb3i27lFsIXb5ThOKpZKLN+Lrni2Vx19GLGA5WIQWePMOL87Tw20dlFr4mknHCXOjl0XGap2/u0TWm1ow9MqJf/XPEzKiPeR1m6KgOSwWujW1WnwjlxywrSqQeyqZgi0Pv6pBPwRpYmU1+Bmn0Cxckr7nEmJ748yMNs78Fw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(56012099006)(11063799006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Qi9MY0F2YXZGK3FmalFCbDNjNExjeEhUQnIxbzlWMzVVWnZVaXRhZDhibW4v?=
 =?utf-8?B?STd2NGxxbWphLzdYVmlzeG1ZV1A4ZDFKUDcyRnpxREo0UGYyb3FvVWZrcy8x?=
 =?utf-8?B?ZlM3c090Tm45KzBFUGtJUDlOVnkrUVE2ZUxGOG1GcVF2QTFjUFU5Q3FYa0pa?=
 =?utf-8?B?c2NmVG9UMmE5OW9DVDZGWUpZK3U1Q3NYRVFneXpxNFRnaVZTNWF4WFdDYm9u?=
 =?utf-8?B?TGhzS2EvcG1uZ0NUeGppdWF0K0x5Mm9HUS9wZkVGVjhtYmVpUzBHOWpVSEZD?=
 =?utf-8?B?NUphSVFhQmwrUjZiY0dENEFEdVcrQzkvanRaaEZBeUVEclhzbTJkWFhlUFVZ?=
 =?utf-8?B?WTJaZjVLa1VJVS8yRWdJTm9yNjZ6dkxjU1RwOFg0bkQ2NTJYYjdDUXlxSUsr?=
 =?utf-8?B?dlQ2RUxjUVA2RGtSb2x2M25iR29WMVh0ZXdtM3VjaDZVSjQ2MUljT2RKTGNi?=
 =?utf-8?B?N0RWZ200cUtPbHdsMXJKNFNEUlFhOVN2Q1RUZkJHZXZyaXl2Si9PbFpXRHF2?=
 =?utf-8?B?cWZtandCZjhyTW9hSlJDTGh4OWRTcEdKSGhyRHFpNVBDT0ltR2taalBlOWJx?=
 =?utf-8?B?L0RZai9JcStwTGFJcHRKaWVnemNIQm5BKzBWbEtzTjloRnp5cVRZT0lvdU1G?=
 =?utf-8?B?eElZbVpQVU9zeTZ5QnFpZ2tFU1VQbGthbk5WYTRFM1ZML0pVdGw2Kzc1M0sw?=
 =?utf-8?B?alJQSCtGK01NTEdIUGJaYkt6VHV6SVZUVVVieW9jQlByZ2M1QWs1UTUvOFUz?=
 =?utf-8?B?YWVJQUNtNU40SnZ5V3FTSmlRTjV0KzBySkJWMkVtN3ZXRkJGVUZteVY4NnNh?=
 =?utf-8?B?by9LNHdZZ25nY2JldHFWUlh4ZGptZDE1TXNKbXBCK3ZNT1FpaXNKaHNRODAz?=
 =?utf-8?B?Y3JVd0Q2UUNRelZOV0UwR2FRUHI1bkV2TWFwRUxseG5vSG8rNHNiTlBxVDlo?=
 =?utf-8?B?eEV3WjNnbXU0TWh6OEZoK2lRT3lmYVpkTTVBa3Qrc29JdnRSenE0a2lQakEx?=
 =?utf-8?B?V09UZVVDVzVoL3ZqQWxWajBFamRkQnhtSWpoZkZPWVFXZThDcXJ1K295TXNM?=
 =?utf-8?B?R2xVR21IcVhKT3RzNHIxQVdJVHhvZHpVTCtDajVUQU9KeCtxSzJqSlNzbkc5?=
 =?utf-8?B?Zm9Obllyc2NmYm5YVGJzRnRKS2VBMnV5bU1HWlY2OU5oTjFxSDFBaVFoeGQz?=
 =?utf-8?B?eVBQLzk2UkNIOHJQYlBwcmFlejFCdE5WYzRPTFZYOGdVVXdqOExxZnZGSnBY?=
 =?utf-8?B?Ky9BUXBhYWMzTER3NjlBY1NDblpZZGNwTVduQUNBdTBzSks4c3NyYnFSQWxs?=
 =?utf-8?B?c1YzUi9PT0wrNlFabWkwZDhoTTNHM1ZuSWtLZEx5aHIzYU54b1pZVVZ2RzN1?=
 =?utf-8?B?cjRBaVRKR2ZwT3hEYStCK1Zvc2ZXRWk0Qmd0TGRqbGhVc1RrRkVQVFZEYzNq?=
 =?utf-8?B?NjQ1d0tFamJBQ3VTaUVZSDkvRjBxS0Fxa1hTdm5IM0hBcVBkNGJLUktFcnRW?=
 =?utf-8?B?R2ZwZFFDL2c5TVoxSHk2anlsWjlKSEEvbjF5Y0EyOUxZc1hLQXhqYzYwQ0hh?=
 =?utf-8?B?MWdnRTF2NmVYSmxXS05NYzJkN04ySjhoQVF0Q3VlOUdOSTgxdk0zVSt3VkM0?=
 =?utf-8?B?Z255Qys1KzMzemhVellJQjdDQ1dMZ3Q0RnhNQjNPUjNSa1htRDAwVTYvSHo2?=
 =?utf-8?B?cXUybVYzTDJkaWRld0lWQ3dqM1VMNTVUdGp5ZDREblNCMW1OTExvYTZNcTFT?=
 =?utf-8?B?N3ZBbU50RGErYnFlbm1HSkRjMjAzbnIyWWtGK3liRjZRN3ZwT1lWZkJ6dWZa?=
 =?utf-8?B?UUVtVHp0Rmlyc1hTdUJxdEhhbEs4VXFyMS91eDVKZGVnODJrMGFQdGlSU3dq?=
 =?utf-8?B?ZUw1eFNzZ2t1U3pxYUZkYXBFTkQ3Ymdrb1d0VmlNbE4waFd2V3VyUTZCRGpq?=
 =?utf-8?B?WFEybWs5QUF4K3ZJYXRMdE1KTlNyVFliWkJKa0xkbWFqYXpZV0hVWTNGQndY?=
 =?utf-8?B?RVZRZnVsbWNyVzQzRWNVK3NEUkkwYlR5Ukg5cDVNeERkMXQrdmdFVTdoMDFr?=
 =?utf-8?B?UU1MdFNRM3Y1QVVUd09PeUxGTzRTRUVZc0VnRzRoYlNFcHZJTDBsVkJmSkZV?=
 =?utf-8?B?R0N3RlNvb3BlblNXT04zSENXeVRYTW5hdURjaEJrbURaaHZZRmYxK2hKa1J6?=
 =?utf-8?B?MlAxOVBHbWk3Sno5NE9yMWp5Q2Z1SlRVYk1VN1hIVkViZk5hS1l1WTlRQS9M?=
 =?utf-8?B?cjQyM2s1dXNackRvTGoyWTZENVgvazVtQWJHU08zeENmSmxqcXlWd0lSNkps?=
 =?utf-8?B?dy9EQ1h0QlNoZ25KUHp6K2FGU0FsUWhOS1ZzUllweDJIRDdjMnRPZz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 993d4c6f-3a9e-4a32-16ed-08df50381f9d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:50:09.0551
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3l3QjQRsrMa0B7q2Onc7vnJGz3Mf1rdwDM3qr/Lyy6Xpz3B2ge0qKQV3hf1NdZVPqJhhG+MDRSqjN0kPqKMW8+u2ybMrfqzlDjGBmoWrAf0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB5768
X-purgate-ID: tlsNG-33051d/1796190613-6CCDB4E9-BBC5B4AA/0/0
X-purgate-type: clean
X-purgate-size: 644
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/11/2026 07:37, Jan Beulich wrote:
> --- a/xen/arch/x86/cpu/amd.c
> +++ b/xen/arch/x86/cpu/amd.c
> @@ -497,6 +497,8 @@ static unsigned int attr_const amd_parse
>  		break;
>
>  	case 0x17 ... 0x19:
> +		if (!(value & 0x3fff))
> +			break;
>  		freq = ((value & 0xff) * 25 * 8) / ((value >> 8) & 0x3f);
>  		break;

The divisor is bits 13:8, but the 0x3fff mask also covers bits 7:0. So
the check is only true when both fields are 0. With bits 13:8 == 0 and
bits 7:0 != 0, e.g. value = 0x78, we still divide by zero.

Should this be !(value & 0x3f00), or !((value >> 8) & 0x3f) to match
the divisor expression?

Stephen

