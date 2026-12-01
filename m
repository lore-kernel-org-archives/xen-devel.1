Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2A2606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=bDXWqp9u
Received: from list by lists.xenproject.org with outflank-mailman.1508848.1701694 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQvj-0000c6-Bn; Tue, 01 Dec 2026 16:42:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508848.1701694; Tue, 01 Dec 2026 16:42:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYQvj-0000bz-8x; Tue, 01 Dec 2026 16:42:11 +0000
Received: by outflank-mailman (input) for mailman id 1508848;
 Tue, 01 Dec 2026 16:42:10 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <luca@edera.dev>) id 1xYQvh-0000bt-Uw
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 16:42:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYQvf-005vEw-Fq
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:42:07 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef8bf-2eae-0a2a0a5409dd-0a2a450ba028-48
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:42:07 +0100
Received: from [209.85.128.45] (helo=mail-wm1-f45.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <luca@edera.dev>)
 id 6b0ef8df-b7e8-0a2a450b0019-d155802dd497-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 17:42:07 +0100
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so112358965e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 08:42:07 -0800 (PST)
Received: from framework13.home ([2a01:e11:3:1ff0:831:b00b:e409:f875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc184d8dcsm170234215e9.1.2026.12.01.08.42.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:42:06 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1796143327; x=1796748127; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4NBTSsytQpdbnVSv7AMPuhlNCM9jFNtvKjjrQcoyqsw=;
        b=bDXWqp9ujAj2T7yJyMu62tUkJzS3fgc7auf0yshGfIO/Ei4j1J4EwdxnHiz3EvLMwd
         sZMGVFh4fOnErO+mmIPIwLhn1hjqjUERT9OGcbkHAWa5mzcsju0Q+n8R//zui3R4tUGi
         Cur1HSmAj4lGvw/K1k7rhIMDzou56ZWz9SUSPH3OaRQ05zTloancroYkAbvrlOgJrjo5
         0TskE9V/RJVlgsQiPdpWcLynqOYs0fUuyHKvkOgxHOwjwSJK9PLEaM5D5A3Jn53h0ny1
         3icSvPlgDeZFct+X0wa1WjLjRhSCut7rzdt+sEZcHS4WkmxQUnEpxa3vDF4deq/AHdE9
         HcOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143327; x=1796748127;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NBTSsytQpdbnVSv7AMPuhlNCM9jFNtvKjjrQcoyqsw=;
        b=ctS9uDXql47Mou8dvwlfgs3TrGo9Ldc6BmCKJu5xH5Dp/XPaoBYeAwqqxu4LVNh4Aq
         lz6VqOZjWm2fGHb0xE8+ATFJPhkCEtGeSH6ii97nVrd0cAVzTRl+VkDwQGPxfSm/3FCn
         BHYCNzJiF9M7DA6sWsbrb1vf0j4dRodynjeQeeFjmDLJOFeFDMaAHek+o/CU8v/MWqiv
         m5sUyrjgi7NTtwPNwahNf66Eoaji0qoeBCZEuwduWBLRJ0QjuS9DTuu1DiO/Ys2YEfPu
         G44g0vJgwfPBCuDVJyLnuXYfdWnqAAp6suU/NicVwFT34JO1QAHHKLC6QWNNXst51wqL
         QfZQ==
X-Gm-Message-State: APuU4Z+bycb/g+ov/kcDXDjluOIwbtvThXOxwx3NqQi1hnOOo8VIC6HR
	1qhe/w/GudWS1n6RxFQP/iqhQfA9Q+bjKJzgiArYLiVNCeaA87EVz/opmoNib3qBNsGC3eTmeC4
	4nZGIRrM=
X-Gm-Gg: AZFdTZcLedpftGYNPX60LYBSu5rAQvlo1RtnYV2Gb/r3W6r3EqrE+ik8y/ru9yzcYQ0
	4f+eIanHIo7jrXieCrhHCIEd3RX3B5VhbgFDOP6BboVNFWnSk3dm8oUV/qlUR+4qx5UIQnLX4uV
	f4Mqf9ehpyj2VFFMeqhaWWIXQsSz084IdKpgE6fBTMXxhbUuau6L4j58RJ/XU4VNwR3p76OFnb4
	SE6uBKsZbllvyLq5QTLA48JC2BQx7ttZl+cQCqWp9WczikDENKN7jLPpl5MGt1UMTl1TYBo8YTP
	ygNJoVCaJiFDWvsu+GdwnnFjFJZJxSqS49xe7UHcKt+UYYhZZbLux2e9Va7i6E9K43LpyCe+Z4A
	IIgzaZ9Pd/of1o9NgB50e6F1xO8+hBHg+gD1ZZHB5k6cecy8dd0OhZbnK/1MaWvCheVbLv3poPQ
	Zkvl7wnNNGb2pF4+RC9B/toZ2DzOnKbUNcwm100jQ3Wo4x85hfVi0Fjf5hKhbgya7tc/6iEox5F
	Ir3+cjUEGiGwH2KxRR+KwLXn/jhwiNshGTISUFjD5GAbwUu69uguH9Qtt6RLNFFmaZnD0B9evQJ
	jwrPbScF6mAKKGmKPwK8bdcmaA==
X-Received: by 2002:a05:600c:4ec9:b0:4bb:6a5a:782d with SMTP id 5b1f17b1804b1-4bb88925fcdmr765635595e9.17.1796143326894;
        Tue, 01 Dec 2026 08:42:06 -0800 (PST)
From: Luca Di Maio <luca@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: Luca Di Maio <luca@edera.dev>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Alex Zenla <alex@edera.dev>,
	Andres Rodriguez <andres@edera.dev>
Subject: Re: [PATCH v2 0/4] x86/HVM: batch the flushes of grant unmaps
Date: Tue,  1 Dec 2026 17:41:51 +0100
Message-ID: <20261201164155.836246-1-luca@edera.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261106080859.2285309-1-luca@edera.dev>
References: <20261106080859.2285309-1-luca@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1796143327-19EC69EA-9BE4675C/0/0
X-purgate-type: clean
X-purgate-size: 271
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

A gentle ping on this series. It's been a few weeks since v2 was posted,
and it still applies cleanly on current master.

Please let me know if there are any further comments or if anything else is
needed from my side to move this forward.

Thanks,
L.

