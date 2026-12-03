Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C093606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 08:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=L+JIx89C
Received: from list by lists.xenproject.org with outflank-mailman.1511751.1704137 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1qm-0003IT-Li; Thu, 03 Dec 2026 08:07:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511751.1704137; Thu, 03 Dec 2026 08:07:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1qm-0003IM-Ix; Thu, 03 Dec 2026 08:07:32 +0000
Received: by outflank-mailman (input) for mailman id 1511751;
 Thu, 03 Dec 2026 08:07:30 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xZ1qk-0003ID-JW
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:07:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1qj-00DpdB-3T
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 09:07:29 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b112337-2eae-0a2a0a5409dd-0a2a4502839e-32
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:07:29 +0100
Received: from [40.93.196.6]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b11233f-4900-0a2a45020019-285dc406b7ea-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 09:07:28 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by DM4PR03MB6858.namprd03.prod.outlook.com (2603:10b6:8:41::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Thu, 3 Dec 2026
 08:07:23 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:07:22 +0000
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
 b=xX5Wue3nTGs6W4HyX1wa5eKic6pBAiCQ9aZkt1QIISF3QBqjTUUPxmzh+jxUBuvOAdGTGiEdAnr5v1y3vv3eKOHp8p4aF7RNyCEcpwedGgAJs3Ekr/PzszWe4VtV2Yq4QuBhtHJD8Q1tEPDTi6fQqMJ9aLXQq8o4LWZA0370efGxzjAwqpozc/Xi2qZSSexVdkFrD2mXhbC3OR8eztn1N54ON5wbA7l0SRBHKMFwsjrfFjmvGfYVKqKb8WLRWB4S1PXzXj56eoLy1PgXYx9NPppkpOPX8Y2vWAQJt4ojG3GXQexUVdH3aElxhIWzu9l21yzdCmldRa+Ev2aPvAElYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M0vtUe28AHBT+G1nkF14DpIYmW09A5uaiBIniaE3VYo=;
 b=Y1yzM0Go8ji3aALSIgLk1ssLzqfuChQlUS22+3WFM1Ha4ddb8OFYrTif+yCse28BrlIGjBGH3oBPrC5WqN/ZBxumZuSIwaDMAaKyS05xEp+ikggHfBhrPWu57zDA8INAHhX+ynao2gmRWiLdriPPObGl0dumRyxFdChSRLIVcgY2li1oNlQnEPVwMFSzYiac+v+7yAipvUBYzqy5j8fkeVHuOhqvm+ONOYUIlAOHpG60n02U3Dp67HkKBSPNGgG1/Lvp2NB9xWVcPNf5uQ/VUBj7uvq3f/0r+3I5IL0akiEszORBW+DgpvNH0taKYv2/y6/GZRi+j6xUDb6YmmXXpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M0vtUe28AHBT+G1nkF14DpIYmW09A5uaiBIniaE3VYo=;
 b=L+JIx89CT9c22CpK86127Q++eSsm4NjGbbkr4dGsPX3u8dj5V7ybG/GH5i7TRF97K8qX0EcllV+hJr5kox/BpWWuYC4iSEIjX18tnB0FbUd1EsY/DpeGWrCvigCfgcNwArEaB3JWRvbYsGc9xkDEX5mnLuFH9Df6HUzmv4F8tjA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: jbeulich@suse.com
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	julien@xen.org,
	michal.orzel@amd.com,
	roger@xenproject.org,
	sstabellini@kernel.org,
	xen-devel@lists.xenproject.org,
	Stephen Cheng <stephen.cheng@citrix.com>
Subject: Re: [PATCH] xmalloc: correct _xrealloc() for large or changing alignment
Date: Thu,  3 Dec 2026 16:06:49 +0800
Message-ID: <20261203080649.291044-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <98b59682-fb65-4403-9f67-45404d898550@suse.com>
References: <98b59682-fb65-4403-9f67-45404d898550@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0031.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:7::9)
 To CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|DM4PR03MB6858:EE_
