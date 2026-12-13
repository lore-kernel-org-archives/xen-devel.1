Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B16606A336
	for <xen-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErW08mVQ
Received: from list by lists.xenproject.org with outflank-mailman.1528584.1712106 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcmRU-0004zE-Ea; Sun, 13 Dec 2026 16:28:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1528584.1712106; Sun, 13 Dec 2026 16:28:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcmRU-0004z7-BY; Sun, 13 Dec 2026 16:28:56 +0000
Received: by outflank-mailman (input) for mailman id 1528584;
 Sun, 13 Dec 2026 16:28:55 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrey.misyrov@gmail.com>) id 1xcmRT-0004z1-Aa
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 16:28:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcmRS-00HPhF-O2
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 17:28:54 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrey.misyrov@gmail.com>)
 id 6b1ec794-2eae-0a2a0a5409dd-0a2a450cd2a0-32
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 17:28:54 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrey.misyrov@gmail.com>)
 id 6b1ec7c6-f479-0a2a450c0019-d155802fb1c4-3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 17:28:54 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so5116165e9.3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 08:28:54 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd7f355eeesm42751155e9.2.2026.12.13.08.28.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:28:53 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797179334; x=1797784134; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O3GXNa5GEMfPuh56wZrl9swh9PJIynpUWsxUMZDbqkE=;
        b=ErW08mVQLgpW/2EfPhoav4hLReyj64DZaAwbtGNspQvvz5eD9aot3ttyrzetNs2330
         4JlvUCSUTEnlN2gnrN7y0ffPDGwTz1b7sfiYa9VAuEOWhYF+lr/GzYqy6ydBtMUbZ5OC
         UCocMdrRsqeF2wsTfvZVSFUj2tRtP1DFc0Gg1EPf8WejDVSrFcWEbCOQDMfDNpXX7GGH
         trPe0P7UqsIJHm1evQxPDpImlNP50nAS7FjdYmu1y3YlP162+7waKdZa6aPEzODi2h01
         uPgqVG870AznyNpN66lAzw6SvAfq/Sh6qI4oZHeD0rr72JWrCjkYgZfgupGrMJJtEybe
         uCwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179334; x=1797784134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O3GXNa5GEMfPuh56wZrl9swh9PJIynpUWsxUMZDbqkE=;
        b=HlKqi8NxAljm08oQmw/b7ACSXqNFtJmZwaVw+kaNbnUIBbxciUdWhZ4NpZO4hwGrVz
         TdCk5VwT0UvMcVuLoL+sQSDDHyJSn3Mr9TMDn8XmNL1wjaQqkU1SxBK1V5xFS+HGrvcD
         2FH4g27UTHSDfd9M48gt2jsxBnbfu550pwGEZPzNN7HeJp6aJjIMHgSwqzISCUSEYz1R
         cAEiEFUMKBkWTNS1b/h+055YZq9DFZS6VwxOdSdX+1OcHYC5EC99cC0MP1/99a0iMR7N
         DZxaRitLNn9VXrVxWaLs5Fzp5dlweDenh4Gn6/I32gUtuVyVhoVweDHqWK6PWb/dY/81
         FTxA==
X-Forwarded-Encrypted: i=1; AL+hErEYDUPdsFa1bpA1ikkDQu1V5gHNrOD0YtnlhugKAZNLoKNJpYWuvK/n1OHbgutK9WMkudZ4PM4jsg0=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8sJKlk24LogdG7ypjQGd2QOKCmO/NISt7aFq6sbWo0fwiCxj4Y
	ybEwhovbjjdbK7e/rWPRTO96dITPRNBU8wy3jrBArnmSgeSaOAuAMF++
