Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5DB606A682
	for <xen-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=PJsX2sTe
Received: from list by lists.xenproject.org with outflank-mailman.1543420.1718808 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfPcy-00074o-Tl; Sun, 20 Dec 2026 22:43:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543420.1718808; Sun, 20 Dec 2026 22:43:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfPcy-00074h-Oq; Sun, 20 Dec 2026 22:43:40 +0000
Received: by outflank-mailman (input) for mailman id 1543420;
 Sun, 20 Dec 2026 22:43:39 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xfPcx-00074b-Eq
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 22:43:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfPcw-006kXH-Rw
 for xen-devel@lists.xenproject.org; Sun, 20 Dec 2026 23:43:38 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b28595d-2eae-0a2a0a5409dd-0a2a450bba20-46
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 23:43:38 +0100
Received: from [52.101.72.84]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b285a1a-b7e8-0a2a450b0019-346548541e7a-4
 for <xen-devel@lists.xenproject.org>; Sun, 20 Dec 2026 23:43:38 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by DU0PR03MB9850.eurprd03.prod.outlook.com with HTTP via P2P;
 Sun, 20 Dec 2026 22:43:35 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 22:43:35 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KOLJPIeqVBgIlXw7wr5VR5wvGKmnSwLtOjdM5PHkjBkQINlpXoIe5JBUu9xy/7VTWZtsVaEjRd/ZRbZ6ZKolWYjo7hvIWKF8Vtt77EqBmeCuYbe8WTcZLg5Olov5+0LDnxrbhHyipA5bu50K0+pA4LSr/FFo8jCU1LeugVxe6CalnXvvOuA/DhO+/rQccJda1faF3hBu7dRdiaRwEjqX20Dd6dfIwQl1MAVV1+avxMLib6LhzCC9sp8/2TYR+i9EumP8PlVlrQZQNJnAznOVU0Fu3LmVRincffiM9OEK5VEt/7VRXU21l+qrgfAYRqZqzC2S5JA8ooNlr967bKihYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OOJ8LEyl+VA3sQvpgds1NnRWutJuYN4PkVJT4KYwvfA=;
 b=eM6eRuab6cJ4klK73oE0HfRX2JYOyDknsYOY5LRAfl3yU0DGF1nO8SyzOemr2OsS9NHbuVc2C0uK16GJz0+CcdRc7IePLnPNMEFWGd09ct+yQS2BuB03wZvuMdVEMtzg5y6xCPtqA6ApVpKT7u3zqtM9ht25/ZaupNMTLK0HaOoMxJTL5AGkxm7wn8880QY8WZtskn1k2a7Pfh7an/Ja/X6Fd/LXwODSX7gRUMpmCQINbX/NjrzJkMLah+bEt0LdH3dBjP9Cr5MOqzeLWLaPml3Sh1+MsLadwC7V2rN/UnzhC4vwJlRr4dECQaBUJolAQ/z/RVWS5TjXsKpEpqe0cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OOJ8LEyl+VA3sQvpgds1NnRWutJuYN4PkVJT4KYwvfA=;
 b=PJsX2sTeQrl1VauXICOkckod68vZJfW1E7dV2MOX4Q/cUNda05VWz3s/Gc78XzokKCV83Xo/p3ooJ8amKQNkbvp6K9cw84uZa76cjnYXIo+72caDT4Tx+7ULxWQ4XJRiKcWh1nc46HCCMDP/K98wnuMnYnKzuEw0/EdYWjfcR3QZAQJRYPqjILoAr/CICsgkwlU0qrPCztPpG39Vi7Xge/hr+U0/A1BlW4dyiZaVYOb7e1bKGpTO0Gy1CK+2l5uWkY4RFTetplswadrJnq5ulE4UJCjCk7CmE08KiPqt+65nDiBWbAdocjCC29x+ODd5MgjNSA2YKC73CQQMbf6Okw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>
Subject: [PATCH v2] xen/domctl: require a completed shutdown before resuming a
 domain
Thread-Topic: [PATCH v2] xen/domctl: require a completed shutdown before
 resuming a domain
