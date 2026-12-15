Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC28606A6A6
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Yc86PKIt
Received: from list by lists.xenproject.org with outflank-mailman.1531091.1713635 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGmt-0006uh-Al; Tue, 15 Dec 2026 00:53:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531091.1713635; Tue, 15 Dec 2026 00:53:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdGmt-0006ua-7u; Tue, 15 Dec 2026 00:53:03 +0000
Received: by outflank-mailman (input) for mailman id 1531091;
 Tue, 15 Dec 2026 00:53:02 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xdGms-0006uU-53
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:53:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdGmr-00DDLi-I0
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:53:01 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b208f0d-e002-0a2a0a5209dd-0a2a4508e618-14
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:53:01 +0100
Received: from [40.107.162.82]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b208f6c-f659-0a2a45080019-286ba252b40d-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 01:53:01 +0100
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 (2603:10a6:290:110::17) by PAVPR03MB9703.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 00:52:58 +0000
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f]) by MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f%7]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 00:52:58 +0000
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
 b=ikjc7VwYPNZwkCCLReqS5dcgOZcNYRl6rCrXJysMTb40kE00BsJ9BqXFIJihuTJjm1rg9hFR4ON9xT+eBiq27v9bewod1FFPfs5p+dgPo+cDP06WzePpFaSLUuGIbLDZWGF0/H3Ni5STJaGU3GvnNJoTa6bW25JSrp/jJKW2QiVbOEBMzhf/8u0jz1KnT2VytzfG+JpR4ORdpWDAH07LGnyLDWugK6rmT1NMMFont5z4Rt+PyDYyRw0s2ihul/gcY2vQ1+zX6l5vVITWuwej3E+u0eobZgBSckWdj4jnxswG7LxXFGdt8H0oAJvR8NCLbI8Doe/DvtL9JrOE0oB9Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PSUgN3PV0DpwZ02n0eROMIwCNRIA2F40qDfkGmOg7/A=;
 b=Ln3ecP75aU5BlGGXR1AI53zH5iTrBm+8A4eFGcLHefNx9H3XgaesyeOO0jzFhfbUwD1k2Zcy6yNRcb0t8veof+3WVcE4dzpEL2AguAfWFsbgPO906aq9Ru7YWmFvs4wPYfYWS03aGKavtqkV9sdvbvCh1yxJzcy6lG+50/4L6LNkXAWHHC7g0RhyBclOcCGx5XLpK+y48blJtiDF+5zuYfLyOlkPgoe6eBNlMczfa2+EEvebjvbWlPE+xG2MWy8K5v64h4vA2Um8AE18m7t+7iAo6Jk93izp4ReE3+PKCGYwsSB9OfEmU9l46sf4QNGPoMyh0wwJ1FrJkLZ+nsIdcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PSUgN3PV0DpwZ02n0eROMIwCNRIA2F40qDfkGmOg7/A=;
 b=Yc86PKItJ7SmYTDhEbB7iQtG8kOP3dhkVtLvzkoCLIvSuyscF0Nqm2IpMACep4PrTgt1B+X96eKj2I6Uwi4QySr/mybnIRHlgL8qboKa4z7HGzJrwujUStdnATiEfpbjnQE3+1dtfoUIO5WXaUDF/JF27f9wYIj/+/YfqIC0LlXjnw4/WLxEbpYOIir+VnUPQWeomc7v0GLJJ8k59MIaMblBS+MJX4oredTwjQQXnr1mQxqbitGXjZ7+Xm3Vj2t+TQnuTJ7L6TyhwpAPp08raFOAxcgbjYgv9HZW/zMAwMK6RtMFZragzWc9x24YtNqqMahWWFBvv9EjnOZN1nmJ3Q==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Andrew
 Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>
