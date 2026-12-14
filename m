Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6C3606A32C
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKcw/Z8g
Received: from list by lists.xenproject.org with outflank-mailman.1530515.1713182 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9u5-0002NR-CA; Mon, 14 Dec 2026 17:32:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530515.1713182; Mon, 14 Dec 2026 17:32:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9u5-0002NK-9R; Mon, 14 Dec 2026 17:32:01 +0000
Received: by outflank-mailman (input) for mailman id 1530515;
 Mon, 14 Dec 2026 17:32:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9u4-0002NE-Oe
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:32:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9u3-00DaZ9-Tx
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:31:59 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b2027f5-2eae-0a2a0a5409dd-0a2a450194f2-32
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:31:59 +0100
Received: from [209.85.210.179] (helo=mail-pf1-f179.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b202796-5bcc-0a2a45010019-d155d2b3c9da-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:29:59 +0100
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso1770971b3a.3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:29:59 -0800 (PST)
Received: from google.com ([118.150.148.19]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4536098esm4159957b3a.43.2026.12.14.09.29.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:29:57 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797269398; x=1797874198; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dpo6d+5ycnswdI7TSIFuQQkhO0G8RIaaGlLGruD/Uss=;
        b=VKcw/Z8gdudzrkHOwRhqcTERAQY8XxVGpblIB7H/8K0L3gYnZOEO987QVy11d66AvO
         7bL0jph6zEOX59QMIVcDGMek1gi7mtKr7GRsuQW3q28HmHQ5SaC8XUZXtsUxrjsVZ+vs
         A4GQ8g5dOMJ/nDszBLJKzNEAeszc8n7tDJbDTdvywtaHVOe7naRlN5UE+qzoLstL+quN
         YHlu0eFddHTroy6Sjfzuc90sJCIpPLA98PCzO+0E11f43hTnLl6MXMLjEiZPIf1ZvYYa
         V92mq7jmUacKkNmej3rAg/BBA1eejkmYBggZ6mCAhsrDqqONLHg7mAUh51eNKpEZO/vy
         NmwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269398; x=1797874198;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dpo6d+5ycnswdI7TSIFuQQkhO0G8RIaaGlLGruD/Uss=;
        b=UTmZLZAAmndnKXh0ttY2ohFa9QEJOgVuQBXiBzZH6hOtnPYCr3JDi6qMWtzGbrdweI
         aKFfBxSoBtcAlX03L+7ekGPNr57BAPXXTw2EG3cJcviidEbeT6ADzz60baiohGf7YsYM
         T/x8CTNRqx07B3fj0vu1rDEgVzNUAaCSqBqv9hIlYIlK6FzDOmAN0GkOeYLDTN3IB1sl
         h9jlcWsY33FwGhYbN/iixVkyAKIwD/PzowyQ0BW6kBiMxY07tjrqQFGmI3+GdA1RzzzE
         Vsxndl4wQlPDADrR4HTSstRIEpE0xOJb4ren2lyyA4ju0R1Z1rMWcKmEB683974d7Mo+
         /sxA==
X-Gm-Message-State: AB4q+uGk0wcxtq0fDp+ChZfpeQbwMWtVuvu79P2iuh68te1Wnh+FsUN6
	Pu0jVhCssVp43HTDqJjNbUUmS2pihce1VbydN2hJdyueVtjSY8uaRFYM0Baz7g==
X-Gm-Gg: AZFdTZfzSM6zLOry+Zus00Mr2PySgXan8sl2AGRKib/j+jwLoKWjvTqqnPNEsPcfXd2
	DNGOTO0BHlMaNGGoUYttof6e0Bi+5LqGH1hcwkc3PSY0TbiGk4Qo5iLygFqaEeZWFmx7e/It4oz
	eqfp+oxQzY4D7rsmpg7BPr3rxyYmi6lB6EHjfjRiojyZm4ruQpC63pDV7nfoaeXaBpaonA9gf/a
	JF69IIdjICxUyGzAbOOjmXPsIEJ8OL4+wGAzeB4LU5YR78rVzf8EhZO6QMFuij2Soz8QXhjldq9
	6Ub0aIdwsOoXcWN3fMqw1YpT1PUSL0PnKDXb23F/xBYUnTDm4YnZFCm7+AdJAGLAQyFoABFkm7C
	KSDkkC2XBcAo58wBq5bQ6M2kgVg3zLXvIJRfFYcH9eaXwskD7BbrBaVZyYTSuBDo9bLtDMK+bem
	+okPoEGrGWOHKrZZ8VFusFGnM6xNLGkqHhsCR/yQFc5NIBryI6AlrkDnEzg3IUa1kT9GBctGcsW
	czRkz4+9ydwhC/yipb5F497YiGkeNb/7Cz8hI71H2eIHvPTV8D7zthMF1rb7V26OsBZftgsikuV
	ggP4PWfx8a9nDn/xH2D4h1DVeaWelw==
X-Received: by 2002:a05:6a00:1d9c:b0:8e0:bbc2:c06f with SMTP id d2e1a72fcca58-8e983a54f81mr5057937b3a.21.1797269397616;
        Mon, 14 Dec 2026 09:29:57 -0800 (PST)
Date: Tue, 15 Dec 2026 01:29:53 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com, anthony.perard@vates.tech,
	michal.orzel@amd.com, jan@xenproject.org, julien@xen.org,
	roger.pau@amd.com, sstabellini@kernel.org, jserv@ccns.ncku.edu.tw,
	marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 0/4] lib/list-sort: sync with Linux
Message-ID: <ayAnkU2HD2ttzBud@google.com>
References: <20261214172623.1971161-1-visitorckw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214172623.1971161-1-visitorckw@gmail.com>
X-purgate-ID: tlsNG-d62444/1797269399-4F54D5FD-0AD88150/0/0
X-purgate-type: clean
X-purgate-size: 1722
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 05:26:19PM +0000, Kuan-Wei Chiu wrote:
> Sync Xen's list_sort() implementation with upstream Linux to pick up
> the improvements accumulated since it was imported. This removes the
> pending array and MAX_LIST_LENGTH_BITS, reduces cmp() calls with a 2:1
> balanced merge strategy, documents the ordering requirements on cmp(),
> and drops the dummy cmp() callback in merge_final() that could deadlock
> vgic_irq_cmp().
> 
> Build tested per patch on x86, arm64, arm32, and riscv64.
> 
> On arm64 with -O2, list-sort.o .text shrank from 972 to 799 bytes.
> Below are timing and comparison counts on arm64 hardware sorting 10000
> elements:
> 
>   pattern      old us    new us   delta   old cmps   new cmps
>   random       5789.8    5497.1   -5.1%     123630     120932
>   sorted       2286.3    2018.4  -11.7%      71719      65344
>   reverse      2017.9    2045.7   +1.4%      64640      68272
>   equal        2259.4    2077.6   -8.0%      71719      65344
> 
> George Spelvin (2):
>   lib/list-sort: simplify and remove MAX_LIST_LENGTH_BITS
>   lib/list-sort: optimize number of calls to comparison function
> 
> Kuan-Wei Chiu (2):
>   lib/list-sort: clarify comparison function requirements in list_sort()
>   lib/list-sort: remove dummy cmp() calls to speed up merge_final()
> 
>  xen/include/xen/list_sort.h |   9 +-
>  xen/lib/list-sort.c         | 254 +++++++++++++++++++++++++-----------
>  2 files changed, 185 insertions(+), 78 deletions(-)

oops, I intended to send the sort patchset after the list-sort one, but
accidentally sent the list-sort patchset twice. Sorry about that!

Regards,
Kuan-Wei

> 
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

