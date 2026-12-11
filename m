Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE86C606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQE3ZuPR
Received: from list by lists.xenproject.org with outflank-mailman.1525045.1711107 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8KV-0005Vj-1f; Fri, 11 Dec 2026 21:39:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525045.1711107; Fri, 11 Dec 2026 21:39:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8KU-0005Vc-VE; Fri, 11 Dec 2026 21:39:02 +0000
Received: by outflank-mailman (input) for mailman id 1525045;
 Fri, 11 Dec 2026 21:39:01 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oss.patchbox@gmail.com>) id 1xc8KT-0005VP-J8
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:39:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8KS-004abY-OZ
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:39:00 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1c6cf5-e002-0a2a0a5209dd-0a2a450b8f64-44
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:39:00 +0100
Received: from [209.85.161.44] (helo=mail-oo1-f44.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1c6d73-b7e8-0a2a450b0019-d155a12cc941-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:39:00 +0100
Received: by mail-oo1-f44.google.com with SMTP id
 006d021491bc7-71ad099391dso559344eaf.3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 13:39:00 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5aae08d3sm517988eaf.4.2026.12.11.13.38.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 13:38:58 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797025139; x=1797629939; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S2aoONwPvYYD07Wp74Fk+31sI1qaIhjenlLwCRqtXdc=;
        b=EQE3ZuPR1mP/owxexJ4++9KYIkuXOxILBylvsak0RLG05/WmI8dZgOU99Pw3C8FIkT
         gWMsffyZ7rNF5JXZiZMb3/LyqSLl1NGaN+aKS9ERihRBAtntp4hvN1JE8ah6KQUv2A1B
         5fdf4t69Yqsh1rxdP7eKQXNVmw/Ng/fbhwo7VIITvsqFtJSoH6ynffwSoWFZajLmOeQ8
         upb2Z8011lUSQmAzv4H+NBB6bUvMbCVbvMtsNosKc6Lrxy8kWuWjQtABGi0Asf8+0O2C
         eW/Xmxluiv4Jdh/kbHM1xFMBa5rFAf1PwqH7lSQOmuUW57uSzekxP6alW9CQoAjvQe0q
         CLmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025139; x=1797629939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2aoONwPvYYD07Wp74Fk+31sI1qaIhjenlLwCRqtXdc=;
        b=WaKupoBPAUNyC6//Ubdieq6vmmfjN5zgFhUyjNLGepfdryiP+BB8MexEMvXKYtsYRl
         3mFVitxIqZMvFnfAVKB19mkBYIK+o5x1yJSTtmUlY6U94aQSXsguMWPsInvFGROuqNPU
         yWcK9Jge7Bpp3flgWya0UUUFySsPCSmQWlstwIT6M3qBHlT7JEONiJnaPoVMEvlrRKXj
         a4Hj4iCLEOHbJKH4ImaiwabkytwHEiLeuBDB5HjPD64RpyEN/rXVLOa3lU+RELPIb7XA
         IAF6qfRG0muaBqT5KeN0H6DpHY6ah1hoBkAGGFJc3ciO5lQZmUecconSM8WdNh3zpFkI
         YylA==
X-Forwarded-Encrypted: i=1; AL+hErEJq9oTCcIugNXFiCdk43DaVWpjWqcuZNB/GvpV6azE5kzA1ZD0cq4D35j8xEUd/EMp9mxJ3yXCKhA=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9reHkdgIPTQh6sUmHnEiXPMPS0+9MwK4y5Yvq0K1yKUuGn/vVw
	vwOUwYROvRJGvBfe4M6mv/Ig1P4u6MDTdE13O39VsCYgFxJuALvFBkuO
X-Gm-Gg: AZFdTZdhiJytQ75FQ9EIS+3d84NxEaLyyKIGMBxxw6dyIwSGwojCI8wx0EXqeWqQb6U
	r/0/b2VCAFA0zLEZ3SzA03tJcW17Je6TeihuEQDLRFyMZ0agWabGywv92Q+fDxLr2vvoc3NLmWw
	IXl1kIXkfNulNMOld/upFl8zBBfMUMSPM8dvH46drjva4tjQShnnVztlpzQyBKnxmUOJA0A+CU8
	RRrdfhGdxcDqkTlDZGg44SrqOKZA6VbA/ej/ksCoNY1IjXtqRqnHSnWmJWcRmvsuPE2exj+rqV7
	QhFP+wOVYDDy6xa0TtuRkubi+KHY7XTKWRiJ0H1u5fzrM8uCsED9uiOvWMlsU1d7eboS1c2z5iG
	KBdXWohEO8Ehig5uAFIwmPHa+bgXWond3mjp4rA32/8Q5oQqccCZtnJEWv+ldOCA9dfQ4BmORBN
	FCa5KMi+viGJyikBOVtiRtI3ZFWM4e7GHfUaLvONsc/6ShAnNSRYn0l6Jinqz1lJv4d3RbsBpf7
	Wyf4Oz3QXh3OA27CZyvGAk8ohRCUyzKnikcb8+VfYrColBPVSyArdDGf0RP9cGlrrBm2GPhPysm
	xp3H2U0p0Mr79X7wkcmzESryUwYFZOJVCNufN4Tp21UvW2Ba12XF8mYnHqc2b9AKsVxxHlJ170N
	bIiwopLTc0ah89qztBHCAv6NaN8RJyN4wiWDCqXh4/YCsWJHEv6SARR3e3H1z+RgfSoQ=
X-Received: by 2002:a05:6820:609:b0:71b:7f8a:be6a with SMTP id 006d021491bc7-71c4cf09fcfmr3341959eaf.19.1797025138871;
        Fri, 11 Dec 2026 13:38:58 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Jan Beulich <jbeulich@suse.com>,
	xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH net 0/2] xen-netfront: release TX grants safely on disconnect
Date: Fri, 11 Dec 2026 21:38:30 +0000
Message-ID: <20261211213852.642577-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797025140-1ACDF9EA-2AF8CE4F/0/0
X-purgate-type: clean
X-purgate-size: 1120
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for TX slots whose grant the backend still uses.

Patch 1 makes xennet_release_tx_bufs() free a TX skb only after its
grant has been ended. The skb head is usually slab memory, which
get_page() cannot pin, so today the head can be freed while the backend
still maps it, and get_page() warns about it since v6.14.

Patch 2 keeps a TX slot in place when xennet_tx_buf_gc() fails to end
its grant, so that the disconnect path can still release it instead of
losing track of the skb. It relies on patch 1.

An LLM helped me write these patches. I did not run a test: there is no
Xen guest setup here, and the bug needs a backend that keeps a TX grant
mapped. They are compile-tested only (x86_64 defconfig + xen.config +
XEN_NETDEV_FRONTEND=y, W=1) on net 035e85510185.

Yuho Choi (2):
  xen-netfront: don't free a TX skb whose grant is still in use
  xen-netfront: keep the TX slot until its grant has been ended

 drivers/net/xen-netfront.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.56.1


