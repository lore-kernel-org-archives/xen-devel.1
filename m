Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C4D606A327
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i98eYWtZ
Received: from list by lists.xenproject.org with outflank-mailman.1534584.1715884 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqcN-0000Pr-Hv; Wed, 16 Dec 2026 15:08:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534584.1715884; Wed, 16 Dec 2026 15:08:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdqcN-0000Pk-F8; Wed, 16 Dec 2026 15:08:35 +0000
Received: by outflank-mailman (input) for mailman id 1534584;
 Wed, 16 Dec 2026 15:08:33 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xdqcL-0000PY-DE
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:08:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdqcK-007mhC-Ic
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:08:32 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b22a96d-bab6-0a2a0a5309dd-0a2a4506a8d4-12
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:08:32 +0100
Received: from [209.85.216.44] (helo=mail-pj1-f44.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b22a96f-195a-0a2a45060019-d155d82ce11f-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:08:32 +0100
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b83df6b9baso1053590a91.3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 07:08:31 -0800 (PST)
Received: from google.com ([118.150.148.19]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a59fe63sm5330719b3a.51.2026.12.16.07.08.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:08:29 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="In-Reply-To:Content-Disposition:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433710; x=1798038510; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8E9TPcTDPbN/ChDmjMVfNeI5ao0rbYJhy7lrkooJkYo=;
        b=i98eYWtZcl2lbR6Pk3FNGGsoLwwb7p7udvCa2aibdpzSHS4PZdk8ErPHHjawBvZqG+
         e0r9z6TSJ/lfrlCrpRyurS0JDOuS/64kd2AOe41j0anNPs6VartB3w26HN14FXeNU3+T
         rdxK+mwQooYYDTKUexZMB88H4O+zQxT0STlTaBS0xA6FhrMk+gSqowHFusuqPfja2DOC
         irMfUi28AqVqxS8d96A1e8CpjOHIw501bglt0BHU6l9mMDx7Z1pFeK/7FtdJKu44PNWi
         DzbilZMk0A2zp+kxLXF86cxJ9sRlcjaIO/ZLlkQDN5uWS56MEGpvewZ4wrj4kvvqVYnE
         HXMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433710; x=1798038510;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8E9TPcTDPbN/ChDmjMVfNeI5ao0rbYJhy7lrkooJkYo=;
        b=TtjjnhjHgt/U/9SOwMI8FE6fHX1dNiTuzc/NqDCEtF7gxC3ji4xNPRIKMWWIcyynP5
         ZgwwWhltDNg4/2ygYNbEHxvNIbRA30Ev8aUq9tmFqmtIE7DSnqERJMOjEUQs8wiFQWJd
         bdl06CBoMgII+uQkgpGwhJ2MvIL82Vy7Hvodg5+HyzpI7r4nr3UQurSCm2B5QrH8RzMZ
         l8xDJV3ceJs+euKWWiyT+4OOJYIMbNPLjPcOcK8y1rIQaU0DYJgOlL70dvlD+HdWAcQA
         /rfEwEs6QHl1nKz1sIP36LYCdubdL2fGPLbLAJLrh9fyWtHcT9PFev6+wSWt3+5DqRfB
         GrVQ==
X-Forwarded-Encrypted: i=1; AL+hErE/Hq0t0IhR4zfCEm1DISqBulrN91vJ/Trbo+tt8wAhX8nYz29Fe/wSZMjBBuyiUXsvfOIoCOO0igs=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEEtYdfT0zK2WUDgQGFilcdziQgguvvkCUEikTVY6OBxbLFBgpK
	z2NUuN+9iRFz8moJVgISwCKZxozKuw8zaHcLGrLraoWSTdxduh21S/aY
X-Gm-Gg: AZFdTZf8qS8y7Ftg4aJpl52TI1IXchtbwXfhnvZ5eM4TWHFqx3HltbZPF4hmgM/Alpj
	szsYo82pSnGER7ZX9lOhmrwATP46dljh5UhznODWzjqC3oVLxeQblnysrlaxCsFQfQeG94qYmf9
	ZxHkeBIYV7wN/Otyid4stXwrtgRCHLu2CU2U5Ea7CJgb8geQ8Is1EItJsX2rbuhdxDNaDn/LPGb
	QGQUWQJptQAhzAwQNKZjvOx+r0sSTHNmCUZnKD7z2Oa2IkK7ap+e1iMjiQ8GBT092jwot1MF+Vm
	50k2oqdSUtOzafXAnz8h5Aee7+Ct0DpLRRnB+t/tRee+eJw5OKvwNXI9DfQPP0C2GrnxJRn2IIG
	BU5ptFoNKsLN+Ycx1G0sjZ85/NSdQgIjKuh+FGxTvPNa3RtYlnYqr1n7LE1tQaFQ+y2uxGm1mLo
	EWaEVqm7/bBMQ27rwj3i5y6Z/KgHz3k4wjlc9b+yI6EXknWPpfe7ZNK/CvS93zwRBBcZTHb/7LQ
	y4gunWLEyL3inSpZe2IWvCIvaYDt72facFm6zp7AQgi/IWpQZH5zOjfoQqX914UX/4jylG/xe9K
	zeS5dDTfWMpVo86ZWcqBTOse8S2ysHFwxAeNf06akIDfngHr4/0=
X-Received: by 2002:a17:90b:1348:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b94c93bdd2mr2288633a91.25.1797433710249;
        Wed, 16 Dec 2026 07:08:30 -0800 (PST)
Date: Wed, 16 Dec 2026 23:08:26 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org, anthony.perard@vates.tech,
	michal.orzel@amd.com, jan@xenproject.org, julien@xen.org,
	roger.pau@amd.com, jserv@ccns.ncku.edu.tw, marscheng@google.com,
	eleanor15x@gmail.com
Subject: Re: [PATCH 0/5] xen/sort: sync with Linux
Message-ID: <ayKpakal9_3Xo0YW@google.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
 <255a4581-e525-96d7-aa94-ca660eef44ce@kernel.org>
 <9b205cb4-0f1e-4f7e-9dfb-be9be7f61ffe@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9b205cb4-0f1e-4f7e-9dfb-be9be7f61ffe@citrix.com>
X-purgate-ID: tlsNG-16d1c6/1797433712-FC20077B-19D10824/0/0
X-purgate-type: clean
X-purgate-size: 2596
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

On Wed, Dec 16, 2026 at 02:13:16PM +0000, Andrew Cooper wrote:
> On 16/12/2026 12:16 am, Stefano Stabellini wrote:
> > On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
> >> Sync Xen's sort() implementation with upstream Linux to pick up
> >> bottom-up heapsort, the double-pop and final element optimizations, and
> >> the comparison function documentation.
> >>
> >> Build tested per patch on x86, arm64, arm32, and riscv64.
> >>
> >> Below are comparison and swap counts sorting 10000 elements:
> >>
> >>   pattern    old cmps   new cmps   delta   old swaps   new swaps   delta
> >>   random       235468     136712  -41.9%      124239      119219   -4.0%
> >>   sorted       244460     137425  -43.8%      131957      126872   -3.9%
> >>   reverse      226682     140687  -37.9%      116697      112047   -4.0%
> >>
> >> On arm64 hardware with -O2, calling sort() out of line on 10000 random
> >> elements dropped from 7643.3 us to 6485.7 us, a 15.1% reduction.
> >>
> >> George Spelvin (1):
> >>   xen/sort: use more efficient bottom-up heapsort variant
> >>
> >> Kuan-Wei Chiu (4):
> >>   xen/sort: optimize heapsort for equal elements in sift-down path
> >>   xen/sort: optimize heapsort with double-pop variation
> >>   xen/sort: optimize heapsort for handling final 2 or 3 elements
> >>   xen/sort: clarify comparison function requirements in sort()
> > Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> 
> I'm committing this, but there are some corrections I'm making too.

Thanks for the review.

> 
> I get a sneaking suspicion they crept in because of the new AGENTS.md,
> and I'll be submitting corrections to Xen's docs later.

I started with a manual version, messed up a few times while splitting
the patches, and ended up using AI to help adjust things and run a few
review passes to make sure it was ready before sending. So yeah,
changes like ISOLATE_LSB() were suggested by AI. Sorry it looks like
still didn't quite meet upstream expectations.

> 
> Mostly its around the handling of the Origin tag, but patch 1 uses a xen

Would you mind pointing out what I missed with the origin tag so I can
get it right next time?

> macro which wants undoing (the rest of the function uses bithacks
> everywhere so abstracting only one away interferes with readability),
> and there's some inter-patch indentation changes which have come about
> because of the tabs->space conversion, which I'll take out to reduce the
> churn.

Sorry about that.
I'll try to be more careful in the future.

Regards,
Kuan-Wei

