Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA7C606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csdid3G4
Received: from list by lists.xenproject.org with outflank-mailman.1525047.1711120 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8KZ-0005lJ-F9; Fri, 11 Dec 2026 21:39:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525047.1711120; Fri, 11 Dec 2026 21:39:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8KZ-0005l8-BM; Fri, 11 Dec 2026 21:39:07 +0000
Received: by outflank-mailman (input) for mailman id 1525047;
 Fri, 11 Dec 2026 21:39:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oss.patchbox@gmail.com>) id 1xc8KY-0005iD-2Y
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:39:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8KX-006HBw-6K
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:39:05 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1c6d6e-bab6-0a2a0a5309dd-0a2a45069222-20
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:39:05 +0100
Received: from [209.85.161.42] (helo=mail-oo1-f42.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1c6d78-195a-0a2a45060019-d155a12ac0cd-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:39:05 +0100
Received: by mail-oo1-f42.google.com with SMTP id
 006d021491bc7-70b875f6f1fso1815757eaf.2
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 13:39:04 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5aae08d3sm517988eaf.4.2026.12.11.13.39.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 13:39:03 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025143; x=1797629943; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=we7V0sUvj+LvQfBg78+D1s8kl1DRA2XzjNUwaf+OqQQ=;
        b=csdid3G42U/by3LxxBta4zHf/+/M1Ufab3R1t0oVhZL7K2g6zluL5gKfdbryrMMf0G
         3UwKWA8dnDMANS+ybkhcoQnK+M7eKl82kJZyTPP53nUce+bBwBCV6NG5gYQDJnCtqDUl
         PP2BOwTDyK7GM6aP25v4zWC7+8hQIhMG8Gu7nY7htZk1wkjziv7caDzcOaNgUe5PeqFU
         4ym5EQ9WOIhGp3vlaMBXnA0gT8M4heqdyjyxwdexHMgwzFxgBvhsAH0WVS0zTpTaIaqx
         zJ19w8DKupITorWiW/HNdwEVH70uN1OJuS/0bWW8M1qITwY0nvMnSYqveQi4msUfYHnH
         I61Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025143; x=1797629943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=we7V0sUvj+LvQfBg78+D1s8kl1DRA2XzjNUwaf+OqQQ=;
        b=bNIT0iCoRP9tbkTruvq05tE0gbcBjiFa62XwNBNVDY2tWS5GKr8ihGvNyq5lklLnQF
         BUDeBvhpN5APeortshiqtbWh4A9upFOsbUH5rWItANlwmmU9amp8hylGhy00vmrHYOmI
         nkT0L0SZbfktGVbEWznv710gg2TENFfm7jMA4XbD7Gm1SIRK9MGKtKhs/a6rtEE92N6h
         MoQWkb0sEOXXKaLuPBGhD1k2eMs7CZZKbrqFs5CL1nl2uys2PvxxtIVGX0VQUwFRi90x
         ZhszwYX/AaL4strzdEy/qzsKCQUKjmMc/hv2jFgXJKs3LRa6r1wjnELrg91aG0lcMuAV
         7gFA==
X-Forwarded-Encrypted: i=1; AL+hErFx2Oe56Ax3Ek/61GzIFNHUATHTh+7Ca3PHkGPXYLHZd/y+zJMQtNWo/BYEapmJHeJFD0c4nbTUV60=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+Cj8aw/AyjXsT7Gkw7Odz9r/93FDhITQdpmjeiZOEbMWVUHflF
	AAbKT0Ulnlh7wNJPcM+cy/ad/ucIjur5l3/8V94UaIOK4XYYo3k5oSM8Jt/k7A==
X-Gm-Gg: AZFdTZf9rRv9r3+tzkihtErHn+F3dsM2E1h8S0HUG++nQDe5QUkS4dwx0iZixQ/rdg1
	qcNM+JWGrNYq+mMITvTGOhf+EZ/466j5oFcG8lEUeHOEG9+IYl1PCl3S0RZ53xgpLHSLSo8lERf
	JT/Kwy806fZlNGOEu8oZLpsRTKuNse5iHWDHq5nGgCsGAx0qKHmoJGYwKl9puG4ENFQa7fB/d+4
	9Gu2J31F2zjxPr0qNSjX1I3D3lbxCE5Vdf5TZl/RtRX+nYs6fDQIvr82EfSAtwhwUOInpeYjpPb
	YNdgHD97U44OS3inZW9ZT2EmLNQizU2Qhh/XPyRRJMOUiZAwQK/w6GyTWgVc4MJSzRmHTimKpUE
	GQKVribVqHv0GZvX005YN9asot4ko+5Kmm+gU9a7R3o/sJJqeO4AFoI1j1ldoYQ0C1uJVSW2fL/
	4pY16/ODvJ497ApoM3PkqAFXhbjwNlYZMeF20T0UZEiTLpPrcLDJJ77fUoFUaGrZl7dEe9EZVo4
	yn3ICZzXzJHZ92F2Rk2iOGOM16bjCB0Re+/jN7UVKzob/JKRMdYSGxLMtsMyj8ZF+NvtVGYhQAL
	ocu6BBWvzfrYTgcCIb+VZos/p1/hHqKY7n0TiGdJ/qKnJi+Lfh7gEeZbxxKaPc3VAM6jvBTRO28
	3y3a4JVWm9njJy3w6fKLcXR4vESaJ3zf+7fSdnDMel5uHn2ilJi/YzB28gpf61yfv2HML
X-Received: by 2002:a05:6820:221c:b0:71b:b200:2532 with SMTP id 006d021491bc7-71c4cfbf051mr3361342eaf.81.1797025143541;
        Fri, 11 Dec 2026 13:39:03 -0800 (PST)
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
Subject: [PATCH net 2/2] xen-netfront: keep the TX slot until its grant has been ended
Date: Fri, 11 Dec 2026 21:38:32 +0000
Message-ID: <20261211213852.642577-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211213852.642577-4-oss.patchbox@gmail.com>
References: <20261211213852.642577-4-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797025145-F687577B-1D62AA04/0/0
X-purgate-type: clean
X-purgate-size: 1561
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xennet_tx_buf_gc() clears the slot's skb and link before it ends the
grant. If the backend still uses the grant, the device is disabled, but
the slot no longer points at its skb: xennet_release_tx_bufs() skips it
on disconnect, and the skb, its pages and the grant are leaked even if
the backend has let go of the grant by then. Clear the slot only once
the grant has been ended, so that xennet_release_tx_bufs() can end it
later and free the skb, or leak it if the grant is still in use.

Fixes: a884daa61a7d ("xen/netfront: don't trust the backend response data blindly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/net/xen-netfront.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
index 18e71ffc4193..14fd228b442f 100644
--- a/drivers/net/xen-netfront.c
+++ b/drivers/net/xen-netfront.c
@@ -429,15 +429,15 @@ static bool xennet_tx_buf_gc(struct netfront_queue *queue)
 				goto err;
 			}
 
-			queue->tx_link[id] = TX_LINK_NONE;
-			skb = queue->tx_skbs[id];
-			queue->tx_skbs[id] = NULL;
 			if (unlikely(!gnttab_end_foreign_access_ref(
 				queue->grant_tx_ref[id]))) {
 				dev_alert(dev,
 					  "Grant still in use by backend domain\n");
 				goto err;
 			}
+			queue->tx_link[id] = TX_LINK_NONE;
+			skb = queue->tx_skbs[id];
+			queue->tx_skbs[id] = NULL;
 			gnttab_release_grant_reference(
 				&queue->gref_tx_head, queue->grant_tx_ref[id]);
 			queue->grant_tx_ref[id] = INVALID_GRANT_REF;
-- 
2.56.1


