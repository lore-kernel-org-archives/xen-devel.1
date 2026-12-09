Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8FA606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=HTHJ+nlw
Received: from list by lists.xenproject.org with outflank-mailman.1519030.1707534 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbCDJ-0007AV-9c; Wed, 09 Dec 2026 07:35:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519030.1707534; Wed, 09 Dec 2026 07:35:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbCDJ-0007AO-6j; Wed, 09 Dec 2026 07:35:45 +0000
Received: by outflank-mailman (input) for mailman id 1519030;
 Wed, 09 Dec 2026 07:35:44 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xbCDH-0007AI-Vk
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 07:35:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbCDG-00GCo5-2y
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 08:35:42 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b1904c3-8faa-0a2a0a5109dd-0a2a4503b04e-24
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 08:35:41 +0100
Received: from [52.101.43.15]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b1904ca-fae8-0a2a45030019-34652b0f3af4-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 08:35:41 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by IA3PR03MB7739.namprd03.prod.outlook.com
 (2603:10b6:208:503::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 07:35:35 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:35:35 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q+wFIokEZ3MQ1QOtBkVqIO41GOR9F0f0ImiyRGIgWYho7uwFffiDxoimZtKal4NKGMyTWiI+k36CxcYdkNEsMU4UG2CUyEBo6/7vB9KgLinEDvREbof9SwkicXSssXqY2+QigYUaHJ+Gbamv8vT5aveBM82GZ8+JCcdHeJTVnkxS/6J7zGft9eoEEUMjYD2uXrqzDPe2vlS/L1zbwu49oZOLKfrTgK+V1opXpirHh7gYOSboRuigjSIGSMj2NPXOBcm59w/mo9tLi4VqoL8TUDy/la1/HyfMAqYFayFDsdoiq6hJ6KVylQy+MzjcP8g4byojrjxUQYcwSPNVvDHqrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1AjWwza38VWpg7ueoE1KzkiUa0lY115cpK/I+rVa7WU=;
 b=wKX5PaAYA6/4fTfpDP25IogGMr5vFgH+PfzmJ0JKr0ee+EHU5R2F7WXZXeXauNr8YVSRKUZj0lS+p4+OgItWm0xDDLrGpxIFx+qAIk1+ZmR5CPl1iJU17nEW0EesHReBDWj71oVTvOYNdOEtdpZuro7xtz/0PGQXh4EuUBttRXLy7JIPG/JBwbYyL8khR7HXTOryBN3f/h/sQxl2FC7QpJZVctwGArSo00uPvYQVOLAGxDfQlQF9v0mGQmhKiB2xs+Yz9OUZS5EGBfKQupzwVDer5keLr/J7lR+fklYg1CeOGx9FmngaIvaIbqi5UhU+04jEQV84XGy7VAZ6HCkG9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1AjWwza38VWpg7ueoE1KzkiUa0lY115cpK/I+rVa7WU=;
 b=HTHJ+nlwQk4EnYHsa6Zk+UJYbgapHmo/Eyca7S0RbF5WKvvjGRTffiD6HSPkvthYb4W4UkGB5ogijzLn8KzJasUrzptn9/fboE9W8kX+K3J2fFEPpsTBmsz60EpjNGIf19Yr6H0+V91b9RO4nRHRy0SI++FbI8PbO6uGxwf2BKY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: andrew.cooper3@citrix.com
Cc: chunjie.zhu@citrix.com,
	jbeulich@suse.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH v1 0/2] x86/cpuid: Hide XSAVES/RDRAND/RDSEED from nested VMX guests
Date: Wed,  9 Dec 2026 15:35:25 +0800
Message-Id: <20261209073525.417066-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ab2cefa7-3a6d-4b69-bf7c-e38ef4c15693@citrix.com>
References: <20261130073850.22478-1-chunjie.zhu@citrix.com> <ab2cefa7-3a6d-4b69-bf7c-e38ef4c15693@citrix.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: KL1PR02CA0011.apcprd02.prod.outlook.com
 (2603:1096:820:c::16) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|IA3PR03MB7739:EE_
