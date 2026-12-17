Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64DB606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=tklengyel.com header.i=@tklengyel.com header.a=rsa-sha256 header.s=zmail header.b=Gvj4wOJT
Received: from list by lists.xenproject.org with outflank-mailman.1537618.1717071 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeDrH-0007bS-0o; Thu, 17 Dec 2026 15:57:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537618.1717071; Thu, 17 Dec 2026 15:57:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeDrG-0007bL-UB; Thu, 17 Dec 2026 15:57:30 +0000
Received: by outflank-mailman (input) for mailman id 1537618;
 Thu, 17 Dec 2026 15:57:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <tamas@tklengyel.com>) id 1xeDrG-0007bF-6k
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:57:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeDrF-0080aF-8C
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:57:29 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <tamas@tklengyel.com>)
 id 6b24065a-bab6-0a2a0a5309dd-0a2a450ade00-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 16:57:29 +0100
Received: from [165.173.180.12] (helo=sender6-op-o12.zoho.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <tamas@tklengyel.com>)
 id 6b240666-f2d2-0a2a450a0019-a5adb40cb12b-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 16:57:27 +0100
Received: by smtp.zohomail.com with SMTPS id 1797523042497875.1991359800978;
 Thu, 17 Dec 2026 07:57:22 -0800 (PST)
Received: by mail-oa1-f51.google.com with SMTP id
 586e51a60fabf-46556b9e02cso734827fac.1
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 07:57:22 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=zmail header.d=tklengyel.com header.i="@tklengyel.com" header.h="Content-Type:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Subject:To"
ARC-Seal: i=1; a=rsa-sha256; t=1797523043; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=k8Sxl85ddAtOrUjilsudufjULZQ+hQZ3t5aq6S8Tvtx5xiNZssUSh5yOxaEqTdfmoBKJmtRc4cO9qwEY9oAG5g/Q3DlarNCEueB2X8O2eLe4k+0oaOzURYBDyLmUj9U/rrvW2UjFE2TWLTzCg2Fw18loEwUvC8iz0jRxmu4xUXs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797523043; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=c3hDMo/mbZE8od0VerljdzhZsmGEVAXMXQB7V+lLCqw=; 
	b=J1PQgL7ZNUi5YcNZd3B3IN5CW28wDMCdsuo9bpLH4kmCcpiIYQd0uCK5YSgj7o6RzH3QmpgdHaXnMgRUNtaP4wD+XwiXUAF66qxwlzOCw2Dw0pxB0tRDXi5N7uanOc/C2LSAHBnM60EPT5NBf5+bcNKxFdi2Krn+dljRq+K+jjg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=tklengyel.com;
	spf=pass  smtp.mailfrom=tamas@tklengyel.com;
	dmarc=pass header.from=<tamas@tklengyel.com>
DKIM-Signature: a=rsa-sha256; b=Gvj4wOJT2VVbofFAvA/g/IS3BJx1AaATsVjr9Pn5QdBumc7SMWGg1PPSuskLpyhblhqkkriXN+S6EyBon2htjwLQwiRVm7dUFm+0xo5OYpvM8X74MlTt3KhWHRyoYFGswVapcyTMnJCpLMYtUgadWTacTycGGPPk045q5vIQzEo=; c=relaxed/relaxed; s=zmail; d=tklengyel.com; v=1; bh=c3hDMo/mbZE8od0VerljdzhZsmGEVAXMXQB7V+lLCqw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
X-Gm-Message-State: AB4q+uHX9DiCETzj0vwc35xQQ76UaDePXHv26joEmHwEYxokza9EeJUi
	49NehYT6of2siGBB47JrNuDj9/f5vqExZBOezGy18kOvLdFGP1Q2yVQMzn8uyhe96hIybsObZZ7
	Yh/ivXxCTYcecHuPdBv33s7gGVzLUndc=
