Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E6D606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G4e9IdHb
Received: from list by lists.xenproject.org with outflank-mailman.1552794.1724278 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizMe-0007W6-KA; Wed, 30 Dec 2026 19:29:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552794.1724278; Wed, 30 Dec 2026 19:29:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizMe-0007Ui-By; Wed, 30 Dec 2026 19:29:36 +0000
Received: by outflank-mailman (input) for mailman id 1552794;
 Wed, 30 Dec 2026 19:19:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <3XFk1awcKCUU3pssltinvvnsl.jvt4lu-kl2lsspz0z.4luwyvqlj0.vyn@flex--willemb.bounces.google.com>)
 id 1xizDL-0004Qh-Kc
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 19:19:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizDK-003uml-J2
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:19:58 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <3XFk1awcKCUU3pssltinvvnsl.jvt4lu-kl2lsspz0z.4luwyvqlj0.vyn@flex--willemb.bounces.google.com>)
 id 6b3558c6-02d0-0a2a0a5309dd-0a2a4504b656-40
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:19:58 +0100
Received: from [209.85.222.200] (helo=mail-qk1-f200.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <3XFk1awcKCUU3pssltinvvnsl.jvt4lu-kl2lsspz0z.4luwyvqlj0.vyn@flex--willemb.bounces.google.com>)
 id 6b35595d-b57f-0a2a45040019-d155dec8b460-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:19:58 +0100
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-95446817e16so1342787185a.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:19:58 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=google.com header.i="@google.com" header.h="Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:In-Reply-To:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798658397; x=1799263197; darn=lists.xenproject.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/EJ9iZcCv5mnG+T6jZL3e8BROoJf36lf8KkW3eWUpWk=;
        b=G4e9IdHbEuLzCRr1IsyZSHeyycAJgbWbKK7b82GsS1rLVzOObJTHM3SpzSj6uLiDcI
         sNqnebYRzOVrqfNefQvAEqYH2vcades6Ttrr6EzyGwZPPr8RDW1Y+NwfbTiimGrvkaGr
         0TJ5AnWKxDr8Oo3VQhQ1yzTQ70O4oqz2NWF4Y8gwNI0mvMiCvXwPmfq5uQjpwwmUz4hL
         tMXtkOoALP0jaGROXaaJoir7TvnokC3zfB7vEVsHOEYZmRdEhGoMKdlkOQ7ENKEt5DKH
         jQaor1K6cSO0tEdLkTy1WLb9Llqm7TKgoPeHIsaS7M/19UtWxtE9CRT7ahWb2thbxPvG
         htlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658397; x=1799263197;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EJ9iZcCv5mnG+T6jZL3e8BROoJf36lf8KkW3eWUpWk=;
        b=cnIqBRHUIeyGnq9kAxFERZTneaH745a87+pjW0b+uWudT2Slqz1as2CXeNY63URJNZ
         X4zbtO3tFN2t6UM8g5BYR0OymgMGmyCw1M+BoH/Y9eLn8zbypfH7UtW9RqFPYgXI7e54
         dfKKJDN7AGxHni4ODDJqU36IRREYp/VgTH4jY64TJcwfMuN66tVpvvaQEA0u6WC2Y3Qk
         4StPi4WaBj63gDxi5gdU8/kuFJwW3nL5PadJV2q1sYqey+icn8MkFCc6p2bjmHwWm3eE
         196aewMLxw0W68gzfq7DQsrlkg1zb9kSfB+we9UqHEfru+nlz2IqIr6E+wdmOxoAkVbY
         VKTw==
X-Forwarded-Encrypted: i=1; AL+hErGuSknBhvH4zoG2wMohOIUlVcNwpyqEqvXkG1ptuFM112nHJ29BGmNgOs9C467Hs4Rvd8Dfim5F1oU=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGfqrdITQq0GKUfjb2BZfsDYi+wvTM3syE4idapjhNkw3+3CEfc
	882dYkj7JA77v/x2UhRtPtp/mwUAHHr2xlnkoKc3Yl8u02HLdd1OeuPjwINsxoS+FqU32XwMgNj
	h0LNvwzy0IQ==
X-Received: from qknsn3.prod.google.com ([2002:a05:620a:9483:b0:94c:ac8d:6073])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:8f82:b0:956:30f6:818e
 with SMTP id af79cd13be357-95630f681f1mr3263880185a.10.1798658396581; Wed, 30
 Dec 2026 11:19:56 -0800 (PST)
Date: Wed, 30 Dec 2026 14:19:56 -0500
In-Reply-To: <20261225103914.2552772-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261225103914.2552772-1-shawnq1@163.com>
Message-ID: <willemb.35e1095506d1@google.com>
Subject: Re: [PATCH net v4 0/2] net: bound IPv6 checksum extension-header walks
From: Willem de Bruijn <willemb@google.com>
To: Shawn Shao <shawnq1@163.com>, netdev@vger.kernel.org
Cc: chunjie.zhu@citrix.com, xuanqiang.luo@linux.dev, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, xen-devel@lists.xenproject.org, daniel@iogearbox.net, 
	idosch@nvidia.com, justin.iurman@gmail.com, almasrymina@google.com
Content-Type: text/plain; charset="utf-8"
X-purgate-ID: tlsNG-ebf023/1798658398-52ECEB50-01BE169D/0/0
X-purgate-type: clean
X-purgate-size: 991
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Shawn Shao wrote:
> Bound skb_checksum_setup_ipv6() to IP6_MAX_EXT_HDRS_CNT and cover the
> boundary with KUnit. Patch 1 keeps the done check in the bottom-of-loop
> guard, so a packet with no extension headers does not increment the count.
> Patch 2 removes the CONFIG_IPV6 guards and checks that a long nonlinear skb
> is rejected without being fully linearized.
> 
> The long test uses a 65,534-byte Ethernet frame: 14 bytes of Ethernet header,
> 40 bytes of IPv6 header, 8,184 eight-byte extension headers, and an 8-byte UDP
> header. The checksum helper sees the network-layer skb after Ethernet
> processing.
> 
> Tested: UML net_core KUnit passed all 33 tests, including the exact-limit,
> one-over-limit, and long-nonlinear cases.
> 

The patches somehow were not in the same mail thread as this cover letter.

No worries, but for next time.

I applied the fix on its own.

The selftest I think needs a respin. Will respond to that directly with
some points.

