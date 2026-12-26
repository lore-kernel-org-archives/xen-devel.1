Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B2D606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlv4nrJc
Received: from list by lists.xenproject.org with outflank-mailman.1550885.1723073 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhT6O-0000wW-NW; Sat, 26 Dec 2026 14:50:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1550885.1723073; Sat, 26 Dec 2026 14:50:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhT6O-0000wK-Ih; Sat, 26 Dec 2026 14:50:32 +0000
Received: by outflank-mailman (input) for mailman id 1550885;
 Sat, 26 Dec 2026 14:50:31 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ludloff@gmail.com>) id 1xhT6N-0000wE-2H
 for xen-devel@lists.xenproject.org; Sat, 26 Dec 2026 14:50:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhT6M-00EfOI-FP
 for xen-devel@lists.xenproject.org; Sat, 26 Dec 2026 15:50:30 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ludloff@gmail.com>)
 id 6b2fd423-8faa-0a2a0a5109dd-0a2a4503cbc2-22
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 15:50:30 +0100
Received: from [209.85.218.54] (helo=mail-ej1-f54.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ludloff@gmail.com>)
 id 6b2fd436-b64b-0a2a45030019-d155da36c148-3
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 15:50:30 +0100
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c5690bc00e9so694152266b.3
 for <xen-devel@lists.xenproject.org>; Sat, 26 Dec 2026 06:50:30 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:To:Subject:Message-ID:Date:From:Reply-To:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1798296630; cv=none;
        d=google.com; s=arc-20260327;
        b=DDyvYYLcCJUPeUgqst4r6VGt6FhRkYzo3x60m0v05Cz/+DbRWtiIBd9OhA9WleTB6Y
         I2MmlpmABf/sFuYa6HegRGqYAlF0KNKaeOorBPLOBp+YriLLAwNFyo8tU8SSLTWQuTzL
         orFLv5z0Jlo8CiXVpOL/sx85bDWbKcl53OD6G15rtiYr0cQwzdgJXf7f95DHlfCPwQgB
         qOZ9m2r9soE9SRvwfwkEno4HgQSAbpMGnUAkz8b1nkzQRW26hfivAxSm4o3UZ0Oev/sW
         v+M2gkaEah+dqFkaKl4nSJSqYz1ythrd5GV+GzAHZnochCLTXWddkyFfweoz7vFVFk84
         06BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:reply-to:mime-version
         :dkim-signature;
        bh=+rYLhA7V0lhpoeSOsItBvhzyHTnvN/7cbltA39FOFKU=;
        fh=quJY5mN2l4ZorNvEoO9ngNXalhEvTdq/+W8CvHWhECs=;
        b=XrSjb0gZc6YNXyW9yh/T/psb+C6yMdKiEe1S06yg2Dv8ZOnXjFYrt/WZE5kt16YMmS
         ns8I0Gv5u1k+CBYlEeJG8FtCfu6k2m0vbHIHxEwj/TaDcIYc2JZOxhi9RYl8/KP/26pz
         XZzQOZ/RhVCIMI2WzzB2vz4m1BbXrbgSfkiwj0wZPwTNRZ8WJXhX08TTq5IptFFswHaH
         ePETNWRWeWfGQ+YhvtUvoNKkR4TccHP4ktlNoRVxgtHNLKKZXVqaaSJLlnJuTXflAewh
         V062vHCWCcXfp36gGyTvMOqfL6s9rm6yPxZ8c+y1r9yaz5Fwk06ij6Wm+TPMwN666YCh
         IBvg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296630; x=1798901430; darn=lists.xenproject.org;
        h=content-type:to:subject:message-id:date:from:reply-to:mime-version
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rYLhA7V0lhpoeSOsItBvhzyHTnvN/7cbltA39FOFKU=;
        b=qlv4nrJcrZzJZUuasI8GB37vJIM1YskHwzd+gXVoutT7s7QL6FXePT95uht715bU6E
         9NPV4+BAOjT+bPA7VfjLu0uHJ4BM+wSurLvzccNljg3u5OC3j7APEisAoaBvJsMoRmDs
         c3uUv7zRwMhCnsa2IzkgVtTs3aJeSCZGhwpD65jYDnX/eB+3b9DtjSUXU4uvI5dYe6KB
         jVCqWxuxsBNgN4A2TB6/vNs7k73dmYxep3HIgudEpoV0+Tfbwkv8YudyzmPIxp/mDFbS
         bNlUxhf/YuKYqJL6g2z/FFyYJzZ6UglMcmb7YXChP0oU9c69pf+QWWE3tMchvY8Dtw1w
         iNvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296630; x=1798901430;
        h=content-type:to:subject:message-id:date:from:reply-to:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+rYLhA7V0lhpoeSOsItBvhzyHTnvN/7cbltA39FOFKU=;
        b=yB0R/g46LMUK/rnKJFVnW0zgx0cDD2N74OeOOStlBN7mtqL+olb5OPf/d2G7Sumniy
         B49bTda9NZKoYta8J16gFxRCMTsXpziC/SxExYysfI9GXwKyOTGv8IbBBq4cpOcseGa2
         i5cnt5KFS3dAn1LZsyDTmddVL6wVzvSWKnGB9f/fB2WPxZDafBWxmEMgDqYDFPff2B6s
         QyEMDnXncBKpkikUVL5KpNffiOLBrqjUvw1oEyn+kAKm/Ggtk+GMsCNWNFW3LwKkgCuu
         vT69txfL2iT/AKVUimHUuQ4GB5izrpQIP60Y+QTtckilUJLDv6eJaeddOWwqzYNQW7yP
         a16Q==
