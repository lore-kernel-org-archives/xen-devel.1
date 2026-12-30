Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7634606A696
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=W3EpVmhB
Received: from list by lists.xenproject.org with outflank-mailman.1552859.1724353 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizvW-0000dT-Ri; Wed, 30 Dec 2026 20:05:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552859.1724353; Wed, 30 Dec 2026 20:05:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xizvW-0000dC-NB; Wed, 30 Dec 2026 20:05:38 +0000
Received: by outflank-mailman (input) for mailman id 1552859;
 Wed, 30 Dec 2026 20:05:37 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kavi@edera.dev>) id 1xizvV-0000az-HI
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 20:05:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xizvU-00AN2M-QJ
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 21:05:36 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kavi@edera.dev>)
 id 6b356402-02d0-0a2a0a5309dd-0a2a4507a3f8-6
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:05:36 +0100
Received: from [209.85.219.44] (helo=mail-qv1-f44.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kavi@edera.dev>)
 id 6b35640f-b4ea-0a2a45070019-d155db2cc5e0-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 21:05:36 +0100
Received: by mail-qv1-f44.google.com with SMTP id
 6a1803df08f44-9264d351a2eso75573096d6.1
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 12:05:36 -0800 (PST)
Received: from Mac.mynetworksettings.com
 ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92495da04ecsm243146816d6.26.2026.12.30.12.05.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 12:05:34 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=edera.dev header.i="@edera.dev" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798661135; x=1799265935; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzhs9NOnQKwlDjwkhkK0hbwBxOI6p8tharVwwbdN9ac=;
        b=W3EpVmhB+UMhzlcLI7he41omPnLZacHiDqyfv0QTASDaoqoxn2u+YtvmmScLlg4Udg
         r1JwWb3lmREorBvhBchdPE94ovkNjJnpIKTvskfofSMpH3q2wn16BoLuSMBY7A6Cv7So
         zbC5V5CVx61Ro8+5oNf1O+uxNyL8O4L8mUCF0RlkXmucs/bodSzC2iHXZi/3B8fqMtgg
         b5bfM1YrADtqMpflikgTePG+3fU8gsAeUeQi1591FrRBBYJyOIG04MaE1ktXsQ9kwrXZ
         7x2Llsuk/MR9WWFMhBmsv4lih0P1BoGhmhcUp/37x8gR38wOlHoUOasxTo711yNnThw7
         jadQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661135; x=1799265935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzhs9NOnQKwlDjwkhkK0hbwBxOI6p8tharVwwbdN9ac=;
        b=AsgQTvRuNqMZnAbYhfLYlOKZMwFUNSMobHDzempo19d45GIIxH7OaG4WO+C8Xebovd
         RWMxp5M+Dtne1wX7G+aDhrWXvvkwEZQyTzU9uaCQKDK64M0EGxVbH1xHTAng5jNzhJAd
         ix2wtb0178801vjZR/AB7orcn7z3WvLM4nBfHjpZXDhMWuurP0yTMfsl+qmjYWthDk6y
         LLstGPxIKF1TwKksn3nNOsoAfwsUwyIP0aoxnfIZA2MEayeLnc1Fwn6t7gPyMDzgj058
         6qZBdEjKJrqFlfGonae1ku8K8IXFbeLVhSG8p+upsRyq6oevYFYZr3DgNNgUEHTnqVfx
         YShQ==
X-Gm-Message-State: AB4q+uEw6Fs7UNjHrhl/E4bXQZNcZZvo6n9CCHej7h4AUf2RFA7MX3jy
	NlUtoyTCpLNb07qb0CAcECZ3Nyq/Qdk9mvCZd7LEe5Tf96msBQO5YimWObb/x9lfjtDJr3efq2z
	ErYxS+wfpTw==
