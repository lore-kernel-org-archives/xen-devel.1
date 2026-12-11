Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3E7606A325
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dwxtsmt3
Received: from list by lists.xenproject.org with outflank-mailman.1525046.1711116 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8KZ-0005j0-7r; Fri, 11 Dec 2026 21:39:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525046.1711116; Fri, 11 Dec 2026 21:39:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8KZ-0005it-4s; Fri, 11 Dec 2026 21:39:07 +0000
Received: by outflank-mailman (input) for mailman id 1525046;
 Fri, 11 Dec 2026 21:39:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oss.patchbox@gmail.com>) id 1xc8KY-0005hz-2W
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:39:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8KV-006HBw-Pf
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:39:03 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1c6d6e-bab6-0a2a0a5309dd-0a2a45069222-18
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:39:03 +0100
Received: from [209.85.161.54] (helo=mail-oo1-f54.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oss.patchbox@gmail.com>)
 id 6b1c6d76-195a-0a2a45060019-d155a136d58c-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:39:03 +0100
Received: by mail-oo1-f54.google.com with SMTP id
 006d021491bc7-71c451c1efeso1016701eaf.1
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 13:39:03 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818
 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c5aae08d3sm517988eaf.4.2026.12.11.13.39.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 13:39:01 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797025142; x=1797629942; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RsG839mqS+JRuFSaYFC5R5SiHqCUV0uOaHZnJhGgRNQ=;
        b=Dwxtsmt3XrcvidxCXszykK9+DRPWngI9d6F2tQH1SiNSgYb794GIkvtvo/LHvhDIg+
         tC1rwchGpA4gxSKywbs5WaHWhS+jaCuOwUunI9bCkZxAc4WS9o0pN+Ff1nvGl5Tja74x
         qf2ASWEtlvCqZfMZGM6mqEfOi8niRm4SQ1wR4GX80aSPTAN4SNvr0UrxQcGPLb7FQqIa
         Z+6rfZO2MGXa7gC2aZbfBQtnkHY0caG1v+nnzn5b2zE7wZ638H89PAWkRbeEEEedcyI0
         RbS/NrWC4CEJGkXhGb4n+D0EYF4XyvCgdGhoicvZmfwy54beTckIgf+hvOS73GVe6d+h
         CGyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025142; x=1797629942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RsG839mqS+JRuFSaYFC5R5SiHqCUV0uOaHZnJhGgRNQ=;
        b=2uvXiYAb8mr9sJ0DkazO76bWV17MdjfesGasVACp0majF0EHcrMbuxtZicHfINYz6E
         ytVUVrfVjG5/ydLITT/p1gQmpwAH2BVAUwIWryHPBgnBnHmPm22wLkqwxavD0RXTDm6n
         6bmFRZKEOOrdZ22w3N8//5Uvzm79i2zB4YcwKGiegOXj35HCuOCsPRG4UJKiiU0ITYKc
         RTQFBzKa4T1QXW6ufLhq85duDK6veu9D8ywfbPlJ3Iy3kVeZx2I8u9Wkr3mrVkAYbfIn
         oRkkwnyiudkayPL3zYQQ0t7ccPvCvMAfSiCFy8Ad8wbmuFSmmjMYZWOFVZPFt922Kqoi
         eADg==
X-Forwarded-Encrypted: i=1; AL+hErFZ/mfJcjWMLps/6HuIpFdlpy58ixj09EAKhrPu5QIoS3GRnjvavPN0lIiXh7EZL+sa14/llQUYp1A=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/qeDVBo7umGZEaBgeVnWrLFAV2/TTP0clwjzCRlwa+0GsCfTnt
	Fu7GhR+VpDhzkF3UR1XzeQhQeMJmsITWdHG0PIa+lzw0ETytvi6JxolyZD7niA==
