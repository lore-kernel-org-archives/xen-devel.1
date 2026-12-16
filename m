Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A31A606A320
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNyIqaJ9
Received: from list by lists.xenproject.org with outflank-mailman.1534639.1715902 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdr4z-0006z8-VU; Wed, 16 Dec 2026 15:38:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534639.1715902; Wed, 16 Dec 2026 15:38:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdr4z-0006z1-Sb; Wed, 16 Dec 2026 15:38:09 +0000
Received: by outflank-mailman (input) for mailman id 1534639;
 Wed, 16 Dec 2026 15:38:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xdr4y-0006yv-FN
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:38:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdr4x-003AR0-Jv
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:38:07 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b22b05d-e002-0a2a0a5209dd-0a2a450bb75a-4
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:38:07 +0100
Received: from [209.85.215.181] (helo=mail-pg1-f181.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b22b05d-b7e8-0a2a450b0019-d155d7b5c9da-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:38:06 +0100
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-ce1a6b24b52so1156545a12.3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 07:38:06 -0800 (PST)
Received: from google.com ([118.150.148.19]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3dae6372esm3062359a12.7.2026.12.16.07.38.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:38:03 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797435484; x=1798040284; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQB+k5ShlhrmRvovvr+1/afp+wPwaODcMsVzWiiFXeQ=;
        b=VNyIqaJ96HxGqbZDedSVweyygNiPj8diJS7+m2xLl4FrVkn9yDgxDxExeBu9U/QfQX
         oWZmMdtoVDgIpd+LyNEDNfq+4EjgCjDqi7wUS1clDzfRfWSeJaW7QxnQmoJIKFrq0ztX
         tfv7Sl5kTtpBbHcJQDBR7oqz5V7DDSIexlJRapVM+Nbvm1KMmNQ69MvixXpMZASln9fg
         Hdh9AIj5iMkjmXHLAraYJCM2gHw+qpNO4zXyY92C7jLdvf/1lIky6JE7rKuGP8xzJuwb
         XopNJns15veMAIWsvx4ESpJIVldo7XnUasBuW0UNx5gAZwGMXE9fFoHdp1FSmX6uVYOl
         DfOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435484; x=1798040284;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQB+k5ShlhrmRvovvr+1/afp+wPwaODcMsVzWiiFXeQ=;
        b=jYsE1vs6mHE7e2KepQbw6JLxNPsCNCWRTvL3h/UtzteVUbMct4kiAJ/pbK8z5Uq+cx
         HJLCDiP7imS7Cwc5Si0ncg2glKqeQSC8aSF95T1ORKm5Lc6NjjF3IsN4UQE6Ly5J2Maj
         gNnHp5zzr5jSaDyZz9MVKWqiNg+wKhkQvz0swMOWmWTfcHFYYyDRbpPZHaC4NrybJRg+
         qK7VjjfrkMN1F+qTLiC5DUfVbG8Qy5PgxIT7lmrh0Aofrh46JzuKsSVL7anftOK9Lyo5
         ulXGik+9cszB6uiznbPc1i4Lyk0cuJyEweFOsw9OYLjIlVfT1ae8lBKDxOZ3GTtp6WXm
         rpyw==
X-Gm-Message-State: AB4q+uHH4Y++GheMwS2smMUt24O0TLiRRPWje5M2rLhYzkbSxMYh9D/V
	VtZWfuIWcT81P0FZ1CnmvzPGjUZhS5wMFQk095F5XWoL5g5bORlaXXSj
X-Gm-Gg: AZFdTZf3RhYqeJ/JBhzrT5/w2tFHOvQ2zKSDF43AlQcTwfpPQeYuxDiiQtMf0AWrwtT
	LYJB3tRBStrSdH41utOzGeD2F0LpLG/jzu1pUKgO8OXOgaZPvTCysrlDiTm5KZZKlrhOOPxSnhv
	j5gi2cXG6OldCqRTHE0i/NZjtiPnFqs1ESDa9p50qGlKQqrOn9qzDFAoD87YRWJhPga8ZhUC+q0
	6jSvIbmIrGYEwqxjDPS35sHqll8OPNn2mc46zks6HKX6uGyUj5AlUSWBj9Bi7g+gb+GdR3RQvJF
	57rFl5Ucg0R8Xk7Zw5F0HN2nIZ8+NbBm3+tOs57wF3hos0g6dVAEpqID6Kp9+v3cck3OStoph8n
	gSlBh3XNTytvQVJbvrJzwTUBEnJEnKtKlNoCaEtLNo4qEJ/9/j5m+8Xy8oZEyXaenQacaOun4/e
	txZE4ICGnGEYKNihnxujBuE42yR5torfag1OFq729Juzqzg0aWNbqtGk8422Q5wibVX9RJkZweH
	RNAzLNAOvyXCYeSEDWhck8GCnDh2JPVGD6oP4/tT45ft6eL9jP5teN2jubKyEOZoNqKtrrCh69M
	h+v13eIVqXHELjqnp9FnpSJaBWX0QwHRlSyU0dDG55bn6oA6I2s=
X-Received: by 2002:a05:6a21:e10f:b0:428:5c89:aff8 with SMTP id adf61e73a8af0-4285c89bc4cmr2614720637.39.1797435484218;
        Wed, 16 Dec 2026 07:38:04 -0800 (PST)
Date: Wed, 16 Dec 2026 23:37:59 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: xen-devel@lists.xenproject.org, anthony.perard@vates.tech,
	michal.orzel@amd.com, jan@xenproject.org, julien@xen.org,
	roger.pau@amd.com, sstabellini@kernel.org, jserv@ccns.ncku.edu.tw,
	marscheng@google.com, eleanor15x@gmail.com
Subject: Re: [PATCH 5/5] xen/sort: clarify comparison function requirements
 in sort()
Message-ID: <ayKwV6VGrLNMmhUL@google.com>
References: <20261214172708.1971765-1-visitorckw@gmail.com>
 <20261214172708.1971765-6-visitorckw@gmail.com>
 <2e4994d3-c276-4e7a-9d00-7983b12bd801@citrix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2e4994d3-c276-4e7a-9d00-7983b12bd801@citrix.com>
X-purgate-ID: tlsNG-42698a/1797435486-AA0C59EA-98ABD0D5/0/0
X-purgate-type: clean
X-purgate-size: 3034
X-Spam-Status: No, score=0.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 03:28:35PM +0000, Andrew Cooper wrote:
> On 14/12/2026 5:27 pm, Kuan-Wei Chiu wrote:
> > Patch series "lib: clarify comparison function requirements", v2.
> >
> > Add a detailed explanation in the sort_r/list_sort kernel doc comment
> > specifying that the comparison function must satisfy antisymmetry and
> > transitivity.  These properties are essential for the sorting algorithm to
> > produce correct results.
> >
> > Issues have arisen in the past [1][2][3][4] where comparison functions
> > violated the transitivity property, causing sorting algorithms to fail to
> > correctly order elements.  While these requirements may seem
> > straightforward, they are commonly misunderstood or overlooked, leading to
> > bugs.  Highlighting these properties in the documentation will help
> > prevent such mistakes in the future.
> >
> > Link: https://lore.kernel.org/lkml/20240701205639.117194-1-visitorckw@gmail.com [1]
> > Link: https://lore.kernel.org/lkml/20241203202228.1274403-1-visitorckw@gmail.com [2]
> > Link: https://lore.kernel.org/lkml/20241209134226.1939163-1-visitorckw@gmail.com [3]
> > Link: https://lore.kernel.org/lkml/20241209145728.1975311-1-visitorckw@gmail.com [4]
> >
> >
> > This patch (of 2):
> >
> > Add a detailed explanation in the sort_r() kernel doc comment specifying
> > that the comparison function must satisfy antisymmetry and transitivity.
> > These properties are essential for the sorting algorithm to produce
> > correct results.
> >
> > Issues have arisen in the past [1][2][3][4] where comparison functions
> > violated the transitivity property, causing sorting algorithms to fail to
> > correctly order elements.  While these requirements may seem
> > straightforward, they are commonly misunderstood or overlooked, leading to
> > bugs.  Highlighting these properties in the documentation will help
> > prevent such mistakes in the future.
> >
> > Link: https://lkml.kernel.org/r/20250106170104.3137845-1-visitorckw@gmail.com
> > Link: https://lore.kernel.org/lkml/20240701205639.117194-1-visitorckw@gmail.com [1]
> > Link: https://lore.kernel.org/lkml/20241203202228.1274403-1-visitorckw@gmail.com [2]
> > Link: https://lore.kernel.org/lkml/20241209134226.1939163-1-visitorckw@gmail.com [3]
> > Link: https://lore.kernel.org/lkml/20241209145728.1975311-1-visitorckw@gmail.com [4]
> > Link: https://lkml.kernel.org/r/20250106170104.3137845-2-visitorckw@gmail.com
> 
> Wow, this is particularly mangled, even in the Linux history.
> 
> I'm going to clean it up back to what roughly what you emailed out for
> Linux, rather than what eventually got committed.
> 
In my experience Andrew Morton usually prepends the cover letter to the
first patch of a series, which is how it ended up like that. When
porting it to Xen, I left the commit message untouched apart from
adjusting the subject. I'm a bit unsure where to draw the line on how
much to edit when porting patches from another project.

Regards,
Kuan-Wei