Thread-Index: AQHdkNOMA0ZLUVG4REGdTj76H6V8ww==
Date: Sun, 20 Dec 2026 22:43:35 +0000
Message-ID: <20261220224315.388719-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|DU0PR03MB9850:EE_
x-ms-publictraffictype: Email
client-request-id: 76bf7fc6-695f-488e-ae26-cd76774866e6
request-id: 3be952ae-2329-4ba9-8f58-08df5eeaae9f
x-ms-office365-filtering-correlation-id: 3be952ae-2329-4ba9-8f58-08df5eeaae9f
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|6133799003|18002099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261102123227099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 JlMS3Pl4Gaf1dISxEzxclQE5/isBteGEA3r7TNrN54pQLY7HpulH7kDFcil7QcO2/9fkx2TG85Wi/yK1uTL3I81aRfmeI+sj8LVJCJK28PIrRy12a5mFKJCC70OFD+gl0vqXUf9ciR+A9ko1R3IjObOG8ByZP2LRcKFghdJ1+D8s4m6e3ElbIbcy+kb8RDeZn2VwlRVndIwbAdE25ZPMXLaMnnzzcGhQ/uIcKsYtG1qcTSLu/P30zs6BOEQjB7pA/JdwYzPXEw1aXRgtvI9MV054kOjQV8R6rdbwY6Rvs5yz4mtqPSw+WSfWpDB2r3ujSZqxtgygvN0wSbYwrfNCoaTyTt6saUA1358+ofKGBaaNuRS67b9c5s5JJnogcwZw7u1M+kL51fMwUBHfP4uTDcqdRumdc02b7HX0NrMcNfDWHhZOOcx3AXoIzsgwPrCWyvwN0OywQTdKegi9bs9P3rBaQmsV3mBn8i0HEWE/L/QLba0Zr0nZw7dh6gMiKGko5uAac1DFL7PyzwJ5ob1zChv8wXR6DLaUVk/wxSRCF8cNqbTA5GI694tlgLiVrT+BdOMWj0bvBdfC8WkaEtPkQzCW7ln7xeYA6vn0CJrfmgSuWP46Ps8V/VKglmsrz10pUMEuDwU+1ikdLLOCMyo0vj4c4JF5uZcSkL8FC95yDCKdAcKKpWZmtJGoNP9Tmh+U
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261102123227099003)(38070700021)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?VUdrwGPDEFSi3fFznudSRI8JOWQA5l5s01sDQYMmaCHbs/nw71xMsLK3On?=
 =?iso-8859-1?Q?X4dcDf8C9AR094HblummAq90/rOa9oT3F0Lv4DAXWQtTWXa4fcfE3zCGOZ?=
 =?iso-8859-1?Q?ipjSzRWa/hEVRk4knHqPzT1kJJgJZ3lt3TLSTy5j7ZWrjzpZvRuAhcfIL3?=
 =?iso-8859-1?Q?XBxCMuO3YiXHATtwymkZGvN07NjvmqAx+ENpycbZR9SBWqvcQZ6De1xfGo?=
 =?iso-8859-1?Q?vGqLwwOgvuGkllX0IBFIUtrBGYLOmzcS/nZ4EoUKR1iQXqJnFQFGmTAQp+?=
 =?iso-8859-1?Q?bVt9ErGT7whuSD6DxoviyZ64R1JFQ7ul5W+fATAcyrPf6qiXia+1tbdmXp?=
 =?iso-8859-1?Q?ccROOyhUILFaSb3gor5wyackyizSo8xTdwSyKeqsCOCz9AeW9ljNm+fF/Z?=
 =?iso-8859-1?Q?dDMbZlGnrb+an0xsLJe8IXeVA958DRNdXKa+UYrVc2KN+fjSAZbKS/gJtN?=
 =?iso-8859-1?Q?quQf1IVOTm6mzw8mjQfZje/128cO2Aw4m1V9iQfhdCf0glYNYROHuwMEtw?=
 =?iso-8859-1?Q?fQjGEckrldwOX/hgl1Y0fnKozuvFikeL5MYawbsd8iZ7y88zuJNnCUdcuP?=
 =?iso-8859-1?Q?5v51evMnJjwe0Yt2LMGytffIzMmQUk3xD/Xc4W0gjlt93d7J+w5VdnWxp3?=
 =?iso-8859-1?Q?zroDr2wFfyykATDuNj9xoQv8JUwWS3Q7r0iooWfAhd9+Pi4DkN3Fjn6JmW?=
 =?iso-8859-1?Q?PUhcXvxcJXNLPxAB7Uijr5TRk/j02PGLzTUOFV2gd4AEz0BdppiNTdANh/?=
 =?iso-8859-1?Q?xHBpvz39bNAgswynSBGam9Qf4m7A5lr2yNTzYF5W7voJ9yGmJDD9/0C5t1?=
 =?iso-8859-1?Q?qxqjaiVeE5i0qlVCyrAiV2LG9OkLIjP6he8kPeKfCwJIyLv/rxLHHFMlrV?=
 =?iso-8859-1?Q?NmGtDUvvMviGPms2AJbMssaRUGQTLmmeeEM64qR7SB856Z+nOttXTAMoQx?=
 =?iso-8859-1?Q?TfKMISMN4Z/qrMAQ10Q+q/CjcCaRjpUYIJZbrQZZEDclFNGGX3OVQj4wUJ?=
 =?iso-8859-1?Q?oQqJRLBxh6oTRPCGfz6hu/IrgnObferbQRwDpiMuC2a6eN2rVixEgWquIz?=
 =?iso-8859-1?Q?SK0AvGeLWwIf6Z90TE39B6R/Tk9VZnwto0JAAAfuUtKyMMPyabKeZNBPI0?=
 =?iso-8859-1?Q?EIAtyQzE0u+8jmeJL5LRmeRQCqe6YdDoLd3bsZi8ChuTR8FWtcHQuzNcR2?=
 =?iso-8859-1?Q?Or2kZTW9nQ5jV3jFpVz5wFgM3r5FyGczKZhqCPCLjU81yFpt3yCL86jlgI?=
 =?iso-8859-1?Q?dyfy1Vy0imVPoFWmWjbXytZDOFFldgmACP835QqIWfh1b+ebb1kveq/qOu?=
 =?iso-8859-1?Q?26F9paZGML2X3PShhNTPQXdw/XGqVI7ILvA3UJWOAL0POk64anJwOIxBXU?=
 =?iso-8859-1?Q?hbgiGd/qhpF+7vK3lXPrLkn/EPYy/5hpVnp4ZokcPUlJeNT3zt1gp4fWj5?=
 =?iso-8859-1?Q?H2nc+B7r36xuRr4j/aQ62/uE0p14W275XqL0Lqjft5yke4kZbus6XCK+8e?=
 =?iso-8859-1?Q?2dcR+Q005+hVN5gIM1dHINWkISugt5Nb/AOQz05V2CNenyPN/SBBDC3m4W?=
 =?iso-8859-1?Q?KuAhU1jkYA0no/FOFTBsaJekp197i8l+qzZAwaa2lOw7dmo0OmU4ciG/3K?=
 =?iso-8859-1?Q?oYLth27HSaXRBQF2FabLoQWhE8uTaVB/N2Ri8EeVtfOJRz0KW5uCH9lxf1?=
 =?iso-8859-1?Q?zNVCSiwhZK7pq87zx8HaDx1SnENJ/kvo/wTyE0Qg09jELDq/AeN8mtxJGy?=
 =?iso-8859-1?Q?SIDbbz7rRD2nPvQ6pnhCOEjaHzYCTzLIRxiqVEcBoyRgJlAyw7uaXAQ1fm?=
 =?iso-8859-1?Q?3QR0wGqjpg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3be952ae-2329-4ba9-8f58-08df5eeaae9f
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 22:43:35.4721
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pVak8xdW16J6sV7XqtM/uZ9Xj/9V3/d5Vx/FMitOJHSQ0paZ14149/mQSSFIgLQBX2atU7QhZR4+wgZmIN7T9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR03MB9850
X-purgate-ID: tlsNG-42698a/1797806618-A96C29EA-8F26FECA/0/0
X-purgate-type: clean
X-purgate-size: 5521
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

