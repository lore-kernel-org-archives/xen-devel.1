Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B2B606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TzkTi3Jd
Received: from list by lists.xenproject.org with outflank-mailman.1531418.1713878 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdMf1-0007kt-UJ; Tue, 15 Dec 2026 07:09:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531418.1713878; Tue, 15 Dec 2026 07:09:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdMf1-0007kk-Pf; Tue, 15 Dec 2026 07:09:19 +0000
Received: by outflank-mailman (input) for mailman id 1531418;
 Tue, 15 Dec 2026 07:09:18 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdMf0-0007kc-38
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 07:09:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdMez-009Owp-G2
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:09:17 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20e78b-2eae-0a2a0a5409dd-0a2a4501becc-36
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:09:17 +0100
Received: from [209.85.167.43] (helo=mail-lf1-f43.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20e79d-5bcc-0a2a45010019-d155a72be0fb-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:09:17 +0100
Received: by mail-lf1-f43.google.com with SMTP id
 2adb3069b0e04-5c3b24a1eafso197390e87.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:09:17 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797318557; cv=none;
        d=google.com; s=arc-20260327;
        b=BVa3ZKDpELfXdZj7Ikcxdr+XNZdqAP6uAMFHHlAFb+C6Z7hGVsH2nKf7jWUUrZiTqr
         C/l2EonTMDf3oGc6IVjLLNYybrh5yTdv6jnp01yP/PveNNreHvAInh+9XTvLrX2fwt5v
         Y92/LzVSLfjDHcg9gKLlAqwA9wI4xafRa0VF807bIBc3fCw0Ls+OhXophvHrmQnupBLW
         kTQbbEQHi67SLLri79svTe//tkClORNlA2LmJyyZkV+AtVCYv/7aVzJU+xea6kRmtcRH
         IZTDJAGkxIRTXdNmcizFpt+3h8aA8cLfyuJxS5+a2BUTDSwcl41m1Z37o4nSlhoBr4RT
         l+FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GT6uGo17v2PbqdfF0TMfZbjPv7iWMuhMRA8d7GksSdo=;
        fh=L3Rg05An/YGjDHEreget+O4E5/dtpILVnpeqcNMs5Vs=;
        b=Kpg2Vqp3GaIw9tEB9CiX0wDdyvPmlY96P0LftG4h0bjavuNl+j57IzLZ6XuL4usn01
         JXDl/EJh3OT+NW06LL9ek+cebppy7gYtkcNPCYq7Oqz0kofsuhLpUoJFr0o+3XT3HW+V
         0Yv30CZZtWcp+YFcKGYJo/31hlgliQRMgIgdJlX9Ypy2m/b/Et0KW/DZrthmHGz2Vwnn
         I/QBoW1WgJBZ6T8hiF1/a75nDX7OLZfctZw8sOcQovuuPEvbwaXgjiGzr+lFbWBcz6NM
         QDOOtQ2HxKbOSkwQqzP7KJofuqWshCNPKJS1uXGRJ/VlFHXoMu6UerpTrNi5wR47o85x
         NIgA==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797318557; x=1797923357; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GT6uGo17v2PbqdfF0TMfZbjPv7iWMuhMRA8d7GksSdo=;
        b=TzkTi3JdtGq9CsXIyfWWhUfqkZ5hNme7vLvusGsTbUxEwzODIYSfU0JYYFzp4ZZ+do
         7/nv/F0hc6MX8tuCUaBqOGj1VJGEZokvGChkA1+LpSwnrT8134SwHJhJo/LEweXt/SZm
         bqekaHIxzbAYl+q7/9VINi97h70B9yzaAx7D3412nSrTXCNSAu4l1WpRxTKOBfa8Dvai
         xUgYsLyEbcgjeqEEzL+hvYLzvbkXMl68/4ptXJsTBSCuhfaMqc9z1nN/Fdz9UZ10sc17
         mOVCR9kjJueuK8QvRWrosCVBNTnBKUUufjw+o0Y0nRKGP9zlaHi1Y2HGh2M3H/CilvFO
         Hl4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318557; x=1797923357;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GT6uGo17v2PbqdfF0TMfZbjPv7iWMuhMRA8d7GksSdo=;
        b=Hgyx7cyGTun8eUca4WvakHsG1gloTSrg4nt1+lcBeRMMdkoGGQ/cIdkZRGn1j9TUOt
         7rUCMGIwCvsTshAPldJA2URBF/inz7T273kXd+vBa14AzirXV+8lCrzUVj1cmU5esT8b
         zFX/o7fnvq0uYGpPvt8NOErZlAdqR1BUbxn5MOn1N1Yf+6VLNTpEERv3mw5Uw60qiO9f
         /eWnNQmyhcrYTsdBUKoDKTR1tpP5azqb5MBCIN/jEhs5wOhubI8a5kA5PDxxmZwuCXOj
         nW/ExHUrjrV0wK2RVAkNP9LQsceiPijRESbJeIUZaOJeNbGZQ2WysFr1UzgwGPuPjbgq
         Cpnw==
X-Gm-Message-State: AB4q+uF2Zr08G3/dzk9iW0VKw0Wf331lzggzH0KNiHBE2KNk6wbl2gMj
	0zHDIBNjqlAsPdaB0FTgQnrJ9fIf/OQ0iFGcuTAzfcgr/0CQq0OPo9hoVUwBYdt/NfG9tFz6b/1
	k8LQUByIntb68mWaXhD+zPRlOBTiHex0=
X-Gm-Gg: AZFdTZeCPSE0X/hw0cFXd8ExZMbYhWkRmT/7upeQ2R8Y70d6QfK8yHKCOmtll6esZ1d
	Yafbfe1iY7sRYe4Lq2A2F2we3PO6QTjHp/vs/RUaCpuHYJWtM5jXCFsUvsJh316Fs9azd8b1eUm
	/hgYqZ6lMtfVCPfAYpI8tYya64+JLWGBgwixsqAlTJdW2/Oq+kWH9dr7HkyE7sgt0VSd53GTXHl
	lKQrKTZSP6ojojxx3cpvGJ3VkM2RV+PB8kd+EnNBDhQPLjaUMYtg0mu/qbXdrZDdS7UyogACCXN
	9t3LkzCdDYDGPYpSNJn1/dv1ngn3Ah4KxM1SAL6qbBLPFA5aIoVnkcAwUzpbw3TqmA21dWvlrZI
	eBcddEa6PUDkTKUVvd2N3fBMqG6txYPvARUsQpuBy9YJskmJKSecWw647nKiPFmtI1T5+v7eo8A
	==
X-Received: by 2002:a05:6512:31c7:b0:5c3:a38e:cb12 with SMTP id
 2adb3069b0e04-5c51891eba5mr2332877e87.21.1797318556449; Mon, 14 Dec 2026
 23:09:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com>
 <20261214091715.2026622-2-oleksandr_tyshchenko@epam.com> <CAGeoDV-sHCXECDOy2cmx79eRrtG9B9CkD+FM=PJv1Mk06BDnSg@mail.gmail.com>
In-Reply-To: <CAGeoDV-sHCXECDOy2cmx79eRrtG9B9CkD+FM=PJv1Mk06BDnSg@mail.gmail.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 15 Dec 2026 09:09:04 +0200
X-Gm-Features: Aa3M54qlr1CdDz6aDZOL1N1AnayDsnJHu8PsfJKlcSKplThSsXoOHy7klCCafyw
Message-ID: <CAGeoDV_uFKVGR9Vt-KzxbN4h=Ow1Pw5Q8BJUmhybRCLi2eRwEQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] arm/pci-designware: Return negative errno on ioremap failure
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d62444/1797318557-4C36A5FD-711CE233/0/0
X-purgate-type: clean
X-purgate-size: 820
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:30=E2=80=AFAM Mykola Kvach <xakep.amatop@gmail.c=
om> wrote:
>
> On Mon, Dec 14, 2026 at 11:27=E2=80=AFAM Oleksandr Tyshchenko
> <Oleksandr_Tyshchenko@epam.com> wrote:
> >
> > ERR_PTR(ENXIO) is not recognised by IS_ERR(), so callers treat the
> > failure as a valid bridge pointer. Return ERR_PTR(-ENXIO) instead.
> >
> > Fixes: d3d36bb494a6 ("xen/arm: add support for R-Car Gen4 PCI host cont=
roller")
> > Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
>
> Acked-by: Mykola Kvach <mykola_kvach@epam.com>

I used the wrong tag by mistake.

Could whoever commits this series please replace my Acked-by
with the following tag on all three patches?

Reviewed-by: Mykola Kvach <mykola_kvach@epam.com>

Sorry for the confusion.

Best regards,
Mykola