X-Gm-Gg: AZFdTZeFOw+NXJcSymKVgLiM7C9KA623Drsjw9V9O9crcfs8dRQQlmsl6FtoxU2jbb+
	dOQXqL3SaFGVtj7MHuI8NF3zWeIWZe51NdO0BR8WsRGZYUBaiz/d2NsCHsa7OLNBo2gH4XZGLXK
	RznHY+8P88XUP4j+xiDvO3mMSzzPrKIi62FW1uw9GtGUXMqbOQRV2mRVGlrU6BjxTfL28NCcID0
	Aqn2Zgo0tir9FtrsghOR0dapDi5ld2TR0ZO9Hf8D295lX4OE9tDG8YgGLfMOgdaiQVAMHCZseEQ
	EZ8KVci+NGWNHynj0LdXEHQB+/w4TTMKZjJyh+GPUDq5jm/b4rkHcuSQTcBcf2kynVHhefwIu2S
	AHwuqMmVl+kUuy8HsQ8VaP2a51JcyxVCzSe7jVF2WfFpO6VQlEtFrTawDdx1C98VznlOyTCMMfC
	O0k+raNW0bqXeKmKDlXOLIio9Uz1wK0PxSYTyAAzHGs/lEYx3v3nYeXs9iSijWxZ/XLAJ79lKOp
	H3MXiHWdcPqcipkuVuUV0a/DVpK14vCX1y4BVkfA03eOk/DS/liUk8Xgib7mB+hLNLTsooj79vL
	72gxfOD3GXb+NbRS5GJgQ2/03n5YC+9ZyAGkOYd+DQjv+aVHvgUwrAsQDpZYdrhzIAAXXxZAOxG
	yxwCAG0xMtxTI1TC6t2LJVMarbG0EHPvPNdGW4NSTJA0lB/RbaqY0GF9k0RgCAZfIIbs=
X-Received: by 2002:a05:6820:80c6:b0:6e4:1587:d2b9 with SMTP id 006d021491bc7-71c4cf2594emr3205722eaf.35.1797025142061;
        Fri, 11 Dec 2026 13:39:02 -0800 (PST)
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
Subject: [PATCH net 1/2] xen-netfront: don't free a TX skb whose grant is still in use
Date: Fri, 11 Dec 2026 21:38:31 +0000
Message-ID: <20261211213852.642577-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211213852.642577-4-oss.patchbox@gmail.com>
References: <20261211213852.642577-4-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-16d1c6/1797025143-1F6C877B-21C63FFD/0/0
X-purgate-type: clean
X-purgate-size: 1825
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xennet_release_tx_bufs() takes a page reference and hands the page to
gnttab_end_foreign_access(), so that the page outlives a grant the
backend still uses. But the first slot of a packet grants the skb head,
which is usually slab memory: get_page() cannot pin it (and warns since
v6.14), and pinning the page would not keep the object from being
reused. So if the backend still maps the grant on disconnect, the head is
freed and reused under it. End the grant first and free the skb only when
that worked; otherwise leak it, as xennet_tx_buf_gc() already does.

Fixes: cefe0078eea5 ("xen-netfront: fix resource leak in netfront")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/net/xen-netfront.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
index b82b3bdb2fb3..18e71ffc4193 100644
--- a/drivers/net/xen-netfront.c
+++ b/drivers/net/xen-netfront.c
@@ -1442,13 +1442,18 @@ static void xennet_release_tx_bufs(struct netfront_queue *queue)
 
 		skb = queue->tx_skbs[i];
 		queue->tx_skbs[i] = NULL;
-		get_page(queue->grant_tx_page[i]);
-		gnttab_end_foreign_access(queue->grant_tx_ref[i],
-					  queue->grant_tx_page[i]);
+		/*
+		 * The skb head is usually slab memory, which get_page() cannot
+		 * pin, so leak the skb if the backend still uses the grant.
+		 */
+		if (gnttab_try_end_foreign_access(queue->grant_tx_ref[i]))
+			dev_kfree_skb_irq(skb);
+		else
+			dev_alert_once(&queue->info->netdev->dev,
+				       "Grant still in use by backend domain, leaking skb\n");
 		queue->grant_tx_page[i] = NULL;
 		queue->grant_tx_ref[i] = INVALID_GRANT_REF;
 		add_id_to_list(&queue->tx_skb_freelist, queue->tx_link, i);
-		dev_kfree_skb_irq(skb);
 	}
 }
 
-- 
2.56.1


