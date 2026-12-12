Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E65B606A336
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 08:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dt4rLosJ
Received: from list by lists.xenproject.org with outflank-mailman.1526141.1711662 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcImN-0003Z3-LC; Sat, 12 Dec 2026 08:48:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1526141.1711662; Sat, 12 Dec 2026 08:48:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcImN-0003Yw-IH; Sat, 12 Dec 2026 08:48:31 +0000
Received: by outflank-mailman (input) for mailman id 1526141;
 Sat, 12 Dec 2026 08:48:29 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <pbonzini@redhat.com>) id 1xcImL-0003Ym-FB
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 08:48:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcImK-000p1S-9l
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 09:48:28 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1d0a4d-bab6-0a2a0a5309dd-0a2a4501be24-12
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 09:48:27 +0100
Received: from [170.10.133.124] (helo=us-smtp-delivery-124.mimecast.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <pbonzini@redhat.com>)
 id 6b1d0a5a-5bcc-0a2a45010019-aa0a857c507f-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 09:48:27 +0100
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-646-eebcryBHPYmp0PR9GT9YiQ-1; Sat, 12 Dec 2026 08:48:24 +0000
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-ce138f05715so2006617a12.0
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 00:48:24 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mimecast20190719 header.d=redhat.com header.i="@redhat.com" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797065306;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
	b=Dt4rLosJMfDAYk9qrwo95NFfBrF4fjQYPhQTY99YDc6i1sb7MwfqGsKQLa/mpetoST4Jzz
	cJcjcCmN28JB0D2jbF/mGrBqb5/gmJIbc/rKV88WHR7W/hC3cD+EaGx7uZuk/yQATvi1us
	Owq1VbZvDkE9wylzJOXKq8LfmIp8V9w=
X-MC-Rep: binary re single
X-MC-Unique: eebcryBHPYmp0PR9GT9YiQ-1
X-Mimecast-MFC-AGG-ID: eebcryBHPYmp0PR9GT9YiQ_1797065304
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065304; x=1797670104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIuLqcmgUEZR3b5AjZKfGpu6Da5e8MP639TYsAGq7cg=;
        b=PDpPLRYC4M8veY8Q73ZwCma9ov1ludLMNamRIsL+aGfwEi5M85YRs4pM6ZmEfzsr+C
         iqLM9e2uz8fXNVAuRmshuqn9/QXyqVpF+T0mB7ByImH1qD3RyNRgR4E44XPPXqRR/I5m
         v4Czc/Lz05dI977Uc9L6qpauTmftVQcHzYzzGc0CjCdiVwbvRsIRHYwj4YiTBuyHjbm7
         Us58HGA/mlrp7R8DxvkLzV8Kle/PtUsL28nPDw1aPE2bzopyEVO6/jE6RPk1Gd9fqLv5
         6TgFflZ4/hb4ft7DdzRaGkKAGr0B7onAScRdQqS05FV542w6EEgCFIQ8dBuvcycolNMZ
         3EwA==
X-Forwarded-Encrypted: i=1; AL+hErEJ8qbyw+jghpEMPfpYgPZXdms+nSrBLFmOQNHlOToF6ZS8Bbe87VkAIt6NdGPmnKyglYeKcgL4+iI=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+EzVExLj65IpUKuONOGEEBGdP+W8BOmrd4fMSQATSsFVgFDeBQ
	4ahxByCQXX45iOmYZ30HRir3GvVZVDT0zXnc1sPVyzSLnbI1SvmUZAiFxRje9mh0ShDEVQ1v3eH
	/gQHcvBZj6A6ChoFJ5mvUDtGblv4gopwWb3AAfs151WVVjSvIJ6wFfomfWZDyG+RPd08fHqzLNh
	t4zTq/vEefn1rw9+t2U6PA8FnEJneLr8JQs60QIgpFNfY=
X-Gm-Gg: AZFdTZfkI2HT77tGNioJtHm4u8cByzuElpP9McuFgfQzFMh14mc/CchZJ4/CDLZwEFb
	y02SxBS5HPJC4b6j8OBnXPQgQNPAmbyjG4isTAHPxzJ/oSd7Xliwr4cfoCndgf7l/VU/1C96XlQ
	HXpLnFVRA9qViZLWg4xCUSjkXCEg8hwB7Ych3fniAewUALkXlaDPgOjdyR2QkhVpEtUkj3Sn1vb
	65cbTZPAIOJOpBQ8dfrR3Id+x8+YbZyq19fV89Kr9z0d7Bwpn2tmIvO9pneCC6lqV6Uy5/IK3O7
	AH8EcuDNsz8QMyDMYDao
X-Received: by 2002:a05:6a21:9190:b0:41c:74f1:1462 with SMTP id adf61e73a8af0-422f4568144mr882909637.46.1797065303775;
        Sat, 12 Dec 2026 00:48:23 -0800 (PST)
X-Received: by 2002:a05:6a21:9190:b0:41c:74f1:1462 with SMTP id
 adf61e73a8af0-422f4568144mr882876637.46.1797065303328; Sat, 12 Dec 2026
 00:48:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261211233048.1287415-1-pbonzini@redhat.com>
 <6f4253da34393cc185c3a56eccb11580b8351b8c.camel@infradead.org>
