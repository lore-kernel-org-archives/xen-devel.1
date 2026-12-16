Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3E3606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1iXn68F
Received: from list by lists.xenproject.org with outflank-mailman.1533775.1715499 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdhTE-0001Pl-5d; Wed, 16 Dec 2026 05:22:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533775.1715499; Wed, 16 Dec 2026 05:22:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdhTE-0001Pa-15; Wed, 16 Dec 2026 05:22:32 +0000
Received: by outflank-mailman (input) for mailman id 1533775;
 Wed, 16 Dec 2026 05:22:31 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xdhTD-0001PU-65
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 05:22:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdhTC-001wNi-AF
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 06:22:30 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b221ff2-8faa-0a2a0a5109dd-0a2a450aa91e-16
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 06:22:30 +0100
Received: from [209.85.210.169] (helo=mail-pf1-f169.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b222014-f2d2-0a2a450a0019-d155d2a9e508-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 06:22:30 +0100
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so964025b3a.1
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 21:22:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2039:4:535a:675a:db79:a9f8])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a59d407sm3822125b3a.46.2026.12.15.21.22.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 21:22:27 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797398548; x=1798003348; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=McnkoytRTdge2wUASw3AQ0x4vJj5nTFeQPiLDoAuQrU=;
        b=p1iXn68FEAx9WkcF2yiOU37/CLU7gnztdOX8UOulJwJvO9ADsZ0xu1BNSj72mbU+t9
         fcgPiE0JfYsALC9wL54d6bIHHFUYtO9Ik3tv9yyB23T1c3bHMQn57XatDcFajo+3f3A9
         ct7v61NrbhaNOc/gdORhUdJr4sfB7g+ciFR2+3QijEjekFqTq/1wPtQH+ZuXh+6kcttv
         fqqm3FGCujj9R26Jj+FJGZScsL5HP87z37Gv7Mgs+vcMQod3Isbpv6/es/XV6TrNW/4A
         KEXxdLMyjiz6weGk6wpaUgVDQjRrCDjobX+FTdhM0O/kLx6NxaQNBxX+p2nIwkvRqDxo
         kVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398548; x=1798003348;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=McnkoytRTdge2wUASw3AQ0x4vJj5nTFeQPiLDoAuQrU=;
        b=Mhwnw1FXILfvHwuZyXV+wnPhKgU8DeaN4NHh29W8C0EqGtpitTjQjf4+lzY0HREzIt
         So0Km1ixFU0j1/ZhiPWqIJcijff3vW0lYdwwV2mSVA2uihroUlkbVbzD/SdvZaPUI2UU
         Vjh+ZEXZ8kpige1Woywkp2YsZBUa3p3HDg1Kg2FI0sZ6N66TdcvXW0tiQvg9wchJ5hAZ
         CW4p8J4rSSzbNNTRJhBznkwrhgqjJpu3/NCDLGQsxG8qEBTIdzDXrpAxWZjtbm7ahNiN
         MHeDnCtVsIJged+whxyKLABbLEiYcjEPfMYKKrThgFJL5dUEQGp3jlGMgD4GtqfYGE6L
         rIMw==
X-Gm-Message-State: AB4q+uEXsVnYaJviKcVFiyhisxpyjzUcR2WVhh7Pjd3QhmtU7BSb6zxH
	Zw22Kb7f1MrEX92MFTUo8Ka73NKur3DLCJIbVddsS7A0ZZfSRY6Jco5L
X-Gm-Gg: AZFdTZd2exoLbD1m1V0dGoYdxD9mnQp7gmgNOtnOz+d5Pdo5MhShdYPjkGzWFKUKsjm
	fj4YH16vKoEeys1izlfBXClPthxAHbz1GyQr4nmSnmMvMAyDeLEjv7HjdcTdnL0G3PgPHxLHkYO
	ysN8umwIfY1S/Dwfvd/Mt7GgXiphxbyfFOPOEm8UpNlJQ8N5wYZzVIn6lR8R39aQMpcgMcvP7xD
	8de+Z+WxdfoEMmLvkOvf1qDHkeCMnx/VY6t/wxhNJOCTzs0A0BzCH62pisxgbqFHax8TOcgMfAX
	3EApLzcZbhT7/WrItAvHU3yaDpjoLZ7mnywfZNpwlC8kduiXMN3859qvDwDhRPlAMFvT/fRU0WM
	6LILeMKt8C33+2Qmi9kIH2/aHNIjzvF5oEblIYqNlbWdaNRHCoKVsBzZl1byhFglOr2pj6TqGgR
	uVf+0d0Po6NPehZgftpC9pKLDtcTUSyibxvU60Wf3lu4gJ2FtHJpOobqPnjNapXCN91D8EtdKKK
	Vl5v6agfMyP4AD5+iwmAE8sZ90rlNrBy1QpqWENN8dVLPyrY2R4RovMQeIA96UyXMt9h71Ouq7Q
	ZCUcFNfGpOaV9MDIY1qzHFOqK5CTfvhFlIRdM/EPEYbYDCTFw9env1Q5IwCpeq3cSdQB/8QyYna
	E2nRZg8Xv6g==
