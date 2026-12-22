Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B84606A683
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KG56r12o
Received: from list by lists.xenproject.org with outflank-mailman.1545631.1720651 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9Ii-000414-V9; Tue, 22 Dec 2026 23:29:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545631.1720651; Tue, 22 Dec 2026 23:29:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg9Ii-00040x-Rl; Tue, 22 Dec 2026 23:29:48 +0000
Received: by outflank-mailman (input) for mailman id 1545631;
 Tue, 22 Dec 2026 23:29:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xg9Ih-00040k-GH
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:29:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg9If-008yrY-BI
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 00:29:45 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2b07ba-8faa-0a2a0a5109dd-0a2a450ac8de-44
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:29:45 +0100
Received: from [209.85.167.47] (helo=mail-lf1-f47.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b2b07e9-f2d2-0a2a450a0019-d155a72fd9a6-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 00:29:45 +0100
Received: by mail-lf1-f47.google.com with SMTP id
 2adb3069b0e04-5c5aa85545eso814374e87.3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:29:45 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797982184; cv=none;
        d=google.com; s=arc-20260327;
        b=kDKSmuXo/wlVV4f5jBa/YTTU+cuXurz919uYjHBMQmMGL58OJfl1AzS4MhxdBMDYpH
         sgXB/i4xmrFoTW/i/FbN2611pI453Z6lsNCC1iko3WicMfgxrFkEY7A3wyxvFAW5KhYU
         pFRjDnRO8JLdFcyk3ufZmMSFygwGWFp/THRM+YYW/pVbkL1gynNUSIU9A3m2+WKHfyzI
         Hf8TnoONv4CA0mxfouh2Oq7kk9Nv4DiOLsRJxSvWpqjFqJVLPk04dmTskB//ZXSs/LCF
         h5RqccCQsDrPDDd5xiyZB6Mia68BSeIHfZ4R6EnKtbD47jm8TCYZqDFDL4o3mYQofCeD
         YJQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3DfgSqYCeAV7G6MVf8Sk2gpHQ53mEwLtINxGzNZESgU=;
        fh=qU6cbj89PZGzCb5E/rRg4iDAlFmhOmOxPXjm+JK9ajg=;
        b=kMN7UWvmfx5eq2dL+gTDzYQQEGjt/fj6Ao3W91kY6XxKUgf3Zm9EB8aNSjDorkBFsM
         WpAFY6rxjbnJLG5g/G9l+qX0my7bbt5DyulyoBmdFp55bYVpA3UM+g54XhkaLpauLL8p
         7gMcZyUn0QGU6gEdGJBrY0PYmnzro4p321f1e9b6/oYHQ22X/Fw1XFZomFkw89V5dD0c
         fzX++io0uRlXYppO6TPj/q74oIy4eNblURY9P3l5eEfATTUW0CvLjXUJbshXIVSP18IN
         3Cua28u7JtJrz7QCmwvuASl0ZOouEjZnJN+86xEhK3hNAVGg/we3JYprTo6bM1rg0USE
         YsLA==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797982184; x=1798586984; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3DfgSqYCeAV7G6MVf8Sk2gpHQ53mEwLtINxGzNZESgU=;
        b=KG56r12oY1SGtq/9i2J4XuuIAgo1E2cxSjnWw4enmfHY1uW9DFWuMAOKFs3x9kTnrH
         E59Qx+VgAIHYwRFBFeELiVJfPrPZXkQRYcbcycAdFPZR7HtsHQHq8HLZWMSqKijYzVF6
         9Cy7KX30n3Bj5OXW0VmIpB94DBseUQSj35rwferFiZ2eN23YeZ2Q5M+yj37Uyb3242ys
         fRIoxwEbm9F3sOUtG8X8wKzVy6gXNo3xTbiHH6lwL+AeyaOxIHjnDAbjhWL8ZCY6RpGb
         6bf6/5aZzAhFwwJ0aE4OZqFHHhMfKkw3puJB/NDsvz2OyjWI+ZM1llRfiQaxPYLunp30
         9vVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797982184; x=1798586984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3DfgSqYCeAV7G6MVf8Sk2gpHQ53mEwLtINxGzNZESgU=;
        b=j1MLqaXijLFM8jswvmAUCbQw/hlKcaka9s3GhltDplA1TtXQ4J1/uNCvqJSxAV7+iZ
         OYgxQbVO3NDEL5effpX1da+zqGdPiHw/PSUybkLim7oGTLwnsP4mZaLTjeSIH79F7w0H
         yEk2HbLMTfI/JxXuxCzlEQeyOY0IUsPa4A4jiaGEUIA3Ytg56ss5ldG735JyOd2RCT+o
         beh5YFlGskRM6An8ZH6OhvHHTuLyNaRQg5G0ViUeGofjsdCPx33HOy10wRvnkrovRjLO
         kY5raAZlqx/wiHzHLy9vUTzSi+4tecM+IKsWPQcP2DjtZKVV7FQxAc3YPi7Ig+/xoQg9
         fM3A==
X-Forwarded-Encrypted: i=1; AL+hErFWUyXT5MjJVqfi0biwBYxtCCb2ajS59B0nYFnH+aQtyWw5ZqxNa0s0+ZDvFDtG1jAhJ4rnZ8uNEdM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGQwA9YAVw0/mBLB/eSxTG/RM8XvNFlzbpjqKKa9DPy+1kJj0sQ
	qqu+OaB3LiLZMTUSYkquv7Gvm554qyKuwTpvnG4mVOU0qSacnEcSvRjxSxkwqQFLu+2Z11n+3vX
	s6Nhre+RgTP+/faSDWJg0H6nrRpzg3Jo=
X-Gm-Gg: AZFdTZePvs/BdWYO6I0vzpmFBQGc+BUpBRvfTMlteqUwTqYhBrxwTGbuhq6u0HzCMNo
	lwnjvOFyjxC3h1CrV3Cg5o62zRnJG3DD8ZUbj/b5IufdMlI0htUHMoQuq905kVGu5JjrhMDdpC5
	W4Mqvm1G/0o2GDiCU22WGhxxaI5hodA0TMj2LMQIicGtbTNCs94aUwFyYVBQPRhrJjFtI06/TAq
	Xqy5qg0ijQZQA+vjeuqOvTJxQAt3iJ0KO9lmNYWXKpe0AY1o4idgNCPrzZs0SAdnfGUVJvubxoI
	yKmvxl86dh4Hs1lqhUXDTgAT0lfHOCgdNp4F50neRFYsI2T+4prullaUNbG2ytJ/iRXf/XnAcbQ
	KZoNyMlenFtBvDi+tbxxvxvsNblj61go9EmpdAdE+4uPxJBnW6YYZ3KHXWA0798/hfyU5jhrvGk
	IotN3xNnvP9PDRuCAIKmA=
X-Received: by 2002:a05:6512:32c6:b0:5c3:384d:e2c4 with SMTP id
 2adb3069b0e04-5c5a3d2cd1fmr996948e87.61.1797982184389; Tue, 22 Dec 2026
 15:29:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221124603.131497-1-mykola_kvach@epam.com>
 <20261221124603.131497-3-mykola_kvach@epam.com> <DNQPV6GZLQ4V.2XMG40JV0HER6@gmail.com>
In-Reply-To: <DNQPV6GZLQ4V.2XMG40JV0HER6@gmail.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Wed, 23 Dec 2026 01:29:33 +0200
X-Gm-Features: Aa3M54qdXc8JyGdZwZKTuNBzTKLVCYyCT0etJyVzGFHER-UcNIwX0O0EVqxVq90
Message-ID: <CAGeoDV_9Rn7S8utJ-Vo6opOek5vhou7S=REkEEHZM8nPVT3+9A@mail.gmail.com>
Subject: Re: [PATCH 2/3] xen/arm: gic: protect desc->affinity with GIC lock in irq_set_affinity()
To: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-4011c0/1797982185-5A1DDCFC-C987761C/0/0
X-purgate-type: clean
X-purgate-size: 2023
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gabriel,

On Mon, Dec 21, 2026 at 11:09=E2=80=AFPM Gabriel Quint=C3=A1ns Souto
<gabi.qs.mail@gmail.com> wrote:
>
> Hi Mykola,
>
> On Mon Dec 21, 2026 at 1:46 PM CET, Mykola Kvach wrote:
> [...]
> > diff --git a/xen/arch/arm/gic-vgic.c b/xen/arch/arm/gic-vgic.c
> > index 86cc02d787..e6af287a63 100644
> > --- a/xen/arch/arm/gic-vgic.c
> > +++ b/xen/arch/arm/gic-vgic.c
> > @@ -232,9 +232,7 @@ static void gic_update_one_lr(struct vcpu *v, int i=
)
> >              if ( test_bit(GIC_IRQ_GUEST_MIGRATING, &p->status) )
> >              {
> >                  struct vcpu *v_target =3D vgic_get_target_vcpu(v, irq)=
;
> > -                spin_lock(&p->desc->lock);
> >                  irq_set_affinity(p->desc, cpumask_of(v_target->process=
or));
> > -                spin_unlock(&p->desc->lock);
> >                  clear_bit(GIC_IRQ_GUEST_MIGRATING, &p->status);
> >              }
> >          }
>
> The locking changes look sensible to me. However, I have a question
> regarding the deferred migration path.
>
> When the interrupt is still in an LR, vgic_migrate_irq() sets
> GIC_IRQ_GUEST_MIGRATING and releases old->arch.vgic.lock before the
> caller updates rank->vcpu[offset].
>
> Could gic_update_one_lr() run in between, observe the old target vCPU,
> program the physical affinity accordingly and clear
> GIC_IRQ_GUEST_MIGRATING before the new target is published? If so,
> subsequent interrupts would still be delivered to the new vCPU, as
> vgic_inject_irq() reads the updated rank->vcpu, but the physical
> affinity would keep pointing to the old pCPU until something else
> updates it.
>
> AFAICT, the GIC lock serializes the affinity updates, but does not
> prevent this interleaving.
>
> Am I missing some synchronization here? This appears to be
> pre-existing, so it can be addressed separately.

Thanks for pointing this out.

I checked the code again and agree that this race is possible
both before and after the patch.

Best regards,
Mykola

