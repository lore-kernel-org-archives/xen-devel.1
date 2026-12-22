Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4600606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qKNLJKGE
Received: from list by lists.xenproject.org with outflank-mailman.1544955.1720088 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxr6-0004dz-Bb; Tue, 22 Dec 2026 11:16:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544955.1720088; Tue, 22 Dec 2026 11:16:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfxr6-0004ds-7z; Tue, 22 Dec 2026 11:16:32 +0000
Received: by outflank-mailman (input) for mailman id 1544955;
 Tue, 22 Dec 2026 11:16:31 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xfxr4-0004dk-PG
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 11:16:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfxr4-003YK1-0N
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:16:30 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2a5c06-8faa-0a2a0a5109dd-0a2a450bcf1e-18
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:16:27 +0100
Received: from [117.135.210.5] (helo=m16.mail.163.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2a5c09-b7e8-0a2a450b0019-7587d205bea2-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:16:26 +0100
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wDnr2fpWyprT+JuQw--.59870S2; 
 Tue, 22 Dec 2026 19:15:54 +0800 (CST)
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
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+r
	wsbPlEY1mMXmcu1MRaxo9s8YJtU3EINhyz4aml6Zk=; b=qKNLJKGEIeT9LlONjn
	t3P5iXhWSQbNu+H0M4MQyIqephdFGUCsi3U0Y3mfoB1lfAdlwido32JGRgAbk2hK
	42iCN8ZakpAYbknyjIeYWi+K8KM0e9Nm3wg3agAjTgIUCFpVF+yxQgeGd59DRje5
	bm34r9DgpVH18Xka2ZiD38iQ0=
From: shaos <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>,
	xen-devel@lists.xenproject.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net v2 0/2] net: bound IPv6 checksum extension-header walks
Date: Tue, 22 Dec 2026 11:15:52 +0000
Message-Id: <20261222111553.216693-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnr2fpWyprT+JuQw--.59870S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrur4xWw13uF15ZF4fJry3CFg_yoWfuFb_Kr
	y0grn5Gw1UAF4I9F47trsxAFy8GryUuFyfCan5XFZxA3WrAr4DZws5tw1FvF1kG392qF93
	KF95J3yavw12vjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUVMKPUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Qp2hGsqW+pViwAA3n
X-purgate-ID: tlsNG-42698a/1797938187-AACDF9EA-73991F6F/0/0
X-purgate-type: clean
X-purgate-size: 933
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shawn Shao <shawnq1@163.com>

A Xen guest TX packet marked for checksum setup reaches
skb_checksum_setup_ipv6() in netback before the receive-side IPv6 parser
applies its extension-header limit. Bound the checksum helper's walk and
add KUnit coverage for the exact limit, one over the limit, and a long
nonlinear chain. On netback's nonlinear skb, the unbounded walk can also
trigger thousands of __pskb_pull_tail() calls.

The maximum test packet is 65,534 bytes including its Ethernet header,
within Xen's 65,535-byte TX limit.

Xuanqiang, I corrected the frame length and split the regression coverage
into a second patch as requested.

Patch 1 bounds the production parser.
Patch 2 adds KUnit tests to net/core/net_test.c.

Tested: Full x86_64 KUnit-enabled bzImage build. UML net_core KUnit passed
all 22 cases, including the 12-header boundary, 13-header rejection, and
8,184-header nonlinear skb.


