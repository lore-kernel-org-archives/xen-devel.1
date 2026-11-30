Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F5C606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=cjWpD0Cr
Received: from list by lists.xenproject.org with outflank-mailman.1507537.1700574 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXzXM-0000NC-BM; Mon, 30 Nov 2026 11:27:12 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507537.1700574; Mon, 30 Nov 2026 11:27:12 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXzXM-0000N5-8h; Mon, 30 Nov 2026 11:27:12 +0000
Received: by outflank-mailman (input) for mailman id 1507537;
 Mon, 30 Nov 2026 11:27:11 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gwd@xenproject.org>) id 1xXzXL-0000My-M0
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 11:27:11 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xXzXL-00000001teU-2M7t
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 11:27:11 +0000
Received: from mail-lj1-f182.google.com ([209.85.208.182])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <gwd@xenproject.org>) id 1xXzXL-00000009gQG-18sg
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 11:27:11 +0000
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3ad5529ae64so81978251fa.2
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 03:27:11 -0800 (PST)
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
	bh=lKIX1xoX2EcMjV0ZxPJiu5X2YVRltq6QxE77zZugbkQ=; b=cjWpD0CrIOTrXPB+srkfCgsXpJ
	wtFRYKcDI7ntenTB0g+oQuS3PmRjxd7qqodx4PpxGYEpcddQmS5yh14BrZHxaBrAKtQdWIuutmewU
	AxS5lSCigRXZKD+TaA+S9plZUGLR9znjcQrDtMkSKl2uWEnNoBU21ZdWFiPVbO9tGEu8=;
X-Gm-Message-State: APuU4Z9qBJTTY6O6UOiSetT49cMdbhzibfjuSqvyA+nwUrTSodgjg4gK
	zYTzHbdiYXjEbKDGoB4EPoB7DHEInA7eUKW7ZADD6TnQ5ky4iWyaURACy6h4to59NunTWvaVPEW
	zRapLbrv/+vOQQgyeJK3kke4VUDOyKJU=
X-Received: by 2002:a05:651c:421c:b0:3ad:f19b:f8e5 with SMTP id
 38308e7fff4ca-3ae7f9f45cdmr74455071fa.17.1796038030345; Mon, 30 Nov 2026
 03:27:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <d9b1f4c5-45ca-4654-90a7-7211c815b238@suse.com>
In-Reply-To: <d9b1f4c5-45ca-4654-90a7-7211c815b238@suse.com>
From: George Dunlap <gwd@xenproject.org>
Date: Mon, 30 Nov 2026 11:26:57 +0000
X-Gmail-Original-Message-ID: <CAFLBxZZ=WYRSgtBbxZGp-XeTJXP9Y54Tq6DWHc8kLLLuYmesGQ@mail.gmail.com>
X-Gm-Features: Aa3M54p24jay-gHfrK8s0jtZRQvYPuo8krspRCyEEfYb67zmWfJJF3WDxdjlsHE
Message-ID: <CAFLBxZZ=WYRSgtBbxZGp-XeTJXP9Y54Tq6DWHc8kLLLuYmesGQ@mail.gmail.com>
Subject: Re: [PATCH] x86/PoD: replace p2m_is_ram() uses
To: Jan Beulich <jbeulich@suse.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Andrew Cooper <andrew.cooper3@citrix.com>, Teddy Astie <teddy.astie@vates.tech>, 
	=?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 12:38=E2=80=AFPM Jan Beulich <jbeulich@suse.com> wr=
ote:
>
> Only truly normal pages should possibly be subject to conversion to PoD;
> all types covered by p2m_is_ram() but not covered by p2m_is_pageable()
> aren't suitable candidates. Therefore (ab)use the latter here.

Rather than make someone looking at this message track down what types
those are, the commit message should include a brief summary.  I'd say
something like:

Only truly normal pages should possibly be subject to conversion to
PoD;  p2m_is_ram() includes paging in/out types, shared p2m types, and
ioreq servers, none of which are suitable candidates.
p2m_is_pageable() is a more suitable list.

With a commit message that gives an idea at what types we're dropping:

Reviewed-by: George Dunlap <gwd@xenproject.org>