X-Received: by 2002:a05:6a00:13a7:b0:89a:8a44:5db5 with SMTP id d2e1a72fcca58-8f0a42bff05mr1026441b3a.44.1797398547992;
        Tue, 15 Dec 2026 21:22:27 -0800 (PST)
Date: Wed, 16 Dec 2026 13:22:23 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: xen-devel@lists.xenproject.org, andrew.cooper3@citrix.com,
	anthony.perard@vates.tech, michal.orzel@amd.com, jan@xenproject.org,
	julien@xen.org, roger.pau@amd.com, jserv@ccns.ncku.edu.tw,
	marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 1/4] lib/list-sort: simplify and remove
 MAX_LIST_LENGTH_BITS
Message-ID: <ayIgDzvHSY_ut6aL@google.com>
References: <20261214165937.1940511-1-visitorckw@gmail.com>
 <20261214165937.1940511-2-visitorckw@gmail.com>
 <f21ea1b5-a2f5-7f11-5ef7-4673173797d7@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f21ea1b5-a2f5-7f11-5ef7-4673173797d7@kernel.org>
X-purgate-ID: tlsNG-4011c0/1797398550-51AC4CFC-DAED1C60/0/0
X-purgate-type: clean
X-purgate-size: 2900
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:49:00PM -0800, Stefano Stabellini wrote:
> On Mon, 14 Dec 2026, Kuan-Wei Chiu wrote:
> > From: George Spelvin <lkml@sdf.org>
> > 
> > Rather than a fixed-size array of pending sorted runs, use the ->prev
> > links to keep track of things.  This reduces stack usage, eliminates
> > some ugly overflow handling, and reduces the code size.
> > 
> > Also:
> > * merge() no longer needs to handle NULL inputs, so simplify.
> > * The same applies to merge_and_restore_back_links(), which is renamed
> >   to the less ponderous merge_final().  (It's a static helper function,
> >   so we don't need a super-descriptive name; comments will do.)
> > * Document the actual return value requirements on the (*cmp)()
> >   function; some callers are already using this feature.
> > 
> > x86-64 code size 1086 -> 739 bytes (-347)
> > 
> > (Yes, I see checkpatch complaining about no space after comma in
> > "__attribute__((nonnull(2,3,4,5)))".  Checkpatch is wrong.)
> > 
> > Feedback from Rasmus Villemoes, Andy Shevchenko and Geert Uytterhoeven.
> > 
> > [akpm@linux-foundation.org: remove __pure usage due to mysterious warning]
> > Link: http://lkml.kernel.org/r/f63c410e0ff76009c9b58e01027e751ff7fdb749.1552704200.git.lkml@sdf.org
> > Signed-off-by: George Spelvin <lkml@sdf.org>
> > Acked-by: Andrey Abramov <st5pub@yandex.ru>
> > Acked-by: Rasmus Villemoes <linux@rasmusvillemoes.dk>
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> > Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> > Cc: Daniel Wagner <daniel.wagner@siemens.com>
> > Cc: Dave Chinner <dchinner@redhat.com>
> > Cc: Don Mullis <don.mullis@gmail.com>
> > Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> > Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
> > Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 043b3f7b6388
> > 
> > Define list_cmp_func_t in <xen/list_sort.h> with non-const
> > struct list_head * parameters instead of casting cmp, since
> > vgic_irq_cmp() locks the elements. Use Xen's __nonnull() macro and
> > replace the now-unused <xen/lib.h> include with <xen/compiler.h>.
> > 
> > Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
> 
> 
> This patch is more than 043b3f7b6388. It also carries:
> 
> - f35a1abd9e7a ("lib/list_sort: fix kerneldoc build error")
> - 9dbbc3b9d09d ("lib: fix spelling mistakes")
> - the list_cmp_func_t typedef from 4f0f586bf0c8 (minus the const)
> - "cacheing" -> "caching", which is in no Linux commit
> 
> Please list them in the Xen paragraph. With that:

Thanks for the review.

I folded those minor fixes in while splitting the sync from the latest
Linux version, and forgot to mention them in the commit message. Will
fix that in v2.

Regards,
Kuan-Wei

> 
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> 

