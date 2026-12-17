Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1895B606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJtZUooC
Received: from list by lists.xenproject.org with outflank-mailman.1537933.1717162 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGLc-0008OZ-3u; Thu, 17 Dec 2026 18:37:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537933.1717162; Thu, 17 Dec 2026 18:37:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeGLc-0008OR-10; Thu, 17 Dec 2026 18:37:00 +0000
Received: by outflank-mailman (input) for mailman id 1537933;
 Thu, 17 Dec 2026 18:36:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <visitorckw@gmail.com>) id 1xeGLb-0008OE-9t
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 18:36:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeGLa-008PAm-N3
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:36:58 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242bca-bab6-0a2a0a5309dd-0a2a4508db6e-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:36:58 +0100
Received: from [74.125.82.42] (helo=mail-dl1-f42.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <visitorckw@gmail.com>)
 id 6b242bc9-f659-0a2a45080019-4a7d522aa9c6-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 19:36:58 +0100
Received: by mail-dl1-f42.google.com with SMTP id
 a92af1059eb24-1b5cd9b3131so760069c88.1
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 10:36:58 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841be541sm19241891c88.10.2026.12.17.10.36.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:36:56 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797532616; x=1798137416; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hjn3dKs4PnPXnPZ4vNavYt+lAf9uYssGTkf7BHya5eE=;
        b=RJtZUooCnVoS4uNww/1g4t++l/H3A3O+r+FI8klW7hQstwlbd9i+pVZgcbY+PE+qZU
         Sk2sqMt0JzJqguEsdP0BsbaSQs+MArSGEwNWUEj0Ty0TMpJFF0H1b6IMjER5r/YeotaH
         /c9pXDv1savim5c+BmsN7D1fMnYIbaLCv3F+6gKKlZPjRKC1nS28FeewSfxHOkX8tieQ
         nnuTf7R5mnbEJ9+t3Vuj/UvY8a+hJxiaZkhRfT9+4qhcdW0teBRkPatGKFiLFtEE9Z4l
         z2pxZg4yGZDA9b6EbQJzXRIe9LhcAGO4f/N5uW1YVSfi9cFrL0Pgsuwr/5xJpRGfInI1
         bpUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532616; x=1798137416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hjn3dKs4PnPXnPZ4vNavYt+lAf9uYssGTkf7BHya5eE=;
        b=cvOcWsEzj1vvuxMOgfcmWM7KJI2+VrrytY85s3ZSdTsOUAcPZYyxhcTg8yew+F2gTE
         o8CVFHEb4H3GmKlEP21D7Ex/a/kxONTpn6JMcGtrTM6MSOgGvhh+CCVFehgQJ7QxsHo/
         2ymSuKseNtlkqWzNPrJa1hy5roL/0bMo+yytmPOxETWEY8VjeIfb97l1McMuJn6VEYAG
         qu2IFArXG+HvlyywG49aHygVScpgne/se/BnhmlsQtUw8d7oZdixuf0nMWr1UfwlcB1/
         QkovboVk2TI45mVdn48OBgAoDecTBMwzjNrJPsr4IEuHV5zlJlf5LEWimL+wnR4DBXyV
         eT8A==
X-Gm-Message-State: AB4q+uH+i9Xu0Nu/vXOPZkdjnfuIEzq3Pi7/XlI/K69qkvflhYf0yRdK
	e2GBxdwTSkMc+ZuLW2IQ3IgBMro3vmatEed96VP/yIdrMi0tzS7u9g+xyvdh7A==