X-Gm-Message-State: AB4q+uFwiFSjFXaKKwp7xwlsSeT6FwMJpr8DC4udLsTv4NXXzy2S/68u
	7Ns4EJgr+99R2ittnBZqxka7P56HNWbYfPWbaqQQngahdphHhnWCyjYNpvE53GC2sehpVepeTBN
	Ic7hfammCg1Xyshbv8Xct77KybjvriilFI1z/9Pw=
X-Gm-Gg: AZFdTZdT/gq11D2RmAAaGqZzu/vQcLu82p8b5G+KC8mpOySGPAFz7r+K+f7fJEPWeXm
	rw7cwFONYcXOwzAZDik3Fbo9vWXiFhCKAPPXhVJ83dalpVQ+9aDuommivi+UgrXPrIZsH9uMya1
	XOdN880Xxb4tuUGCaUp/jjE1pEHIUm6/GAoxAfg+VLvnvpUvNDSDl5fCeCkS/Sp2y8qlzdKBEhO
	xSg3Ir6s7wJ4AcCL5mBCiVY4CGXPkXXpSlMtV0/wQiojkqnnhEauUFRaZFafFmmtJvo1p2VkmxH
	HFbVTP8Ku8Ti15scMtWqoks0kj/n11CYNSYo39N95Xwrz3vjfcdsTywC1mVI1mxsfbFD23QFAmk
	oNC+cDwqBPNeV8rhRrvlaMZGkASjRx6qjIeHYnDEJdW2/NOaa4Tt42TPgJM0a8CUtUhvoHy62Oh
	eqxGqvO9bCvfyEOZ/TeLoqk4Tok6oYbQcDo0pYRVKkQfjoY5n/9XJtc9i7JdGd/ik/UMKXXx6i
X-Received: by 2002:a17:907:3d0d:b0:c55:8b99:e616 with SMTP id
 a640c23a62f3a-c59ea80f10cmr857943166b.37.1798296629934; Sat, 26 Dec 2026
 06:50:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Reply-To: ludloff@gmail.com
From: Christian Ludloff <ludloff@gmail.com>
Date: Sat, 26 Dec 2026 15:50:18 +0100
X-Gm-Features: Aa3M54qFFNxjXJIrICC6_ExMuyhyzfy6Y1eyX7bGBPgtWqYVz6X3gCEnyzc5Fk4
Message-ID: <CAKSQd8ULVDeBuan7OVcHuJi=Q6qsuMeF6VTGODKx93E1D1s65Q@mail.gmail.com>
Subject: Re: [PATCH v2 01/12] x86/fpu: Correct FTW initial state
To: xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-33051d/1798296630-CFD5787D-92EC9E39/0/0
X-purgate-type: clean
X-purgate-size: 286
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On #RESET, FTW becomes 0xffff (i.e. empty).

That's historic 8087/287/387 and 486-with-BIST behavior.
Also, 486-without-BIST behavior was "unchanged".

Modern behavior is supposed to be 5555h i.e. 8x 01b, i.e.
8x "zero", matching the modern behavior of ST(n) = +0.0.

--
C.

