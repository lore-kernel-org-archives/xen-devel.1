Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80484606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QC5QhmG3
Received: from list by lists.xenproject.org with outflank-mailman.1512081.1704385 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4Ty-0000MF-NX; Thu, 03 Dec 2026 10:56:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512081.1704385; Thu, 03 Dec 2026 10:56:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4Ty-0000M8-Jm; Thu, 03 Dec 2026 10:56:10 +0000
Received: by outflank-mailman (input) for mailman id 1512081;
 Thu, 03 Dec 2026 10:56:09 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xZ4Tx-0000M2-Rp
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:56:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ4Tx-00EX0e-7s
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:56:09 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b114ac7-bab6-0a2a0a5309dd-0a2a450addea-8
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:56:09 +0100
Received: from [209.85.208.41] (helo=mail-ed1-f41.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b114ac8-f2d2-0a2a450a0019-d155d029adfb-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:56:08 +0100
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so14682172a12.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:56:08 -0800 (PST)
Received: from bala-Latitude-5580.. ([102.245.3.143])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba37108c8esm17533034a12.31.2026.12.03.02.56.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:56:07 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295368; x=1796900168; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTQIovaKxAzXmPrw2hENYh2uK4LrUQbDXaDHtzs8KjM=;
        b=QC5QhmG3tkeN2jCbUIqerGUJhyOjaUkd8MroTNvz9CeR2GQzEqU9lTFnAklV+grjX3
         B/8SGSXZkF9n0m/xSuGdnRMZoiZQfa/2srB8YGdDVAUWNuzMb3wc+L5KtuPgFTrZk4ky
         N+EafChBSQXtcfXImaDbbwo7AODGHmlntJ0vxVL0ehOnV07JQ/10pDpJNXmdn1TqQ6Ql
         RFgTPrEAcguVqq9qZ+CNQCnsG5arWqZeXc5fpa11MinZzNV0Fd6uABHT63hnl/o4YNLX
         JQ8rQ4FjqNkYIbh2uGW9etQd9mnrkfJJjIDMEFyxLfoLnj2q81xL2ykP2WSF4fEQviEw
         KKjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295368; x=1796900168;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTQIovaKxAzXmPrw2hENYh2uK4LrUQbDXaDHtzs8KjM=;
        b=biPXuwee+2WuQ9bYLFTZ0EQChfcz09jTnT+7YFgWM4PBWl0wK07mPDK+g0dIU2DkJn
         I33uw5Gqyp9g1zvyQb1sm6ZdNlb6VjKzW9Ys2jycH5udDXXH+lDzARvI9cJwYcfZYMw2
         WBfkDfOyCGrlUlvr86IgXOzPiQNbJVUvsKsZgbgk1MMJ+FUr9qdjxu2DfVvGcCtoB1pE
         Y+G6Mtj2Z9stXcU3+AfHi12p5CiI5+6ih3gsMDnLcrEAXYCNcEZdiEekvuaPE01UXz8z
         qa+oBbS+Jlqu4LOEK6PbNkQvq90Y1H16pGBL5NW3NWqYrKAeUe9HkFjblf9tijC4HjQN
         6l+w==
X-Gm-Message-State: APuU4Z+rbdXEVeiRtmBCSIAFrbDo7hYva+uvTtWd072UKTG+t81Lvpqo
	/tJaDNNDQyV2uMCzs7QiDp8SSMYmyHYeWqzH2ZrVJw+uvpklyBfv8yRerjnVNg==
X-Gm-Gg: AZFdTZdPb9D5SNemzIpa6AZ36AadHNWLihnS2CHpH+qby1BlQF+cD0EjCVLRdiLMipI
	5GWPTmfnnRDuyDJHZ0C+khDbUm8U1AzV9IdqTQ03wK3haGJ2JADD0JJlz+pzfafISR7lB8pQTuj
	GZxC3tiwOFZdmVzAbjutzNoS/tEWC9vH3OyacauKakw2WvFJjMxWeWtAFHEtUUKS9yiRAKGxqeV
	dt0nRdwtRr+vMFCmcRzCZyR2BrwOUTttrPwEGF4HgnXZT1dWmOMEBbmFU8eE8qsqdl5tz1sKZoY
	x/oJS7VWkNeJQBI/6JRuBatRZfKhSOO5K3LK2J+pPkC20JPoGVGWKHz+y31E2xiG6tmDmR8KdHH
	w300DUTeh5F220MP3ljHZFuA2TjF7L0z6O4brE+5EzzJ3Z+A5YdUgqRL7iIphQA7MyZjHrGthwQ
	8h+aZD9Xpm16QV6AP3QKAaOpDwZrqz9UBsN7JNCPREtZIogyqON2/25mETJFiDS3hVgPioE+A4n
	xgSL/Vd5I/3LJs3zzrEUJv1Z7sCRsI1qc2M99fyAqnRVIZ3HBbGTgOi5BBoeQl2jhuf6lpPRZsQ
	flaoUwFyOfCHP0+RbfIaJ6zmO2rwyjUe5ccWmttqXnoD0jO1UZ2tH4ONR43ssHZyTVkt24z3Tbe
	BC2olOA==
X-Received: by 2002:a05:6402:c88e:20b0:6ba:eaf2:159e with SMTP id 4fb4d7f45d1cf-6baeb1fe111mr16930868a12.18.1796295367609;
        Thu, 03 Dec 2026 02:56:07 -0800 (PST)
From: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 0/2] tools/xl: fix parsing of llc_colors ranges
Date: Thu,  3 Dec 2026 11:54:22 +0100
Message-Id: <20261203105424.765145-1-balaandeguefrancoislionnel@gmail.com>
X-Mailer: git-send-email 2.39.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-4011c0/1796295368-50CCBCFC-39197C20/0/0
X-purgate-type: clean
X-purgate-size: 725
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two bugs in the parsing of the llc_colors option in
xl. The first was reported by gcc -fanalyzer, and the second was found
while reading the same code and reproduced with "xl -N create".

Patch 1 replaces an unchecked realloc() with xrealloc().

Patch 2 fixes an integer overflow on ranges ending at UINT32_MAX, which
makes xl write past the end of the array or through a NULL pointer.

Bala Andegue François Lionnel (2):
  tools/xl: use xrealloc() when parsing llc_colors
  tools/xl: fix overflow when parsing llc_colors ranges

 tools/xl/xl_parse.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)


base-commit: 091d3c200281ea44846ccdf1e5d39985321c643e
-- 
2.39.2