X-Gm-Gg: AZFdTZcebXos50DPq8MKVexNPDZZYfqg4FEbuXl/kCvKaQMBa/bcbN1UkUDpMziBq3q
	F1IOxcS7ZaQUuuqxKorsbJdcgi7JjHQnesjlP/qVcZ3OphH9mBetZ+6jSm87SjRgDSmu7EBfp/k
	il9FHdcp6srXAJyL35578rFswedB2GWZTZaS54xZXNmal+XjyjwWi/pbNEv7+4GtIws/VCnbnBM
	rDb4dRw8htdAD4tlJFyouBIsTLg8GbGPni9sI36dGcxGetn9SwqEqTBcSWktQMKSj/5+b909RDJ
	kNGQvagcFZbMlA91RExUsEEbRU7iLx8oYt7kICIcXLB/tPcPZWdhg0XK2RYOKPEO6VwCPW8/of9
	zfNDOVYsqy27C5N3OUklp2VV4MfM5+iJE/UWk0eOcj/CxgNMkGArHOUmqFQfgUOVYlSqVI54/UY
	Dr6iIOYanZ7QVjWOM7sh0sOFj0y1uU9Sg8Wzk9JyXsy8076HvOAwB2d91Zji9j4XqtxQjpIWoxc
	/XAo3Y/PenS4nYGftSmb1S8D9NUvjr4/SC1eH2g8RpWfSHZoUF0ye5H+aU6h14ym7O19dMv87NY
	mMjdJj8r/2tXABCRgs3CXsVgjMhtYCy1eF3Hg3xCx4OsDD61p6CVMIvVEjMTeBdKuXb+U3mtW7n
	XJqAS6lte+SLAx2N3qxLOn0mR0MtCLGpltUaJEqKIQ1Uh
X-Received: by 2002:a05:701a:699b:20b0:1b7:721e:ec17 with SMTP id a92af1059eb24-1bad0169b49mr4072882c88.7.1797532616472;
        Thu, 17 Dec 2026 10:36:56 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	michal.orzel@amd.com,
	jan@xenproject.org,
	julien@xen.org,
	roger.pau@amd.com,
	sstabellini@kernel.org,
	marscheng@google.com,
	jserv@ccns.ncku.edu.tw,
	eleanor15x@gmail.com,
	Kuan-Wei Chiu <visitorckw@gmail.com>
Subject: [PATCH v2 0/4] lib/list-sort: sync with Linux
Date: Thu, 17 Dec 2026 18:36:31 +0000
Message-ID: <20261217183635.3517748-1-visitorckw@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1797532618-D634587B-B2BE230A/0/0
X-purgate-type: clean
X-purgate-size: 1509
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sync Xen's list_sort() implementation with upstream Linux to pick up
the improvements accumulated since it was imported. This removes the
pending array and MAX_LIST_LENGTH_BITS, reduces cmp() calls with a 2:1
balanced merge strategy, documents the ordering requirements on cmp(),
and drops the dummy cmp() callback in merge_final() that could deadlock
vgic_irq_cmp().

Build tested per patch on x86, arm64, arm32, and riscv64.

On arm64 with -O2, list-sort.o .text shrank from 972 to 799 bytes.
Below are timing and comparison counts on arm64 hardware sorting 10000
elements:

  pattern      old us    new us   delta   old cmps   new cmps
  random       5789.8    5497.1   -5.1%     123630     120932
  sorted       2286.3    2018.4  -11.7%      71719      65344
  reverse      2017.9    2045.7   +1.4%      64640      68272
  equal        2259.4    2077.6   -8.0%      71719      65344

Changes in v2:
- Mention the folded Linux commits and typo fix in patches 1 and 2.
- Switch Origin tags to https://

George Spelvin (2):
  lib/list-sort: simplify and remove MAX_LIST_LENGTH_BITS
  lib/list-sort: optimize number of calls to comparison function

Kuan-Wei Chiu (2):
  lib/list-sort: clarify comparison function requirements in list_sort()
  lib/list-sort: remove dummy cmp() calls to speed up merge_final()

 xen/include/xen/list_sort.h |   9 +-
 xen/lib/list-sort.c         | 254 +++++++++++++++++++++++++-----------
 2 files changed, 185 insertions(+), 78 deletions(-)


