Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E75606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 10:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jTszlA+7
Received: from list by lists.xenproject.org with outflank-mailman.1549581.1722898 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh2ih-00076i-10; Fri, 25 Dec 2026 10:40:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549581.1722898; Fri, 25 Dec 2026 10:40:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh2ig-00076X-S3; Fri, 25 Dec 2026 10:40:18 +0000
Received: by outflank-mailman (input) for mailman id 1549581;
 Fri, 25 Dec 2026 10:40:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <shawnq1@163.com>) id 1xh2ie-00076Q-Sn
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 10:40:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh2ie-007WuP-9r
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 11:40:16 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2e47b3-2eae-0a2a0a5409dd-0a2a450bbc8c-46
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 11:40:13 +0100
Received: from [117.135.210.2] (helo=m16.mail.163.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <shawnq1@163.com>)
 id 6b2e480a-c87a-0a2a450b0019-7587d202a5ff-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 11:40:12 +0100
Received: from shaos.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgDnd67SRy5rJN5UNw--.46989S2;
 Fri, 25 Dec 2026 18:39:15 +0800 (CST)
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
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=jX
	H8g/Cxzu2KWxnS8+md4MMsmW9sJtpjQqmVA0bN3T0=; b=jTszlA+7DisJJ+YCPs
	dvSyNPe6gGFCMAEC7szDw5aFRqJ7zpik5QWEedP+EPZ8emADIuLSzXKy7YKpm4qN
	LQn25SuHICCY9bMawAupJBQ/P0YqU2G5qxhdE6x0YjIHWMhJAGs/y0eqP0GwOoiV
	fZD5ee2ct3/Wsgjsabxc8gOJ4=
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com,
	xuanqiang.luo@linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	xen-devel@lists.xenproject.org,
	daniel@iogearbox.net,
	idosch@nvidia.com,
	justin.iurman@gmail.com,
	almasrymina@google.com
Subject: [PATCH net v4 0/2] net: bound IPv6 checksum extension-header walks
Date: Fri, 25 Dec 2026 10:39:14 +0000
Message-Id: <20261225103914.2552772-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDnd67SRy5rJN5UNw--.46989S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr4DGw18KrWrZF1fur4rXwb_yoWxKrbEvr
	yjqrs7X3W8AFW7W3WUWrs0k39rGry5CF9Ykr48Jw1qvayfXr48XFyxAryqvF4kGFZIvr95
	urWUAayav34j9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU15rcDUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BNsemsuR9NXqwAA34
X-purgate-ID: tlsNG-42698a/1798195213-F477D64D-3F31C781/0/0
X-purgate-type: clean
X-purgate-size: 710
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bound skb_checksum_setup_ipv6() to IP6_MAX_EXT_HDRS_CNT and cover the
boundary with KUnit. Patch 1 keeps the done check in the bottom-of-loop
guard, so a packet with no extension headers does not increment the count.
Patch 2 removes the CONFIG_IPV6 guards and checks that a long nonlinear skb
is rejected without being fully linearized.

The long test uses a 65,534-byte Ethernet frame: 14 bytes of Ethernet header,
40 bytes of IPv6 header, 8,184 eight-byte extension headers, and an 8-byte UDP
header. The checksum helper sees the network-layer skb after Ethernet
processing.

Tested: UML net_core KUnit passed all 33 tests, including the exact-limit,
one-over-limit, and long-nonlinear cases.


