Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F0C606A335
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=LOf0HCHM
Received: from list by lists.xenproject.org with outflank-mailman.1552454.1724016 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1ximcl-0005fx-MI; Wed, 30 Dec 2026 05:53:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552454.1724016; Wed, 30 Dec 2026 05:53:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1ximcl-0005fq-Ig; Wed, 30 Dec 2026 05:53:23 +0000
Received: by outflank-mailman (input) for mailman id 1552454;
 Wed, 30 Dec 2026 05:53:22 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1ximcj-0005fh-NL
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 05:53:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1ximci-002H0U-KD
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 06:53:20 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b349bf1-8faa-0a2a0a5109dd-0a2a4508941c-24
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 06:53:19 +0100
Received: from [40.107.74.82]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b349c4d-f659-0a2a45080019-286b4a524d6a-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 06:53:19 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYKP286MB512871.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:3f5::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 05:53:14 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 05:53:13 +0000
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
 b=eXH/nAHTsHIcPJHkp957C+bnsMwxODV9/45ivyOaUJDKchr8zZZJIPfVkJrs/YmOEa2qWYtY+d1Ors83xK0M5nestygJGQMlWuU+Fy0bUL7rDbfUo7HRss5MVXkUFMp2zu6ojfrOAQfmo0zRYa2CBZsXA9KTHWpAJM+iZLjQowN3+ilEtsIlUjuIEtSu4KYoAv4siSqZM2S4qL9+ukjIoSZHdbrokLBKXVNBjFFmxvi3XeSdB0VUV5Yjc3T5I5sc7y78p6frHJhgT4N6Mn657tX3aLl/pfX4lNXZ2lZneXiiSqv25HLxnvbcTZERJ6+HU4kn3MgvRhqUYKsCdqfH+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YhAcjb+PYzey+FF/PvA5BXuzjVGKZif9Hh7cx2TFKRI=;
 b=PfcrBb5c5SoOgJp/eAEl6/iKA5rArgO3PZdt1u2+oHcEgolNd/CNADMmchW8oUQqRjumaGV8Cbc7umB2ny2ULjjgLi51qPIOiYFxSNpzoRTU6Eb4Q2iVQkkeBNUm1tVR9/Q8gMOpb4H/spqQnfRCdKJrJDYC5grK5leTavqN+VfqgafNPV4tJjhY6DU3mUB6TF4SFx3ukGM6JFuaFd/ttBWbBz9GUBXm6M50hIKg9a6sWvyrvlQr3G3yydiNg195VvGegqFs8QYndeEmvoKoqWD72bVx0MAYVrqZ7qrfBF+XuM83uiEz4GW0jJcnelUQABTwzR4s5TQt/IDn3lJooA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YhAcjb+PYzey+FF/PvA5BXuzjVGKZif9Hh7cx2TFKRI=;
 b=LOf0HCHM9XthcS1Z21Txv+vnW9G08rZESqLOxzJ/xEnvz4GBZRIA3dp+2tH5/0KE0wuAQJd2ix7yQMYHzf7VV8P1GpK182qwPPhDwsEhnYimnZdnjoZ8U7zo4O0UvJMTB+9llxmPIpJryiDE/fBp9d8HM5RmnUzYjIgAzEv2DIY=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, Anthony
 PERARD <anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>, Julien
 Grall <julien@xen.org>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger.pau@amd.com>
Subject: RE: [PATCH v4 25/30] docs/arm: Support numa and dom0_nodes boot
 options
Thread-Topic: [PATCH v4 25/30] docs/arm: Support numa and dom0_nodes boot
 options
Thread-Index: AQHdkT2ODvOxurFekUu97X7GHjcfjrdpzvUAgAtSOyA=
Date: Wed, 30 Dec 2026 05:53:13 +0000
Message-ID:
 <OS9P286MB7222185EDC24EAABC998979D8220A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-26-taka@valinux.co.jp>
 <c8e0ad3d-b0f5-0819-0ab0-f77b1da7117a@kernel.org>
