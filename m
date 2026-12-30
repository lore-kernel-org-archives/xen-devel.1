Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5E0606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=iT4fyCPu
Received: from list by lists.xenproject.org with outflank-mailman.1552809.1724258 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizJr-0006dM-GI; Wed, 30 Dec 2026 19:26:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552809.1724258; Wed, 30 Dec 2026 19:26:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizJr-0006dF-Dk; Wed, 30 Dec 2026 19:26:43 +0000
Received: by outflank-mailman (input) for mailman id 1552809;
 Wed, 30 Dec 2026 19:26:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xizJq-0006d9-K6
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 19:26:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizJp-00DxYa-Tb
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:26:41 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b355ad6-2eae-0a2a0a5409dd-0a2a450cd1b2-18
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:26:41 +0100
Received: from [209.85.160.173] (helo=mail-qt1-f173.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b355af0-f479-0a2a450c0019-d155a0ade405-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 20:26:41 +0100
Received: by mail-qt1-f173.google.com with SMTP id
 d75a77b69052e-56081eabcefso64488831cf.0
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 11:26:41 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924e16c51d5sm228668366d6.17.2026.12.30.11.26.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 11:26:39 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798658800; x=1799263600; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/0jrUTJ/+R49RB7PxVnydi0WHbdi8aoqi1K/D4Id/4=;
        b=iT4fyCPukxBmbX+ItQG+a5CDStLQ4WzAN3npezuBl3XgxQDgfoXz/8RMMmgbGwSbTX
         /BGm9X5+IIG+GPyarRPRQqr6Aseh4Neqg234XMiskz58JSPdq1LjJGR4xPioE3oHbq8R
         X9sKbpQGTCeYH/EUx7iHTd+J7ylhIr8MccMq9+BOhaMqXqIJf9aJgRx0Uj8cBwDAM6R+
         l5xwogtZgyZ+lPOPhqp9IiyEizQXtDieQ8mOU/zp7PxJLo6E81NQhtWtXyCsZkF2FWPI
         l9GspCL1ZwDdBpnl41PJ3ISqzoymDrUQTIbc+XKeywgY6MqPiWSUMdk2T3xJbLIIumzg
         zLCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658800; x=1799263600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/0jrUTJ/+R49RB7PxVnydi0WHbdi8aoqi1K/D4Id/4=;
        b=2feNFpY9bmvOKYqxPWMhLaprx75OBoVD1cSaxCnzsR3GtcGjynfykzHWbdDNQri5/g
         2oxayNhZIsINlXf3YJ3DK695xE4/+Txegb3e2g/RMdqIXQiQ0gSgz+qQ1N8766onKdCF
         +uDZIIKtb30DpouUUYddy13eE4GEJ4Zzn8oYgGf/Da8o8hQKKaIfMz8EHLa1u+n/WWZe
         GR2x7gaxH8Gz5kK+6ONi8jD08IinEVoO/CouWTTIirO5pkLb7nEUq+F+ur0Z8kJrXWty
         lJOeXG5x1ImrbGBpLyDr9ZiAgUwyeP1Hz99v9kFzaJoin+J0JGae+u45sGbx2elph4bM
         VPng==
X-Gm-Message-State: AB4q+uGFwe7sx61c7MjW5g8jIwa03aCmz0Q/9mBRZHSHib36Z3ptGK28
	A+s9HoEQMH4fKQZRZS88ayutr7mKIMgmGxYCy8jLP2NS3LkA+dEUtCL6tptLlRpef2TqarAsOat
	YZmA5XYi78w==
X-Gm-Gg: AZFdTZc8y/RPqg9Qa92QIs1wwiYMZsHffFkEmZ7Z6EFyqOlL4GnAE20xn8dUDLmBajn
	HdgcBtYsqzquDpJiXDVkfmdfDer57aivGe07DVds5iNlaTOKRur/3MyCjRnvOQ5t4J5CRVydFmU
	i/yVXCFmKHrqgvrgTBW7jF9CId9yMygKJxqOJvV9Vvj+4NOZOrmXPvI/9At/IOSrsLL583oLBaQ
	vzuW0ZJosG3/f25nRhYuH4cGQirZ2sJGR5aKVb3MXC2XJJHIYfD4oTjDbqu6KeqeGPVYjqTQyfN
	JjaVEjRidmApPejng1pzo8gkMYrK90+7usxaOy0ZvlWnOD0TeDOlP9hO1XvTNqWvMew3xNfTOX1
	VHot0Pz26oueHiJpEbF9II1r5MR+qlskffUt/xpD90CwHU3F7wCzY/pdPdjDgjZwa3su5fGgVg9
	IzM6TNKwLoQYH7UsBz7kP/hdilMLDvsnwGfbZBKTaKPE6m5MsR+maIaUvxqXdySAgGb62UbXeDh
	IaYSYWZ22QV2APAwoI8NaiBTUdYKFSAkM+5lmop+A8vGxYv7J4dU2Kmwrk3unjl7qEMIYbLFJaX
	p4HMF+sdrsUxiUd6lmKbNFZTJ1t1xDyNTZ9bFnyk9CJ5tvEh79QTZFYz4huD4hRIB9HMezavqO6
	NXlnGlnvJfVBQ
X-Received: by 2002:a05:622a:844b:10b0:560:880b:6bd5 with SMTP id d75a77b69052e-5608f4a18femr327648421cf.66.1798658799941;
        Wed, 30 Dec 2026 11:26:39 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: Kavitha Daula <kavi@edera.dev>,
	Juergen Gross <jgross@suse.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH] tools/9pfsd: fix crash when a domain goes away during a scan
Date: Wed, 30 Dec 2026 14:26:38 -0500
Message-ID: <20261230192638.40407-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d25034/1798658801-766DEA5B-08A613D9/0/0
X-purgate-type: clean
X-purgate-size: 1834
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

scan_backend() first lists the domains that have a 9pfs backend, and then
lists the devices of each one. If a domain is destroyed in between, the
second xs_directory() call returns NULL and leaves n_devs alone. n_devs then
still has the count from the previous domain, or is uninitialized if there
was none, so the loop can dereference the NULL pointer.

There is one daemon for all guests, so the crash breaks the 9pfs devices of
every guest it was serving. It also leaves libxl/xen-9pfs/state in Xenstore,
so libxl doesn't start a new daemon when the next device is added.

Skip a domain whose directory can't be read. If the daemon still has devices
for it, the end of the scan removes them.

Fixes: d43c72a7850d ("tools/xen-9pfsd: connect to frontend")
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested by building the daemon against stub Xen libraries that make the second
    domain disappear between the two reads. Without the patch, it crashes in
    scan_backend(). With it, the first domain's device is set up, the next scan
    runs, and the daemon exits cleanly. I haven't reproduced the race with real
    guests.

 tools/9pfsd/xen-9pfsd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/9pfsd/xen-9pfsd.c b/tools/9pfsd/xen-9pfsd.c
index b83b896bccf..16c1c253594 100644
--- a/tools/9pfsd/xen-9pfsd.c
+++ b/tools/9pfsd/xen-9pfsd.c
@@ -596,6 +596,9 @@ static void scan_backend(void)
 
         snprintf(dom_path, sizeof(dom_path), "backend/xen_9pfs/%lu", domid);
         devices = xs_directory(xs, XBT_NULL, dom_path, &n_devs);
+        /* The domain can be destroyed between the two directory reads. */
+        if ( devices == NULL )
+            continue;
 
         for ( dev = 0; dev < n_devs; dev++ )
         {
-- 
2.50.1 (Apple Git-155)


