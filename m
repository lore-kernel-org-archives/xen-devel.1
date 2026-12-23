Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E39606A68B
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JMvKNa3Z
Received: from list by lists.xenproject.org with outflank-mailman.1546199.1721156 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGOa-00068C-Mk; Wed, 23 Dec 2026 07:04:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546199.1721156; Wed, 23 Dec 2026 07:04:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgGOa-00067w-HV; Wed, 23 Dec 2026 07:04:20 +0000
Received: by outflank-mailman (input) for mailman id 1546199;
 Wed, 23 Dec 2026 07:04:19 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xgGOY-00067q-JS
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 07:04:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgGOY-005MF3-0I
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:04:18 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2b726f-e002-0a2a0a5209dd-0a2a450ac918-4
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:04:17 +0100
Received: from [117.135.210.5] (helo=m16.mail.163.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2b726f-f2d2-0a2a450a0019-7587d2052d2e-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:04:17 +0100
Received: from shaos.localdomain (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgD39RxUcitrpF6xMg--.34063S2;
 Wed, 23 Dec 2026 15:03:49 +0800 (CST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=s110527 header.d=163.com header.i="@163.com" header.h="From:To:Subject:Date:Message-Id:MIME-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=k1
	FSxaTO1aKLmcmlq83m9/vrJm2N5FC1nzHO+ysGNig=; b=JMvKNa3Z/Xt+5zol80
	x/VD/JQz7HOTipVIl26JjOxkiql4yMUhFMPRPajI+lDTTeeHlRlAYNGaloB+C+Ni
	fo6B7Ke6n0QEDU9xMC9flweY+I7Cbp5/nslXs4z5870luz2dyMpERa2hSo8EFJhY
	y9hFJwJ48ryovsHBNSTPyw4LY=
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com,
	luoxuanqiang@kylinos.cn,
	xen-devel@lists.xenproject.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v3 0/2] net: bound IPv6 checksum extension-header walks
Date: Wed, 23 Dec 2026 07:03:48 +0000
Message-Id: <20261223070348.728093-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgD39RxUcitrpF6xMg--.34063S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr1rCF13JFyxGF1fWr17KFg_yoWxuwbEg3
	40grn3Ww18CF4Svw4vgFs3ZrZrGryjkFy5G34kZFsI9a48Aws7u3Z5t3s5ZF1kG392vFn3
	Ka4rWa1a9r1FvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1QB_5UUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RVXZWsrclXkswAA3m
X-purgate-ID: tlsNG-4011c0/1798009457-4A9D9CFC-FE7B9724/0/0
X-purgate-type: clean
X-purgate-size: 702
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A Xen guest TX packet with checksum setup reaches
skb_checksum_setup_ipv6() before receive-side IPv6 parsing applies its
extension-header limit. Bound this walk and add KUnit coverage for the exact
limit, one over the limit, and a long nonlinear packet.

Patch 1 keeps the existing -EPROTO failure path and removes the redundant
done || condition requested in review. Patch 2 retains the KUnit tests for
the 12/13-header boundary and the nonlinear case.

A code review identified the unbounded checksum walk. UML net_core KUnit
runs the production helper directly and passed all 22 cases.

Tested: UML net_core KUnit passed all 22 tests, including the new limit and nonlinear-skb cases.