In-Reply-To: <c8e0ad3d-b0f5-0819-0ab0-f77b1da7117a@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TYKP286MB512871:EE_
x-ms-office365-filtering-correlation-id: 9b843a5a-89eb-4e95-6b27-08df66393167
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|56012099006|4143699003|3023799007|38070700021|22082099003|18002099003|261022075727099003|261026121527099003|261022113327099003|261102123227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 lziY24LpKV+FAO+8HurXgOtahnePny1XVliFsZZFFouGJNRzgSlLgaz5EgjBFZ5mwa68n6dBbbgmKgJJQYFcT/3XyoYzEQpzhJafNtxwVdCHeon5KUU+LYwkcJz0WrLhdfrmuFWW/XxuPrU0MSBGoB5/DaZ7ckx6mrn2g9pw7GKeMqJ70rT4ftYY1ztH9gFeNWikmo1sa3JPUOvFj/zjcdo6fHUpVmXOYp8Q/dHW1GGcrvaDcNeBUIhF6sWRxK2DMAWTN+t7D4KMhQkKBcgbkbT0sJVfd/iDldfnK8ZADzp8Tl2fj44CmbtLrY0Cmy9LCZvh71+ODExy+o5FrVjSrVH9KbGW4ebeXvTkhpXHCGKE0F77gNflMA+F3i2Ir/sS/i6gxgAWXz6XWUECfeyHZLSDzp4Lb2layxqMWgPJhpkV4z718DCVxf9jjk+2uaL6qseZyIn0x0Ly/WVNJWJSXSNjZ24uLGNrYXvMCmCfEATJNTSh6Z8fKtamfLt9lOqbJrK5tBfB8iuFK8cQZGsM4eLrCfuDyr33HNizSsIAHV7Q7pwNXsNAB186RU3RZrHIgMUgZi/exAfPyU9gZqFqt44OfFGJ6vzMPfn6llKdwKmDaS29W3R0lAp9wKASQQMeSRRNDLDlxhZKuNguEJcLBZeQNybZBS6TP/R0zc3dQg/SpNIl/x7hmPi6Z2o5lRLkh40msSRLBBjhHkrXwxg29cMBsXxAkLtZ5a2qRsl/TKw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(56012099006)(4143699003)(3023799007)(38070700021)(22082099003)(18002099003)(261022075727099003)(261026121527099003)(261022113327099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?IAxhY0kr8ZWYZ+QJB6t9z2385P8bfbPpfvIiRHLhCPDAOE9gDeXfq/3II3?=
 =?iso-8859-1?Q?SaX2vn8sHVEHlHG7/P+CVjuN3w+B65rFls76r6MQcM2QBUbxpo/1jtg4zY?=
 =?iso-8859-1?Q?DRSwebtlrQUuQoKZbX2VupLQdHTUoDSOrShrs6XTtyebGVl9njbrQsE3wN?=
 =?iso-8859-1?Q?dwNKTCQPZQ7FaU/yVhsICHKqKdaWjcOmFCh3ximadn1zlCe1dkLhVVb+DE?=
 =?iso-8859-1?Q?2EF0kTEXr+OQo6XEifiU7dv1spPesKuPg27GvgPWkYFdU6dAfw4FsUrHtc?=
 =?iso-8859-1?Q?RtbR/YWo+fI4VhyDPpwFzQFFsAmdab02EvFtIBZPV78anoKkZZ17myfkJG?=
 =?iso-8859-1?Q?zFIkRtRSzHSt9J/LdapX5XJCNjJINkOw7VGSOwEqKGkNs7n3E+fTStfIVZ?=
 =?iso-8859-1?Q?J6UKdsjgCR6XYWy6j714+40Z1/TfrgN7gGhuJ5FJmEV9xV+hKlMC5jtDH8?=
 =?iso-8859-1?Q?43xXKtqqGPvDWpb5Gv+IQ5xNxMymNciLxvIDjetA/kHFvRgY4YaRa1bAsB?=
 =?iso-8859-1?Q?mBNP4PosyeADQM9ZOhgqVKB4Ljk2dZk1tYx2oi04ULPLWQEHFzGk0Zfe8s?=
 =?iso-8859-1?Q?1yaOP4NTKXhtmcx5U+sDn+hiXGPLQvTqOtLa2a8YSascI6V5l8R9RMgeJt?=
 =?iso-8859-1?Q?OlpjOpNoYvoxK+QpQWi9JT++rV9uPpx1JZkbmUCCjU/T9MWS9wQVWSQZV0?=
 =?iso-8859-1?Q?1Z/3Tk+QgVJ+sAOEM4+4q5XIX6tlX7vspZfG7bXo5XVjIOVIdAVoVemz7D?=
 =?iso-8859-1?Q?LHkyvyEV533bMKf/r5RAfx2eQYAR/okh8xCFynJbNjdnobOwXM3nczeR4B?=
 =?iso-8859-1?Q?MFK8wNcbFYGG4cZCxFP3Uu83Ljt20wHAkv/p4Km7l/n3qDbNa7GL2oRAJw?=
 =?iso-8859-1?Q?YVH9jbtokJiPChWuvENYUQ2oWXE5PONS9vWf4mvyw8S6QeN17gtTgFrpMB?=
 =?iso-8859-1?Q?85bChxVK3oNxDXsCEb4ThWKV0dMs23ZdnXm5KZy2s5Es+essNkJFMyRcoS?=
 =?iso-8859-1?Q?MvTLj8w3xtXUcKC1b4A7DYfDaYIE5/L3yUFZfUja8V6VZ+of7ON5/7dODG?=
 =?iso-8859-1?Q?dddLxuT2LnrQFdvaWcW0LB03M5stEF/Ofiwj4l2D3c8AJoGc37NzZLQJ0H?=
 =?iso-8859-1?Q?J3S+9zv+axW02TyHpune6XbN6IqYZmep0thPLjVz5otseGwOkl9kJRAk2d?=
 =?iso-8859-1?Q?A1OBIM+Smjs6uK4rzMdyl2hvZJ8wKfaKeJ94SFZbGrJPrV9suJPB9rwAyA?=
 =?iso-8859-1?Q?WhJ2Saps4pUXmvWafJ72yI2C4c2JEuTfRf3M/fDwmhsv67EDtt+Yle8DgC?=
 =?iso-8859-1?Q?vyjxeX7wAdVQHqimFUDpUiM5DUsjKSjNQxqjdwt09rQEcul90C5gjmBOww?=
 =?iso-8859-1?Q?2321GuRb3CqkldY1C9CBmrXiO4Az1RWFiBZgYvA1U4cxXz+U8qVVUYWKjF?=
 =?iso-8859-1?Q?6xkPsu2dr3vi2uK3VoYWFG4Ws0d1xwKYcNrP5d36EF7/r5WwGpscrpmwP7?=
 =?iso-8859-1?Q?sIBJIzCvK0yBW8DCSTwaYRNoauyL/qwK/qQMEPnYWGMQSpDoa9Ma9TaRpv?=
 =?iso-8859-1?Q?sjThJNht7vnJGbgMVec3DpCeE3BHtq8wC2w1lv2HNhBU26jzRgggYWStaP?=
 =?iso-8859-1?Q?fcuZIJLMkiZDT00Vm/q2N3Z99xBhdBo+cRCA2QDXPfev2fzuIWcNwmZlyS?=
 =?iso-8859-1?Q?HDu/SNqLPkExMvMlm1Sc9Vecjg13u8gdMRE6W48LzMWhpg/l7XdMfyq+uC?=
 =?iso-8859-1?Q?Pj8npx+SDzaR8SCCVVAVkA8CBhgQ3g5wcJlHF29svnc90g?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b843a5a-89eb-4e95-6b27-08df66393167
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:53:13.7669
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GEL4iYHhlEgv3iPORoag5k2J3VlIm4gvRgzrWgUYwtqPJWc7scOg+J3CTRoHy+NZLjp4tS6xvAY+MJfa00yHbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYKP286MB512871
X-purgate-ID: tlsNG-c1860d/1798609999-D4B7187B-C504BF2A/0/0
X-purgate-type: clean
X-purgate-size: 1215
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > -### dom0_nodes (x86)
> > +### dom0_nodes (x86, arm)
> >
> >  > `=3D List of [ <integer> | relaxed | strict ]`
> >
> > @@ -1073,7 +1073,8 @@ This option doesn't have effect if pv-shim mode i=
s enabled.
> >  Specify the NUMA nodes to place Dom0 on. Defaults for vCPU-s created
> >  and memory assigned to Dom0 will be adjusted to match the node
> >  restrictions set up here. Note that the values to be specified here ar=
e
> > -ACPI PXM ones, not Xen internal node numbers. `relaxed` sets up vCPU
> > +ACPI PXM ones when using ACPI (on x86 and Arm), and Device Tree node
> > +numbers when booting with Device Tree on Arm. `relaxed` sets up vCPU
> >  affinities to prefer but be not limited to the specified node(s).
>=20
> I think we should say that on arm the defaults for vCPUs and memory of
> Dom0 do not depend on this option; it only selects where Dom0's vCPUs
> run and its memory comes from.

Okay.
=20
> > -### numa (x86)
> > +### numa (x86, arm)
> >  > `=3D on | off | fake=3D<integer> | noacpi`
> >
> >  > Default: `on`
>=20
> I think we should say that fake=3D<integer> and noacpi are only supported
> on x86.

Okay.

Thank you,
Hirokazu Takahashi.