X-Received: by 2002:a05:6870:440d:b0:4fa:5202:5222 with SMTP id
 586e51a60fabf-50c8cc8f4a1mr1142378fac.20.1797523041517; Thu, 17 Dec 2026
 07:57:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <1797512012.8631fc262581453bbf619ec5b2062170.1a28410a2a4000b29b@vates.tech>
In-Reply-To: <1797512012.8631fc262581453bbf619ec5b2062170.1a28410a2a4000b29b@vates.tech>
From: Tamas K Lengyel <tamas@tklengyel.com>
Date: Thu, 17 Dec 2026 10:56:45 -0500
X-Gmail-Original-Message-ID: <CABfawhkCF72JEgQxncRVvDPDH5U7GdNQJzuDG9cGDQCQBPVOLA@mail.gmail.com>
X-Gm-Features: Aa3M54q8KxZiVWCyADgTLNF-R5iVvzRPi_15T17fHv7EuS0ZZCAr8F4l4KaGc40
Message-ID: <CABfawhkCF72JEgQxncRVvDPDH5U7GdNQJzuDG9cGDQCQBPVOLA@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] x86/mem_sharing: Refuse to fork into a domain
 which already has vCPUs
To: Teddy Astie <teddy.astie@vates.tech>
Cc: xen-devel@lists.xenproject.org, Jan Beulich <jan@xenproject.org>, 
	Andrew Cooper <andrew.cooper3@citrix.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Content-Type: multipart/alternative; boundary="0000000000005d857d0662d67297"
X-purgate-ID: tlsNG-4011c0/1797523048-50CCBCFC-280FB5FF/0/0
X-purgate-type: clean
X-purgate-size: 2668
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000005d857d0662d67297
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:53=E2=80=AFAM Teddy Astie <teddy.astie@vates.tech=
> wrote:

> A fork copies its parent's CPU policy with a plain structure assignment,
> then creates its vCPUs. If the toolstack had already created vCPUs for
> the fork, they were configured from the fork's default policy, and are
> left inconsistent with the policy copied over them.
>
> The CPU policy can't be changed any more once vCPUs exist. Apply the
> same rule here, and refuse the fork with -EBUSY when the fork already
> has vCPUs. The known users of XEN_MEMSHR_fork create the fork's domain
> and leave the creation of its vCPUs to the fork operation.
>
> Memory sharing is experimental, and the inconsistency only concerns the
> fork's own state.
>
> Fixes: 2c5119d637d4 ("x86/mem_sharing: Copy CPUID and MSR configuration
> during vm forking")
> Signed-off-by: Teddy Astie <teddy.astie@vates.tech>


Acked-by: Tamas K Lengyel <tamas@tklengyel.com>

--0000000000005d857d0662d67297
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 17,=
 2026 at 7:53=E2=80=AFAM Teddy Astie &lt;teddy.astie@vates.tech&gt; wrote:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex">A fork copies it=
s parent&#39;s CPU policy with a plain structure assignment,<br>
then creates its vCPUs. If the toolstack had already created vCPUs for<br>
the fork, they were configured from the fork&#39;s default policy, and are<=
br>
left inconsistent with the policy copied over them.<br>
<br>
The CPU policy can&#39;t be changed any more once vCPUs exist. Apply the<br=
>
same rule here, and refuse the fork with -EBUSY when the fork already<br>
has vCPUs. The known users of XEN_MEMSHR_fork create the fork&#39;s domain<=
br>
and leave the creation of its vCPUs to the fork operation.<br>
<br>
Memory sharing is experimental, and the inconsistency only concerns the<br>
fork&#39;s own state.<br>
<br>
Fixes: 2c5119d637d4 (&quot;x86/mem_sharing: Copy CPUID and MSR configuratio=
n during vm forking&quot;)<br>Signed-off-by: Teddy Astie &lt;teddy.astie@va=
tes.tech&gt;</blockquote><div><br></div><div>Acked-by: Tamas K Lengyel &lt;=
<a href=3D"mailto:tamas@tklengyel.com">tamas@tklengyel.com</a>&gt;=C2=A0</d=
iv></div></div>

--0000000000005d857d0662d67297--