XEN_DOMCTL_resumedomain can clear a reason set with SCHEDOP_shutdown_code
before shutdown starts. It can also undo a shutdown while a vCPU is
still deferring it.

Check for completed shutdown under shutdown_lock before changing the
domain state. Return -EINVAL if shutdown has not started or is still in
progress. A repeated resume therefore also returns -EINVAL.

Soft reset already checks the vCPUs before resetting domain resources.
After a successful reset, clear the old shutdown state and release the
shutdown pauses without calling arch_domain_resume(). This also works
with on_reboot=3D"soft-reset", where the shutdown reason is reboot.

Commit ce24d6ae8cd5 ("xen/arm: Add host system suspend backend") added
a domain_resume() call in system_suspend(). Check its return value with
BUG_ON(), since failing to resume the last awake control domain leaves
no control domain to resume the others.

Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
---
Changes in v2:
- Check the return value in system_suspend() with BUG_ON() and explain
  the last-control-domain requirement (Stefano).
- Rebase the RFC onto current staging.

RFC: https://lore.kernel.org/xen-devel/20261120143631.145677-1-mykola_kvach=
@epam.com/

 xen/arch/arm/suspend.c      |  2 +-
 xen/common/domain.c         | 22 +++++++++++++++++++---
 xen/common/domctl.c         |  2 +-
 xen/include/public/domctl.h |  1 +
 xen/include/xen/sched.h     |  2 +-
 5 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/xen/arch/arm/suspend.c b/xen/arch/arm/suspend.c
index 815e41242a3308a3f2dcdf666930de8fab0a397d..8001cf16d98bf8cb409ce50d56f=
09963b4e709e3 100644
--- a/xen/arch/arm/suspend.c
+++ b/xen/arch/arm/suspend.c
@@ -181,7 +181,7 @@ static void system_suspend(void *data)
     else
         printk(XENLOG_INFO "Xen resumed\n");
