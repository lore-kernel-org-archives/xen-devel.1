Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A54606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 17:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=YLX4hrlm
Received: from list by lists.xenproject.org with outflank-mailman.1526869.1711907 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRC7-0005VS-Dw; Sat, 12 Dec 2026 17:47:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526869.1711907; Sat, 12 Dec 2026 17:47:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcRC7-0005VL-9w; Sat, 12 Dec 2026 17:47:39 +0000
Received: by outflank-mailman (input) for mailman id 1526869;
 Sat, 12 Dec 2026 16:30:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kaanbusiness03@protonmail.com>) id 1xcPzl-0002fJ-W7
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 16:30:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcPzl-009xPx-Ac
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 17:30:49 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kaanbusiness03@protonmail.com>)
 id 6b1d766c-8faa-0a2a0a5109dd-0a2a4504eb5c-34
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:30:49 +0100
Received: from [79.135.106.97] (helo=mail-10697.protonmail.ch)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kaanbusiness03@protonmail.com>)
 id 6b1d76b8-b57f-0a2a45040019-4f876a61eb9f-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 17:30:49 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail3 header.d=protonmail.com header.i="@protonmail.com" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797093048; x=1797352248;
	bh=AQR60HAK+SsZGOLjXvPLtFhTotRjY7AsOki5O7F+nZo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=YLX4hrlmBI/D5HWBT0bIo8MNV+jekHNOSikEApUneP8PALbrqAjU4u9iZ31y7QveE
	 3z/umvE58KtyVAJMuKCvBBnU2xM0oKm4REgIZUTt2153i+5FPQmFGXHoQ/fss4/vXe
	 3j2BlsXXUbUW8UgSoYBPrBxpcS3ypfj751v0JLgMxgxJvweYk0CxJ726YT61C8v+6U
	 JOCqg4mfRRESV2ZpYdShuGURLQYiG7xS9D9/z1cmnooPhOMlNzmjDMrC5qfJtVcPxJ
	 l347gOICnS1vYk90IQcNa3F0E4NQ3hjjpZKm9sPU0dtBtJvSJI7qQGmPgdKSp2kk2o
	 c/T8J2qeV1qrw==
Date: Sat, 12 Dec 2026 16:30:39 +0000
To: kaanbusiness03@protonmail.com
From: kaanbusiness03 <kaanbusiness03@protonmail.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>, Russell King <linux@armlinux.org.uk>, "Rob Herring (Arm)" <robh@kernel.org>, Tejas Mutalikdesai <tejasmutalikdesai@gmail.com>, xen-devel@lists.xenproject.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ARM: xen: update devicetree binding reference to xen.yaml
Message-ID: <a7e3gjWI7CmoMDU8oE7D1OTNOESZNJFjORb0H1Pn5cFPcOFsB3Hlf79dX7SdD7SKqgC7vkMpu1f_GYW0W45uF12XH43AbwV_o47xaffONns=@protonmail.com>
In-Reply-To: <20261212-fix-arm-xen-doc-ref-v1-1-9fc44ca5c012@protonmail.com>
References: <20261212-fix-arm-xen-doc-ref-v1-1-9fc44ca5c012@protonmail.com>
Feedback-ID: 143642345:user:proton
X-Pm-Message-ID: 012f91bf89d30c512c697ea4ed795cb070cf9f6f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ebf023/1797093049-C2AC8B50-BAEBBC6B/0/0
X-purgate-type: clean
X-purgate-size: 1701
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry for the noise, I just noticed a patch for this was already submitted =
earlier. Please disregard.




Proton Mail g=C3=BCvenli e-posta ile g=C3=B6nderildi.

Kaan ILGIN via B4 Relay <devnull+kaanbusiness03.protonmail.com@kernel.org>,=
 12 Aral=C4=B1k 2026 Cumartesi saat 19:15 tarihinde =C5=9Funu yazd=C4=B1:

> From: Kaan ILGIN <kaanbusiness03@protonmail.com>
>=20
> Commit 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
> converted Documentation/devicetree/bindings/arm/xen.txt to xen.yaml,
> leaving a stale comment reference in arch/arm/xen/enlighten.c.
>=20
> Update the comment to point to xen.yaml, fixing the warning reported
> by tools/docs/documentation-file-ref-check.
>=20
> Fixes: 4dbfe5467485 ("dt-bindings: arm: xen: Convert to DT schema")
> Signed-off-by: Kaan ILGIN <kaanbusiness03@protonmail.com>
> ---
>  arch/arm/xen/enlighten.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/arch/arm/xen/enlighten.c b/arch/arm/xen/enlighten.c
> index 25a0ce3b4584..0b7b7e3417e3 100644
> --- a/arch/arm/xen/enlighten.c
> +++ b/arch/arm/xen/enlighten.c
> @@ -251,7 +251,7 @@ static int __init fdt_find_hyper_node(unsigned long n=
ode, const char *uname,
>  }
>=20
>  /*
> - * see Documentation/devicetree/bindings/arm/xen.txt for the
> + * see Documentation/devicetree/bindings/arm/xen.yaml for the
>   * documentation of the Xen Device Tree format.
>   */
>  void __init xen_early_init(void)
>=20
> ---
> base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
> change-id: 20261212-fix-arm-xen-doc-ref-342e89c407b1
>=20
> Best regards,
> --
> Kaan ILGIN <kaanbusiness03@protonmail.com>
>=20
>=20
> 

