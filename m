Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0239C606A685
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjL+UkAF
Received: from list by lists.xenproject.org with outflank-mailman.1530386.1713055 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Vg-0007nJ-Bm; Mon, 14 Dec 2026 17:06:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530386.1713055; Mon, 14 Dec 2026 17:06:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Vg-0007nC-93; Mon, 14 Dec 2026 17:06:48 +0000
Received: by outflank-mailman (input) for mailman id 1530386;
 Mon, 14 Dec 2026 17:06:47 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xd9Vf-0007n6-CD
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:06:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9Ve-007iCy-Hp
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:06:46 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b202216-2eae-0a2a0a5409dd-0a2a45049632-40
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:06:46 +0100
Received: from [209.85.208.172] (helo=mail-lj1-f172.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b202226-b57f-0a2a45040019-d155d0acf192-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:06:46 +0100
Received: by mail-lj1-f172.google.com with SMTP id
 38308e7fff4ca-3b03fc6c85aso22930231fa.3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:06:46 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797268006; cv=none;
        d=google.com; s=arc-20260327;
        b=CZRC0I7Uclt5N5U0YDWUp1RK7+wnBftRNdCbmwLLFwZwwoibD+FqOa5Ep7+70+f/U/
         pS8E6Wcz1/Yb1+7lMJ5Un7VUs1h8T9eGfYMuwrplullX9Wfp/Ov3GE2hhZeEOW0awai+
         5ygB6JR2S0tYMYDM1Xf88dVGP/wDJT1GqP4Kk3UAoWw4ykDtw5qO8PJP1LiXrxfLPHS+
         TKCBoexnKxQ/LJ/gCksAcn6nyU8W9n1xdKU+4SHsmKsKL5UJQlZ8j/BcJWlrDPKYDOmd
         nVF9N/unFBZ6JPgu1ctAKRHd+oVaVlMG10O9Vbg9Pvw8C1GcVsHxX6q/Jqzljcvy5TnY
         70AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T3ogIZsFk0MlSg+ksEJwvP9CUViLdXr9g3/ASDjnWas=;
        fh=ehYQvGVISBPaJ81d+4KOyzYlRMDrBfRe5sqPEGWdZUw=;
        b=DaesK1SPsgIssFA8mm78qYTSdRkf3LqMB17n7fXRhiBZa0EoQMdWnjnBwjKyJB6X6M
         N+jUNMaSdNMspuekNJqTDmCZMSXtGxddLOvSrl/HRb6BMYleEup41jkd1lDrWXjzgaWu
         Q/tZx/t+ZABEqv2Q4T2hfxq1VjL5Ti+aiguFJtY+Dm/hbzV+LDHnHoR3YkbPQn5j+UGk
         B1lwRmG2VNwIFotKaS0m5Wo+5VnIibErfi4+whkJ768hmSYZJF1537Nhku7lpl5HR/EB
         PkJdnOgRUMsBlDMeWjbvBG8U5I6hrQ/L5v12+bdC1y3TwlMRpcucO8i6lYMwZKZ4/S1f
         OHtw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268006; x=1797872806; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T3ogIZsFk0MlSg+ksEJwvP9CUViLdXr9g3/ASDjnWas=;
        b=hjL+UkAF8cjrVEUIpyAuxCaQqK5TjhbfM5X6REEK7Q3Ipj0GF8wETH20+A6Wro2J4s
         27q5EXQqFxdc9DdfPV6X3aImvBz61E0xMCF7EiTj1pq47CrwR95z/E7n9JANKJp6+Qkn
         tutTkYuXmUGWy1TxiQPxPVAN3tdCkWI8/AGVbZF9ISKf3TTNDr1HT2EPtJ7ME3zE3Hb8
         nvCj7fuq3X8jUwIqjs1MNlmGed2Uk6Tx5Ye7DGG8/8yf1SwX4K5DGy3W40jsQ43kP3fV
         a+rwQhx6MlLEG4E7GvoZkdlsGxPapZ4qZyI6R93AW1/y0InMJ0B4st9g9QUiOvKIomGb
         QJLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268006; x=1797872806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T3ogIZsFk0MlSg+ksEJwvP9CUViLdXr9g3/ASDjnWas=;
        b=S6nZ5PFfApQQYT6kAOGScqnojPWOPc9qzToC5swEahuPF+Ihd5/AKF6SPbkAPEd5Su
         r20YXAxuRxAJcSF1qZh80dVLVPsuSPs1SCxMg3G+UA6ILZu3unklfdrQDa76ItRqMtve
         R/godi+aG/fklGjIJD+bKdAydwWlHslUtJCrq1X60RIzVtw6YsoZhyRw/aqd9n1W77Nr
         4OKjmkud9W+7gz7ocLxXObGeHfYWUcZyP0dfzG7+EqbHENt213fCYdDctxR64abLKg32
         KyCoXIZyyjfLzTjoD3KJQMKVxLiEPcyCHzU/LKXbmLOjC98WulrjTG/q+uWp/pCV3Wsm
         ZSlQ==
X-Forwarded-Encrypted: i=1; AL+hErG8Mr1h44mH85pDaI6EcWAUfBKowtoZ8ZzJ2RY8vBsrNeyCt/YI8je3k1KYbKWqEoT6ZTaMFQK2aD8=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFGr62xugYEgC6Wn9XSCbRmzRQb0CQ9i0HdxIMunooevI4+IXIS
	YcqsKsIS2FZX4tHCbaSq8aAzfHShltD6d9zaM6Gz8lRyHI+zdZHwkx4rC0/yCuT1ExtRjr2kAvs
	ALNu9Bed7pa9JroIJegsurfhGB4Qs3/g=
X-Gm-Gg: AZFdTZf/WeTvEcPYXcbf9aywqTZJQobm9kZgJ1bS6yFP+PY8sveVNiriQJEj+4THg1L
	tORpUcXwCcrict9OS++ciMi8Wr8nOXkv4fbQ3r58xVsieqv/CSmyb/EnT3UWnBXYfOHT6nCwIM4
	dgpCAeflmdwUFfU6CQS5JfW2J2XBEktsxONoYD496epnrlbSH2KMAnn+2Z+A5s3g9Oq5vP7QxJF
	muazDRfJ+ZQAYtD/qd2V1VJdN0ZrpKdjTZFB7P+5xiREDsamnAuYh1l4liTxFiS+mZ+2NQ3YtX5
	o5V/PrUF5dzr32k7V7ATjdBLXVZ6yxoqcoL4/oPZ+W+HMLOvdkrOCHd+9rv6oFMunAQPAoqfGts
	Y1J8nyGxajtvdk3FJDKZB2fwSaup+KtasklHMTqNggUS4M2VCXoQi08TPvUk=
X-Received: by 2002:a05:651c:b24:b0:3b0:2810:8c4e with SMTP id
 38308e7fff4ca-3b4c294e0ddmr16671051fa.19.1797268005540; Mon, 14 Dec 2026
 09:06:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210191952.382937-1-mykola_kvach@epam.com> <532e0f2e-b3d6-4525-b08f-bb8e144c9f95@xen.org>
In-Reply-To: <532e0f2e-b3d6-4525-b08f-bb8e144c9f95@xen.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 19:06:33 +0200
X-Gm-Features: Aa3M54rp-R_v5EULsfezrqExzo_HOXNEjm04SBlOJKRUT8AqzK0c4MZBAhB7dhA
Message-ID: <CAGeoDV-h0d5jLmb=ARyQJyrUn70m=kOjqfhiYV=6mfDoM-169Q@mail.gmail.com>
Subject: Re: [PATCH] xen/arm: vITS: process queued commands when enabling the ITS
To: Julien Grall <julien@xen.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	"michal.orzel | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ebf023/1797268006-585C7B50-AECC5A33/0/0
X-purgate-type: clean
X-purgate-size: 3033
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julien,

On Fri, Dec 11, 2026 at 5:27=E2=80=AFAM Julien Grall <julien@xen.org> wrote=
:
>
> Hi Mykola,
>
> On 10/12/2026 11:20, Mykola Kvach wrote:
> > Software may program CWRITER while the ITS is disabled. Under Arm IHI
> > 0069H.b section 12.19.4, setting GITS_CTLR.Enabled to 1 means "the
> > command queue is processed". Previously, two issues broke this flow:
> >
> > - GITS_CTLR reads only set Quiescent when CWRITER =3D=3D CREADR. With q=
ueued
> >    commands in a disabled ITS, Quiescent stayed 0 indefinitely, even
> >    though section 12.19.4 requires Quiescent =3D=3D 1 before changing E=
nabled
> >    from 0 to 1.
>
> Reading the specification, it is not clear to me that the ITS should be
> considered quiescent when there are still commands in flight. Also,

I agree that outstanding operations must complete first. In my test,
I posted both commands *after* the ITS had reported Quiescent =3D=3D 1.

Using a small AArch64 Dom0 on QEMU virt, I disabled the ITS with an
empty queue, verified Enabled =3D=3D 0 and Quiescent =3D=3D 1, then queued
MAPC and SYNC and wrote 0x40 to CWRITER. CREADR was still zero.

On unpatched Xen, Quiescent stayed clear for the entire 100 ms poll.
I stopped there in that run because enabling the ITS with Quiescent
clear is UNPREDICTABLE.

With just the CTLR read change, Quiescent read as 1. I enabled the ITS,
but CREADR stayed at zero for 100 ms. Rewriting 0x40 to CWRITER advanced
CREADR to 0x40. With both changes, CREADR reached 0x40 on enable alone.

My reading of sections 5.6.2 and 12.19.4 is that quiescence requires
outstanding operations to complete and mapping data to be consistent
with memory. Xen serializes command processing and disable with
vcmd_lock. Neither command could have started while the ITS was
disabled, so I would expect Quiescent to remain set in this case.

> looking at the vGIC in Linux they don't seem to check for enable.

I see the same in KVM's vgic_mmio_read_its_ctlr(). It checks pointer
equality regardless of Enabled, so I'd expect the same polling
behaviour in KVM.

On the write side, KVM already handles the case addressed by the
second hunk of this patch. Commit
a5e1e6ca94a8 ("KVM: arm/arm64: VGIC: Fix command handling while ITS
being disabled")
explicitly accounts for CWRITER advancing while the ITS is disabled
and the need to process those commands when it is enabled.

In particular, vgic_mmio_write_its_ctlr() calls
vgic_its_process_commands(), which checks its->enabled before
processing the command queue.

>
> Can you provide some details on how you discovered the problem you are
> trying to fix?

I spotted this while reviewing Xen's vITS code against Arm IHI 0069H.b.
The CWRITER handler was the only caller of vgic_its_handle_cmds(), and
it only called it when the ITS was enabled.

I haven't seen a Linux resume failure. Linux's its_restore_enable()
writes zero to CWRITER after restoring CBASER and before restoring CTLR.

Best regards,
Mykola

