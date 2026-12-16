Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FA6606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/jbcbu+
Received: from list by lists.xenproject.org with outflank-mailman.1535226.1716214 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdw5S-00078f-HO; Wed, 16 Dec 2026 20:58:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535226.1716214; Wed, 16 Dec 2026 20:58:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdw5S-00078Y-En; Wed, 16 Dec 2026 20:58:58 +0000
Received: by outflank-mailman (input) for mailman id 1535226;
 Wed, 16 Dec 2026 20:58:58 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xdw5R-00078S-W1
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 20:58:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdw5R-00BSuv-5J
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 21:58:57 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b22fb4b-8faa-0a2a0a5109dd-0a2a450be1e6-20
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:58:57 +0100
Received: from [209.85.218.47] (helo=mail-ej1-f47.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b22fb91-b7e8-0a2a450b0019-d155da2fe00d-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 21:58:57 +0100
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c559930c761so12571766b.2
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 12:58:57 -0800 (PST)
Received: from bala-Latitude-5580.. ([102.245.6.109])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1a2csm109902966b.36.2026.12.16.12.58.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:58:56 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797454737; x=1798059537; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfg5Rf7AzNcFtJSvIpd/irQi0f9NDUEKD2NkIQJuhJI=;
        b=v/jbcbu+eBHW6QyXcoAKFZq6FExScvfAJpph0t02guIE8oPl6NiUYCDsqRvyktaVbJ
         0NYMDuyQlvQ7Zk5OdlFIKX/9ghrECZHHQsqI8l8QJq+1vphO+a4UwHF+/adf44RLD4/G
         FlTb2whZFFo/okbP3tEu4NT6ApuzM4MoRRpebo49rSqCPj13JMFLPN5tFluuofR9QkWQ
         HyS+5WF1o6wL7fDDej49MDfooBTyoppC5w3fx20Ol45M+gbiHj2SEccbMGYHwJpw5Lmg
         EW4DNq8BRPKrV9zXQ+SOuvnraGeg6fmWvw5lsmqdMG1W64qCaSV+Zh7//TzC/Q7dLG2u
         0cJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454737; x=1798059537;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nfg5Rf7AzNcFtJSvIpd/irQi0f9NDUEKD2NkIQJuhJI=;
        b=cJmThvt8V0NLJkN5pVe+GPhKMXkmRlAFNoo1nWvzx/POkTce6gSFYRBF2ZDzAFGP3G
         Q1aigjAlu29/Rem39dCAeluM4g48zaAB5ZDW34YV/CE1YL7TAKbh2fwJ7f7nQ/RILl27
         FXXj/tRlsOStAc/A+vZBn101edwxWk3x71rRT9D0wkpeJSfE8GlRzfsOLQplIoz/JsWG
         pyQPbkCkBnkEQyaNUBiyLFsGdO5PS9oVb1vsNvXLf430g88XNqZrGVPaO/ZuH82tGCt5
         zXFDQ1CFrfCaKfWK7AfbKjSx+iGGBWcRAONvh3WuVTNfhZQUQ95h88bx30MO9Q8SaaCe
         C6HQ==
X-Gm-Message-State: AB4q+uGEq0fJCcVcyDG1gDg2B9rqTvwYbScKJ4J8bigLv+BHYL2k3a40
	+OfY1FaRtyVdz2y4PPv1h6kkqXeQcufjPbQdAgnJB9jvC4egOL5cRl30+ekvaA==
X-Gm-Gg: AZFdTZcAUKNsCftE7HoJkaw+nwwU0EbDkTTDVZCDIxJ1y5/PUrEktTCw3aJtZIr5S94
	PvZHUcm0BCIaJw0pQ/QpLOkMN/s5EEaCG9d0kLfHyfjckMVpiWdoXyXQdQDQkOOJUDUhbVabZ70
	5vbCsgHJaWrI4CRrRN6HaA7qZ2h8CbAUWQYAbrVcyBFm1SFKzXh6hqZtuTFhBbk+mPdB8vm3HV1
	dRHSulxsdkh9fVq1mF/0SUy8En7PhX1vdfeRJG6ToLX4hOkViY88cUyX9fs3ZWINasRK9RB8wLP
	eECuNVHaBa78g0+fhAutDT5xdw9XXMxXtBMdvC+0H2Fvhf/6TW+AYSpGlgT+HT4VlSqW8e2LQbJ
	HpEt9YEV40Vqzij9OnD6sGIBT3+nwzUJvM5/SMt/F4JRSTz+l9VB4zQoQIlH6beluCdhWhc3rta
	Hy+Kbb0D+B3f8V0cY0hh94RBNDlSz3fdLDLSNcShxIBU+qCfGlHRMF2W3OIVEJzWfEBFcK1rpPG
	0K0qLCpj6/hsbHhUpiWWJAgK8JhBilzC3IJTc5dTPDySHmFMiKRBHYA3y/cF4NT4MssxsOl1/Fx
	eyvdoYUivi6rfY+0rLi6tjeVTHNwMIdpZlSseHkYDlox+b4Uc64zb9UBx5dGjPW/3+Br6UPH+sk
	Bk9sKoA==
X-Received: by 2002:a17:907:86a4:b0:c55:854c:3735 with SMTP id a640c23a62f3a-c5674fd9a60mr259560066b.9.1797454736352;
        Wed, 16 Dec 2026 12:58:56 -0800 (PST)
From: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: =?UTF-8?q?Bala=20Andegue=20Fran=C3=A7ois=20Lionnel?= <balaandeguefrancoislionnel@gmail.com>,
	Juergen Gross <jgross@suse.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH 0/2] tools/9pfsd: support syncing files
Date: Wed, 16 Dec 2026 21:58:04 +0100
Message-Id: <20261216205806.214280-1-balaandeguefrancoislionnel@gmail.com>
X-Mailer: git-send-email 2.39.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-42698a/1797454737-18CCF9EA-4410B68C/0/0
X-purgate-type: clean
X-purgate-size: 996
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xen-9pfsd doesn't support the wstat request, which 9P2000.u clients can
use for syncing a file. This makes fsync() fail in Unikraft guests.

Patch 1 is a preparation, adding the parsing of 2 byte integers. Patch 2
adds the wstat support, limited to syncing a file. Modifying a file via
wstat (e.g. truncating it) is still rejected, as today.

Tested with a Unikraft PV guest opening, reading and closing a file:
without the series the sync done on close fails and the guest hits an
assertion at shutdown, with the series it shuts down cleanly. Syncing a
fid which isn't open has been build tested only.

Built on x86_64 with debug=y and debug=n.

Bala Andegue François Lionnel (2):
  tools/9pfsd: add 2 byte integer format to fill_data()
  tools/9pfsd: support syncing a file via wstat request

 tools/9pfsd/io.c | 89 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)


base-commit: c6e99f52654e12a2e8ebc55b2e1b5d2954c48010
-- 
2.39.2


