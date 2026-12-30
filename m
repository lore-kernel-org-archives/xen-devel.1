Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7247F606A6A0
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=JZf4vxmy
Received: from list by lists.xenproject.org with outflank-mailman.1552858.1724349 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizvW-0000bN-L3; Wed, 30 Dec 2026 20:05:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552858.1724349; Wed, 30 Dec 2026 20:05:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizvW-0000bG-HV; Wed, 30 Dec 2026 20:05:38 +0000
Received: by outflank-mailman (input) for mailman id 1552858;
 Wed, 30 Dec 2026 20:05:37 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xizvV-0000ax-HH
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:05:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizvT-00DNM0-LL
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 21:05:35 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b3563f5-e002-0a2a0a5209dd-0a2a45088e2e-24
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:05:35 +0100
Received: from [209.85.219.54] (helo=mail-qv1-f54.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b35640e-f659-0a2a45080019-d155db36d429-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:05:35 +0100
Received: by mail-qv1-f54.google.com with SMTP id
 6a1803df08f44-91f0274f88cso97065686d6.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 12:05:35 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92495da04ecsm243146816d6.26.2026.12.30.12.05.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 12:05:33 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798661134; x=1799265934; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yv9NYtgXeAmarH9lPvcsK532+r9LShAcX1uoBgGtSPU=;
        b=JZf4vxmy+7OE52iVkyLbs35ydQi6aLGgrBU2dTq0+IylGd5OZdvpp8zktTs5RZslK6
         6of+MHRANOUZQy1zlkoGAruToYi5TGU5ywHkUQpDn2VA7QnSjZw3YrziPJP/t6O4TuX6
         2jOXY2/cUBTWzZvJIfSi1efnjMeBfx32iDVXw8ZvvfJyLd0t/AFWfKNlJ6qYQRuDVIpx
         6mlSQEg4Wfn5zOQe6CYZCJFRQ9vG4yzgUTu/tx3DdBoGYootT8QSZA4iaETU+0LN8875
         5B7NMefTVXCRnBmuxDJc2Imjbvte4a2P5/uu3PguiPZSPc6kFr9q8jJ/eEvptuQRUvG5
         885g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661134; x=1799265934;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yv9NYtgXeAmarH9lPvcsK532+r9LShAcX1uoBgGtSPU=;
        b=yruz0sDx6miEZ+KBVXeHWbVF8sDTQ8kmWpFVOl6dOxEYuKmUbILqBjS+MfiJPE4b+k
         FOWSjbbOW3s/JTnBBiPIGJ1VniBN4nowmAFrBHEe7xWExAyfGBvPy9Np9zEtVLS1+7AX
         +Z1Baxpzo/kc9mbN64247Ryc6cVQ+42CihFMMS8Oxqk9mvH3C61KTfS5FNvswOWb82aM
         omEpiWlNONOft7/tGBtOFtUasYFsoCYRzmFD2ymy2CPI3I4gBJ89u7QqR3jjzcEIcozP
         g2VQCGkn08ZG12VCw/pRMdw3w+vNe/qAGGMikTOp71g9Y1k2C6s42QP5KRE0nTOTLz+/
         6WaA==
X-Gm-Message-State: AB4q+uGIxAylmGbeM+MS0o419K9UCuKZxbSoOY0D844rttXjoVnwNZoN
	hs7+t97nsUXoAkX9Ymeof9fw+ean9+mpcVsgib6wKQjS4/Oh2Z6ywnNqW4fo7Zdm/bqVKwvR+ED
	VwHhnxlvM9w==
X-Gm-Gg: AZFdTZd3T+xVwXfE6kyTl81LsEMHHgTbWfwTxQsXtND3wdRlZnSTvOE4CRSPS8YiahA
	0oRy954lOzFurXp/GCNvBhZ9LG6ua0JGJRpogV05Pumga5FmDmQxTYrYX0v9/kkj6YcH0kJIjNK
	1zEXLqsApmrcRTwjmmtwEjnqQfTFezW5Wvdv4O+XokaQPBuQOAOXkPz9xsHd/5+P8538nr45y0Q
	/N+H8uTMzQBY/to8xd9QnieQW10hXrnwFZlJ9BvqF2ZX6B65EDRRpW4HeOG/iB0Rja1fvJJ6ZSe
	ndyhLRVP74bPmwurAf8zgWBxfpmALtMAgEtIWettBTkrgj6y+bcaa3RlDkZp+IO8You3Qc0W/z9
	nkWLJKD/23GydWUkJwUzSBy8nFn86shHtojkW6g7pHgZL76U5MOeFZq61qPVYBIdLgEpb56omhR
	buwqlQPN3vOvpCiQWSKLy+i66UKQazOPVgAWNvX0TzlWCJWQBkqgVTUScD2RWE3ox9ui+7mAZRd
	debL0KzsF8AdbwzcgFPFdnmIApnx2sM9LeafPfJcy9OYw7ws5pTVonv5WyAEHoFCANxI4FJ1bR4
	A/SZQkcOYso8+ltl1bjAxJSehjN2of8PFgQGViPZbDjVAghbdEm4JXFo/p7tWDlnre5um7GMO0j
	6/pjz2oyWU8Yn//E2FbK/re2gli9gLS2c1g==
X-Received: by 2002:a05:6214:d02:b0:926:5e7d:3784 with SMTP id 6a1803df08f44-9265e7d38e5mr342766956d6.41.1798661133733;
        Wed, 30 Dec 2026 12:05:33 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: jgross@suse.com,
	anthony.perard@vates.tech,
	Kavitha Daula <kavi@edera.dev>
Subject: [PATCH 0/2] tools/9pfsd: fix directory listing
Date: Wed, 30 Dec 2026 15:05:30 -0500
Message-ID: <20261230200532.44296-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798661135-D614687B-5C7A46D6/0/0
X-purgate-type: clean
X-purgate-size: 469
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Listing a directory on a xen-9pfsd share always fails with EIO on a Linux
guest. Patch 1 fixes that. With it, files can still be missing when the
listing doesn't fit into one response, which patch 2 fixes.

Kavitha Daula (2):
  tools/9pfsd: fix the format of directory entries
  tools/9pfsd: don't skip entries when listing a directory

 tools/9pfsd/io.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

-- 
2.50.1 (Apple Git-155)