X-MS-Office365-Filtering-Correlation-Id: 82e2a7e3-f6f9-4d6e-b185-08df55c7035b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|5023799004|6133799003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	BTwR7Ys9xipY15sSivkMj16yRx/CN0uajsmzAYdkBVxT7xS4233eYt9I+1maOyhd6fVa8TQqjwmqz8wx++ayelYqjET8LgcJSwkRVuUMjoT2qn+1MYLeZJannLAiHpSmx8rg54lKHQOhAoRv7d8SSziz3TUzOfNcC0Ay/zusRZfAgu0p79wmvsjIoDV+95M0TwZ2TKvu+mPpxemRzJTlU0lgH/8knIdpVsN49sRYieH02/t7KY/j+CK4WqmN2uFe3LnS6w/shUkzYioZm/mrfaEFWqSyhuXzbRhnsRaIKPZ4nfHn7XFUDat6z7aufqlZOSUalVFlKJUnCCrjGz0DnYIWueRkCtx+IneM7UqVAQy+jtBbN1wZafZK5qSz/SKt2OadY8fJ9vWKXr3pb2bf8bvMZSeLSGHtgoKUv/IlsiJYlmx4hKh8E6U8T6MSTiOkPU6jThBq9sqIlwuMn1Yy5VBjYl1qmMzlGl1At6OXdKArkmeoy8fbnHcHuGSvziYXHw426utXWJPkl8tG8t8NIt+4KXidQ5OBiXKAGvTRBV5Fo2j/u1wXhBoLzcpAAS8NmYNqZPyXBX7ja27Ibsby8Ptw5nN0l34fD3IGNKImowSiWrA5R+f2oYcDW1Xa7UcIaviiectrZVYbclQotDXXXvbuJaRlQnmP0stOVoXiQgU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(5023799004)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sJ7dAMw0tI1tvosUbTU1A7O7f83YUgTioL9oJyAo1j8cKz4QWXvHUpBKYKZ4?=
 =?us-ascii?Q?rEO12IKFcqLXc8WAJ4EvAnbAenBHM6BtKDi9/xWteHpE/Dlk3McFBdkSHxtG?=
 =?us-ascii?Q?cxOUQ1xosBzrX79C7Wwz1eXAAQ/ymlq7Ve4/QuQ+OfsxuCWCzhITjFWQQu34?=
 =?us-ascii?Q?LJay3gY3ap4jnGeQeM7FcSUBc8hLmNK/CY5RPosVPeCu8Jcz/f9FuTc7fFXI?=
 =?us-ascii?Q?6PChcAkyRJnpyx/C6wXVpbF2xqMoqbb4ph1yjIdxEQgab15md7RkB2ievOEv?=
 =?us-ascii?Q?2ztfj7PNg8H11QSRzle6Z/zG1NfAcG5T10sbi9vasxE/5F06slabX2e386Hs?=
 =?us-ascii?Q?OylLaqnk2nDdkt2I92FakDgBrPMkgDLMKNdW+Nd3xCoQVrsxhNJhEWNZG2xS?=
 =?us-ascii?Q?y2xUnZslm4wy8zcQOYUAYwAq9ZUjnOElQqJoEx5M/jGEFgADguefEqc/CfoX?=
 =?us-ascii?Q?rw54UogZCN1476VmQLkkQOm+CDgH/ejqcXn8W4rzGw6/2Wo2yNiP4KsIwi8P?=
 =?us-ascii?Q?fT4x88SdTNI2eT3q/iyiX4mMFhoIutAHeXQ4/j+JKLe+QCO+1Moa/naIzRvr?=
 =?us-ascii?Q?kaJSsNlT4vV6RsfNU/4p7l6Pak51aTMQZzYHa/pjqGRs5qMG/Elkt3+NFrRy?=
 =?us-ascii?Q?tMhHT32iorySLEbD0chGdatVnCVGN3rFs4nAKydB7BdtpDrWg84p3QpjSZ47?=
 =?us-ascii?Q?I13WL1esjwHl6lUZCproPeYbhKJJP9lnYnIUVdDJmCs2gwXc+PZsmbEvlojz?=
 =?us-ascii?Q?aHfh/ru6KZzwi63nRdJoK0C+6kh7BUKPuga7yKZBdaHqTWQznxvE1/dE+KQA?=
 =?us-ascii?Q?aFumddDcEQTBbo3yJBCw+CAc9dpjvTQYzHO2nk7yVNDQyRImSX14hn0J1GSy?=
 =?us-ascii?Q?wPy6C8OyUGHljJmZAKoGpJTuLZjz0z/JeSX/k/2aQEyYGJnMBv/+di70bGgZ?=
 =?us-ascii?Q?oGhzytvY10whZ6FvTnyvDsYWqlXqGZVfRMqQjcQfyxPLJX82YP6IeRGlyH6I?=
 =?us-ascii?Q?zrzVLM9z1vl4TXKj0AXFSPediSPt28FIsZcYU65N44Vg+EalE4qI0+KtiX3T?=
 =?us-ascii?Q?2ipcVNS9cLYNnfudU3CxguP5TgYu4gYEAmrJFRivXN686yPElKc4bNYebD0t?=
 =?us-ascii?Q?ZE1VP9k1i3dRFl8AJhKCU/sH5fyAr8R8GB+1MkZW8Hhg4qCQdc5Zk+DodF+d?=
 =?us-ascii?Q?pSHP/3ZlTuRuE9r2eSe6v4E834f/bc+s4OvlWmmTeQyiouxL8HC8QI/wPLjn?=
 =?us-ascii?Q?Ly4692qVd15AliJ0NeQpgbUz78hf0E0UtJWmDGNvAwMVjhvz4Uh0fsnDhd2I?=
 =?us-ascii?Q?HVFUqxhHXG47n8SLvCfdOS/0BsJzts/ern5jw5yWZwxs1Y3Y2WibonGZsYrw?=
 =?us-ascii?Q?1wGrUDKK9cLe5cV1qhchwDAFpIyk0V1tvWRSDcQDU8fetRkcgDaLuhgiWGKx?=
 =?us-ascii?Q?lT1v7DxHWErdB99h64WPtRC6d+nuDIMnZ97P0zlah16Gg+qTPg61u9GitAzV?=
 =?us-ascii?Q?gQsTqlRfa23WrAl2lAZYy4H2exKub2uvm2aooM1YTomPzXxW08AM5g/plTvL?=
 =?us-ascii?Q?uPvQDzyfnWih2E702ls5joqXktVhMKN5JhGS/SEcr37Oxeeo4KCM00n7+Na/?=
 =?us-ascii?Q?KAocKLhQ/lF6FdHJc+a3sNw0saVr7XO3cr2bf1pgnf6DII6eAf1jbhWl1NYW?=
 =?us-ascii?Q?9fN9/dfi5iVVM+G/OuIY9FGV3XuB07WBlgl9QKjWD33Ji7z8+oBRY+Ek9EYA?=
 =?us-ascii?Q?q42rE1OzTA=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82e2a7e3-f6f9-4d6e-b185-08df55c7035b
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:35:35.4332
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IESZZ5GVmO7xFixx5uamGW3hLiXIyShxe7LIssuWL1AhUlHQkx5Yp5UDJzoVBOedsEh3fQPIsJVEF0taddCK5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB7739
X-purgate-ID: tlsNG-33051d/1796801741-6F2C84E9-433EE035/0/0
X-purgate-type: clean
X-purgate-size: 1121
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>=0D

On 01.12.2026 11:09, Andrew Cooper wrote:=0D
> However, you can't simply hide the features like this.  If nothing else,=
=0D
> it's playing behind the back of a toolstack which thinks the VM can see=0D
> the features.=0D
=0D
Understood, thanks.  I'll drop the CPUID masking for RDRAND/RDSEED=0D
(patch 2/2).=0D
=0D
> For RDRAND and RDSEED, it's probably easier to add support for exiting=0D
> than to play with CPUID.  It's just two extra intercept checks.=0D
=0D
Agreed, and this is also what Teddy suggested.  For v2 I'll add the=0D
RDRAND/RDSEED exiting controls to nested VMX: advertise them in=0D
IA32_VMX_PROCBASED_CTLS2 (masked by what the host supports), and=0D
forward the corresponding VMEXITs to L1 when L1 has enabled them in=0D
its VMCS.=0D
=0D
> XSAVES is harder.  We probably should hide XSAVES generally; we do not=0D
> support any supervisor states, [...]=0D
=0D
I see this is now done by 8fbd8eb7a005 ("x86/cpu-policy: Hide XSAVES=0D
from guests by default"), so patch 1/2 is no longer needed and I'll=0D
drop it as well.=0D
=0D

