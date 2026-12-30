Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD5D606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 03:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=woEF4KUC
Received: from list by lists.xenproject.org with outflank-mailman.1552431.1724007 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xikoq-0005ws-KC; Wed, 30 Dec 2026 03:57:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552431.1724007; Wed, 30 Dec 2026 03:57:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xikoq-0005wl-HQ; Wed, 30 Dec 2026 03:57:44 +0000
Received: by outflank-mailman (input) for mailman id 1552431;
 Wed, 30 Dec 2026 03:57:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xikoo-0005wH-If
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 03:57:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xikon-00BNNq-OL
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 04:57:41 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b3480d8-2eae-0a2a0a5409dd-0a2a4505dcfc-28
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 04:57:41 +0100
Received: from [52.101.125.88]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b348132-6ecc-0a2a45050019-34657d5831d5-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 04:57:41 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY7P286MB6311.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:32e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 03:57:36 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 03:57:36 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nhkbWIFemYf2TTvt0NgQC6KJPSqQ1xyN4bYJfxS3Y9/umLxgIPFrhAg/uOpSf4aHJukCEp9odKYJskROYreuu0snHwt4OpduSOXjAHiZLjc8oGWO3rY7oTzpMSmGdZ88EZ/0yznxfVkXIciAWPReoWtf/Q10yWxZ1/GjIgJccoqO3kOooiyaNfE6TEjXU580HRo8eJ0/MF8GDFB5tZRiZGFN/W+S6NCh4zvyxj40kYog18LwCuSnEoHTSOf6gMtm/ME4zpe1s07Oqe0B8WGv8Ql22mCDD83FGxqYnbCtCkBzSnj9dG0jnpF06di2znL+Fy0PUSpRdAhieVx8OIuSdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nmFffdcrgzrmNGRSh22VnCIg2MKkbK7TfFv5dT3Y//Y=;
 b=poTJAwnTfJnAVdu1zDNWRR76DhT/VeZ4Yo2tgSk5vHgYx+Uwdvj3sqnOSv4bRYyifeeNnTsxkI5brvnuimuWtn4NoiieFMqW64GS7gF4SiOISh5thh38HkYmcNITdNemXBFu8NwclxqaGQdEhx7upFNz+RTy6Wn7nhwg/PSXlOFNZKnuBak1Nhe2OE5Kut6JQIBlCxVielujvHIpj1ltfy1dnSGg8Q862klTqKFo2p1DVEUaiE0DGD5l90FGmNmjsDAr0PIcOFsOv0SP7rkmp7HHuasvmkOeQdvE8FvyQIhnjJxX6lVmr6rPXNx1dJhOC1CTfLntCjnnrADyaSNm3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nmFffdcrgzrmNGRSh22VnCIg2MKkbK7TfFv5dT3Y//Y=;
 b=woEF4KUCII48hfQ1/dvbNDmqohrdUSOQlVSVUU1c3VQ5C93335pGGlRsG/azwU3BD0+54fORcfCTM36uS07CC+u4Vbsu5wmej2tA6onQZfJoV5PmtGPknggT+2u5sXzQnbigGu5Iet4UpqoOr8SXLkDAHPWe307MNE4a2ICLDCM=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH v4 24/30] xen/arm: acpi: Generate SRAT for Dom0
Thread-Topic: [PATCH v4 24/30] xen/arm: acpi: Generate SRAT for Dom0
Thread-Index: AQHdkT2NkPNpZK0SlUa+2+fpEZ+wWbdpzlyAgAsyJ1A=
Date: Wed, 30 Dec 2026 03:57:36 +0000
Message-ID:
 <OS9P286MB722283556CB28C27C48F13B48220A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-25-taka@valinux.co.jp>
 <6915a7de-716d-af95-5d27-1a36d4b77085@kernel.org>