X-Gm-Gg: AZFdTZdA+wEWuNbv7HR92IgFEyMxJ17NW1sUGqU376+vvb43VwQjPNn1sKStc+ApF3q
	Fu9MoLZhkr8ucfvXAdsBcLoQYCims0t4JNp2gVLVR1YYRRveyOpuRFWovAwiP/lN9KB5DiKEveG
	7J+Xt/T94fQM/OsJhR6kb7ch4rhSNMpRQbPUR8R9qMo8xhNImPl4VaSzq4dYcpYTK+YpmayhmFO
	9Bw7lAuXV//ucJV3bl5qXyoAIdkWizA19/uEukEg302qdEPMV8JK/byT7F7tOK/3AYlgzz7yo3G
	M+gf0wSwKWVHIxBSpEIXUvDDqEKcYT64UBK0ZdPQ+ZzEGi5VzAfK+XwYmKEkY6nK/lltGukWK2z
	qzH0nBrwOX1oHKES+5YVnZbqCRjlkO7ZweAvIs6n9TvR2ZKC47+n6pog5PY3bvYy4IHI+Gw5sV3
	6dRsBwZK3pugaQ7uk2MDwbG5iXLTLhPuXcSrpYn24MHWDRgwehIvGlr6jCJ4zWeCEuHUqlJtKy5
	4LnyVvzbanKSuJtPit7QuKQZ55FwYIAeQt+h/F1K4WOV3g7PgCmtr3LC5zJH1BwvFxxaNsG2tQQ
	HBAyPgE+TQuVZnZlOisdsiC6
X-Received: by 2002:a05:600c:34cd:b0:4bc:e61:2011 with SMTP id 5b1f17b1804b1-4bc34cb7c81mr83142585e9.2.1797179334035;
        Sun, 13 Dec 2026 08:28:54 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] xen/gntdev: don't unlink another thread's map on -EFAULT
Date: Sun, 13 Dec 2026 17:28:41 +0100
Message-ID: <20261213162841.3746050-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1797179334-02CDBA5B-28C2FA9D/0/0
X-purgate-type: clean
X-purgate-size: 2738
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and
mmap") drops priv->lock before copy_to_user(). If the copy fails, the
ioctl re-takes the lock and looks its map up again by index and count.

The index is not unique over time: gntdev_add_map() hands out the
first free range. Another thread on the same fd can unmap the new map
and map another one of the same size, which gets the same index:

  ioctl thread                        other thread
  gntdev_add_map()  /* index 0 */
  mutex_unlock(&priv->lock)
                                      IOCTL_GNTDEV_UNMAP_GRANT_REF(0)
                                      IOCTL_GNTDEV_MAP_GRANT_REF
                                        /* index 0 again */
  copy_to_user() fails
  gntdev_find_map_index(0)
  list_del()  /* other thread's map */

The other thread's map is gone, and its next unmap of that index
fails with -ENOENT.

Hold a reference on the map across copy_to_user(), and on failure
unlink it only if this map is still on the list.

Fixes: 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and mmap")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Reproduced in a Xen HVM guest (i3.large) on a Debian 6.1.192 kernel,
with xen-gntdev built from 6.1.192 plus the stable backport of
7620a997e485; the code of gntdev_ioctl_map_grant_ref() is the same as
in mainline. The op struct sits on a userfaultfd write-protected page,
so copy_to_user() blocks; meanwhile a second thread does UNMAP(0) and
MAP(count 1) on the same fd, then the page is made read-only and the
fault woken, so the copy fails with -EFAULT.

 drivers/xen/gntdev.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 385ba47..67d0017 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -670,19 +670,25 @@ static long gntdev_ioctl_map_grant_ref(struct gntdev_priv *priv,
 	mutex_lock(&priv->lock);
 	gntdev_add_map(priv, map);
 	op.index = map->index << PAGE_SHIFT;
+	refcount_inc(&map->users);
 	mutex_unlock(&priv->lock);
 
 	if (copy_to_user(u, &op, sizeof(op)) != 0) {
+		bool listed;
+
 		mutex_lock(&priv->lock);
-		map = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
-					    op.count);
-		if (map)
+		listed = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
+					       op.count) == map;
+		if (listed)
 			list_del(&map->next);
 		mutex_unlock(&priv->lock);
+		if (listed)
+			gntdev_put_map(priv, map);
 		gntdev_put_map(priv, map);
 		return -EFAULT;
 	}
 
+	gntdev_put_map(priv, map);
 	return 0;
 }
 

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25

