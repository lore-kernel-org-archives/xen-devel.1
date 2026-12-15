Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438DA606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qw0OfO5l
Received: from list by lists.xenproject.org with outflank-mailman.1531435.1713888 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNCn-0004sr-De; Tue, 15 Dec 2026 07:44:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531435.1713888; Tue, 15 Dec 2026 07:44:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNCn-0004sk-A5; Tue, 15 Dec 2026 07:44:13 +0000
Received: by outflank-mailman (input) for mailman id 1531435;
 Tue, 15 Dec 2026 07:44:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdNCl-0004sd-8E
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 07:44:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdNCk-00E3YV-L4
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:44:10 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20efbc-bab6-0a2a0a5309dd-0a2a4505c98e-38
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:44:10 +0100
Received: from [209.85.167.45] (helo=mail-lf1-f45.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20efc9-4cb1-0a2a45050019-d155a72de8e9-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:44:09 +0100
Received: by mail-lf1-f45.google.com with SMTP id
 2adb3069b0e04-5c3a76cd7f5so259314e87.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:44:09 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797320649; cv=none;
        d=google.com; s=arc-20260327;
        b=SY03+z943F4+pzxDFXco//h7GqRUAOOXcm5h5f0xysEr2np5vLdbSAeleP2E16bOrk
         Js6ag85laUF6GsbamQIA3xo/esUhiTXZsq4tG2BWBpw/bf9ILxc4dNddEULEb58NARir
         GjsJ07RpfpX7PE/CjDskWgPuV7eyX28WqgQ6e7v9Wv0Q1paO+MPxPFC+faJU1WhKTB8L
         KX/vBlVbObau09Dnhm7VWk/zCm9rc5fHBfmCQD/HXDMDXQ7hH6iUBI8wJkDqvPzIYK+v
         K9dxm2fEo4PJFyy4+MH8RKcXueDBxkRLWagK9+rhzjAxhY0PJLNcAoob8ez88wLn0VfR
         DyFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YJhOJdbmS+HiRkuhmdP0ZWFtsDXMYhgZsP/TKBp1UhI=;
        fh=VBSYzMbDafXX/YgPoX4NSzPY7qT1idaedZ1kMDSfkm4=;
        b=gHxT3MhiD7+ra+FnjAAl17zYJ60jpfTanoSy/2u/mS6lV5swakhxGZ8AUsN5bZfUfL
         qt4D/cvAgCpkGVObFqvSvylFgdc+Se+21rQ3G0kubl0W6NjYjk9CHd6XGXx20/mpHyu1
         G34+oIfjx1ZMcWKvjVpM1wRaYDm0qZBjxsDUPvFM10UaS1NyUZoefgDoth6KEZxKHGYs
         b3euTC9/e5r2qrSczlJlvaeBvIbeVKjak5D/WAW0XzQhm52u6y/sdZ7dEKW5xlyRT7L3
         vR9YSxjHxIXDxz326PnDgH9RuAHNZncvbzLZCpGtDh54kOI+VxdEGYXMSmv4HDtHOsBb
         pymw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797320649; x=1797925449; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YJhOJdbmS+HiRkuhmdP0ZWFtsDXMYhgZsP/TKBp1UhI=;
        b=qw0OfO5l7cmQmXgilHe9jscSQVqG4MYwIGXoN+D1+GMNk8w+2P6qlTRTQZ9+yfsZWx
         XqEyoD11g8SlNW1aWCgSNeJfUOlA0VZf8fgz4SyHzeNNXkItbv5p+ubIvw2Yp5qiFcjI
         B+PTbUdgo1735ljRBp4Lr+3puuZ6KNtDgC9IFV6UH5GD4HyO0Pel3mbYfChCvKcyeIVP
         Ti3/UD4TxU5sdVFhs+awuqjFDy5fa/xGawnB5i5CavfXpA1vFovJ0xajj03Kd7A+Et2C
         WrR/dEU6iJw+5DHVBUCqzDimMdhV5eSLuwuldeBBcf3doc89JepozDpLAglePNXHtPWL
         hK3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320649; x=1797925449;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJhOJdbmS+HiRkuhmdP0ZWFtsDXMYhgZsP/TKBp1UhI=;
        b=2Tjy4JGp9pQ0ceXtSInvUvG/RCEozPcFk2YpGFS+MNGPPHnnQWErLXAAGFIthtp3+E
         yIqoDzNp0wPAf15CJQFEE0YltskZXX54qkMgwWFLO4wrA6ZkLP36UvQ9tT4riOMheTP1
         N5aMmaTfKjYSVq4mmzU9rqyznRZ7w8qwKh0suCQtltnkr+YHBsrossY0cmzV/9jyLpJn
         vS1SXM+C9OKCgUOjnZqBjyAtcqkbAszJalo4UT0Hofn8tGXTLMyqHN/HCaFZ70yFdnTe
         2h9QxzUCvdZvPhYbrZjzwYoGCe1tB8uyxXFxQK1Nu1M+DqwKFYZ+DmYyKOtpLuCyNSLN
         Ye0w==
X-Forwarded-Encrypted: i=1; AL+hErEP9/jESvL0tOSBrhPBRPKzeFGStxV5mxkUzP6p1o1HgH41rI1bIgsIcM1diQb1HeEJ2ZsWS/AbH8c=@lists.xenproject.org
X-Gm-Message-State: AB4q+uH98AY3/PSmosyIQasCF79a8IG5Vcxv7PVGG8wOo6tZ/brirE0t
	GaJxL8Lac5bYPhWpN3hnmi8Qe1L/OFJTu37qRkOwWGF7wMmomSezN1/TfrjIZ0GuV2rChM8Kmuj
	if7TPgOXiBTeUkvmmmlZCfsndcvgG/HA=
X-Gm-Gg: AZFdTZcSWdgJTTjXLimPMzWvXDqEy0Q6MW+0o+tcRyqHbybM+SDgSZamzLfB1VuqBCN
	K6ctWIB/TJ+vstflxz6DLsWZxiMlOC0bAyvYT5gMovtDm5/beAj+aj3IHoRfTu0HYsdncQWQUBy
	s/MXQAm5iZAyf1J0KBynAOgx5lhg8Lvbzb6hxtWwCXwIhrH6rna+m78c4/k+QsiWdjo5n2r+V4V
	MCkWzc4A2rNDAvxQKunOXyNd5LpD/6N/Zp0w1OXQZctJ9VRgB5bB8LCiQCBcpdP1qUfcu060rmD
	822In1MA8Fq1mEIleOjp0e4eDEN9t2hEF8HSt8jwgUp3zR36TRwCvs1pdG6vKhXRpiHF+L+fqbu
	qrTswwNUnbZCI9/A1gD9fqp9PYbhLBlRRkAWzBJm1tpqRVZ0keCU9HNwnrc8ldHZnu3h1EvOMg7
	naC+oeoWLLr+mt/fXDHH4=
X-Received: by 2002:a05:6512:682:b0:5c1:5978:863e with SMTP id
 2adb3069b0e04-5c51897d907mr2709945e87.61.1797320648986; Mon, 14 Dec 2026
 23:44:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214230142.177925-1-mykola_kvach@epam.com>
 <20261214230142.177925-3-mykola_kvach@epam.com> <ec33e372-3f6a-4d15-8d4b-1d3d29dd94e2@xen.org>
In-Reply-To: <ec33e372-3f6a-4d15-8d4b-1d3d29dd94e2@xen.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 15 Dec 2026 09:43:57 +0200
X-Gm-Features: Aa3M54qAYRjrEXrnZTu9uzKHqRsVDSQ2V12K61Af47y3SRgLSffYFVp0VZIImY4
Message-ID: <CAGeoDV9CXMr-33PR7ZcrKMQUFWX_SVyN9ta=f5zAhOt+xePAYQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] SUPPORT.md: document Arm64 host Suspend-to-RAM support
To: Julien Grall <julien@xen.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, "michal.orzel | Guest" <michal.orzel@amd.com>, 
	Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
	Stefano Stabellini <sstabellini@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1797320649-F6AB72A1-DEC8A156/0/0
