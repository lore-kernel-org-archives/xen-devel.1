Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC81606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=j9GehSsN
Received: from list by lists.xenproject.org with outflank-mailman.1517369.1706187 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaX3A-000104-GF; Mon, 07 Dec 2026 11:38:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517369.1706187; Mon, 07 Dec 2026 11:38:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaX3A-0000zx-Ct; Mon, 07 Dec 2026 11:38:32 +0000
Received: by outflank-mailman (input) for mailman id 1517369;
 Mon, 07 Dec 2026 11:38:31 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xaX39-0000yj-BY
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:38:31 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaX39-0000000Gg9E-16XP
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:38:31 +0000
Received: from mail-lf1-f42.google.com ([209.85.167.42])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaX39-00000001LzK-0bTl
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:38:31 +0000
Received: by mail-lf1-f42.google.com with SMTP id
 2adb3069b0e04-5be4b61fd3dso3381394e87.3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 03:38:31 -0800 (PST)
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
	bh=u10juJ85vr+nvy8PPUZuxMt77KzVNPCHNA8EOv6U5Go=; b=j9GehSsNA0RT0FJ/DTzKA0YAhN
	HWqnXDfdMMF0HnL5JnkxXeG/1nqxccBjeIpvbEiZW8cuE/fkn8yi6lS++Ut6UMHYQuErkHvYm3NAX
	3l0BnFsX2y5d2fGvF1nNnWlw8Cnqm8IWePA6PQ8wRUbffjRm0wkgEjut514Ky0XTAhy0=;
X-Forwarded-Encrypted: i=1; AL+hErE9W8pL1D726OW0vjArzY9bBYaSYULIMALXKpiyQMhgf+059yY5AqPlk7L1z0GVfMlBCJKwBmum9xs=@lists.xenproject.org
X-Gm-Message-State: AB4q+uH3XsIWH6e9LkhE5urakS0JeVof+paRdmJJ1MW6O87I6Qwvx6Ok
	KXJJEfZ70nnAcMXQWwwFvfqLpu37HayhvQXZRyAfdXeBJBr/kl+XHlsJwmFYXSIFMWsFbl3UDzs
	uNJYuMU7baLs1E/AxjSNsjHYsHkL6ETg=
X-Received: by 2002:ac2:4e15:0:b0:5c3:a0b8:a679 with SMTP id
 2adb3069b0e04-5c3a0b8a904mr531451e87.52.1796643509990; Mon, 07 Dec 2026
 03:38:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-3-ccdab7ae3032@xenproject.org> <1ce4fc4a-0eed-47f1-804f-11034dc6ce08@suse.com>
 <CAFLBxZZo92redOrj_n_oCrSvqoqwWg=3HCxL-E7Nu_deeRsw3Q@mail.gmail.com>
In-Reply-To: <CAFLBxZZo92redOrj_n_oCrSvqoqwWg=3HCxL-E7Nu_deeRsw3Q@mail.gmail.com>
From: George Dunlap <gwd@xenproject.org>
Date: Mon, 7 Dec 2026 11:38:17 +0000
X-Gmail-Original-Message-ID: <CAFLBxZZ_VTA01fWsZ54JoK5ne9Oy9mg_LYzBGeGxzck5idiRBg@mail.gmail.com>
X-Gm-Features: Aa3M54qxT9pHjmUKmiI0foVMc96tZDJNrA7yYlyOeyeaTIBZzr_ppz_0qNaFK1g
Message-ID: <CAFLBxZZ_VTA01fWsZ54JoK5ne9Oy9mg_LYzBGeGxzck5idiRBg@mail.gmail.com>
Subject: Re: [PATCH v8 03/65] x86/svm: restore guest debug registers in svm_do_resume()
To: Jan Beulich <jbeulich@suse.com>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
	Jason Andryuk <jason.andryuk@amd.com>, Teddy Astie <teddy.astie@vates.tech>, 
	xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 10:54=E2=80=AFAM George Dunlap <gwd@xenproject.org> =
wrote:
>
> On Thu, Dec 3, 2026 at 4:47=E2=80=AFPM Jan Beulich <jbeulich@suse.com> wr=
ote:
> >
> > On 02.12.2026 12:17, George Dunlap wrote:
> > > svm_ctxt_switch_to() restores the guest's debug registers when its DR=
7
> > > enables any of them, which also updates the VMCB.  Do it in
> > > svm_do_resume() instead, which follows it whenever the vCPU is
> > > scheduled in.
> > >
> > > svm_do_resume() also runs when a vCPU keeps running on its pCPU
> > > (continue_running()), without svm_ctxt_switch_to().  Where the guest'=
s
> > > debug registers are already loaded, the restore does nothing:
> > > flag_dr_dirty records that they are, and only svm_save_dr() clears it=
,
> > > from svm_ctxt_switch_from().
> > >
> > > This prepares for moving VMCBs off the xenheap and behind the vCPU
> > > state window: svm_ctxt_switch_to() runs before write_ptbase(), where
> > > the incoming vCPU's VMCB need not be mapped.
> > >
> > > Not yet run with a guest using debug registers.
> >
> > Patch looks okay to me, but what is this doing in the commit message?
> > Aiui this is to indicate that the change wasn't actually tested with
> > debug registers used by a guest. That's okay as a post-commit-message
> > remark, but doesn't belong in the description imo. Hence I wonder
> > whether instead something else may have been meant here.
>
> No, alas, this was a Claudism that didn't get caught.  Sorry about
> that -- when you've got 65 patches you're posting, it's hard to give
> this level of detail on the commit message.  The best way to fix it
> would actually be to run some tests.  I'll see what I can do.

I forgot, this has been through XenServer's XenRT tests.  And the
reason Claude didn't know about any tests is that my home lab has only
an Intel box.  We can just take this out now.

 -George

