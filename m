Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9126C606A322
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=opfSdeln
Received: from list by lists.xenproject.org with outflank-mailman.1517423.1706280 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXdK-0000XH-FJ; Mon, 07 Dec 2026 12:15:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517423.1706280; Mon, 07 Dec 2026 12:15:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXdK-0000X9-CZ; Mon, 07 Dec 2026 12:15:54 +0000
Received: by outflank-mailman (input) for mailman id 1517423;
 Mon, 07 Dec 2026 12:15:53 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xaXdJ-0000X3-1r
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:15:53 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaXdJ-0000000Ggpy-06Sk
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:15:53 +0000
Received: from mail-lj1-f171.google.com ([209.85.208.171])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaXdI-00000003Pw7-46m7
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:15:52 +0000
Received: by mail-lj1-f171.google.com with SMTP id
 38308e7fff4ca-3b03082c3d9so3200361fa.0
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 04:15:52 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=Content-Transfer-Encoding:Content-Type:Cc
	:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version;
	bh=dD0LiiyezeHaGjU6/IVLgWsCqoAJL7+8wl6WG1quliQ=; b=opfSdelnxGMWnf5d7zQlLeSd5d
	yk3Qkc+D/geWTbws04NAtJM4GWfxeywFA455f+eE4CCRVxndjLWxDFzuZCnrqiczeRj5f2jfEtQP5
	rSL7sY2EJe0KgIFqeVJrH2lSGI7MyzG8n8GsWQsZbePMK7oMibCCiuxul77rI5wsAyzc=;
X-Forwarded-Encrypted: i=1; AL+hErFmcFMb3seHJ+2W8hxUF8r5N2lQN/FmVBu+oWCuzdSZXPLIK5Cbkqkbioc6WOmzZYoIFf5nAaQWfL4=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHa4BJ/XQQiP8VMJwtELunMocNd6/1HdptjbAEz8h9r568YyqUL
	uivWtHWX/t/guQTzgLsPC1OJn5VrfHEuA1+w2pm+tSQFALJsWnTaKeNS/XD/3Lt7CxlyfNkX9jt
	kytatf6kyaz49kamvKEsIvkRWS1hjIK0=
X-Received: by 2002:a05:6512:1242:b0:5bf:b952:e57f with SMTP id
 2adb3069b0e04-5c3861de7ccmr2449842e87.59.1796645751796; Mon, 07 Dec 2026
 04:15:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-4-ccdab7ae3032@xenproject.org> <451ecd47-9944-4b50-80bd-8947fcd344f4@suse.com>
In-Reply-To: <451ecd47-9944-4b50-80bd-8947fcd344f4@suse.com>
From: George Dunlap <gwd@xenproject.org>
Date: Mon, 7 Dec 2026 12:15:39 +0000
X-Gmail-Original-Message-ID: <CAFLBxZaryiv6_kCDcmYT3ZJG12tB6C4YCyLtT8RzDfTD_xqChw@mail.gmail.com>
X-Gm-Features: Aa3M54pBG5764r4D_LkdMK-csncY5MNpgdpLi6XMWTnICcceX8y0k9Wg75TJUAQ
Message-ID: <CAFLBxZaryiv6_kCDcmYT3ZJG12tB6C4YCyLtT8RzDfTD_xqChw@mail.gmail.com>
Subject: Re: [PATCH v8 04/65] x86/svm: Pass struct vcpu to svm_vmcb_dump()
To: Jan Beulich <jbeulich@suse.com>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Jason Andryuk <jason.andryuk@amd.com>, Teddy Astie <teddy.astie@vates.tech>, 
	xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 4:53=E2=80=AFPM Jan Beulich <jbeulich@suse.com> wrot=
e:
>
> On 02.12.2026 12:17, George Dunlap wrote:
> > --- a/xen/arch/x86/hvm/svm/vmcb.c
> > +++ b/xen/arch/x86/hvm/svm/vmcb.c
> > @@ -268,20 +268,26 @@ static void svm_dump_sel(const char *name, const =
struct segment_register *s)
> >             name, s->sel, s->attr, s->limit, s->base);
> >  }
> >
> > -void svm_vmcb_dump(const char *from, const struct vmcb *vmcb)
> > +void svm_vmcb_dump(const char *from, const struct vcpu *v)
>
> Doesn't this change preclude dumping of nested VMCBs, if such was wanted
> e.g. for debugging?

svm.vmcb* will be whatever vmcb is currently running -- if the guest
is in root mode, the L1 vmcb; if the guest is in non-root mode, the
shadow L2 vmcb.

If for some reason you wanted to print one of the other ones, yes,
you'd need to modify svm_vmcb_dump to take a parameter specifying
which one you wanted.

In general in a case like this, I think it's better to let the
developers in the future write their own tools, rather than trying to
guess what kind of tool they might want; it might never be wanted, or
something else might be wanted anyway, which they'd have to rewrite
what we'd written anyway.

 -George

