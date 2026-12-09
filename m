Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4409C606A32D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=Ng3GEz16
Received: from list by lists.xenproject.org with outflank-mailman.1519212.1707644 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFCa-0000Hd-Db; Wed, 09 Dec 2026 10:47:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519212.1707644; Wed, 09 Dec 2026 10:47:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFCa-0000HV-9w; Wed, 09 Dec 2026 10:47:12 +0000
Received: by outflank-mailman (input) for mailman id 1519212;
 Wed, 09 Dec 2026 10:47:11 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xbFCY-0000HJ-UD
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 10:47:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbFCX-004Uny-EO
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:47:09 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b1931ab-8faa-0a2a0a5109dd-0a2a4508a376-4
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:47:08 +0100
Received: from [52.101.61.6]
 (helo=DM1PR04CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b1931ab-f659-0a2a45080019-34653d06a83d-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 11:47:08 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by MN6PR03MB7672.namprd03.prod.outlook.com (2603:10b6:208:4f3::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 10:47:05 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:47:05 +0000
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
 b=wPDeWoNxLUipILsetPqZe0gQh9kj8UfVYuNzjZcWcWY41ZpoVp9BNZO4AiMpaKYR5NlcyxIw1ximG6R9b6k3ByuxxKlKRPHvi/pBmXrjmChsBvWBOdEmipja+c7LYmwsRE1qg06f03eFy7xh/UB82GpvqWUoBXPNHYvZhDdc/vw3xXuSUwMFf42gIWBwRWVqoa+B+TEJIzz9DOIz+IwwtZLvpWGSX0WnrUeRvxQgDx/Xyjtn2+gg3eb5bSrk3R8yO4cKzsmgetm/FUhT81wExNtg1whgTCHelIMc8VNCfxDSszE/l0o/ln7uOotxm64OS/t80EM6LiIh3Q1ZdhgkKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r8WTkj1ZKgK4HanvbkAjXqXPWtcBH5Tm3C3nWKch24o=;
 b=jglR0GgC9Tf23V9VtIiPVZksI45T26k5XfcnHy82nzBvlRDfNMkkKuYt+3ojloObT8504A4PtN0yrvDc6A22HZGV734iLOmaURriKwOyrAzrQd/ZAQqbGalhC4sQBdMT7GHzqNkMzK8v9bAJYNn6JghkgyLcCzA5FHpkRd8md1V5H9249vo0leoBQPDU2o0hSvKl6KwBfWfT8cc7SmOycSq6UOymp956fWeUwUW+oUkY3kp4BxbmOeQVF9RUvNht/tbM+phmofmfHibq2xmVpOcnCqSe2Mk+XkacYWDQ4Og+D6H4lfgsI4/K1i9x/46bqcoiVPw8yUDUaY5wEW5QUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r8WTkj1ZKgK4HanvbkAjXqXPWtcBH5Tm3C3nWKch24o=;
 b=Ng3GEz16NvUjNbLGUCmUL8usgw/Jf2F+++FR0cpeY/XrFHKxAi7f//Hx3WbAg706gSCjvLzhdKovQRRqRN/86NdftcTLea4IVW7cl1pLiuK/gZNuzL4gvo/Tf3jhv8ZU2tInGGURpSwS3m8BVQyiD10CAMT3ZUees91xgUluF+0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: changlei.li@citrix.com
Cc: andrew.cooper@citrix.com,
	anthony.perard@vates.tech,
	chunjie.zhu@citrix.com,
	community.manager@xenproject.org,
	lin.liu01@citrix.com,
	oleksii.kurochko@gmail.com,
	ross.lagerwall@citrix.com,
	stephen.cheng@citrix.com,
	xen-devel@lists.xenproject.org
Subject: Re: [XEN PATCH] tools/xenconsoled: add --syslog option
Date: Wed,  9 Dec 2026 18:46:54 +0800
Message-ID: <20261209104654.19065-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <0242bd9b817ac4d56f68bf6381167d1e6410b1ff.1795681198.git.changlei.li@citrix.com>
References: <0242bd9b817ac4d56f68bf6381167d1e6410b1ff.1795681198.git.changlei.li@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI1PR02CA0036.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::20) To CO1PR03MB7889.namprd03.prod.outlook.com
 (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|MN6PR03MB7672:EE_
X-MS-Office365-Filtering-Correlation-Id: 74bcc6ac-442f-4f33-e1f6-08df55e1c3c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	duHACLvWPDFa94k4blSNMQkAWtvKhvofr5OGjVY3tMQczgsSqOdVDFUoPJbouyuTH0Nnc1SLxP3E8837wkF5bfJs5m6QiIwyc+IrR9lOrAW7HaqeYv4vZjOuE/uVGU38gmhH3O/JIjNOVO0t5rmrY5OR+Mcn7uuP0OzKIbPGgg0ZfM2MA8/x9N34YybHBFDe41XSD3L5lPX27Vc1EHXORcj+N0kMCBtOmT/i9Jq/x3RAWZHNt/xASbf+Ijd+FuuOlj4qQ1wU0uN49lr031PlODkH6ZIGC7dFkHAOlrc8nr80PZXCpApPLFIBCF9YegCPW1AILm4id9kR9WySpYy8yXCrErKhERthi5E4021z8SG9iQpWSLMx1TA59jp/r+4b9PWsUNNijGE2CGOF+tAh3+yNqyOvAnIRNEmYU3/F4njLYWsMPVQMkLGqSCy2nY5OOr+F4c+4FMYcpOYBq3dvztBKLKeiTI94quq6QDoKJki3o2p2Fns+yg1WbNcdp+mY1pjf2nzHJ+mYLfiHV2TRPAh6BUmcevhiSA2ShF0Hpe8Su9ecZjZaEMGK6RAN7vMTVJ34sRmazd/pjbXVEflNwfiA1YSwj5wRBUF04bCkxUj9a7Sc30p1hUSYWO1RAuFShpsTAeIJOokQOOfJPy+UXhsHiT+2Mx+f26/Oq5xbUpU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N3laLzFURGJ0UTd3Y0FCTzVFL3ZUTEdaY0hHM3BHQ0JYSUxxRmUrZjg2QVlh?=
 =?utf-8?B?T2JVampVcmFweTdydFFoSE1qSHJkeU9ZQk1yNVYxWTFEckEzNW93MUczSXg2?=
 =?utf-8?B?aUZEaGwyaENaZTBFVFBMUTJUK0s5WHNid0VxL2xNemlyT1NIRUZMNFRGM0Vp?=
 =?utf-8?B?OHoxcHpZYjNzYzAveUpkUGdkRGl6ZXd5cG9aMHMzYVd5UlMwSUM4M3dSSUN3?=
 =?utf-8?B?TVRCdlhFdkRGOTFseDlheHVHZzNSZDJtYWJJOEVGR01mM0pBbUZjQ296bTA2?=
 =?utf-8?B?TlpiVTZQNWp3Zm4vTGtFeTRjbDdmWURZdW81Tmtpclp1Wkg5UFNsbWViaExY?=
 =?utf-8?B?aS9lL0lMNnludGFHNmU4ZXVKMTg1anBXVTIva3NhVDRUZ29sa2JNN1VaNE84?=
 =?utf-8?B?WHltbE9sQ2tnOU9IS0p6dmhwNmQveTF0VWc4d2VIN2pIblVaY1ZRdWFyUmNK?=
 =?utf-8?B?ekJ2elV3VGJVMHg4V2M1N3p6cTFFNlY2THJPOHdIeXI5elU0QmlwZDNucHVW?=
 =?utf-8?B?cEVkMG9zenYxSWhla1BDVDgzeTR6eDJvTWE3eURvQS96bHpmckoxdTNEeUhU?=
 =?utf-8?B?bktDakl3UlQ2eGFFR1hMZGM4eElhejR0UUVoUlNNWGVWdVRJUTZxeVBmWm1v?=
 =?utf-8?B?d3RkUDFzY2JKM1BXQ3FnV3VZVTEwRXNrZXQzYTNyUmVoQ0NMbTRIZ29FcDNB?=
 =?utf-8?B?K3NUaDBBOW1yaWhtSVRxZXBYZUlKOTFQbTVuTStoVHI4WUt6a3h4M3NwVlVx?=
 =?utf-8?B?TUNndk45TWwwYU5IMWdyWENzMUtIeHlUQ3BWVXVtRi9ISlZvTG5yMDRMMFYz?=
 =?utf-8?B?aFdGcWovZjZOMHpnZWcweDU2b01pdU5NeEpickFIR1RWYWo3d095WW9kWExE?=
 =?utf-8?B?aFU4R0l3Ulp5bG1YVjRnZGhiQzVkcEZZK3RteENLRHF1bklNMjkwRzVQQkJN?=
 =?utf-8?B?a2IrQ0o2azNUVXRXcHFwQTJ1dnJacExXUVhSNnBUSy9sUFNZZ2VCUDZJT1gr?=
 =?utf-8?B?VE5NNDhsalZOV1dBSStzVGtUN0E2K2RDRFkwbHlhWlAxcmwzOWdnQ2d5dmhL?=
 =?utf-8?B?SGYvZ09za2FXZ1c4cEpjc0g3VFpseFRFQllkenRzcTl3THB4UXhCRXdkMEpq?=
 =?utf-8?B?dHB0VDZxRWxJSEtqQzU1SFFVZHpDOWRhdmo4QUg5V2p0MkxZTlZCSUJKbm5V?=
 =?utf-8?B?RW93Znh4L1JudlFEOXVEYmtOTlpHbEg4L0N6alVoZGtBR25rcm43NFhYRTk1?=
 =?utf-8?B?Znd6VjZDcGZzaElPaE5BdFNLcldaWkRxMGlyWkNjbmQ1Ry9zbDMxMnlsUnVQ?=
 =?utf-8?B?VUMwWG5RbCsyL2lRM3dJRmtiTTdEbzdtREVnRmc4WWlsZ3V0YU1ldHh4SEJh?=
 =?utf-8?B?T3ZqOHd4UnZWaVN2a2hUdjlpcE93U3BRM09rSDFsZlREYythUk82ZTZSRGhm?=
 =?utf-8?B?OGhPN0N6ZnBKMXphK3AwTmw5RkNsa1V5YW8vNFVqS2cxNDdZM1NqcnFKUTkw?=
 =?utf-8?B?QVlaaUN1djhWcWVJK1oxTHdYRnhoWDY2MkJnVjd2VkMybVBVUXpJMGpGVmU4?=
 =?utf-8?B?T0UrUzczc1JRWTFDOGt4b1lHeGtUeGp2bVo0aGI1KzFQVGhzeE9yL1BMYldp?=
 =?utf-8?B?ZWNQZGVHQkY3R0ZQOWJDcFhaTStuVEFGSmdNS1VtUG5iMUI0bEJMb1NOOERJ?=
 =?utf-8?B?dWVuSDNYaUwvdnpDOU5OWXA1eG9LblJ3elA0am4ydDdzZHhZMG45QTJiZERm?=
 =?utf-8?B?anBlSmpHMXNMbHM1SitqVndnb1RlckVxNHRPRDRjb1VXTXI3bDQ4Y3FIREFh?=
 =?utf-8?B?bnRvODZ5b21IdXdyU0tqQk1OTWtoWSt5MjIrVHJCOHo1LzF1dE9HTGwyMkZC?=
 =?utf-8?B?bFRJMXRHRk94ZEhXQ05XYzBqM2Z4eU1YS3BhVDhpZEhwQnI1Nmw1aE4xZmxz?=
 =?utf-8?B?ZFZvT3pLNUJQSjZ6UENaZk82TVYrY2NrVUhVY3RuTFVJSmlRUkx5YnFaM0xR?=
 =?utf-8?B?UVUxTUhYcU4zbjRhL0NEN1c0VEdBak5WbE4zdC9sYkMvMklOSU00c2xYY3ZJ?=
 =?utf-8?B?U2IveC9mMW5yQWh6SDFLOVNPZ3RhbGhKNTF2MC9XeE1LTEwxbm9pT0lSODdl?=
 =?utf-8?B?N0dUSWtwV2EwR0ZqcUNQU1ZvL1RFSWxWY0haVm9ReGRZaHI1dUtWN1JKK1JD?=
 =?utf-8?B?WEtablJQdFlzRnB1citsa0JXeCsxOUVIL01uMytSQTZGZE1UaHNrQWttanZU?=
 =?utf-8?B?aW9Veno1SDFQMStuK3pPZURGUkJsRnl5bGpqa3hzeW5RRUhQOGV2QzQ2YS9F?=
 =?utf-8?B?MjJwNVVrOFJCWGZ0ODM5SU9FR1M0VTRSbGlGcDNOS1VDSC9KaWNBZz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74bcc6ac-442f-4f33-e1f6-08df55e1c3c8
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:47:05.3650
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ujfhnEnbFKTNqBpS8ZVF65GhHJ0sYd57Rm+sTPWLuVCSGCFGp7ysAybxPTPvwUjhqNE9RyLu4mgdI+1ZrguLZA9V/9MJeLUxfgw7y3yQowc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR03MB7672
X-purgate-ID: tlsNG-c1860d/1796813228-CD34D87B-FF4DB794/0/0
X-purgate-type: clean
X-purgate-size: 1383
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Changlei,

Apart from Chunjie's comments, the patch looks good to me. I have just
a small nit on the commit message and one comment.

On Thu, Nov 26, 2026 at 04:27:27PM +0800, Changlei Li wrote:
> syslog(3) keeps one ident, option set and log mask per process. For
> each console line, the ident, options and mask are switched and then
> restored, so xenconsoled's own logging is unchanged. xenconsoled is
> single-threaded, so no other message can be logged in between.

Correct me if I'm wrong, but from reading the code, xenconsoled is not
fully single-threaded: libxenstore starts a reader thread when
xs_watch() is called. On a running host I also see two threads:

  # ls /proc/$(pidof xenconsoled)/task | wc -l
  2

The switch is still safe, as that thread does not log and all syslog()
calls come from the main loop. Maybe say this instead, for example:

  Only the main thread calls syslog(), so no other message can be
  logged in between.

Otherwise someone may later add logging in another thread and think
it is fine because of this sentence.

> +	/*
> +	 * Own tag, no flags and own mask, restored afterwards; safe as we are
> +	 * single-threaded. No LOG_CONS/LOG_PERROR: the line must not loop
> +	 * back into the console ring or be duplicated on stderr.
> +	 */

Same here, maybe "safe as only the main thread logs".

Stephen

