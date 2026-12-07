Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8904B606A32F
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=Z3U2/ouA
Received: from list by lists.xenproject.org with outflank-mailman.1517176.1705940 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWMZ-0000Q2-PW; Mon, 07 Dec 2026 10:54:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517176.1705940; Mon, 07 Dec 2026 10:54:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWMZ-0000Pv-Ml; Mon, 07 Dec 2026 10:54:31 +0000
Received: by outflank-mailman (input) for mailman id 1517176;
 Mon, 07 Dec 2026 10:54:30 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xaWMY-0000Pp-1J
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:54:30 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaWMX-0000000GfOS-3zug
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:54:29 +0000
Received: from mail-lj1-f174.google.com ([209.85.208.174])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xaWMX-0000000GgiL-3kXX
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:54:29 +0000
Received: by mail-lj1-f174.google.com with SMTP id
 38308e7fff4ca-3ae7d1ce1bfso26932211fa.1
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 02:54:29 -0800 (PST)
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
	bh=WdeyAZJZFlMvhKUz+OWwgQ8xBgCXEUPhx0a6tA7GM5g=; b=Z3U2/ouAD8ezM0DocTOHnCAFTN
	U4nHdcWWiVxSMmO4ic5mF9kRaPWL6nQQnhp7tjnNrg2e4zNwqtAbXzC7Y4ejpAfC+Xu6iljD0LS/h
	4q8FUzGWCQkHbSmhCDmEFfmwyttpdKrIYQRUvMpZ7+Tx5ikJHotpV2xEOUfoGafQ1uUw=;
X-Forwarded-Encrypted: i=1; AL+hErEzWngKIyDg3dP+W4R+QjloiCHiZEEyVxudD8NOqEBFMAO9zsOhubWxsLhv105BEXDOSFyUykVcvF4=@lists.xenproject.org
X-Gm-Message-State: AB4q+uG5x0kVQDaGUEEuYyjBRS+7wWfwIt+M4kg8Vp3NdlV1CjrBRHB/
	9T+vEEcvGV5zxRDOTPEMkcBM0hzcf2p3ZwUmkiJgIDcOb7su+PuBNlpv2V6JKLX0or9j5KCb9Nw
	I9h6ICbV+vUZczEBALLNo7qdcM6sNFkY=
X-Received: by 2002:a05:651c:32c6:b0:3b0:796:8d07 with SMTP id
 38308e7fff4ca-3b007968e4bmr17756301fa.14.1796640868827; Mon, 07 Dec 2026
 02:54:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-3-ccdab7ae3032@xenproject.org> <1ce4fc4a-0eed-47f1-804f-11034dc6ce08@suse.com>
In-Reply-To: <1ce4fc4a-0eed-47f1-804f-11034dc6ce08@suse.com>
From: George Dunlap <gwd@xenproject.org>
Date: Mon, 7 Dec 2026 10:54:15 +0000
X-Gmail-Original-Message-ID: <CAFLBxZZo92redOrj_n_oCrSvqoqwWg=3HCxL-E7Nu_deeRsw3Q@mail.gmail.com>
X-Gm-Features: Aa3M54qLIRxKh4aN4KEvioW3uAxCxr3ixyUwvl8goeNJrNClr6pbeDm6BkNIsKc
Message-ID: <CAFLBxZZo92redOrj_n_oCrSvqoqwWg=3HCxL-E7Nu_deeRsw3Q@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 4:47=E2=80=AFPM Jan Beulich <jbeulich@suse.com> wrot=
e:
>
> On 02.12.2026 12:17, George Dunlap wrote:
> > svm_ctxt_switch_to() restores the guest's debug registers when its DR7
> > enables any of them, which also updates the VMCB.  Do it in
> > svm_do_resume() instead, which follows it whenever the vCPU is
> > scheduled in.
> >
> > svm_do_resume() also runs when a vCPU keeps running on its pCPU
> > (continue_running()), without svm_ctxt_switch_to().  Where the guest's
> > debug registers are already loaded, the restore does nothing:
> > flag_dr_dirty records that they are, and only svm_save_dr() clears it,
> > from svm_ctxt_switch_from().
> >
> > This prepares for moving VMCBs off the xenheap and behind the vCPU
> > state window: svm_ctxt_switch_to() runs before write_ptbase(), where
> > the incoming vCPU's VMCB need not be mapped.
> >
> > Not yet run with a guest using debug registers.
>
> Patch looks okay to me, but what is this doing in the commit message?
> Aiui this is to indicate that the change wasn't actually tested with
> debug registers used by a guest. That's okay as a post-commit-message
> remark, but doesn't belong in the description imo. Hence I wonder
> whether instead something else may have been meant here.

No, alas, this was a Claudism that didn't get caught.  Sorry about
that -- when you've got 65 patches you're posting, it's hard to give
this level of detail on the commit message.  The best way to fix it
would actually be to run some tests.  I'll see what I can do.

 -George

