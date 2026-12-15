Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED52606A32F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=ZATlX/Xk
Received: from list by lists.xenproject.org with outflank-mailman.1531119.1713670 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdH4S-0003VL-IC; Tue, 15 Dec 2026 01:11:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531119.1713670; Tue, 15 Dec 2026 01:11:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdH4S-0003VE-FM; Tue, 15 Dec 2026 01:11:12 +0000
Received: by outflank-mailman (input) for mailman id 1531119;
 Tue, 15 Dec 2026 01:11:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Volodymyr_Babchuk@epam.com>) id 1xdH4R-0003V3-6B
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 01:11:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdH4Q-00ETKN-Bx
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 02:11:10 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b20935b-8faa-0a2a0a5109dd-0a2a45059594-42
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:11:10 +0100
Received: from [52.101.83.140]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Volodymyr_Babchuk@epam.com>)
 id 6b2093ad-4cb1-0a2a45050019-3465538cf7bf-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 02:11:10 +0100
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 (2603:10a6:290:110::17) by AS4PR03MB8208.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 01:11:07 +0000
Received: from MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f]) by MI7PR03MB022160.eurprd03.prod.outlook.com
 ([fe80::1e8e:c69d:3e76:259f%7]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 01:11:07 +0000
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
 b=lx/sCn+PCenHFB09AMxKpwlQ4s3c5GTxsHiTp4i/0n4+xFf6fauPXrp5L6DDfkW2XJUooetjKreSmAu9RZ21nSzgVcxdQBqZbIMi+CLdY8S5lOpVRYhxu/T1JhCjM/afw4dXdetDBV0sgaUO7Z99bWXgviHMIQb7h22KOBEoUD7L4lu2abVpu91vI0/hxfvoIIBRcEXNB9rFqimJ2nspTpXqBcMj2RyH9jJjuyrBC35jKBRAB88iOHlo9O2C0LX5tRhzQ8Mn0eHHxggeB1mp07/ihy24qs+R0R0fHnVJeLkX+7pXafX3VUzVnwOrJYWO4nLW8CdxMpNKz6k+vweqyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0WTFaplTzzevJMSun7r4DBAWziOlmm0quEOf24ZGzGg=;
 b=kB7kQdHmRtwis5cWEY9MLDInrrSGaFmaIgbA6cxEqFUWQN6n67U9sTTxXvXh5UCc4oAvcFbWvH63iwNWJfst2x6tcCTONO8Qz7rrFrUvYSbIbnW9l2mKl5KvKRmUAkL+NTm4DB2C0iWL21E8PplFQVJk7TZOb+PQ3rvP0yM/XGvHVg81uF6NA5uMF6ivSD2WezPfen1XMWv3IspgIna7Tm4Nulb3kii2kIDLrDBChNm/LxQ97lTBuUZ1hwPaufuLhfQVUba80UKPySZ+lFTICRiWrdSBzQdzDgAl9awl89gtGouEnJjKVSYt18BP4DBSBuYGup58tbBMJtbSlYfllg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0WTFaplTzzevJMSun7r4DBAWziOlmm0quEOf24ZGzGg=;
 b=ZATlX/XkHHBv+Bxu19n6PGRiuAg+Nv9IeXnQw9bjp0IIha5O05KQ8jUqyZowKvWwz2d34m8sY6ec50axtmF4AX/Ypf+ZTI32X075YVxrb5CaA1gYA/wnWu0SbwfrSEUCLTn6UP0MU3i3smfCCnYhFYtivpeIXGfjaVoFPBngOKIVz5KVvy8eEc7CgEScypH9yBm0VkQ8fhepMhb+tJ0uUG8bCbHM9LLISmPizIDSGmoJZgMqN5E5YzYygyFaAOKuXsAiCPZcIljwPY4W7cUZ44GOXFqOIEDYvm8OFfED0RmA3qby0OjMB5CVM9t5qsC7ahj+iCJvp0fiXRqWwNKjhA==
From: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
To: Mykola Kvach <Mykola_Kvach@epam.com>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand
 Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest"
	<michal.orzel@amd.com>
Subject: Re: [PATCH v2] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Topic: [PATCH v2] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Index: AQHdjBv/+d9Ht0L5RUGEgWVneG8igrddShkA
Date: Tue, 15 Dec 2026 01:11:06 +0000
Message-ID: <87fqvzcpqt.fsf@epam.com>
References: <20261214223916.167293-1-mykola_kvach@epam.com>
In-Reply-To: <20261214223916.167293-1-mykola_kvach@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: mu4e 1.14.4; emacs 31.1
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: MI7PR03MB022160:EE_|AS4PR03MB8208:EE_
x-ms-publictraffictype: Email
client-request-id: 1fd057f7-7a2e-494b-bb43-dc7f424714ee
request-id: 9c44c3fe-4d32-4397-fb48-08df5a484c12
x-ms-office365-filtering-correlation-id: 9c44c3fe-4d32-4397-fb48-08df5a484c12
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|42112799006|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info:
 06PSJ0sYSeBVkqjcamQCLvF7HgQUo0a3N2Wwloj04kSf+G5+0EpxyqgzSrV0Sh38sL0FVqVRpRAd7DRppsABuZTre6lBZKiDvGTqch/GMeaCFprYGqiXsYa9eIhyUqtIhzuOLHoFTVV+/M4InkFOpjEBXfQJNitxpoQExy3bKb/xdmPLQQh6wNvZyNnXc40S64K/iyA3e0YAYzCIWN/dumd5SFFL7Q1TjQtePEGLCQ0l6ImLprcft3LbDNRWJ+f/PiNRCf8WMtKdEC3THB1Xa/tyKJVc6n4+qqG8snJDXptRX2zU8377bAIO48/eGaQtoq882IUunFSjvY2qqqoIg4AZS+rCtjrxcC60S5xMPDw92tr/02cu0QXhru5rB+6fV1yZj7n+rQqrKZgVjUiXpIgudLDD+mLpDu+O3qgAhp1fthUC978K5iPyC7uyfTbDRe+5PPBYwbjqy/hnaCybLWoIaQqf0uyVjSWx7ChS4+U0vz1JBh71K9/nTYfCel8ROvDx+EMb8b1DCcm/zVLhI90TYPQT0EclheHMT3GrAQTeCMKar6Estxq7+wFmiwSgk1rGILdMO0krMpAQuF1lBEPv4IAT4PTAfPBtjwCf7GuoiD7HxcsZmtxRPsQxOM/kRQkZ027fdN/IX7h/audU7mrF89tuKneAfLcC9pRSoGxrTjmwTmUWLlV00ymNHVsdlwRzALw7v6earsrXhYPRpEMQVtr8hceD4dbJ0kdfJHc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(42112799006)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?gAdJyWtf3gvxtULiOGRTXTKLTzFLJB0HCfJKeCxiuEZMlolrzkh3QO3NLy?=
 =?iso-8859-1?Q?3zSScXmpUFfBccscFQUdMiFqbrHgZZUHRO3Usp4BmS04EMCFm9m/6UvEzU?=
 =?iso-8859-1?Q?MUCTXWVHUwff3YdoKPGc2vVXCF1f8F8CxaTpCB88Qpv++WFFwLxWNEFPkB?=
 =?iso-8859-1?Q?CUBlZ1xlcNyahSH+EQvxBqrCUro7P3fvI7Qs2wGYNP67hNnIoxfbnlNYje?=
 =?iso-8859-1?Q?m2ZwTgQ8mNfQZWFwsD76mfHXDFyJva9K6qcRhmMz+0PxbipbfWFPtRGUL6?=
 =?iso-8859-1?Q?AMWteKAEZmkAJsxQCS8HPWZ0686029f2+NBZTryfSgAqPm/uB2KDTWO8Sp?=
 =?iso-8859-1?Q?nuZMFCkA2YnESMggFojakQRtvq7Z7PtXqei3jtZUJjmLIwfKeBtCgMa69l?=
 =?iso-8859-1?Q?ymNs5eCWHfN7YvPgOSabg2s6yV4RC0Ktbt3O0UAYCAnnGOOTiS+tfhqHUg?=
 =?iso-8859-1?Q?ybTOv6CXvXeNXMYtWWmv46QfmF4OHqwbgtVvpdpLOY2qgkvHSRwGYLAQCi?=
 =?iso-8859-1?Q?1gpgKHeC9iFs3pk3TIQE+6v7GLapWj3j+o8+BygZR6M8HqFFpytwQcYMKh?=
 =?iso-8859-1?Q?17zj7oi7HMVxCmkNuClc+M4N4XNqrZItI+pJRH7lrRvovH9eTGzhcL8U4D?=
 =?iso-8859-1?Q?wxLZMdGN4Y7YTGAW3jvgdxjKMC6Brs2opjSLkTJmrm2Dc7Mz7iE99iz6C8?=
 =?iso-8859-1?Q?S1FX5Jfu/c4fCvec4JzkG7evRo5O3/rsJVnsB2/B6VxiQpLYqC7nmkI7to?=
 =?iso-8859-1?Q?2sGqpCpPQb9FZGTnu2WYqLWQ6qaJHOgCzoAR9KAC4bysvJX6MkxrqWSz/M?=
 =?iso-8859-1?Q?nEDePZJVu2mHq+ZriRnnbwbzRA/SW/frSgSGl++e8lYPYEEQoi6N+v3FyV?=
 =?iso-8859-1?Q?2/jGHFAE3R0skKc4tkLPl1n7qZIjJ9qhZMhJN4kIR6L6LOFdz3aizmOaXe?=
 =?iso-8859-1?Q?S1zAubZNOkIfpoXO9qGySAa7Bo+EXINixcka88SMXi6UkXrsTN125kuCZO?=
 =?iso-8859-1?Q?tbG9PI21ObaWTvHNmGU85zE2cZhuEWlg0MLrCZaYkQUgVxwNm1O++vezvi?=
 =?iso-8859-1?Q?+g0P0m6zgG31k4z3bODaRRdUXlw3z6/a6lEIX9dbjTRR35CO68mbLojFQv?=
 =?iso-8859-1?Q?Q6RtXCtVqwew5ttvz+etJy4Zd8HqW2M3K1H+i25CfiDt//mZPDTT2ivU4R?=
 =?iso-8859-1?Q?pYnA0+N3ltTllGQoiqccqgX3z9N5NmfeqUSKz6F3E7ulOkaQKGcYhIr0Hv?=
 =?iso-8859-1?Q?gETy8X8ZHVpEjHiFEdNdVSv5IR+J34bmdaWWAwQCrequ+xaKac1wJ5lXFf?=
 =?iso-8859-1?Q?13QErb0MVQolm3P4vepD4yQqXKZYmhaZ9SJ+NFSPXHf2oYm+pStsb03343?=
 =?iso-8859-1?Q?RYRcpwO5SCUnM0f+ZF6BcDJev3CG1UZ0DfbsxI4UDNXJtnlve5izDQAB1l?=
 =?iso-8859-1?Q?r4wgO7vzsMW10f2EVUnzdNZCwckuePd5OT/EmA8X7WXpawnREG6kLoEvp6?=
 =?iso-8859-1?Q?k8fqtJlMNbjGU6JArEIXs40vJAG7R50zOY/Qxoe0AQt+wPu8dMMlmBu90v?=
 =?iso-8859-1?Q?0GTcYzsTBN25zLb92GDvOtQqomKpxBp52IxlE0ln2OM7mESPYWHUfJB7pA?=
 =?iso-8859-1?Q?ekFpJ3is5TN7+ghGRJl7JO0+sVZMYXvMJWH0WNhPxtQVKdphGBOdA/dBp3?=
 =?iso-8859-1?Q?RKIpgqiTy2XVgd5OG9EVshlHdm0H7d6vhf4rQleiW/OJ28TXEG+OzvyJWO?=
 =?iso-8859-1?Q?EDZF2aYapXmJWuPvn89OsctQRW/7iWxnIZkJdEpY5CdBGHJ4tlS3H53q+k?=
 =?iso-8859-1?Q?hFqFIGwKI9zj0Xt+kLfN83RiJysSmUw=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MI7PR03MB022160.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c44c3fe-4d32-4397-fb48-08df5a484c12
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 01:11:07.0072
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gUYdHcWHCTzV4xDcY7E7GUR/TqYZUK94v3tXTQtYQSjcMRcZkCMtNYYdOcpLX/rREtT3ByMlv3xu2T+G/RMzzosGIqUjT3+QYIuUMsGeVhA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR03MB8208
X-purgate-ID: tlsNG-c201ff/1797297070-F46A52A1-414B1C46/0/0
X-purgate-type: clean
X-purgate-size: 2229
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

Mykola Kvach <Mykola_Kvach@epam.com> writes:

> MAPD allocates zeroed pending_irq storage for every event of a device,
> leaving the inflight and lr_queue list heads as NULL pointers until
> MAPTI or MAPI initializes the slot and assigns an LPI. If collection 0
> is mapped, a CLEAR for an unbound event passes read_itte() with
> INVALID_LPI (0) and dereferences NULL in vgic_remove_irq_from_queues()
> (via list_del_init()), crashing the hypervisor.
>
> Check that the table entry contains an LPI and that the slot belongs to
> that same LPI before accessing its queue state. This also covers a slot
> that has been reset by DISCARD. Arm IHI 0069H.b section 5.3.3 specifies
> a command error for an unmapped event.
>
> Fixes: 70a7fe3a55da ("ARM: vITS: handle CLEAR command")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
> Changes in v2:
> - Split the !is_lpi(vlpi) check from read_itte() into a separate
>   statement with goto out_unlock (Volodymyr Babchuk).
> - Reword the comment above the pending_irq binding check
>   (Volodymyr Babchuk).
> - Drop the Assisted-by trailer and rebase onto staging.
> ---
>  xen/arch/arm/vgic-v3-its.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/xen/arch/arm/vgic-v3-its.c b/xen/arch/arm/vgic-v3-its.c
> index b2103d820d..dfc039516e 100644
> --- a/xen/arch/arm/vgic-v3-its.c
> +++ b/xen/arch/arm/vgic-v3-its.c
> @@ -349,10 +349,13 @@ static int its_handle_clear(struct virt_its *its, u=
int64_t *cmdptr)
>      if ( !read_itte(its, devid, eventid, &vcpu, &vlpi) )
>          goto out_unlock;
> =20
> +    if ( !is_lpi(vlpi) )
> +        goto out_unlock;
> +
>      p =3D gicv3_its_get_event_pending_irq(its->d, its->doorbell_address,
>                                          devid, eventid);
> -    /* Protect against an invalid LPI number. */
> -    if ( unlikely(!p) )
> +    /* The event slot must be bound to this LPI. */
> +    if ( !p || p->irq !=3D vlpi )

Could you please leave "unlikely"? This hint is still needed.

With that:

Reviewed-by: Volodymyr Babchuk <volodymyr_babchuk@epam.com>

>          goto out_unlock;
> =20
>      /*

--=20
WBR, Volodymyr=

