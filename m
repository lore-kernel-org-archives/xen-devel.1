Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDA6606A320
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=x68Gasky
Received: from list by lists.xenproject.org with outflank-mailman.1534020.1715580 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdliQ-000147-JV; Wed, 16 Dec 2026 09:54:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534020.1715580; Wed, 16 Dec 2026 09:54:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdliQ-00013z-Fy; Wed, 16 Dec 2026 09:54:30 +0000
Received: by outflank-mailman (input) for mailman id 1534020;
 Wed, 16 Dec 2026 09:54:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xdliP-00013r-9z
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:54:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdliO-003pxP-Mk
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:54:28 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b225fd3-e002-0a2a0a5209dd-0a2a45048d02-10
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:54:28 +0100
Received: from [40.93.194.34]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b225fd3-b57f-0a2a45040019-285dc222bd98-4
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 10:54:28 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by SA0PR03MB5483.namprd03.prod.outlook.com (2603:10b6:806:c0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:54:25 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 09:54:25 +0000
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
 b=N6ffuHmegbuNX5v0lyLeqJeAvO9J30dYSLweMbxvvMfZtQeb14pCQyq41nUnW7jRbgsZUZ8rpxVKCgxjSikDUm75oDEUAnFzm+bLBXkkAscUYWpcrFWX8cqasQoMerTz8ZN4jVGDT5FgC8fuWZ/20wqKch91d4hHhG1kQGy4neYC0LwRKsRScISMDG6Bu+54BPFCmMD7OZwTu8NBCkZzX/JTeu5ggR9BScfHXl9HiDSd4o+mTVbKdVeU5Mx3We7wtXUJYQUvGP4tNl4/77h58GdArX6R2DwbAKErI3TEduyc7ZNOb+RyD8D0Bzh5IqQT/ad1LOfcPE3LuqereXVQdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/owVYFVUqFokIqYXWeme5x3Mus/YK4oTvyTp+SEvstA=;
 b=dzVZuqx0hHaFkocyIAQjUSPwhxiKudMygz7ua78ftN2/Lz2zbUO5giCwFE9IAVs3bxsR4ky0YGdB6S/ZeQ+1RyviXvslcRkUchAk/1ur1I0yqQY5jmXo7t4z6tbF4Hxyty2hMQjNHAXT6ykmUKT9++YSZhf3HHgquV3zPhbzTn4kYGs8AhD2cV/dBFhodkRenJa2h8Wq+iUC9yvmSl2yHhqUMFxWS1DuGfmxJo2MQVltcp5H3VtO/VAvVFCJUv2mv++RPf99DqE40Gn1x4bxrHsAit07RKCpCWmBhWtpksTvG1AoJWp3DjyoI08o7AnE+uabCzPyP1zrjEwEmtMreg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/owVYFVUqFokIqYXWeme5x3Mus/YK4oTvyTp+SEvstA=;
 b=x68Gasky3r9RmLM6dBQ3+E9mcejWryrLscC818soMWemsgVOWfVTUQUgtyijnMoqYXt1qJSlBm4TFnh3nld8/pI/EpOJFuXJ1x6Hoj0VPBZipv1wQxMkCDCMwRzx0wuQBgJk9YmHPcz2oop3emd7sPPzLvGTegZFdjHvN22YpHA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: Stephen Cheng <stephen.cheng@citrix.com>,
	Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Jason Andryuk <jason.andryuk@amd.com>,
	George Dunlap <gwd@xenproject.org>
Subject: Re: [PATCH v2 3/6] x86/svm: Update V_TPR on APIC TPR write
Date: Wed, 16 Dec 2026 17:54:12 +0800
Message-ID: <20261216095415.186009-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261210091428.1754368-4-ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com> <20261210091428.1754368-4-ross.lagerwall@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0149.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:54::15) To CO1PR03MB7889.namprd03.prod.outlook.com
 (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|SA0PR03MB5483:EE_
X-MS-Office365-Filtering-Correlation-Id: e4c69470-ffe6-44bc-a228-08df5b5a90fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	gwDjySN9PuypBGtL8F83INKLdFfN2tqY1ZGr4OONkuBPPSeFzdOeadYKj6xRUSIDfw8jQHpWORYg7AYer+33lQbEfXVIahKBbr7L3x4ZzvBgcmlNDkvEf4C96AX7qs1N0fJ5c815FuTQ2jn1vgj9wRh78mft2kQdC+ADjR9/h+z8bGqVhE/nMEx00zDg6Vs/8JL7/BrlPCNTsDaZYk92kTFZKfCn5SlGNGlXsBFb2O/1/7Fl1l0BlOGhtCQoWKDjMfZ8e2/viBMm+tEaImAzhbzA/QSTSnAvfyH34qe/IngeC09KZ/JrW7tcp7xV5o0iOET8KRc5LoHvT5x39X2sJaKEJFElvnT5ZMCcE+QqQ4uR2gVPUEq2P0KnMiix2upqeZzAgkmXxCQtx/Sv4Vo2ODN3RLeHmpKdRDKBROlOcD1s2j870LOyJrD9a5t90zQJOaTjh+j2QquPdMuAXs1v6MgOATlYHw2rXvBLytMfR/ZySF2XZIOFoDqIYQN0MG2GVQOPmCU9o9OZAi29A3VB0XP/rfbZchJgorCF9hTryrJ/qmwW8zbu66pjE3+/UbfxcZbRlhrPb/Fd5dHpiGlkyiyvekArYzDgOqBs5ltvYX2gqx2fLmKLgprWoPmWxgHs4feRj3DTgoT93n34c5O4AmR9AQX/HMtPq5W6Ac4DKbc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eUhta2NaS09raUV2amEranlkL1l5RGFzUFl3SEVDRUNSWFhUUkE5S2ZwNkNB?=
 =?utf-8?B?VW56K1JaUXdHbVZ6TmlYTHIzbGQvTW52MmxydTczR2FwNW1kTk00N05MaFg2?=
 =?utf-8?B?eVJrRTN1cFBNWDRaWFZRTUZtaVhKSmpLUnBJNUkxa1NBMlh6d1dUeC9EeDNR?=
 =?utf-8?B?cjRzUXZKSDE3amRxWExkcmpqYThNR3ZhbFNuNHpZRUJ1c29WNVllUk9BNU03?=
 =?utf-8?B?UU5KZ2VrSU9Bb2RYUXJxZUpYZFE2Znc0SVBsb1JqR2FyRXU2NHp0dytMbi9N?=
 =?utf-8?B?bWF4eVY2eU5jZGZvUzFId084cWxIYnJ5MkJYbFJISEcwV3ZFUmszQ2sxUThp?=
 =?utf-8?B?czMwZTdXcHBPZUFGYm9ielV2U3FxeEJ0QXBNU01pQkdWL1dhS1FwRlBGWXZL?=
 =?utf-8?B?L1V1WWRac2FFSG1NdUZaeHFuV1l5N1pKWDluZ1FsdWV5cWc5SHpsZXh0djNy?=
 =?utf-8?B?b2tRcDlrNjZSdE80ZmUrbHBPUCtQS0VIUE80Z2NtcnAwMENJUldLMzNBT2Zy?=
 =?utf-8?B?MHpkRUVzQ3k2eHBhWUhXRGxPNTdCZWpUUC9STXMvY3hsRTVVNi9mVnBCaXpX?=
 =?utf-8?B?SlBleENnQkwrMlh3d3dwMjFDclZHTDg5ejQwRkZhRTNlYlZmN1Y3NVhHZGVV?=
 =?utf-8?B?WWthcXh6RnIxQjdPeFU4VUg1K1hRR3JIRzhqQkZzRkJ5VGVtK0VmcmdUdnRW?=
 =?utf-8?B?dlMrMXJoakVFMzdwVTh2aGt3WEhTdzBUVU10aDQyYXlwUFpGY1BKcWFsM1Y3?=
 =?utf-8?B?QVlwZ2FBTTNud1FGelNPZVc5TjJzNkUxMHh3a0l0TWJiMndqQ0pDMThpdHFO?=
 =?utf-8?B?WlJueHl4WjlSS0VUS3NXOERZKzNqM0srRHFXejZxdno2VDQ4bVZ2TE5RZy9p?=
 =?utf-8?B?MWtEb0ZGb0dDTlJyWkJjSTIwaW5lMjZHMmVTaUpVaThBR0JZM2pENlFLMWVo?=
 =?utf-8?B?cHE3dWx3V2NNZm9iMThIYXdFdlBPQjFFNWJ4cGFmM1NlTHg2blJGaFlOWkMr?=
 =?utf-8?B?MVZWK1NNYmRISVZHYnRnb3BVQWR3Ums4Y2UwWkZ6NjR4NlBzUXZrSFZjVjJt?=
 =?utf-8?B?ZUgvd3gyOHBKa01BelIrRkVURUV4NTFnRUVtcWdNSEEzR0kxcCtyUjNYUjZ3?=
 =?utf-8?B?NXFwUndUQm1NMS9DK3liSXdVRGhUZWFzMnhCeGtuQ3NRaENJdngzZUJJM04y?=
 =?utf-8?B?Ym8reUV4Y1BJSVVjL0JsL2xYR3hwcDR4MzNUNWZsd2dvdWRqQkN2bXpxenlD?=
 =?utf-8?B?L3V6U3FZbkp0WkVtK3hzRGVGUnl0VUtmTVJwOHB5VUt0d1hvRDFMQllmWDNP?=
 =?utf-8?B?L3NSMnZQaGJENDJYc29FVUdBeW9aRnFPR1NYUEZUM0pZWnJsdlNSenU3T0Ux?=
 =?utf-8?B?NG5ySTJZRlZaTUdDVXd6b1hqWWRVbjRTY2U5Sm1uT044bi9yeXFBQmhTRlR2?=
 =?utf-8?B?VDlKdlpka0JiQW14Z0kwaFVFQlhDcVlKMVNEMEY4LzZ1RWxReTVuSTNxSW9q?=
 =?utf-8?B?akl5M1VJMW0xNEFqVVRDbjdqUFNqNkhHTndKNWxYbkdnUXdTQVRFdDJzY3hU?=
 =?utf-8?B?ZURYY2hzdk4rcS9lZVlrYXpiRGsrY002MFYwK1p5NVNIQWdQd0Y0QXJlK1BM?=
 =?utf-8?B?RVNhQjZNSWJFUGswUCszellvSlpTbnZZcjVLTE8zK2Qzb0h6Q3RmdmdSUmQ4?=
 =?utf-8?B?aUpNU3Nwdm5KaVNwMXI0MUNqdDFYYzVLRFZpL2dQVnBHZ242VEF2cjZHaHox?=
 =?utf-8?B?TWNTbFE2SGN1RDJGcGw0RjVzWEVVWUc4c3ZtYndwbVFtL3dTdVdyL0VuZ3VN?=
 =?utf-8?B?VDJIWXFsMytRc1pMa205Q2lLSmhXT3hYRWNkQkwzVWtPODNDcG56SE5xckcv?=
 =?utf-8?B?SXdCRm0veWVvMEM2d2o3T0NSWHJDMlh5Q1YwQXdocS9BREErV2E4R3ZSUzR2?=
 =?utf-8?B?QW1CeXFWT2ZFUEQyTWFnMDExdXQ5eXFITnBoTWg5ZTlsVHNnZVRmSm4rVTZ3?=
 =?utf-8?B?aDJMYWQrSldvL1Z2RWhZUEZpUVE1R1laMWxqUkxQbVZTaFVZVmpGdXZlcFRo?=
 =?utf-8?B?MWw2OWExWkJWNFdUTVVLdzIxcEZ2d3dmSFJ3WFYyRWR0aG1vaXU4OU1zNVd1?=
 =?utf-8?B?Zm16SzZ0SWI4TnF6VjFnZWRNUjNYOHlrNmZMOW1EaVFYRUcreXphdS9vc2xi?=
 =?utf-8?B?VUIxR01pU2xuaVhIVkE0N0FjR3M3ZVZYTWVSYjVoQktmRnhZdU5qWkY4dGpR?=
 =?utf-8?B?ckRNcjlrWUxqejdCQ0hHVytndkkwNUV4T25jM3NsQmxuSjQzVUNMOGQvQnUy?=
 =?utf-8?B?MFg1VWxuaFFua3lyOVlISzZ3d2tHQXppcldnM2NEVkNlVzdTZk1vQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4c69470-ffe6-44bc-a228-08df5b5a90fe
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:54:25.0324
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LnU1uSNFRsXkW4HISAjTM9Qeumtu/IB3IFHJNyFxmPtTIjKmW1+Cw5OS5w8OJxhgJrZoHGK1nO32RiAzBwDKH23UEtCqhy6TOvFQrBAtciM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR03MB5483
X-purgate-ID: tlsNG-ebf023/1797414868-506DAB50-2C09FE80/0/0
X-purgate-type: clean
X-purgate-size: 1371
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 09:14, Ross Lagerwall wrote:
> +static void cf_check svm_update_tpr(struct vcpu *v)
> +{
> +    struct vlapic *vlapic = vcpu_vlapic(v);
> +    struct vmcb *n1_vmcb = vcpu_nestedhvm(v).nv_n1vmcx;
> +    vintr_t intr;
> +
> +    if ( !n1_vmcb )
> +        return;
> +
> +    intr = vmcb_get_vintr(n1_vmcb);
> +    intr.tpr = (vlapic_get_reg(vlapic, APIC_TASKPRI) & 0xFF) >> 4;
> +    vmcb_set_vintr(n1_vmcb, intr);
> +}

I noticed this uses nv_n1vmcx directly, but it can also run for a
paused vCPU from another context. With George's ASI series moving the
VMCBs behind the per-vCPU mapping, I think it would need
SVM_MAP_VMCB_ONE(), as svm_set_tsc_offset() does since e28c4eaa13. It
is fine today, so it could be fixed either in this patch or after
George's change.

> @@ -808,6 +808,7 @@ void vlapic_reg_write(struct vcpu *v, unsigned int reg, uint32_t val)
>
>      case APIC_TASKPRI:
>          vlapic_set_reg(vlapic, APIC_TASKPRI, val & 0xff);
> +        hvm_update_tpr(v);
>          break;

Just a thought, not a strong opinion: now every place that writes the
vLAPIC TPR also needs to update V_TPR. Would a small helper, e.g.
vlapic_set_tpr(), which writes APIC_TASKPRI and calls hvm_update_tpr(),
make it harder for future code to forget the update? Please ignore
this if you prefer it as it is.

Thanks,
Stephen

