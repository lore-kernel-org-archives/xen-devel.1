Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE9E606A334
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSeHgt3p
Received: from list by lists.xenproject.org with outflank-mailman.1544644.1719839 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnIQ-0001ZM-04; Tue, 22 Dec 2026 00:00:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544644.1719839; Tue, 22 Dec 2026 00:00:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnIP-0001YX-P1; Tue, 22 Dec 2026 00:00:01 +0000
Received: by outflank-mailman (input) for mailman id 1544644;
 Tue, 22 Dec 2026 00:00:00 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xfnIO-0001SM-4n
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 00:00:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfnIN-00Ahac-9t
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 00:59:59 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b29bd19-e002-0a2a0a5209dd-0a2a4506cdda-38
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:59:59 +0100
Received: from [209.85.128.43] (helo=mail-wm1-f43.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b29bd7f-195a-0a2a45060019-d155802bbc66-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:59:59 +0100
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so1762835e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 15:59:59 -0800 (PST)
Received: from bala-Latitude-5580.. ([129.0.189.183])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm248039785e9.14.2026.12.21.15.59.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 15:59:58 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897599; x=1798502399; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huk2xXtHoAsm8WKIAOdeRG9KWNnu3+JZS+HxLD1m7lQ=;
        b=KSeHgt3pcKyafjw2Cxmxaxnsha3McLso8xYLkATA7HON+VXdw1huBamPvVQRC2lHHQ
         NDTwcBKL+y4BqCiqg0X3SZvKfTpiOwd1ertGSStZ4jHDGBtLTJyK3xNTdpMnAkWUEdRP
         UYgRmOrxljDUZTC+iMriyRhSOSymaU+YjBYKAgV/L73K3/jRWMk1p1Z3QmDplzAn0Vpw
         Ye15+/fGvzlpy5kTNYHxVtFDruePT9yB92PUBT1v4Lq+sHeGGb1ZbN1gzaPS3MAPZ42j
         knKBbxfusquZcCCg3jo/0voP2zGWH02wGXnZZAzYyRM320XMxl7zwLTfZG0TzQIUsqpj
         3Qtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897599; x=1798502399;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huk2xXtHoAsm8WKIAOdeRG9KWNnu3+JZS+HxLD1m7lQ=;
        b=eudQwOILoRAIwMR9BBfFG5YHM3RF99UMnG7LEkQsTJM6d7QA0SpgGYYUVg/S6xochl
         A5OSeKxG3mmfSqSJnEJ7pRi2t3wIfoERb7yIXk1mBriDsKKSkDP2cJrN4iEwS3Hg5LU3
         SpXfjLgKcJTFCp6k1E111Rd5USTTTHoUI7FT8IjSQIl0vqBWaEvzpuIdiFog7gahz/1l
         fq9NaZZb37swLBg19Zj3aMIusbac0g/bU62MTGVcGJd9o9tM60nJb9Jcd2uYvc0iAk6V
         H5k3JZTOlbsixycQ08f/Z4SyvnQ0+LwmXZ6ff9qHQXvbMB89S9c2TkZE3IXLHAffDsBV
         5PVQ==
X-Gm-Message-State: AB4q+uHtPylcYVIh12Ya2QY4Lvk0bOQ8R5ple29u3hO2On/Oy7AwrcFu
	gxPuy8zRRn1DNUFbhKlWnh2uw6HTolA6nvlV3COQvZJbwLGFzeYP07wl
X-Gm-Gg: AZFdTZfKjrRU5yTmHjlM8RHkBM/G058aGIc9ElrYdiCBSVipbIGfhUJ+9eLnBdUShVh
	ml/BLi1WB/CbymQt6+fKg7pstP3fUTH/QN5yh+Fvfb9LphlYA3jTG+LLbkMwNwc0ymehEabqdky
	GSwETmJmbVHc7ZL8kOSITzqfFWRW0/lZof7p4R41AP3Cr6iOaLsGXkrWYjAAiA72yiDv8FRqENC
	Jpc2dvCRGjLc9jVeex+mRTIuoBjMutQ3hvHocxA8NvjXBcYrIdoIx8VE3uUh2dz7gaiSUnWkZIo
	NZYeJ4cpGua+7hSBLX8y62m8RlA/EAagoJOi4vr5BAF/uzEjW8ezvcyCzW3nKQ7xsMFjnRX2pKw
	xNy0FqueITsH6i/J8w7ryKrRHLDTmptkxKEGPKns1ostAm8y1u0WqJy0Np4EB5Rf6yyqBaCnUeh
	2m2gZ2uFCFL/yoYI5EEgGKTqVZhSBL5SzmFt3HvUEPa9XBF9VM8Cc/YOzKCqjqjwMXa4DH0Npla
	KShm6QCIFyXHsbVL5aoAyqnxR4gKf+g8mVeZRQEdfuqbKUFEUSuETuvkDjHv451Vt3+GzobyiEf
	ZuxOgIjeMkDRztptuneIXsDWl6lQ/CEHIiot/YC7c74V2+0bptIq1/ukaU60/ItwrQK6rEAYgZI
	XH7ZfuSA=
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id 5b1f17b1804b1-4bdcf8e4c44mr5724745e9.33.1797897598532;
        Mon, 21 Dec 2026 15:59:58 -0800 (PST)
From: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
To: Teddy Astie <teddy.astie@vates.tech>
Cc: xen-devel@lists.xenproject.org,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>
Subject: Re: [PATCH] tools/xl: Don't wait 1 second with "xl create -c"
Date: Tue, 22 Dec 2026 00:59:53 +0100
Message-Id: <20261221235953.3701756-1-balaandeguefrancoislionnel@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <1797593552.8631fc262581453bbf619ec5b2062170.1a288ecd81c000ddb7@vates.tech>
References: <1797593552.8631fc262581453bbf619ec5b2062170.1a288ecd81c000ddb7@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797897599-1FECC77B-3D4A7ADA/0/0
X-purgate-type: clean
X-purgate-size: 781
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Teddy,

Thanks for the patch.

Tested on staging 28bd01fa26a3 with the patch applied, with a busybox
dom0 on Xen running nested in QEMU/KVM, and a Unikraft helloworld PV
guest with on_poweroff="destroy", so that the command returns when the
guest powers off.

I put two xl binaries in the same dom0: xl-before (staging, with the
sleep(1)) and xl (staging + your patch). In every run, the console
showed the full guest output, from the first line of the Unikraft
banner to "Hello world!".

xl-before (3 runs): 1.13s, 1.08s, 1.14s
xl (6 runs):        0.14s, 0.09s, 0.11s, 0.09s, 0.10s, 0.11s

So the patch saves about 1s per `xl create -c`, and I saw no lost
output in 6 runs.

Tested-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>