X-MS-Office365-Filtering-Correlation-Id: 35294a77-6925-41fd-d8e3-08df51147571
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261102123227099003|56012099006|5023799004|11063799006|10067099003|261026121527099003|261021121427099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	r2Xh1gfXvatOzGX6+LYlp4mSkJFEN+huIm2B7fMN56bbvIGWcw9KS8POh0TKRsKTh9tS4WLgLIUTRzqhRTKl6zCAAjm+ZtvnDVmibDIJUikLmPjWt9DuoqWWb26rC1JcXVC5CyH0wpLycCpO5IVlbM/VJbxDfR9rsggxiII3LvlNylKBwBNAvEdu4f4uHmzknrla/ZnQwURKsXSTL07reZ0xhuqSAL6Q792xC2o4AOp4cXH3hR+rqULdNCPX30K076WTpeOpnx4DOSc3muTTtwE7ZbdPO4Qi29fqQfiDYqgLc2BJMaWfOWfZho4LJcpUjPCFunO2Jw7GEiJU88KkfIbXv9OHqjvTWj4N8WrzcT/GtgYRir2ADHDSJUKZYY2dNAvAfGXpWF5lYw8jhoa5dIB8BYQ+hpU/5SxltSlPtJVBao3CnIJd5Bnxf865wLWuKlo5M7BUVSusrMhl6r4eEeXRh1X4pMhKj5kvsJPx0QJg/xem4jfWT7qr/TrAAo5h9H4/Ean+mAR5q6ifG47BGMKLg47coNIm7YDtSu38ueQo6Uo8Y6gTmhXe1Y2N/dfTaEJSClMbmAxXrUuIGwtD6d6rZ8OWBNHCSHSNfDKFV8GQFV4fjhBexVCLzu91hMDBwgNLqFS/jYEge2YPIG7n32HQKKHiXAgQW1dt4OmJJyc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261102123227099003)(56012099006)(5023799004)(11063799006)(10067099003)(261026121527099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OXdud2dLbG1YU3IzbnhaN2tOdS9iUEQrNGp6dHBIVXN5b3RHVHR0MEhFYjFO?=
 =?utf-8?B?blNUNkVtcTU4V1NwWWRPQ1dQY1dsSXVsNjVMS01aTlpBV1FDZzhpdXJLcXJG?=
 =?utf-8?B?dHBHN0RrRnJiRzJxQk9kZmw2SmtOVEdDK3Z5WGhKRlNVUENOUXpjZmxtMlNz?=
 =?utf-8?B?ZWRrZE9FQ1dsOEVPWTZ6VDMvS0JJMEZla3R5cTloa045ZmdiWUorVFIyT0R0?=
 =?utf-8?B?Y1dXSjVISEhsaHBiNWlxdVVwUlBqTkp5L1RsVjhGN3hHWDdicHA4a3FjRi9W?=
 =?utf-8?B?Z2NWcXFhUzhBNld5RE1Ia1VmOFQrK0xZTEtwNlE2SU10RmV0MWtMaEQyWkxl?=
 =?utf-8?B?UzI4Z2pZdjl0WUFvd3RBQm1xcDBLS3Mxd3ZtclFtLzF0UWNsdzBuelFwTlFK?=
 =?utf-8?B?SGxSZXN0WUVacTJ6VEVpbjEwMVBqeDRkZ0lKVW9QQ0Zvc2E0WHRuamdJckdV?=
 =?utf-8?B?emRYYm95Z25MWkpaQlNDNXJGRnk3cXlDaTJUQkxkektocXB3NVhjc0x0bWxZ?=
 =?utf-8?B?YVdKeFNMbTZwUzJXQXhMVTFOMDhEbk5RWklKMEdOM1VHMVFRMXY0S0JFWm5l?=
 =?utf-8?B?ckJxa2FXd29zWTZNSmkyVytndmhZbGlQdGtiVDhhWXUxT2pzWmNxWU84QXZU?=
 =?utf-8?B?Mm1jOVduaXFsWXNBZ3M3dEpuVkk4eGJnbUE0WW9Ea1F4QWIrZnB4OXhiM3E2?=
 =?utf-8?B?ZU5mdmtYY0YvekFHaVRpQ0FUUklOeW56eDV6RlZxT2JQeWt4Q0dEN1ZFYXNx?=
 =?utf-8?B?b2d6Z0FWcnA0dUtmZTZudDJBNlU4ckxIZEFwR2p2QlJybmg1bnR2VTlTeEZ1?=
 =?utf-8?B?SnJHT0hzMTdFK2JuSGV6UXpmOUo1OC92UUpZL2cyaEhqSXltVTJMWGJDTFFo?=
 =?utf-8?B?QUFQSlFsaDcvWWsvZ2lFcTdKcE10ZFNZN01MaHBlbFV2L0h5QS9mY2FFVzVy?=
 =?utf-8?B?ejVtZkdyME5aTGhrNWE5dDZVNVlFZkNYQ3JIRk03TmxiV0QxbGxKWEhSakxS?=
 =?utf-8?B?TDMwb0dLOVEvU3FwRk0vVTBPSi8zcTRLNEFjOVVMTTJteGIwOGQ2bmhJVlhE?=
 =?utf-8?B?S1NUQXRQbWMrQTJzbXo0WWZFS05oNHVVb1I0OWFZdmxVUEJDTEJpdkhTSlRv?=
 =?utf-8?B?ZGZjOWl0SDYxeFM1Z3FXL05GMGd0d1VjWDROS2dUTkxZSGFxelExMzVZU25S?=
 =?utf-8?B?dVkwZ2hiWWh2VEJWV2ltWjR2UnJvdHd2SEU4VGo1clJ4cmxTRmJLZ0lPSUJn?=
 =?utf-8?B?QzZjRnJJSThDdkUzMkZyREJsSWtSTDJ3TmdKN05mUUdGOEJ5WllNT1hMTWJH?=
 =?utf-8?B?NEdjTFdXMkp2bEhSV2hNQWk2dDNkeFVHL21QSzBoek9zMm1WM29EU01lVDNl?=
 =?utf-8?B?U0Z5blE2RDYxei9KRmJES3R2TjRFVXVwaTdxUlFBMENZT1NCdHRpL2RqanBt?=
 =?utf-8?B?bGlIMTE5TS8rU0ora3c5YmhHNlBxTGVnVU5SZVZUZjhkZVlNV3dCRlN6dnc1?=
 =?utf-8?B?YXA1OXJscjVqVnduZ1BKL2J4U2lMNXoyNldaNlJOaUV4SU5PRS9ycllINXhu?=
 =?utf-8?B?Nk1yWHhhUDQvbG1rWjJFYzRUUzRPLzNxUmV1bUpsR2hSZDRyUUxMdUc4amFW?=
 =?utf-8?B?cWt3T3ppbEtLd3VyVk4vSmtEY081UEZkVTRWZUFyeDF5QjhPUE1XUVRFRmFx?=
 =?utf-8?B?VzdiaG1nR2ZXWmhqSk5xdVBxNTFibkIrWHJ5MVJGNzk1TnFLamJFQXFXUnly?=
 =?utf-8?B?Z2NOQ3JLYTIybkdiVStuTWxXcDZVbXZpbzU3amx0a3l1c05YQnN5T0F0dVlm?=
 =?utf-8?B?Ry8ycnRJaUhzZEpNcHo5RzBEdTl5Y3RsS21hcTM3ZHBaNDJxajlYS0pGaStE?=
 =?utf-8?B?K1JucE9ZbHh6NWFtdjBvOENOYjQ3RnNYbnpOVko1SnJ0YXN3ZjE3ZXc4ajdn?=
 =?utf-8?B?dFZUOEE1b1l6UGVlU2l0MzV3ekVCZ0pJWGJGbzVlbCtwc05FQ0ZxaG9sS29V?=
 =?utf-8?B?U0l3ZHZOYzhIZnI0dmdiMUJ1QjUyNWpOVE1QYlhzWXBnbjZuMjBaL1NkWUgw?=
 =?utf-8?B?Z3VIT054VG1YbzJOQVNDbXlaR3czT1oyQ3NIZU94THE5TytybitQSG9jL0x1?=
 =?utf-8?B?K1NpdjdtQUppbzBpWGhINGUxUU9JSmxlWlFYNDhDTWF5WlNiTHg3aGZPOEJy?=
 =?utf-8?B?cWhXQVBSQ051TmZyZUd0blNGVE5vL3YvZUxwYXpTOVNXMHdGY0hIeEh3N3hz?=
 =?utf-8?B?eDdPUzdKQ0hhdFBiK1N0ZHpnd0FQaUdjaUtHcE9oTE51M2hPcmNmUk45ZXVE?=
 =?utf-8?B?bjNlYmh4QTJPZmRQS2xWelRQVmZrR3g4bVE1UlRSZk9OY3plSGlSdz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35294a77-6925-41fd-d8e3-08df51147571
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:07:22.4208
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rI8dihqjF+4R3XweK2CDhCci7N5ABp1rcgFr+HtxT/j268Bdv//VAIUqX6ZEOKLsSDyalB/lK3RQFMP1X7cjTc3/d+xgj87BtMi+m5RYrcw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR03MB6858
X-purgate-ID: tlsNG-720697/1796285249-329966C6-0EE9CA6D/0/0
X-purgate-type: clean
X-purgate-size: 1875
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/11/2026 08:35, Jan Beulich wrote:
> --- a/xen/common/xmalloc_tlsf.c
> +++ b/xen/common/xmalloc_tlsf.c
> @@ -681,13 +681,20 @@ void *_xrealloc(void *ptr, unsigned long
>
>          if ( tmp_size <= curr_size )
>          {
> +            void *p0 = p;
> +
>              /* Add alignment padding. */
>              p = add_padding(p, align);
>
>              ASSERT(!((unsigned long)p & (align - 1)));
>
> -            return p;
> +            if ( p == ptr )
> +                return ptr;
> +
> +            return memmove(p, ptr, min(curr_size - (p - p0), size));
>          }

When the alignment gets larger, the new p can be above ptr. Then
add_padding() writes the padding marker (b->size = pad | FREE_BLOCK at
p - 8) inside the old data, before memmove() copies it. So 4 bytes of
the data are lost.

Would it be simpler to keep the block only when ptr itself can stay, and
take the _xmalloc() path otherwise? Like the page-aligned path above:

        if ( !((unsigned long)ptr & (align - 1)) &&
             size <= curr_size - (ptr - p) )
            return ptr;

        curr_size -= ptr - p;

Then nothing needs moving inside the block. As you mentioned, no in-tree
caller changes the alignment, so the extra allocation should not matter.

The self test doesn't hit this case, because each time the alignment
gets larger the new size also doesn't fit the block. I tested it with an
extra step where:

 - the old block is re-used: the new request fits in the block that is
   already allocated, and
 - the pointer moves up: the old pointer is not aligned to the new
   alignment, so add_padding() gives a new pointer above it.

In a debug build booted in QEMU, this step hits a BUG_ON() with your
patch. With the change above, that step and your self test pass. I can
send the step if it is useful.

Stephen

