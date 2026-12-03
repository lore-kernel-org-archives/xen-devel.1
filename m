Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE42606A32C
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=tklengyel.com header.i=@tklengyel.com header.a=rsa-sha256 header.s=zmail header.b=jv3GOSkY
Received: from list by lists.xenproject.org with outflank-mailman.1512357.1704539 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ6Nv-0006GS-5s; Thu, 03 Dec 2026 12:58:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512357.1704539; Thu, 03 Dec 2026 12:58:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ6Nv-0006GL-34; Thu, 03 Dec 2026 12:58:03 +0000
Received: by outflank-mailman (input) for mailman id 1512357;
 Thu, 03 Dec 2026 12:58:01 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <tamas@tklengyel.com>) id 1xZ6Nt-0006GF-FS
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 12:58:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ6Ns-003chr-Ca
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 13:58:00 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <tamas@tklengyel.com>)
 id 6b116750-e002-0a2a0a5209dd-0a2a450c9208-24
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 13:58:00 +0100
Received: from [165.173.182.112] (helo=sender5-pp-f112.zoho.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <tamas@tklengyel.com>)
 id 6b116756-f479-0a2a450c0019-a5adb670a8fc-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 13:57:59 +0100
Received: by smtp.zohomail.com with SMTPS id 179630267362678.39818860034188;
 Thu, 3 Dec 2026 04:57:53 -0800 (PST)
Received: by mail-oi1-f177.google.com with SMTP id
 5614622812f47-57297329b3eso7204546b6e.0
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 04:57:53 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=zmail header.d=tklengyel.com header.i="@tklengyel.com" header.h="Content-Type:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Subject:To"
ARC-Seal: i=1; a=rsa-sha256; t=1796302675; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kw7EHz8aizmr48o0kfCox8Yxz2Jgnb7VpjZOtCaTRf6RP6xV+fC+bUIbq8bxC902NFV+IVDtfiqAy+iwkjn3L6g7533bvSAvHTUmiAqv6YSPEG7zc7Dom7Y8KY/cdqRFd4CbmJweIg+tBzX0Zy2vZ+SGzy99drt1DLfZfl8mGzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796302675; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=D0KxOb/CGNYcO1tyeENpk2n8LncDtbpMiisU4jEArQQ=; 
	b=iqFsH8Ish0qGApXSNC345eXbaCENGKItrpv1siDN//KkY8rEXAk42ZmLj+XQ3E1/mqEUCWrT0UsQmRhG75X6RvxsBkM8TDB4M/nSERtry3ZzxKgLmbFhEcyO0igy3JkN0tGaIT+CBSDOJIZdTUoIKnzPrpnFinCVga8Ub5ub0vc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=tklengyel.com;
	spf=pass  smtp.mailfrom=tamas@tklengyel.com;
	dmarc=pass header.from=<tamas@tklengyel.com>
DKIM-Signature: a=rsa-sha256; b=jv3GOSkY3rZPrUCXIm3nQiVhk7N5DQmbIUNWOt2kHcdg7lNNr8dfTJrA16nABfLNjQiMJXnzmFnpP3w1XMZ+407yOjYCDznqK02Cvw2J2vmZep75D/C831dfGHAL8sNT1DDOf2HRfmPwiiPPh4U7EGM6zb0ItbaG2kjZLqfAw6M=; c=relaxed/relaxed; s=zmail; d=tklengyel.com; v=1; bh=D0KxOb/CGNYcO1tyeENpk2n8LncDtbpMiisU4jEArQQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
X-Gm-Message-State: APuU4Z9ezXNlRVQDxBbxKgNEDU6chRYj6uONhmw9D6pHnnqDax8N3KhA
	MIgcrkHaR5ZvxGyriB4JB4mo1Wy9cbWAVIxOlaPZOpK05d8b/LVrhW17998ulOmV9hzWSVXCALi
	MppAmb2UHNbIW155J3x9IbqswwkRF+/8=
X-Received: by 2002:a05:6808:1711:b0:568:e5f:5dbe with SMTP id
 5614622812f47-57a0d0ee5b6mr41954544b6e.61.1796302672691; Thu, 03 Dec 2026
 04:57:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com> <4d0b59f9-2a50-4ec8-9a0d-fb427cb57421@suse.com>
In-Reply-To: <4d0b59f9-2a50-4ec8-9a0d-fb427cb57421@suse.com>
From: Tamas K Lengyel <tamas@tklengyel.com>
Date: Thu, 3 Dec 2026 07:57:15 -0500
X-Gmail-Original-Message-ID: <CABfawhk1QY5VH1j6ZQrR7pKmMK+khfuuM10cT4qeOBL7NAJS8A@mail.gmail.com>
X-Gm-Features: Aa3M54o0B-8GAOj-BkLJ92HJQnvYZydnC27CPIuEWaqXFgtpsrZI7ZfMBjr1eVU
Message-ID: <CABfawhk1QY5VH1j6ZQrR7pKmMK+khfuuM10cT4qeOBL7NAJS8A@mail.gmail.com>
Subject: Re: [PATCH 05/13] vm-event: use domain_vcpu() in domctl handling
To: Jan Beulich <jbeulich@suse.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Content-Type: multipart/alternative; boundary="000000000000b705fb0661ba4e7e"
X-purgate-ID: tlsNG-d25034/1796302680-006CEA5B-01E45205/0/0
X-purgate-type: clean
X-purgate-size: 1438
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b705fb0661ba4e7e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 8:38=E2=80=AFAM Jan Beulich <jbeulich@suse.com> wro=
te:

> If for nothing else, then to reduce the number of open-coded d->vcpu[]
> accesses.
>
> No functional change intended.
>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>

Acked-by: Tamas K Lengyel <tamas@tklengyel.com>

--000000000000b705fb0661ba4e7e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Nov 26,=
 2026 at 8:38=E2=80=AFAM Jan Beulich &lt;<a href=3D"mailto:jbeulich@suse.co=
m">jbeulich@suse.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex"><div>If for nothing else, then to reduce the number of =
open-coded d-&gt;vcpu[]<br>
accesses.<br>
<br>
No functional change intended.<br>
<br>
Signed-off-by: Jan Beulich &lt;<a href=3D"mailto:jbeulich@suse.com" target=
=3D"_blank">jbeulich@suse.com</a>&gt;</div></blockquote><div><br></div><div=
>Acked-by: Tamas K Lengyel &lt;<a href=3D"mailto:tamas@tklengyel.com">tamas=
@tklengyel.com</a>&gt;=C2=A0</div></div></div>

--000000000000b705fb0661ba4e7e--

