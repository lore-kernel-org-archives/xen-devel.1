Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F1A606A680
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJXmgRjI
Received: from list by lists.xenproject.org with outflank-mailman.1530344.1713003 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Ow-0003ky-Dk; Mon, 14 Dec 2026 16:59:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530344.1713003; Mon, 14 Dec 2026 16:59:50 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Ow-0003kr-8v; Mon, 14 Dec 2026 16:59:50 +0000
Received: by outflank-mailman (input) for mailman id 1530344;
 Mon, 14 Dec 2026 16:59:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xd9Ou-0003kX-KS
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:59:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9Ou-007gzN-1E
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:59:48 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b202072-2eae-0a2a0a5409dd-0a2a4506e072-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:59:48 +0100
Received: from [209.85.216.51] (helo=mail-pj1-f51.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b202082-195a-0a2a45060019-d155d833b8a4-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:59:47 +0100
Received: by mail-pj1-f51.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so1621201a91.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:59:47 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b57fbbbsm755134a91.10.2026.12.14.08.59.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:59:45 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267586; x=1797872386; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAhbckHLSaoekL6f2UVS0R3CJVyLi/Y47fW8Dta2+hs=;
        b=VJXmgRjIMRcT+s9SuE25ldZsXgeYKGxwZVnJHLvpBCyf4LG6bY0i7E0d1AL8BCb+qY
         dmWG4trBJfPrq4bj+XaWKOwq7L0YyhItVlBj93B0YuD1Do2NjzAXMTeFqsJqWRgD8rzN
         TRlC6kHj0WuZmPE5oAfCnrOx9MEW8p94Qe2nL0DxVjANcEJRhWrzO9BXZgSjmszoYXLr
         hGnT6riAVqwTIqDUmbi0IyZG87CzhKUu57Tp/Ly8mn/ShhQtdNPsNl/Q5Lzqtf0EoddL
         GAMh4oyWsWUuiGPnlWtc0JdBQ8Gxq2KzaKRjN7jdMIe9GaSvv2GyxQpHjHi7BnttuGjK
         XsCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267586; x=1797872386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAhbckHLSaoekL6f2UVS0R3CJVyLi/Y47fW8Dta2+hs=;
        b=Si95uaP9TLjZdn7NgSLuHxepg4213tdVsnQQR1VkOAvd7NjuZ5iGzylY0DZeSs44R0
         RKO4ArrG1FuktG2kUsKFNVNslBFH9zmw/ngOVhbdsbpJMFtcMbKReQsmLkO9IX8M3WvK
         krVKbK3RqtnidwyiThjj0kAEeXoeaujAuZnn2eMstpafa1yo3AgrEzj2BBp5FHgr56k1
         zSMeVCjIYHC1yUr3LWJOtPm0Sq0sVH3S/WNX+0aMAZn60w1aqcGPpXMkPYCJrUNRIdwx
         KAVmHEayuujvO7Xk7xZxYxW1i47SGGQrMfTGhS9B/HsTqQiQWVm7zdH3VgncML6R1EZF
         rUUw==
X-Gm-Message-State: AB4q+uEgjMWspoSTNv0cd72TVkKW9PjpeiTrMky2LAWJMXY0a/uBUkjn
	kZhVnt/gqdsyMUe0ezPrceGHWbE0BK3LNwmKbIjl6Uc8mF7l9SZEgIAZkbqm5g==
X-Gm-Gg: AZFdTZebqBTjGxvjI1Lqb0NoNMFKnzPT/YZrXu5owmIrUzS0ock4Kg7YddpZfzc+l2B
	gVldATxRQGdcfEEy6O/JhqwvMgMxzGEa/WsX77HKbH9IcRNOJgc6LQSiHmX6cAb2Pxb/b2HlqHA
	ynPPa+HMKVhp1SAuYXO254Xiakn0iYJ5UZE0VCR5Xpfq1LRCjsTkEPBYYaL/gMdEuRQgYtCoXnc
	o+d/A0ymJVLdu8edwbdZ7zsZ49TN3n6P3/7TcbmNvawZlnaL8ujaHocPbINevMrZrIoj1EwoMn9
	ZVf+AfmRHItEQQDVszU6oFluQtCQdlqy5keP30IOOkELqoGv1a1ocpSYuFwmwfRp7N8J1TW30G7
	y+x/sWBE11/VFUjbopqqqKlTZyV5tUTd5LqVB/DzqjpicVmokAh/tEszukkC57a/tpqId3TQ2Of
	stTTncbPvTF1fH4w08OZX1O/yvrd/Go5ELUK/L0x/zr6bxetUhCGlWOKN/tQA7Cma97OKOCGVdY
	M/oPrTiHmZq5KuJaKYDFRMxxDwxewfMSMSBYlMYn9hjg2PXmkr9l49IUtBMcimTet9VZJguZyYB
	Hb9j/BwJCNe5cAwP0VVwzLluMlI/wqQAirwwPCyM3VeRqNejll8sELV+0cRX1TUc1/tx7SdVciZ
	y0/1CbImHqlP7atGaUtfLOuE=
X-Received: by 2002:a17:90b:3ece:b0:3ac:af8b:6f3 with SMTP id 98e67ed59e1d1-3b8e0714c2fmr5569410a91.52.1797267585827;
        Mon, 14 Dec 2026 08:59:45 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	michal.orzel@amd.com,
	jan@xenproject.org,
	julien@xen.org,
	roger.pau@amd.com,
	sstabellini@kernel.org,
	jserv@ccns.ncku.edu.tw,
	marscheng@google.com,
	eleanor15x@gmail.com
Subject: [PATCH 0/4] lib/list-sort: sync with Linux
Date: Mon, 14 Dec 2026 16:59:32 +0000
Message-ID: <20261214165937.1940511-1-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797267588-F460277B-B741F92A/0/0
X-purgate-type: clean
X-purgate-size: 1424
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sync Xen's list_sort() implementation with upstream Linux to pick up
the improvements accumulated since it was imported. This removes the
pending array and MAX_LIST_LENGTH_BITS, reduces cmp() calls with a 2:1
balanced merge strategy, documents the ordering requirements on cmp(),
and drops the dummy cmp() callback in merge_final() that could deadlock
vgic_irq_cmp().

Build tested per patch on x86, arm64, arm32, and riscv64.

On arm64 with -O2, list-sort.o .text shrank from 972 to 799 bytes.
Below are timing and comparison counts on arm64 hardware sorting 10000
elements:

  pattern      old us    new us   delta   old cmps   new cmps
  random       5789.8    5497.1   -5.1%     123630     120932
  sorted       2286.3    2018.4  -11.7%      71719      65344
  reverse      2017.9    2045.7   +1.4%      64640      68272
  equal        2259.4    2077.6   -8.0%      71719      65344

George Spelvin (2):
  lib/list-sort: simplify and remove MAX_LIST_LENGTH_BITS
  lib/list-sort: optimize number of calls to comparison function

Kuan-Wei Chiu (2):
  lib/list-sort: clarify comparison function requirements in list_sort()
  lib/list-sort: remove dummy cmp() calls to speed up merge_final()

 xen/include/xen/list_sort.h |   9 +-
 xen/lib/list-sort.c         | 254 +++++++++++++++++++++++++-----------
 2 files changed, 185 insertions(+), 78 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