In-Reply-To: <6915a7de-716d-af95-5d27-1a36d4b77085@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY7P286MB6311:EE_
x-ms-office365-filtering-correlation-id: b25f4d70-2188-45e3-ba6b-08df66290aa8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|4143699003|56012099006|38070700021|22082099003|18002099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 pNnWsJmkxksE5INzCW9J0k9ehFNM9UEJQDzQKy1KfaVmVbinfQP3R7sVTF+ADwBBQ7VLdwKgfmAGy5jZFwNqiCMBec1xdgs4p4TxbsC2TVUPTqyuHHsK6r0SMnyoeX8wxO+BUSHFYB9zhLqFPqnevoiofJa/OaN0MvbOjIfIXA7BScJR7pFP6dpQfRfLRSsIY63njYZJlKlkOO/J2xNFIaMZI2Cux4xgvLZJj+2nPQU+IBCgEa+PsiafdtvCvMVHOojTtJGvVLKq3T5ZxCFM+tWbViYtU43z/uWMXF/x4ktMQEijbD4XZXGi0wDM3TAKotFPypGvbMdV/oNHCPzPjWBvDHU/B6BI+Yrt9yBF6zrpv3sQyHtMrxDypDzy+7PM7ce5uXrhkGNz+xhaAwZL/fZoDaX3+h1E2ckjP/RhkarQy+L2qIWmMt2O6sUOJki3JpjJK69NjqJkMBo3UuKmx7tfJxmGctr7lDPfT4jZlzWOhk/OSFNIn1b+0ZOI3zRyyDJwj/rk2/L7bjBLnUAKobVEqSKLJysn/q744n/YzhmxBpIXacgNIjprZijm48KPIgl5L3KuFWw3PjgK7pehm90GG06YwEfJfVMKbcVBvw62Ba1+M4fy1m8fLcm6H+D7mBmFVvmKcaXoeCdJgBOT/6/5NF+9kbnJXE+QDZSxzkhqBo+YSQXyIYXDVXpVvZLqGLj4QpH1NUVrOPPEKUAFQgJ9Nkcg5aqcu95o4MQQbUY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(4143699003)(56012099006)(38070700021)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?gmYlNvHlwarjccRooJT/cI2pfSv35HB7nGRr3rxu3Ya7+vwyTVby4VZ7c1bx?=
 =?us-ascii?Q?jC88WSuhjVxRwKOZxTOo2eyYF8tIxT8cdOKs37kD0vy6P/Myo57uMYXcN7EP?=
 =?us-ascii?Q?EUuia/6WuiMsS6WwjzfZIrtXI2x4wCizCNR585YOuJBq6OhMNhGpzdMrscOW?=
 =?us-ascii?Q?s3wrwD+/0RUW2//xkVGZAVjINiEaKU78yFVa8B5rrQG1jyqHNuWJt0w1FrUh?=
 =?us-ascii?Q?xSooa9D10Rnr+d2mN7VBmNPb+dj3cOggX6DohZtLdmPPT8iwzvtWLxhFlj1S?=
 =?us-ascii?Q?pdC8nE+iRwM45TOan3jG9wpFhZnXQT87jvcuGs4IPcDfS/FXWsTMAWin+5B9?=
 =?us-ascii?Q?LLN5i1IZOUtr3othlqxETb4pz+QnAWdoS0mGtOjJFCL51kb/IMUwtzACwfDP?=
 =?us-ascii?Q?pxQV/Z+etbbuiFL6Y6Eb2bayc5TFiEI7YE7FqdL6g63bSp3jiRlraobgyVqX?=
 =?us-ascii?Q?27q0/Bv7GhFDeiDui8Sr275jrI/xshqVfUkNagHizq67Zs4ctkVpKWAukHJZ?=
 =?us-ascii?Q?D+qPCtWi+VNVTYgnn2XTm5szJ2CIK4k5aCjJlBgKVkVIVQSZwoZ32CMvcgJs?=
 =?us-ascii?Q?vSJf8fAel3UUYKP1cD4B+uBq4ru8f59QfGypTnNS7S4AZV1mbrkuReS208eZ?=
 =?us-ascii?Q?ybqHJjr83QIQ9eEvQJRzh+zYaKey1WyrX/BhA9usG9S4C+ziB+uCjVtB81cq?=
 =?us-ascii?Q?kj5v1E02xRNnW1l4GP5poVijwfA/4QMGHiKcx4AEH/+A0gXT8vTdb+zcWi5I?=
 =?us-ascii?Q?ySvD4LToy8MI06DcpxQBnkZbdKZywLT8DjMTTJTZFLvSDECwFtOsksLO/KKu?=
 =?us-ascii?Q?4QLUVkzpds8amjpuE/j6Y/Lg7Gr4i7dlkSSc2DgTEABFBKpNEUJe7ETRc9Q8?=
 =?us-ascii?Q?z82wJ36b0nCmY+clBT0PYDL9RVN7uzAl8Tih9Sd2LE4iGVnCZracp4xyZGxd?=
 =?us-ascii?Q?43cQZ877576j1eEw5+Qag5BEHGNTWyFaHTqCFB/gvBAE4gnhx3NtucfDCjoC?=
 =?us-ascii?Q?YUSmGB+Yaq4Tii73sQ3F8pqBhWw0eTmX+RdfhH5+DPzJwGj8RneFij9Q62jD?=
 =?us-ascii?Q?I88A4ShrXr6Gj2p8AXWoOWaoAZDbjmH2W9qElSWbKd0HZiW0vmJGSwXAc2kU?=
 =?us-ascii?Q?zPtsFntevYsyWVBUrafOJOPwg00kJPrR01KWMRBpfdVMjW+E7NjGsqJakLwq?=
 =?us-ascii?Q?tv5KArxWPzsR6KABVHT+2uygbsD4GPar2C0HcRLDZnkTlC71L6GeQzYlbZZD?=
 =?us-ascii?Q?pW1K2Qh020CsPdRcyBNU+1xaltIcg5SYtFg966aw3S6cZuc9wS2UQ9blg9Wm?=
 =?us-ascii?Q?dx0tsI+9uz43zH/31xYOEKKx9DxsO7FkVWGJXpTs0zy0fDq/nTVSUIqa/cZw?=
 =?us-ascii?Q?CxFAd9hSvQM5PVc1eMV0C5+ZRCAHX0W8pcqpyQUlTfhWlLYwfflMZePuKSQL?=
 =?us-ascii?Q?b1RWrJeQBtrFe5e8+pTcfzIzbFbcl9rJpju+aINmGhkuL1GPqMcFqz2Gqng7?=
 =?us-ascii?Q?qUAsb/7ddEbMeYV+PJhGv+jWNIQif195PkwB+iy0cFYHpihhlO5cdm6ubO4w?=
 =?us-ascii?Q?I4CDRcdmWs2G2oLIBMTtbpUPJU3tMhobMPJxjD+p+ommJHRbIQmhGucSE2TP?=
 =?us-ascii?Q?7yQdzttYspa0s4JXGGDyqx88tTHh10S5EF0V9F4TAe0Ldlyy/QTAFanHmYp9?=
 =?us-ascii?Q?xCTxVYpik1bpY5nK9eALQwNx5iZMypoL2wkkZwhHYw4nB2ef?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b25f4d70-2188-45e3-ba6b-08df66290aa8
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 03:57:36.7781
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +G7RJkFWA6ViCTVy2P17iWYRyYl7aTSueXvAoDGQDovE2Cndb97D2WNiAbRGrG0diFd7cIJIixCV75HxL8Pe8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7P286MB6311
X-purgate-ID: tlsNG-c201ff/1798603061-863590FD-8603E5A7/0/0
X-purgate-type: clean
X-purgate-size: 773
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > +#ifdef CONFIG_ACPI_NUMA
> > +static size_t __init estimate_srat_size(const struct domain *d)
> > +{
> > +    struct acpi_table_header *table =3D NULL;
> > +    const uint8_t *ptr, *end;
> > +    size_t size =3D sizeof(struct acpi_table_srat);
> > +    acpi_status status;
> > +
> > +    if ( numa_disabled() )
> > +        return 0;
>=20
> When Xen rejects the host SRAT, it runs as a single fake node, but
> numa_disabled() is still false (numa_fw_bad() only prints a message
> on Arm). So Dom0 still gets a copy of the bad SRAT.
>=20
> Fixing numa_fw_bad() as suggested on patch 1 solves it.=20

Okay, I will choose this approach.

> Checking num_online_nodes() < 2 here as well would also work.

Thank you,
Hirokazu Takahashi.