X-Gm-Gg: AZFdTZdyL34uoX0y4Ctj0zgCpe/8xjWiq/yyhrwN2J987KJ6P9yf/XL2ZcJ6qPdqw9R
	dWb9z9NbOBSJBTF+lhzmJYANqLmn0D5YMRCfW7jhzh702qtB7GNwX8U/NQsgSkR/VvC8oDZiNHy
	Kt0z8H4RY4bK1gJ924/Fz3LGZDx1Bw46p/Au5NciGUMNQJqDhB/ZaKN8txiQYyUefGRu3LuwQIs
	GsSe3ig8xLmDqrwBYkX1ZkX6kv0Ac13e//bECAvAV62vWu/wP9Pras5N+qmfDopDA4QdkCr0RHO
	URpzdbFLfHeszTiAWrVqwblf/b8ONWVL9J599Tt8g7V6gcQZVOhfksKS9+CfeJ5C23Omr9s9kdG
	bgRq6YbpxjvIJI30vPqsgI5YPgY19M1Do/6avImWA/HVg3uFrnfm9VIpDW2IuE2/VxY+UA/aEWW
	cqLLk0qScYd1/rTRk3om6pANBMt9N8Tiu2sVi+5fmz3K4tEgHxm02jbQCBTrduJcf1grrVaRt7k
	vb5kc8Ewpq7HbizC5F5YRL6V11RZ2pkUGwSpWM7ImgJ9vpYYURXtNvTTL2QkBqbIgJ8Fz4THX7I
	DzoJbTbsyqr9A9ZVOphTOUk2STy1BXGHIbmmc7XM490r02ebdwsvZx1ID6S2Gh5vXSYEuUbmDnM
	h+nmYr/deVVqN
X-Received: by 2002:a05:6214:87cc:20b0:926:60e8:fcf with SMTP id 6a1803df08f44-92660e81049mr222966576d6.47.1798661135032;
        Wed, 30 Dec 2026 12:05:35 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: xen-devel@lists.xenproject.org
Cc: jgross@suse.com,
	anthony.perard@vates.tech,
	Kavitha Daula <kavi@edera.dev>
Subject: [PATCH 2/2] tools/9pfsd: don't skip entries when listing a directory
Date: Wed, 30 Dec 2026 15:05:32 -0500
Message-ID: <20261230200532.44296-3-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230200532.44296-1-kavi@edera.dev>
References: <20261230200532.44296-1-kavi@edera.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ef75cf/1798661136-37CD7AE4-58575BB3/0/0
X-purgate-type: clean
X-purgate-size: 1750
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the next directory entry doesn't fit into the response, p9_read()
seeks to d_off, so that the entry is returned by the next read. But d_off
is the position after the entry, so the entry is never returned.

Get the position before reading the entry, and seek back to that.

Fixes: 78398afae10b ("tools/xen-9pfsd: add 9pfs read request support")
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested the same way as patch 1, listing a directory of 1000 files with an
    msize of 4096, 8192, 16384 and 65536. Without this patch, 3 to 44 files are
    missing. With it, all of them are listed, and none is listed twice.

 tools/9pfsd/io.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/9pfsd/io.c b/tools/9pfsd/io.c
index 4d77ea328e5..4d2f4d4cffb 100644
--- a/tools/9pfsd/io.c
+++ b/tools/9pfsd/io.c
@@ -1304,12 +1304,14 @@ static void p9_read(struct ring *ring, struct p9_header *hdr)
         struct dirent *dirent;
         struct stat st;
         struct p9_stat p9s;
+        long pos;
 
         if ( off == 0 )
             rewinddir(fidp->data);
 
         while ( len != 0 )
         {
+            pos = telldir(fidp->data);
             errno = 0;
             dirent = readdir(fidp->data);
             if ( !dirent )
@@ -1323,7 +1325,7 @@ static void p9_read(struct ring *ring, struct p9_header *hdr)
             fill_p9_stat(device, &p9s, &st, dirent->d_name);
             if ( p9s.size + sizeof(p9s.size) > len )
             {
-                seekdir(fidp->data, dirent->d_off);
+                seekdir(fidp->data, pos);
                 break;
             }
             fill_buffer_at(&buf, "s", &p9s);
-- 
2.50.1 (Apple Git-155)