X-purgate-type: clean
X-purgate-size: 1718
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

Thank you for the review.

On Tue, Dec 15, 2026 at 5:35=E2=80=AFAM Julien Grall <julien@xen.org> wrote=
:
>
> Hi Mykola,
>
> On 14/12/2026 15:02, Mykola Kvach wrote:
> > Add an Experimental entry for Arm64 host Suspend-to-RAM under
> > "Host hardware support". The feature uses PSCI SYSTEM_SUSPEND and is
> > currently guarded by CONFIG_SYSTEM_SUSPEND under UNSUPPORTED.
> >
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> > Acked-by: Stefano Stabellini <sstabellini@kernel.org>
> > ---
> > Changes in v2:
> > - No change; add Acked-by from Stefano Stabellini.
> > ---
> >   SUPPORT.md | 6 ++++++
> >   1 file changed, 6 insertions(+)
> >
> > diff --git a/SUPPORT.md b/SUPPORT.md
> > index b090533912..735282951e 100644
> > --- a/SUPPORT.md
> > +++ b/SUPPORT.md
> > @@ -132,6 +132,12 @@ Arm64 domains can use Scalable Vector Extension (S=
VE/SVE2).
> >
> >       Status: Tech Preview
> >
> > +### ARM: Host Suspend-to-RAM
>
> AFAIK suspend-to-RAM is also supported for x86. I would expect it will
> be supported by RISC-V at some point in the future. I think it would be
> better if the section name is generic and then we state the support for
> both x86 and Arm64 (I assume both should be supported).

Agreed. For v3 I would suggest the following:

### Host Suspend-to-RAM

Xen uses ACPI S3 on x86 and PSCI SYSTEM_SUSPEND on Arm64.

    Status, x86 PV: Supported
    Status, Arm64: Experimental

I've followed the existing "Host ACPI (via Domain 0)" entry for x86.
On Arm64, the feature still depends on UNSUPPORTED.

Jan, Andrew, Roger, could you please confirm the status for x86?
Should this also cover PVH Dom0?

Best regards,
Mykola

