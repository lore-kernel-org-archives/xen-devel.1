Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F773606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=VSglPCsT
Received: from list by lists.xenproject.org with outflank-mailman.1517183.1705950 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWN7-0000qC-0Z; Mon, 07 Dec 2026 10:55:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517183.1705950; Mon, 07 Dec 2026 10:55:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWN6-0000q5-Tw; Mon, 07 Dec 2026 10:55:04 +0000
Received: by outflank-mailman (input) for mailman id 1517183;
 Mon, 07 Dec 2026 10:55:03 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xaWN5-0000pv-DJ
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:55:03 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaWN5-0000000GfPG-1aC0
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:55:03 +0000
Received: from mail-lf1-f54.google.com ([209.85.167.54])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaWN5-0000000GiM0-1Igl
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:55:03 +0000
Received: by mail-lf1-f54.google.com with SMTP id
 2adb3069b0e04-5be53e5fce1so3679362e87.1
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 02:55:03 -0800 (PST)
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
	bh=asyUHv+6cR/zsph4hkfPKEi/OFDnA/zDoSU95h7F1B8=; b=VSglPCsTCwJ6eQ0QvPVYGIzh4v
	9igqkAAISf8IlqCrQcd+5w3Umdr5++xn1cMsqntQpM75p2TG7qvFrGYUcsienUCnb4NwVnRUzzszu
	fxn45wyCd/SMzGOoOK/gwMNYgBuuyEpdncv/mjB2K7HQS08vdbK4H214UAvro/OvcZaM=;
X-Forwarded-Encrypted: i=1; AL+hErEhVd9iW6VBY+boqEIOOR2xdYw/40SvckAtJrd/sYI/OnjBMRKZs60r9tT6B6Y1Zfg4JLcwl0J8Wuo=@lists.xenproject.org
X-Gm-Message-State: AB4q+uH3XBN/wb93xUGzD0GfjM8A9j/ZNFA7lMEvxWF5L2T8B96U2A77
	GmqXnJcaNn4kfO4UFJXQAY2OQryMpuwxqIM0Sr+kYSsuBYvkPPTLtlyjJyU0Dy8lBmMj2RsmGjk
	txuKxng3HF31Ktex9CHynEsiqFqeGhdc=
X-Received: by 2002:a05:6512:2309:b0:5c3:a1c5:cec3 with SMTP id
 2adb3069b0e04-5c3a1c5d04amr522623e87.10.1796640902203; Mon, 07 Dec 2026
 02:55:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-2-ccdab7ae3032@xenproject.org> <27b0b345-7f13-4cfc-87e6-0fc169f26ad3@suse.com>
In-Reply-To: <27b0b345-7f13-4cfc-87e6-0fc169f26ad3@suse.com>
From: George Dunlap <gwd@xenproject.org>
Date: Mon, 7 Dec 2026 10:54:49 +0000
X-Gmail-Original-Message-ID: <CAFLBxZaURk70e8eEAmNhD=Z7UGdvcYUK2y_pmbt4kRDggts=GA@mail.gmail.com>
X-Gm-Features: Aa3M54rhh3mv91Lr2RkyARQxJu3LIK3XzCJbZrNX15DewYqNOKwadGTY9OL-A94
Message-ID: <CAFLBxZaURk70e8eEAmNhD=Z7UGdvcYUK2y_pmbt4kRDggts=GA@mail.gmail.com>
Subject: Re: [PATCH v8 02/65] x86/svm: introduce SVM_MAP_VMCB() and SVM_UNMAP_VMCB()
To: Jan Beulich <jbeulich@suse.com>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Jason Andryuk <jason.andryuk@amd.com>, Teddy Astie <teddy.astie@vates.tech>, 
	xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 4:24=E2=80=AFPM Jan Beulich <jbeulich@suse.com> wrot=
e:
>
> On 02.12.2026 12:17, George Dunlap wrote:
> > Some accessors of a vCPU's VMCB can run with that vCPU paused, from
> > another vCPU's context: context save/load, the segment and CPL getters,
> > PAT/TSC/intercept updates reachable from toolstack operations, vm_event=
,
> > the 'v' debug key, and construct_vmcb() itself, which runs before the
> > vCPU ever entered guest context.  svm_nested_features_on_efer_update()
> > is among them: it is reachable remotely via hvm_load_cpu_ctxt() ->
> > svm_update_guest_efer().
> >
> > Route them through the new SVM_MAP_VMCB() and SVM_UNMAP_VMCB();
> > construct_vmcb() takes the VMCB from its caller.  svm_set_tsc_offset()
> > needs both VMCBs rather than just the active one, so it maps them
> > individually via SVM_MAP_VMCB_ONE().  A vCPU stays in nested guest mode
> > across a deschedule or a pause, so this path can run remotely with the
> > L2 VMCB active; guest mode does not imply v =3D=3D current.  Hot vmexit=
-path
> > accesses all have v =3D=3D current and keep dereferencing svm->vmcb
> > directly.
> >
> > SVM_MAP_VMCB(), SVM_MAP_VMCB_ONE() and SVM_UNMAP_VMCB() are macros over
> > svm_vmcb_map(), svm_vmcb_map_one() and svm_vmcb_unmap(), so that
> > SVM_UNMAP_VMCB() can clear the caller's pointer, as
> > VCPU_UNMAP_XSAVE_AREA() does.
> >
> > No functional change: the helpers return the VMCB's existing address.
> > They prepare for moving VMCBs off the xenheap, behind a mapping for use
> > in their own vCPU's context only.
> >
> > Assisted-by: Claude Code:claude-fable-5, Claude Code:claude-opus-5-5
> > Signed-off-by: George Dunlap <gwd@xenproject.org>
>
> Reviewed-by: Jan Beulich <jbeulich@suse.com>
> prefereably with ...
>
> > @@ -492,7 +506,7 @@ static int cf_check svm_load_vmcb_ctxt(struct vcpu =
*v, struct hvm_hw_cpu *ctxt)
> >
> >  static unsigned cf_check int svm_get_interrupt_shadow(struct vcpu *v)
> >  {
> > -    struct vmcb *vmcb =3D v->arch.hvm.svm.vmcb;
> > +    struct vmcb *vmcb =3D SVM_MAP_VMCB(v);
>
> ... const also added here (which I may do while committing).

That sounds fine.  Go ahead if you end up doing a commit sweep before I re-=
post.

 -George