=20
-    domain_resume(d);
+    BUG_ON(domain_resume(d));
 }
=20
 static DECLARE_TASKLET(system_suspend_tasklet, system_suspend, NULL);
diff --git a/xen/common/domain.c b/xen/common/domain.c
index 5e08889ecc6a07b613125a869ce2dac2852329a5..62c05f26624f95243a4a52fa625=
33470881971d9 100644
--- a/xen/common/domain.c
+++ b/xen/common/domain.c
@@ -1431,9 +1431,10 @@ int domain_shutdown(struct domain *d, u8 reason)
     return 0;
 }
=20
-void domain_resume(struct domain *d)
+static int domain_leave_shutdown_state(struct domain *d, bool resume)
 {
     struct vcpu *v;
+    int rc =3D 0;
=20
     /*
      * Some code paths assume that shutdown status does not get reset unde=
r
@@ -1443,9 +1444,16 @@ void domain_resume(struct domain *d)
=20
     spin_lock(&d->shutdown_lock);
=20
+    if ( resume && !domain_shutdown_completed(d) )
+    {
+        rc =3D -EINVAL;
+        goto out_unlock;
+    }
+
     d->shutdown_state =3D DOMSHUTDOWN_none;
=20
-    arch_domain_resume(d);
+    if ( resume )
+        arch_domain_resume(d);
=20
     d->shutdown_code =3D SHUTDOWN_CODE_INVALID;
=20
@@ -1456,9 +1464,17 @@ void domain_resume(struct domain *d)
         v->paused_for_shutdown =3D 0;
     }
=20
+ out_unlock:
     spin_unlock(&d->shutdown_lock);
=20
     domain_unpause(d);
+
+    return rc;
+}
+
+int domain_resume(struct domain *d)
+{
+    return domain_leave_shutdown_state(d, true);
 }
=20
 int vcpu_start_shutdown_deferral(struct vcpu *v)
@@ -1813,7 +1829,7 @@ int domain_soft_reset(struct domain *d, bool resuming=
)
=20
     rc =3D arch_domain_soft_reset(d);
     if ( !rc )
-        domain_resume(d);
+        rc =3D domain_leave_shutdown_state(d, false);
     else
         domain_crash(d);
=20
diff --git a/xen/common/domctl.c b/xen/common/domctl.c
index 746d269f97b1931ecbf51f4608eaf4be84401f4c..be1051e0108f49e2fd7772ac5ad=
f6946444c7e7e 100644
--- a/xen/common/domctl.c
+++ b/xen/common/domctl.c
@@ -673,7 +673,7 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_d=
omctl)
         if ( d =3D=3D current->domain ) /* no domain_pause() */
             ret =3D -EINVAL;
         else
-            domain_resume(d);
+            ret =3D domain_resume(d);
         break;
=20
     case XEN_DOMCTL_createdomain:
diff --git a/xen/include/public/domctl.h b/xen/include/public/domctl.h
index 4ca8a2d7ca65e21c3c1020d9428d6f180f7fe783..974c9327e74d2288e582708e2eb=
6b62d9cc3cbac 100644
--- a/xen/include/public/domctl.h
+++ b/xen/include/public/domctl.h
@@ -1311,6 +1311,7 @@ struct xen_domctl {
 #define XEN_DOMCTL_settimeoffset                 24
 #define XEN_DOMCTL_getvcpuaffinity               25
 #define XEN_DOMCTL_real_mode_area                26 /* Obsolete PPC only *=
/
+/* Return -EINVAL unless the domain has completed shutdown. */
 #define XEN_DOMCTL_resumedomain                  27
 #define XEN_DOMCTL_sendtrigger                   28
 #define XEN_DOMCTL_subscribe                     29
diff --git a/xen/include/xen/sched.h b/xen/include/xen/sched.h
index 29ecc97c11d9ae35855bb6cae97b0acb98a94639..9ac93580a98755e63b8a05b169d=
1bb6b2610e5a5 100644
--- a/xen/include/xen/sched.h
+++ b/xen/include/xen/sched.h
@@ -849,7 +849,7 @@ static inline void put_pg_owner(struct domain *pg_owner=
)
 void domain_destroy(struct domain *d);
 int domain_kill(struct domain *d);
 int domain_shutdown(struct domain *d, u8 reason);
-void domain_resume(struct domain *d);
+int domain_resume(struct domain *d);
=20
 int domain_soft_reset(struct domain *d, bool resuming);
=20

base-commit: 4d908c5ec815a81eb4c98108ec3eb5492fa62671
--=20
2.53.0

