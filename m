Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1806C606A333
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3Z/3L0N
Received: from list by lists.xenproject.org with outflank-mailman.1517141.1705905 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaW8F-0004Qj-Rc; Mon, 07 Dec 2026 10:39:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517141.1705905; Mon, 07 Dec 2026 10:39:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaW8F-0004Qc-O8; Mon, 07 Dec 2026 10:39:43 +0000
Received: by outflank-mailman (input) for mailman id 1517141;
 Mon, 07 Dec 2026 10:39:41 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <frediano.ziglio@gmail.com>) id 1xaW8D-0004PR-Pr
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:39:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaW8D-008Wc1-6c
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:39:41 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <frediano.ziglio@gmail.com>)
 id 6b168ce2-2eae-0a2a0a5409dd-0a2a450b8856-26
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:39:41 +0100
Received: from [209.85.218.45] (helo=mail-ej1-f45.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <frediano.ziglio@gmail.com>)
 id 6b168ced-b7e8-0a2a450b0019-d155da2dc0c7-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:39:41 +0100
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c5272b99fabso227426766b.2
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 02:39:41 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796639981; cv=none;
        d=google.com; s=arc-20260327;
        b=hlzWXjLucs8ZbxMKDAO9i36Lbf8QiqYdsJr99OzrjyWv3l20rTcH/X9RfVkVwg6Tzd
         7UZsFaC0L7LC/pmyj3zrcNV2y4WaoVhCDgEErWhyK2NPqXO6B+LKBuRBoPd1niA2fjfV
         eLKDYeWKvq9R/3V+FFyfgm8yf0D5MdqqZHy6WpMugvl5R6iPCkbUGA9RjCzfOYNQWwnR
         nBmSmMhEU/Q3Fkb9EP0DLQp+kaply5AClYE/1J/Px0pdpB8Mdk3R7gUg1q5eTrAMXhf+
         TgAFOX+mxOJxTy7GDwmBPqRhYqvpbKFBu2ynDyVLKg/7i1jZbdO154pGjNnQYFBeIOZZ
         3TWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3Dv4cxvv35bGZrHTZ7Ip+yn8wl3vckHF06IoYBq8BGA=;
        fh=iju0ZBpHtlvLMpThsMbkB8VAV9VS++VjlanQSKGLjtQ=;
        b=L1e83AB8FezHwqkj9pBicyNoeFePu+8BUgw3TLw4SNOg2QZRYpxmS44dxE8WQ+YaXF
         JoG7122fN39JEm0L7kxJQI8H9t8dCY1i0Ie52nRHcbRdkhI7F2t9QRSICwfce4dUKYfU
         pBI2NLsQR7um+pSzSNrIZxaL41oJitKDPo5BXqLijasVpklIt+CtrBNLPPYx44gtlLlS
         l3dS87iw6Il/+3nshe/p8+75aXQLx9LQfp1wWwCAdY7ZvkKTvbs+LpNj1spt/njNi/34
         iHDVmgJjFht+OvBvqOUB/9Fvbp7Kk39Uxg8QGqKLJzJiDKlI8iXom6xMyQPVcYIrUEDk
         3Q2A==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639981; x=1797244781; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Dv4cxvv35bGZrHTZ7Ip+yn8wl3vckHF06IoYBq8BGA=;
        b=t3Z/3L0NoP1VGoQqTUM9CadmwBv0jL9u1OKozsRAk5mxLtvzwl0iU60WrcrigVyQjQ
         XGXvOQQANcIfa3bm6NTPRTpZDEzng7W59gJFQmzca27uj98baSdI8j9RiZtUYCfwFyki
         ugTzg8L4NvPHG9C/+Q4YS566odKOanWq5hZKHczIXknrQXtstahZTI+qM399yA2e1lrk
         JrtFaEnB3qtH8ob8tPekBs0SQTJuoeZLa1oa0Yv/L1gpcbXwQoelGmG54lN//OVB+Gsy
         60aRN/pT0IkB28emDdNOyXwCEmFZoptD4J0lAUOihIhIL05rfDaRHbNIo5dQQJppfp1Z
         bzAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639981; x=1797244781;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Dv4cxvv35bGZrHTZ7Ip+yn8wl3vckHF06IoYBq8BGA=;
        b=sesssqj18wKVrOWoPzz5ax+jNE5ujxUf0eyVhd+H3ta6/iDYfgAEE7XfzEdkGE9mim
         qDry08BuydQZQZU/9U2jVsJjMABrGDMIA2QPQPWKAus8JZOTxt0Ow7TSvcYWnKjyemLA
         FoLiNfdsvA4DURMha/63jlYqQ8AM9OmP6ModUbgk3hIMn6sBXDE9VhafyoZqMZ9SKBJ+
         ykluJP1AEn90u4fKR7YqHgdoY0l9hJDStVJRcKRfnNTnaxQGyT9Ma4jy2nEy8RX3B72T
         XnMCTUSptxvLi5mXOVMP8638xIWUNr0hUE8cWM3xg7u6UcqsRj70baErbc4l9Kc0vgaO
         14Rw==
X-Forwarded-Encrypted: i=1; AL+hErHV4mVFUqHKBBTam5BTgf1xyj8TyJ93VGBTH4cPjB96p7afTTcvut+uLz09DOKIjMLjepxHsriZnjk=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9cufuqcxnxG0uoCyEuVUDLnKoNjkAAxkPKc72d6QOdS3D1N+J1
	ia6KCf2wVFa+z6qRsfQijH35uvAoEvgKCF9fu3SEkcT3i92SMWSU1BJQqDYWo+Lt98pHMttpazL
	NAfwJkc4w9vFHp9EOXkymCrZjnA3KL1M=
