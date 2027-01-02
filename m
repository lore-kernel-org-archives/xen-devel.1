Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FD1606A696
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p31yM8qY
Received: from list by lists.xenproject.org with outflank-mailman.1554965.1725255 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjykl-0003OM-CH; Sat, 02 Jan 2027 13:02:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1554965.1725255; Sat, 02 Jan 2027 13:02:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjykl-0003OF-9G; Sat, 02 Jan 2027 13:02:35 +0000
Received: by outflank-mailman (input) for mailman id 1554965;
 Sat, 02 Jan 2027 08:24:53 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ginger.jzllee@gmail.com>) id 1xjuQ1-0005j6-4n
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 08:24:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjuPz-00DiCS-5C
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 09:24:51 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ginger.jzllee@gmail.com>)
 id 6b38b444-8faa-0a2a0a5109dd-0a2a450683f4-28
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 09:24:51 +0100
Received: from [209.85.215.177] (helo=mail-pg1-f177.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ginger.jzllee@gmail.com>)
 id 6b38b451-3eaf-0a2a45060019-d155d7b1b943-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 09:24:50 +0100
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-ce1d6df6071so4119083a12.3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 00:24:50 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7aa48546sm37243265a91.0.2027.01.02.00.24.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 00:24:48 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878289; x=1799483089; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=naWZKVhlbxe6tl4ST5mmCUp/7N0mU1CoRN+gr2A4/uE=;
        b=p31yM8qYa5Z5jwZ9rgEQz2K3v5MHuT9oiVR6xX3gptSD4HGkSQxoS4RCLzSwjuK5ag
         RMHWki3JlL4lwWLPjDvonetKoE+5WV5jHZKCSyg+PllWSKg+I+IgMmX55iao0jf1laUE
         W+RbZiNEgwn/HDbx2RoDgCT5pIb/e2HX3ByJVQ27lj8DxWJTKky0PIqOkYthA7zbaS4K
         j/xqmX809RXo37GUzDajxMSio0qpocZ/gI2X6NbhDhgWJIG8tZUtNoJYyuSmvBK9i9LC
         +CmPcnZlySJcybBhwulR73lyAwgWTiRnD8sNEgWFaScIg32IxOOg0mVlI5TRMIcpBlDh
         sjAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878289; x=1799483089;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=naWZKVhlbxe6tl4ST5mmCUp/7N0mU1CoRN+gr2A4/uE=;
        b=aTynIn0PxGtjzG6deGTswZBwQFBNJEvXKp6HocBNjcfXnxhHbQ8umgte6TfVbqMGZ+
         C5FzjBVZoMFdNbUUHa1aAHXdPuabrorFO2kwSCjikdPG+TMvGyPli2MEcwFdzaYZYvL1
         HQk4uLodv9MsFFKkMqlF+N7CVNrC0OREGU8kMOreJTExZm4q602i5+6XbmRNxPrT83ue
         g2+FifIUoQgkp9jn0gOMQfthA0nrZy3ZFy5yeWQ42HuQZ3Adt0IOXxFCTCCFHiZWT7tp
         LOjNjfU8OANQFiifaftwRghGeY3Vsz6IpZ19rsZtMozqNRVH8Vj40UKFTrMdmvJ1WtCO
         uKTQ==
X-Forwarded-Encrypted: i=1; AL+hErH2GjRRVdKON21/SqmGcbdvyph/8ro4HxJWLVJKsU7eGjHgCUkatP0Ymdj2OV8MUyMEpfViA4B+zhs=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHt+qNUmqrx7G0gK2zxxTKKiC+kX3Yz4bkT7i+wWr896gOEhOox
	ayfma8AAsht7ZA7aRjqozVaXWPcaJNNQ40b7eAu4iCA9UUOKs3P4a8ps
X-Gm-Gg: AZFdTZf7ApZnJBDRnEuTtp0WXpq3yKV068JfXy2TDF+rjtvMEax06LC/sONN+H1bVra
	bhKpTR3JtpKvQBzFlkTTc1gdB6JVHSqIHEuQa4GZ90kHPYxnCquvlo7bg1qthyr/8J+0XzJ5/L6
	GfErmDVZLuo4RWCrpzfLf0lpuGrLjY17lcdis1mm1le3VtKVaLNTpzkbq04P/GBjxahJNNanjSk
	4be5VmG0QlbYqH4xQx/jz2oJWdlbSJJKFaBGsiBCNAnUD5zj2S/tXzI34kKvmhk9uYHZNdSwYG4
	VDA1b25GIijkJnmRXr13K6TonLnhwxi58djfYLavZxNdWEIUjrLRdOEKqKlinMkhVPbBpkyAnNk
	tOMt0aQ5G4sjz9L7/cPheqq7yj2jaomtT94O4uiukOdCDfqSukjD8UA8edCtZPIyAFpHIdX4gg8
	3wrAQhv4LjOciN6C1Unh+pW2WGM9Tgjbu2ALwCbf6ceGkj/D/bxSCb3eAgaKR9FnnOAahTEGzmd
	eG2ycxB8nlPif535wnqmO5+27NYa1i0oAjiabf1j36mrUlo+hH886bGaw3+uCkZ9UWCW4Qhv4su
	cXkr1KAjoBW+W5tJ3NZb7pR7d0BPmdRmPq1vLqW4Yu4LUHrlxVAcDG8=
X-Received: by 2002:a17:90a:c48:b0:3bd:2f97:9229 with SMTP id 98e67ed59e1d1-3bd2f97931amr1689301a91.57.1798878288905;
        Sat, 02 Jan 2027 00:24:48 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org
Subject: [PATCH] xen/pvcalls: Check mapping sockets on removal
Date: Sat,  2 Jan 2027 16:24:44 +0800
Message-Id: <20270102082444.1806264-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1798878291-8C301099-692D1101/0/0
X-purgate-type: clean
X-purgate-size: 1639
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pvcalls_front_accept() adds the mapping of the new connection to
socket_mappings before it sets map2->sock. This can lead to the 
following race against a concurrent remove call:

  CPU0 pvcalls_front_accept()       CPU1 pvcalls_front_remove()
  list_add_tail(&map2->list, &bedata->socket_mappings)
  return -EAGAIN
                                    list_for_each_entry_safe(map, ..)
                                      map->sock->sk->sk_send_head = NULL
                                      -> NULL pointer dereference

This patch adds a check for map->sock in pvcalls_front_remove(),
which skips the socket if there is none yet.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: 9774c6cca266 ("xen/pvcalls: implement accept command")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/xen/pvcalls-front.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/xen/pvcalls-front.c b/drivers/xen/pvcalls-front.c
--- a/drivers/xen/pvcalls-front.c
+++ b/drivers/xen/pvcalls-front.c
@@ -1179,7 +1179,9 @@ static void pvcalls_front_remove(struct xenbus_device *dev)
 		unbind_from_irqhandler(bedata->irq, dev);
 
 	list_for_each_entry_safe(map, n, &bedata->socket_mappings, list) {
-		map->sock->sk->sk_send_head = NULL;
+		/* A pending accept has no socket yet */
+		if (map->sock && map->sock->sk)
+			map->sock->sk->sk_send_head = NULL;
 		if (map->active_socket) {
 			map->active.ring->in_error = -EBADF;
 			wake_up_interruptible(&map->active.inflight_conn_req);
--
2.46.0

