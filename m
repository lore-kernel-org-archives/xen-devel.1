Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A994606A32D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Apg5Dwbc
Received: from list by lists.xenproject.org with outflank-mailman.1534689.1715938 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrSZ-0006Fs-Qy; Wed, 16 Dec 2026 16:02:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534689.1715938; Wed, 16 Dec 2026 16:02:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrSZ-0006Fl-NY; Wed, 16 Dec 2026 16:02:31 +0000
Received: by outflank-mailman (input) for mailman id 1534689;
 Wed, 16 Dec 2026 16:02:29 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xdrSX-0006Ff-ES
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:02:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdrSW-007xvt-Jj
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 17:02:28 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b22b612-2eae-0a2a0a5409dd-0a2a450292be-12
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:02:28 +0100
Received: from [209.85.216.44] (helo=mail-pj1-f44.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b22b613-4900-0a2a45020019-d155d82ced8d-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:02:28 +0100
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so1099916a91.1
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 08:02:27 -0800 (PST)
Received: from google.com ([118.150.148.19]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b957abb34esm2842305a91.4.2026.12.16.08.02.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:02:24 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="In-Reply-To:Content-Transfer-Encoding:Content-Disposition:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436946; x=1798041746; darn=lists.xenproject.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tlQj3hj1SF/L1JNUhu6eSW7xpAMsXlO3Y4TzLDWgtuQ=;
        b=Apg5Dwbc10O8Q9Mghoa57PDzURPxV0OQRpwNbLRQNlPhYys980Wz9EFqhaFSD2blEr
         iAX+2fn6qhYTVOu/i8GF6QpRfrRW3RlhUvK4hHfUDTcCd+dITuK8B+fSQ8AMwdxDJPEy
         8R7TmF3TL+px/+O9u+G03bpssLfq8oW9Ws4Ze5kU6PwuxfGWtbaGVkJI/hz5rpBNyRkK
         nXJm3eywZRvikDDdeFTKkqu7uV+yeqtmn4swPvr/ufBQ++KDSpu/7vKxw+JbMQY1r+wf
         Iar2koYEmZICi1CzFqlk4+ulUAwwHV5VsXygCtUDVD2RXIaZFhpPCU4lPe8Nmlwf5YLO
         wOHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436946; x=1798041746;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tlQj3hj1SF/L1JNUhu6eSW7xpAMsXlO3Y4TzLDWgtuQ=;
        b=PT3/9cuVmcWff5/6DgREz1jAU81k5Ev1wPwAuy9ngMyDkMMy8yfttla0l0tNq4CyHN
         yKjJ+XBSvEhHiQ4tAOKFhhbbEe7Yb9NDu958f4ztg8UEU5WlLwDTrrRt9+4mNVOlYwaB
         WIW6vCFeGfxxyerGDXtpDRmGNgLWpg2kqn6vsVTqOpuTAujKbdXyfSb/JhonWNnb9JHF
         MbFaU3MAs4cVC6JKDM8YEl4mPgu/JezA06iaVZ4IELfOxsUDuv0Xia4RwVLjBXDiU4zl
         SaCbJaiPV5OdCyxtst6kcSctg3IgxRD6xTGf25QABX4z+O5hZckT8sJuzYnjScicB5p9
         zyPg==
X-Forwarded-Encrypted: i=1; AL+hErGEkVJ4EJ95qQ/qMaGSOA7xAR1GLR0NpsfTVOh4KGAqLjqoge6tKRz1VB0jOqlqrxBpC9TSMN1WOMg=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEwCizwoxZs8r0BG4S5pT0dbRZaAu+HcV210HaEZ32YagGw5sN/
	wUdTXTkzOoBpS8oPkPAaZzGLNWnfYr4DbiPM4Q5hDwrDSj1U8BbtVO1e
X-Gm-Gg: AZFdTZedlwRI6xzEQOk3HJDlpfOwcOAR9mYsIdrtTMb+0zIIbw48ItYejPbEleGK0j+
	rDSF6qzfo1sgKaEZ+4xwC+2SFC6H3qxsoSaWuZbRxkNc1Pra8flbru3H1p3AXlizLSjtHF+gwJV
	PCrmmWHSNBWrOIYDGNbwGPvRniRMSCjqwqnNTMSjR2JfBwymLHJ9osDcqqOkJFfO6uOXtPxbvi2
	I6K5feMKSuwCloAvQOG7qNMv8WNXslT8uJqXli1XfQOrnTcVV0whP/lLEyLdN4POKCJZEVDWHW1
	g3nzynXiyKWtPOJzdDNu365904i+M5vr+TsF2hR8irRI8cTMCa2/vFlP9BBq3DM20lgwx57kd6Y
	t2pUkV35Wt9ji8Autzj/ToRXjQ4DeboMdTTk7/8HEowjRgXzm3W2Mjj7pSYO5AgxnUpdV15sqRb
	k+wjGvqxWh4FNntg5PgW5P/HHDAFewBrZq2XCS+VUdEzGHmsuNJeTpZTy5Gxr6VC92XdYmvBmNo
	3L7FrITLhq3y/rvs+VKswIEwUSA4hiIzISjv2AhZGdBvlF0kn0pO9TUrOJ+Bn2bQcru3FCH5CvA
	oRfyL14zGt3ztyzEiKzxz7bauzUq6t/KPsJwUF83dOIvJZErB+34zuZp0WXjtBejeRKAfACh
X-Received: by 2002:a17:90b:5487:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b94c8ce5eamr2539368a91.10.1797436945273;
        Wed, 16 Dec 2026 08:02:25 -0800 (PST)
Date: Thu, 17 Dec 2026 00:02:20 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org, anthony.perard@vates.tech,
	michal.orzel@amd.com, jan@xenproject.org, julien@xen.org,
	roger.pau@amd.com, jserv@ccns.ncku.edu.tw, marscheng@google.com,
	eleanor15x@gmail.com
Subject: Re: [PATCH 0/5] xen/sort: sync with Linux
Message-ID: <ayK2DN5dmieaVOdR@google.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
 <255a4581-e525-96d7-aa94-ca660eef44ce@kernel.org>
 <9b205cb4-0f1e-4f7e-9dfb-be9be7f61ffe@citrix.com>
 <ayKpakal9_3Xo0YW@google.com>
 <b78d3c43-b7fe-496f-801f-ae20289851de@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b78d3c43-b7fe-496f-801f-ae20289851de@citrix.com>
X-purgate-ID: tlsNG-720697/1797436948-F952D6C6-DCDD253B/0/0
X-purgate-type: clean
X-purgate-size: 4236
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 03:42:55PM +0000, Andrew Cooper wrote:
> On 16/12/2026 3:08 pm, Kuan-Wei Chiu wrote:
> > Hi Andrew,
> >
> > On Wed, Dec 16, 2026 at 02:13:16PM +0000, Andrew Cooper wrote:
> >> On 16/12/2026 12:16 am, Stefano Stabellini wrote:
> >>> On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
> >>>> Sync Xen's sort() implementation with upstream Linux to pick up
> >>>> bottom-up heapsort, the double-pop and final element optimizations, and
> >>>> the comparison function documentation.
> >>>>
> >>>> Build tested per patch on x86, arm64, arm32, and riscv64.
> >>>>
> >>>> Below are comparison and swap counts sorting 10000 elements:
> >>>>
> >>>>   pattern    old cmps   new cmps   delta   old swaps   new swaps   delta
> >>>>   random       235468     136712  -41.9%      124239      119219   -4.0%
> >>>>   sorted       244460     137425  -43.8%      131957      126872   -3.9%
> >>>>   reverse      226682     140687  -37.9%      116697      112047   -4.0%
> >>>>
> >>>> On arm64 hardware with -O2, calling sort() out of line on 10000 random
> >>>> elements dropped from 7643.3 us to 6485.7 us, a 15.1% reduction.
> >>>>
> >>>> George Spelvin (1):
> >>>>   xen/sort: use more efficient bottom-up heapsort variant
> >>>>
> >>>> Kuan-Wei Chiu (4):
> >>>>   xen/sort: optimize heapsort for equal elements in sift-down path
> >>>>   xen/sort: optimize heapsort with double-pop variation
> >>>>   xen/sort: optimize heapsort for handling final 2 or 3 elements
> >>>>   xen/sort: clarify comparison function requirements in sort()
> >>> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> >> I'm committing this, but there are some corrections I'm making too.
> > Thanks for the review.
> >
> >> I get a sneaking suspicion they crept in because of the new AGENTS.md,
> >> and I'll be submitting corrections to Xen's docs later.
> > I started with a manual version, messed up a few times while splitting
> > the patches, and ended up using AI to help adjust things and run a few
> > review passes to make sure it was ready before sending. So yeah,
> > changes like ISOLATE_LSB() were suggested by AI. Sorry it looks like
> > still didn't quite meet upstream expectations.
> 
> Yeah... IMO AGENTS.md was committed prematurely.
> 
> >
> >> Mostly its around the handling of the Origin tag, but patch 1 uses a xen
> > Would you mind pointing out what I missed with the origin tag so I can
> > get it right next time?
> >
> >> macro which wants undoing (the rest of the function uses bithacks
> >> everywhere so abstracting only one away interferes with readability),
> >> and there's some inter-patch indentation changes which have come about
> >> because of the tabs->space conversion, which I'll take out to reduce the
> >> churn.
> > Sorry about that.
> > I'll try to be more careful in the future.
> 
> No problem.  This is good debugging for AGENTS.md.
> 
> This is what I intend to commit, with all the cleanup, now running
> pre-push testing:
> 
> https://gitlab.com/xen-project/hardware/xen-staging/-/pipelines/3208435123
> 
> 
> The main thing with the origin tags is that git:// URLs are about the
> worst possible option to use.  HTTP(S) are far more useful, and Linux
> has a shortener scheme, so e.g. patch one should be:
> 
> https://git.kernel.org/torvalds/c/22a241ccb2c19962a0fb02c98154aa93d3fc1862
> 
> (Full details in https://korg.docs.kernel.org/git-url-shorteners.html)
> 
> It needs to use the full SHA because it doesn't come with a matching
> name, and 12 digits will become ambiguous in the future.

Thanks for the explanation. Maybe we should update the example in [1]
since IIRC several other commits in git log use git:// Origin tags too.
I'll also make that adjustment when respinning the list-sort patches.

> 
> 
> Finally, for everything like this, the maintainers do get prerogative on
> how to structure the imports when the source isn't clean.  It's more
> important to have clean history than to be identical to the source.
> 
Got it, thanks.
Also, thanks for taking the time to clean up the series

[1]: https://xenbits.xen.org/docs/unstable/process/sending-patches.html#origin

Regards,
Kuan-Wei