X-Gm-Gg: AZFdTZfpjIJTvbWM0R5f9eD/UHR5ReAXHXe7VZmBqJQuI8bugftoHmFv5hC9Dy8wdJO
	guDQGA8XVwm3vzA4c6OjMkl67rxtlTQ3LROehLU1fK4KH+bOOmLodHTA4nt69Ewwi1BMFdsO4Iv
	zPyb2LAoVkSHbvhZTZruEFLqn0GPrqbZv7oXcmkU/4AB2/nlJmf5dfNsjkBS43I//CVi2tJJLxX
	Ef1fzHbL5ro9Zobjc+p/pu7P/IeyFEhGGllVS9DZwitJoEbKc0UQPhtUrisz21PGWOLc/7/5Qgw
	WAqCXdbghwl7DFpsZb4kvpcC/wHaErbCpZbyWn5GRfsotUWFltzHE3OnR+Q5ftO+aY9gvfO+IxW
	Naguuga6FUezvmKBuwYcZaoaW6ZWxfUgxDD4c2OcftEp9zOqENe1F68zEisM1O42RmOaX
X-Received: by 2002:a17:906:2845:b0:c55:410f:73a1 with SMTP id
 a640c23a62f3a-c55410f7714mr229322666b.14.1796639980382; Mon, 07 Dec 2026
 02:39:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207102135.30148-1-freddy77@gmail.com> <20261207102135.30148-2-freddy77@gmail.com>
 <7b9449bd-6ff8-4fab-81f1-4fd9fc33ffe9@suse.com>
In-Reply-To: <7b9449bd-6ff8-4fab-81f1-4fd9fc33ffe9@suse.com>
From: Frediano Ziglio <frediano.ziglio@gmail.com>
Date: Mon, 7 Dec 2026 10:39:28 +0000
X-Gm-Features: Aa3M54rOQIY8A2eAzqjxmDGgBec5hDiiWqCs52jZST6iipoymqhYdyzLQompV0E
Message-ID: <CAHt6W4fBe1UKFN3m74AKmEDr1tW-r_ELhdBt-RyAHm1Ht+Uhqw@mail.gmail.com>
Subject: Re: [PATCH v11 1/2] Do not attempt to workaround older binutils
To: Jan Beulich <jbeulich@suse.com>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Demi Marie Obenour <demiobenour@gmail.com>, 
	=?UTF-8?Q?Marek_Marczykowski=2DG=C3=B3recki?= <marmarek@invisiblethingslab.com>, 
	Stewart Hildebrand <stewart.hildebrand@amd.com>, Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
	xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-42698a/1796639981-194C39EA-E259FF7E/0/0
X-purgate-type: clean
X-purgate-size: 2380
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 10:32, Jan Beulich <jbeulich@suse.com> wrote:
>
> On 07.12.2026 11:21, Frediano Ziglio wrote:
> > From: Frediano Ziglio <frediano.ziglio@cloud.com>
> >
> > Older binutils versions do not handle correctly PE files.
> > It looks like they could work if they don't produce debug information
> > but they mess the PE file in other way like putting invalid
> > flags in sections.
> > For instance they set IMAGE_SCN_LNK_NRELOC_OVFL flag which should be
> > set only if the number of relocations are more than 64K and not on
> > executable (while xen.efi is an executable).
>
> I think this is a misleading description. Yes, that flag may end up
> being set by older ld. But that wasn't intentional, it was the
> alignment field spilling into the next bit(s). I think it also wants
> describing this way then.
>

It looks like you understand the underlying reason better than me.
Can you suggest a better description?

> And then - how is that bug fix tied to the one addressing the relocs
> issue? Did that happen to be in the same binutils release? If not,
> you're now kind of inferring one from the other?
>

This is addressing another issue, not related to the other series.
Yes, the IMAGE_SCN_LNK_NRELOC_OVFL is related to relocations, but
that's quite different.

> > --- a/xen/arch/x86/arch.mk
> > +++ b/xen/arch/x86/arch.mk
> > @@ -95,13 +95,6 @@ EFI_LDFLAGS := $(patsubst -m%,-mi386pep,$(LDFLAGS)) --subsystem=10 --enable-long
> >  LD_PE_check_cmd = $(call ld-option,$(EFI_LDFLAGS) --image-base=0x100000000 -o $(efi-check).efi $(efi-check).o)
> >  XEN_BUILD_PE := $(LD_PE_check_cmd)
> >
> > -# If the above failed, it may be merely because of the linker not dealing well
> > -# with debug info. Try again with stripping it.
> > -ifeq ($(CONFIG_DEBUG_INFO)-$(XEN_BUILD_PE),y-n)
> > -EFI_LDFLAGS += --strip-debug
> > -XEN_BUILD_PE := $(LD_PE_check_cmd)
> > -endif
>
> Shouldn't this change be accompanied by an update to
> docs/misc/efi.pandoc, to put down what the minimum binutils version
> now is? And how would people using a version in [2.25, 2.xy) deal
> with the resulting build problem? Are you meaning to have them turn
> debug info off globally, i.e. also affecting xen-syms?
>

It's in the commit 2/2 which seems to be blocked as marked a SPAM.
Can somebody unblock it ?

> Jan

Frediano