In-Reply-To: <6f4253da34393cc185c3a56eccb11580b8351b8c.camel@infradead.org>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Sat, 12 Dec 2026 09:48:10 +0100
X-Gm-Features: Aa3M54rbXNu6wLwbYSWXSyZWEQTQ2qfJH5lZnNH4FrMUYvu3mqKIrAHUc79IQ-I
Message-ID: <CABgObfb=cFqWzf4=k7SNJJ0tg_b9S-UZdYPUNm+kS0V55_ua4Q@mail.gmail.com>
Subject: Re: [PATCH v13 00/26] KVM: x86: Cleaning up the KVM clock mess, part 2
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	xen-devel@lists.xenproject.org, x86@kernel.org, 
	Sean Christopherson <seanjc@google.com>, Paul Durrant <paul@xen.org>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Juergen Gross <jgross@suse.com>, Boris Ostrovsky <boris.ostrovsky@oracle.com>, 
	Jonathan Cameron <jic23@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Joey Gouly <joey.gouly@arm.com>, Jack Allister <jalliste@amazon.com>, 
	Dongli Zhang <dongli.zhang@oracle.com>, joe.jin@oracle.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: K20tuQD43crVEJdejy06mh5mIzTLwk0nrN2veVhlN_0_1797065304
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d62444/1797065307-BE4D75FD-C9A75536/35/111497
X-purgate-type: clean
X-purgate-size: 4327
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 2:11=E2=80=AFAM David Woodhouse <dwmw2@infradead.or=
g> wrote:
> > Tell a friend of your friend (translation: a model from a different ven=
dor)
> > to go through them with a fine-toothed comb, and make sure that they ar=
e useful
> > and grammatical.  And if it really wants em dashes they must be old sch=
ool
> > TeX "---", not Unicode crap that doesn't even look like an em dash.
>
> I think those were mostly me. I've been typing proper emdashes with my
> own meat fingers since the 1990s, and most of this series is from
> before we had friends to do the typing for us. Whether it looks like an
> emdash when your software renders it is your business; it certainly
> *is* one.

 I am absolutely not against Unicode in general, but '=E2=80=94' in monospa=
ce
font looks more like an en-dash, which is why it is often styled with
spaces on the side for material destined to terminals. That looks
weird=E2=80=94the convention is to leave no spaces on the side).

Oh wait. I just learnt that in the UK it's common to use spaced *en*
dashes, sometimes with a thinner space on the side. The origin lies in
narrow newspaper columns but it is used everywhere. Maybe that is it,
as the dash would look right to you in monospace font as well.

Either way, I'll be more constructive and reply to individual patches.

Paolo

On Sat, Dec 12, 2026 at 2:11=E2=80=AFAM David Woodhouse <dwmw2@infradead.or=
g> wrote:
>
> On Sat, 2026-12-12 at 00:30 +0100, Paolo Bonzini wrote:
> > On Wed, 11 Nov 2026 10:08:56 -0800, David Woodhouse wrote:
> > > From: David Woodhouse <dwmw@amazon.co.uk>
> > >
> > > This is the second half of the KVM clock series which has been churni=
ng
> > > since about 2024. The first half=C2=B9 is upstream as of 7.4-rc1 (yay=
!).  This is
> > > the remainder =E2=80=94 the masterclock overhaul, and new API for fix=
ing migration.
> > >
> > > Sashiko is helping by finding lots of things which have been fairly h=
osed
> > > in kvmclock since its inception, as well as things I've managed to sc=
rew
> > > up for myself along the way.
> > >
> > > As of v12, a guest can no longer force the KVM clock out of masterclo=
ck
> > > mode at all. Even the old SYSTEM_TIME MSR (and that SUSE kernel from =
2006)
> > > is satisfied by updating the master clock when the MSR is rewritten.
> > >
> > > Tree: https://git.infradead.org/users/dwmw2/linux.git/shortlog/refs/h=
eads/kvmclock13
> > >
> > > v13 follows one more on-list sashiko round, a second 0day report=E2=
=81=B4, and
> > > eleven rounds of review-and-fixup with sashiko locally. Two
> > > pre-existing bugs the review flushed out are split out as standalone
> > > fixes with Fixes: tags (new patches 7 and 9), so the series is now 26
> > > patches. In detail:
> >
> > I would say Reviewed-by, but honestly the amount of asinine comments in
> > the code is preventing me from doing that.
> >
> > Tell a friend of your friend (translation: a model from a different ven=
dor)
> > to go through them with a fine-toothed comb, and make sure that they ar=
e useful
> > and grammatical.  And if it really wants em dashes they must be old sch=
ool
> > TeX "---", not Unicode crap that doesn't even look like an em dash.
>
> I think those were mostly me. I've been typing proper emdashes with my
> own meat fingers since the 1990s, and most of this series is from
> before we had friends to do the typing for us. Whether it looks like an
> emdash when your software renders it is your business; it certainly
> *is* one.
>
> As for '---', we don't use trigraphs in C any more, and I don't see why
> we should use '---' or '(C)' either when we have perfectly serviceable
> '=C2=A9' and '=E2=80=94' right there easily accessible on the keyboard =
=E2=98=BA.
>
> But sure, I'll do another pass. You'll pry my emdashes out of my cold
> dead (meat) fingers though.
>
> > This is what I have:
>
> I pointed it at years of my commit comments and mailing list messages,
> and a handful of other documents I've written, and told it to build a
> 'dwmw2-voice' skill. It kind of helps, and I'll see if your additions
> make it do a better job. But again, I don't really think it wrote most
> of these. I've been writing like AI since before AI existed :)


