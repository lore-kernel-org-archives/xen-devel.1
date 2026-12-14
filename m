Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C2A606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByEhjWGh
Received: from list by lists.xenproject.org with outflank-mailman.1530855.1713442 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdDUt-0002yh-43; Mon, 14 Dec 2026 21:22:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530855.1713442; Mon, 14 Dec 2026 21:22:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdDUt-0002ya-1K; Mon, 14 Dec 2026 21:22:15 +0000
Received: by outflank-mailman (input) for mailman id 1530855;
 Mon, 14 Dec 2026 21:22:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdDUr-0002yO-Lp
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:22:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdDUq-00GN0L-OD
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 22:22:12 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b205e02-e002-0a2a0a5209dd-0a2a45059288-2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:22:12 +0100
Received: from [209.85.167.41] (helo=mail-lf1-f41.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b205e04-4cb1-0a2a45050019-d155a729ed68-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 22:22:12 +0100
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-5be53e5fce1so5470041e87.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:22:12 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797283332; cv=none;
        d=google.com; s=arc-20260327;
        b=QP38iGOoJZ2luvE5nyKy49k6b6Dw26BCNnxOxGJr3dfb1U3ZT0Rzdouu5bWRGQT7FI
         /JXcbCKeawdQ65UXjuGePU/SBQibEkBLn9aKHnndNfv5Z7V2bOoHKmkfGT5/bzCIv3ee
         TIdR2AVuL3pHpyFx1CBeY7EVSpQaHGswgrF068pHMwYhOgX/0mb1HFwtLyEFNGHiT0jD
         Rlyr0lLqIB7l9NhQdiQPwKJY8vGWYpfLuWYl9akKg6B7xCLHK7WL7diZ1x/ixsEFsUDl
         /ZrLTVutb8YyYFPmIz/dzufhVwQem9/dEmqylBwnU5krOCorwcgWlr/Og7MrJISlFmiW
         1ZnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MHIFj+tt2HNOYgDct/yEOKIXvMcZMfcrScTx4svFwA4=;
        fh=9VS3RHuWJ/fxXPDmuNJUtLa6gnMX0m8QyXFe8IPVreI=;
        b=rs6d+R5j0IikZrCyZpvzaYBlgqDN9Q1nNPjbjsUXGMK02ygSH2dI+hQbtCN1Up6J0j
         OYVveC4tW65Nc3gTgcwPPeOCEyNTFRWwxLQcbjHnKvDz0rMh8Cz0PPchDIkI+YewmjXx
         eExntIPtHvTQml7Wy47kiUibam0eXblg3Bg97jJj3gB7e1T8n9d4RaTnwtjsHf+Yxq7c
         F3wBO7lhq8ku7aDRRUwk0dh1/i+B3200U1iJlwFjlvxgkCNq0kSeBAEvr2PPSpNdzCfW
         sH8YKDSvfspv4FTWzG+mcpoBx3O+nzu6Lc1DAeQQZID3QshPY7YPhSLMzyReAnXS7xJg
         Ldtw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283332; x=1797888132; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MHIFj+tt2HNOYgDct/yEOKIXvMcZMfcrScTx4svFwA4=;
        b=ByEhjWGh9n6tRJCKWg+ljh9WbP41Ck+mK0XeY7dxr4OLHPwT1Sj4f7MoMp7CDR9FyC
         bEurrbaq6FkNz4tf9VScjNBkUaeUu66VX5ya3sMdc/mG6V/kswDSUUdJuB6xVLUug0b7
         OSTW6T2TSrh/5icAxYZSQjMY4jt06T6Raz7D8QUneKuf1Xs9J3yKF4vk9cDlxhZNjk+8
         UxeUDV4QqhcmX46HsF8cVn/94GljBAMD8ReVSl5eirYXFHUWMoXNAj0U4SLCfi5K69oq
         Qwi8zs5R7ZbFNGRoLSrdW3XyQPvvHSM5HLCIVfumb3prNkYrfpSw61xszvxQ8vX+auW3
         Vvbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283332; x=1797888132;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHIFj+tt2HNOYgDct/yEOKIXvMcZMfcrScTx4svFwA4=;
        b=LBQ329eBdynonfy50Wg7BL/xx9ZUalJBwGMFhxY6KeifWHOuhW7jSJNcPqloDmbaT/
         PjUaS4Ie5hAf1Q0H1L5+QtBG/lrbzbI+BIeO8uAXrBsz5EUck4BWN+069OW2bytfg8PI
         Sn/l511LJaTHwlMi+xfSjvAy4Y/KeE+bwYmmG2Ze4IeHE8PFJphP4DWKM7kiPpzyOXDx
         VR0Is7o9NrcfCHTQBhYy4ECLSmuSHrdHzcYtWdmfPYKidIDDVjT3/58IFTzyiSkceUua
         Yv/D2lz8wj7vNyLnJPkAhYMTUPvyZ3IIHkV06cOCUW8EjbYmPqSPh5CFerIsBoWp14XQ
         cMMw==
X-Forwarded-Encrypted: i=1; AL+hErEhV6bsNrrcmv/x1ogg1fDv4HNP31RCu7mjaqqsKToAJWMJW2EkMN0JdofN5Z/eBgh3ye9Js4w1k3U=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEmFgp6tS5uPUdreEZnIbcfMGkL5Trf4ZnHmu127nH6Yoq0u9gP
	I9Dn+jEgN7SoA7BxOol5dxd/V1p6px4f1t09gjEojgbQFq2eErLQbJCC60kAEXLbmZOWZD0CBDL
	p6Py/En5LFzSM3ReYGRWQGwg4nvrMbdY=
X-Gm-Gg: AZFdTZcV8iUs4mU7ECbtDP/GFviTX+JasfUGlO9wfDKvgqxtqgAPy3oFoKu4IM0SPWO
	N6Y4jG9VKfcKe5G6ZOR/bWEjNogLei8QqnEuly4igKP9hwOgg1akBoH9K1egKxaBAQvsmfFKD8g
	+7XGZom5Vcr1PXMreFLwrx43sG4OtbStoGww4MjB3t8S+KIlk0QHairtJzgJ0LbHbSI1yTwlR9u
	a1J4X1E7TPSWgr5pUSSenftr8s1lr94TddifeHoIY23ybCX2ilZdkpILi32ZwP9c2Mhu6BOadwi
	tdVXMBZzwbQ2LquRazyybCrIdtportj4RGj79dPhp8QNwB6GuOYOlPzU2XcDfNEFnEfzaCi7YTZ
	vkV2D/LGTB13x4tnrA2gnj/NKueSUxLS1jL5s2w0=
X-Received: by 2002:a05:6512:6ca:b0:5c1:4fd3:bfb4 with SMTP id
 2adb3069b0e04-5c518980c19mr1886125e87.62.1797283331832; Mon, 14 Dec 2026
 13:22:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210175329.241496-1-mykola_kvach@epam.com>
 <20261210175329.241496-2-mykola_kvach@epam.com> <45d4f646-85b4-47e2-bc1a-2751fef115bd@xen.org>
In-Reply-To: <45d4f646-85b4-47e2-bc1a-2751fef115bd@xen.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 23:22:00 +0200
X-Gm-Features: Aa3M54pqLVfvbr-WQHyyMtscGCnyHuTLp1O_7XaVxTLeJZK3xaQqsalEUQtOMW8
Message-ID: <CAGeoDV_m3E8402e-HX9qLynESyFB+L8+H4wfUMrDLs9QiC6gsw@mail.gmail.com>
Subject: Re: [PATCH 1/2] xen/arm: vITS: ignore supported writes to the whole GITS_TYPER
To: Julien Grall <julien@xen.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	"michal.orzel | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1797283332-F68B62A1-FD3AABD5/0/0
X-purgate-type: clean
X-purgate-size: 985
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On Fri, Dec 11, 2026 at 5:27=E2=80=AFAM Julien Grall <julien@xen.org> wrote=
:
>
> Hi Mykola,
>
> On 10/12/2026 09:53, Mykola Kvach wrote:
> > GITS_TYPER is a 64-bit read-only register. The read handler covers both
> > halves, but writes use the 32-bit register decoder and width check.
> > Consequently a word write to the upper half and a full-width write can
> > raise a guest data abort instead of being ignored.
>
> To confirm, this is simply hardening, correct? No sane guest should try
> to write into GITS_TYPER.

Yes, that's correct.

>
> >
> > Use the existing 64-bit write-ignore handler, matching the access sizes
> > accepted for reads and specified by Arm IHI 0069H.b section 12.1.3.
> >
> > Fixes: 4aa2e424061a ("ARM: vITS: add command handling stub and MMIO emu=
lation")
> > Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
>
> Reviewed-by: Julien Grall <jgrall@amazon.com>

Thanks for the review!

Best regards,
Mykola