Subject: Re: [PATCH 09/21] kernel: address Misra C:2012 rule 13.1
Thread-Topic: [PATCH 09/21] kernel: address Misra C:2012 rule 13.1
Thread-Index: AQHdjAZ1U0ye61vF/ES5kM7AhcmbC7ddRTKA
Date: Tue, 15 Dec 2026 00:52:58 +0000
Message-ID: <87o6ancql2.fsf@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
	<91dd518d3ca7d4be704dc3355dbecfd229145563.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To:
 <91dd518d3ca7d4be704dc3355dbecfd229145563.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: MI7PR03MB022160:EE_|PAVPR03MB9703:EE_
x-ms-publictraffictype: Email
client-request-id: c0951dff-0c7a-4daf-bf7d-ce0149dbe1d8
request-id: 3a7cd418-faf9-4f16-d71e-08df5a45c312
x-ms-office365-filtering-correlation-id: 3a7cd418-faf9-4f16-d71e-08df5a45c312
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|42112799006|10067099003|3023799007|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261009221227099003|261009221727099003|261009223027099003|261026140227099003|261009223327099003|261009220027099003|11063799006|4143699003|38070700021|56012099006|18002099003|22082099003;
x-microsoft-antispam-message-info:
 EtuafBh9xKA89ltHi2s4raXLES5EGFqxcwlVcejf+jp/zG+k3qrxSG+HZgu9kDcXo4FtY6dmtbw4r1DOUAYcTXQ5SZzYpZPME+YmuESq9o2inf/b1hwAEONtTKjoAI95G7Ort0LTt9mYsxuFuqC9sV7LJ/ou0wL2IU1yXaFglr4Y6lWZkFEBg8wVixegKdjBtEcMkfDAGNMpzCBbLn7VbPG2Ot5Z9j4KC+/pF3Jj4oEfj83HzKT/Cmc1K0jAe9mGsW9EiQulNnM9jQEfIet+og9lNWSSc0q9uEVYovCx22xtk3VkqZHY5SSD7JmhFEh41DtAg3vgEMMMPRhZPyq7q62EC46+bCxjaQSN7iDQDAc0jIcBHxUVR0wcPe1zJBF4EiEn8DTGQDAAx3ctt/T6IdYQZIiKkLgaRAZGW+mYLh2s2xl6zzcFgiUUp4jm2N4C4XdgZfHBKKMtIb2q3/YiUt9Np8LaY1bB7nbtvEmC5DS7H4YB+RBWztkY2fThw1Rx/jLjB6DAfxtJrgWireH7DqgjSecpQ4+gznMkCjf3NcsgUljhL6lKhR0VSjPbXnkNCPw3hvyHimAyWiRyPXUNRbWOl3Z2+POy1FqwB+76ig5S+lWLMzjEkFUPc3Qc2Mj25LuDU+Q27Lq9V1RZX2CdkhhRuXhoWydj1+oq9HyCN87kyMsSzswmgnX30qD2tHqcXFu0vY6gLpq4IaBYXwB9Wo8JsYQAYPwotRz2SoIAaWc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(42112799006)(10067099003)(3023799007)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261009221227099003)(261009221727099003)(261009223027099003)(261026140227099003)(261009223327099003)(261009220027099003)(11063799006)(4143699003)(38070700021)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?sr3l9tPaGre0wOAaVI1SgMNkbFZi29Mxo1G0jc6kzgRMWLskE5SfCta1mm?=
 =?iso-8859-1?Q?jUIaRZsS14nMy8KXjCN00GZg4A9n2BR0JGmIwBozVPZrqAXtcUGowSj6Jf?=
 =?iso-8859-1?Q?4Lpj2NxcFSlzrqrdxk/JrIppKw01sJbEpM3249aeOSjaOIt0gCmJeaTNnf?=
 =?iso-8859-1?Q?5K5DcagSEX6zKpv3opZsB61+GN3zgheVAXkcIthxb19pJY3aCn/nXN1Uik?=
 =?iso-8859-1?Q?0WbR5DJRP21N0ozEjfaEPT5+mvjdnlzvr1fQ3iKxDk/ZskXknY5F19sb2O?=
 =?iso-8859-1?Q?IG/qoWnrADmsJNn+bsGqT+lhQJ+gG09JQK9a6wJhXTBK+dkqyb33QGzBwm?=
 =?iso-8859-1?Q?u1zz10+sDvC31rl0Rh7khuJ+0WbcS6PS8G3U7iu8vbCRhN0IOMdJXukqyA?=
 =?iso-8859-1?Q?aH4lal2ZsbeDrnVUjeapQyqvnHCOsWGKOXs/RhiBQdROSnApkMIVOvcfMx?=
 =?iso-8859-1?Q?qPSHJJBlJfUPrJ9Rep0d5SFzFmOZgjXAdlo/zbEqTdVCFpXp413mfobk5s?=
 =?iso-8859-1?Q?QiTbD7prTj4EFc8hkWVXHfxHRwuEnjIHRuMC84T7DLg2Nt1odsannEah9+?=
 =?iso-8859-1?Q?Lv8s/aTPJZH7LSRpqhc95YwbuDPwKQpInkXkmV1x7IfXTKe/qaN1Tkej0R?=
 =?iso-8859-1?Q?pEcNUpTXerHsiTSDMZb5Sdj48f5i8xJJIyD4Cr8WQasuj9SbEOT1xS1C7Q?=
 =?iso-8859-1?Q?+1rnkn8D0jELb3+KFtRae6Qi7LKNKU1SQNeKxmTt0snoJTDbTaRnD3Bw/B?=
 =?iso-8859-1?Q?nR6C+1bho+D+SC+CFaNyBQ/SYRulaB8p+zyhUoB0Wp9CaoKp3OoItiZY8b?=
 =?iso-8859-1?Q?mDDjQ0WCsxD3V3uCY9yCJEEbvdjUNqCQsv8Mm75mf+Xv2Cub9ytWJa2RkT?=
 =?iso-8859-1?Q?tdtlMDubBkQHuVsKs7ijrkExgHIuqF/wjUMJQfywVy/o3UbmxzmoTqU0Y0?=
 =?iso-8859-1?Q?ygb87bkqCtJ7YvBwanhrdR/KxK7v8Dbs2tHV4vxgNAMZNwL9huxstIg7dL?=
 =?iso-8859-1?Q?1dHYnzXuANSmUiEup9An81r1WEquv7fuNZUsl8EidYIIw4xDP2byHZhxRp?=
 =?iso-8859-1?Q?KXLo+yh+Y7qZFEYVKKyYIvfCp5i2fItXur3rwdpjkcQtn+1Y/t0ax15Sl+?=
 =?iso-8859-1?Q?b9dzzFJIjfJ/Na8CM2B134VAFXwurpY9/jxIxol8Ga7GMCiTdSENYWn73O?=
 =?iso-8859-1?Q?nZsTwuacUgW7HQSCfjbs///43Hq0eLHHMv5GE2CH+YEQ0jDjxuvW17DJWD?=
 =?iso-8859-1?Q?WmhgrlUjWZEbvI4OdusiX4oUT0dVBeelUU5vrNOwCzD3STqbojU250a2+X?=
 =?iso-8859-1?Q?Myyo3QIUlUB2TsBsrcJOHZ3Q1tGJKvkX+i+7toGKb4MngIMfW6CZPYiq2H?=
 =?iso-8859-1?Q?82lwrq34cORWhYIJVgRP5aBHjwstJBVEOV5hnFLzjBXl03kXu2PKZTPCoS?=
 =?iso-8859-1?Q?lV3gSZ1nUO8QBzjiY0qYRExodO+tLIP4e5IvonI862hB9B+qu2ZAnOb28/?=
 =?iso-8859-1?Q?X5Zh4Sr1hmcrXCMyEhyHWUt3rGTj7qmAxnckpvitXLnNoLyZaI3jiowOBJ?=
 =?iso-8859-1?Q?UC+zu/E0aypwsWLGR4lXm+3E8YG/DfKvF8iA02WesxkHCiTcf/gdXfsLZB?=
 =?iso-8859-1?Q?fP9TizP2XMsfq3B84EsO4Xxe+d3WjzLOdvDD0lYJPvkCSOSuN5lUn8K+gw?=
 =?iso-8859-1?Q?hPJF8Vnwk5H6FFZ3agqHUZpQizIjmyPbLNnhsSGYHEoywLKrE/s8QYABhU?=
 =?iso-8859-1?Q?MxAk6hNHQu/AbQ5NxSP6p80lwogVS5yJUylMsJmGAqoQgEZBgB1jKG9bjb?=
 =?iso-8859-1?Q?8PbD+ycA6YTgP3V8cyxWKVc79g8yaYI=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MI7PR03MB022160.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a7cd418-faf9-4f16-d71e-08df5a45c312
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 00:52:58.1374
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GcuSjqFXYYrkjooF9NdMmnV4s3Ze6ZgJAD7LhY4wboJLKKWt4ByC92iHtGDrESmvtgWPprthcJ8UlZPh0bcieftzdTp/ihM33/kY46Jb3as=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR03MB9703
X-purgate-ID: tlsNG-c1860d/1797295981-D534D87B-FA536F6A/0/0
X-purgate-type: clean
X-purgate-size: 2331
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dmytro,

Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com> writes:

> The initializer lists of params in do_xen_version()'s
> XENVER_platform_parameters handling call is_pv_vcpu(), which is
> covered by Misra C:2012 rule 13.1 ("Initializer lists shall not
> contain persistent side effects"). Use an intermediate variable in
> both the compat and native branches to overcome this.

Thinking of it... is_pv_vcpu() is a pure function, i.e. it has no side
effects. Shall it me exempt from this rule? Actually, the same stands
true for patches 7/21 and 8/21 as well.

>
> No functional changes.
>
> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
> ---
>  xen/common/kernel.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/xen/common/kernel.c b/xen/common/kernel.c
> index 499023fae6..777ce3f958 100644
> --- a/xen/common/kernel.c
> +++ b/xen/common/kernel.c
> @@ -617,8 +617,9 @@ long do_xen_version(int cmd, XEN_GUEST_HANDLE_PARAM(v=
oid) arg)
>  #ifdef CONFIG_COMPAT
>          if ( curr->hcall_compat )
>          {
> +            bool is_pv =3D is_pv_vcpu(curr);
>              compat_platform_parameters_t params =3D {
> -                .virt_start =3D is_pv_vcpu(curr)
> +                .virt_start =3D is_pv
>                              ? HYPERVISOR_COMPAT_VIRT_START(curr->domain)
>                              : 0,
>              };
> @@ -629,6 +630,7 @@ long do_xen_version(int cmd, XEN_GUEST_HANDLE_PARAM(v=
oid) arg)
>          else
>  #endif
>          {
> +            bool is_pv =3D is_pv_vcpu(curr);
>              xen_platform_parameters_t params =3D {
>                  /*
>                   * Out of an abundance of caution, retain the useless re=
turn
> @@ -638,7 +640,7 @@ long do_xen_version(int cmd, XEN_GUEST_HANDLE_PARAM(v=
oid) arg)
>                   * the developer impacted will be the one best suited to=
 fix
>                   * the caller not to issue this hypercall.
>                   */
> -                .virt_start =3D !IS_ENABLED(CONFIG_DEBUG) && is_pv_vcpu(=
curr)
> +                .virt_start =3D !IS_ENABLED(CONFIG_DEBUG) && is_pv
>                                ? HYPERVISOR_VIRT_START
>                                : 0,
>              };

--=20
WBR, Volodymyr=

