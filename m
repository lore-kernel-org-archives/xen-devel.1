Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CEC606A330
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeFTjt4y
Received: from list by lists.xenproject.org with outflank-mailman.1509175.1701903 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYXeB-0002ti-78; Tue, 01 Dec 2026 23:52:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509175.1701903; Tue, 01 Dec 2026 23:52:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYXeB-0002tb-2q; Tue, 01 Dec 2026 23:52:31 +0000
Received: by outflank-mailman (input) for mailman id 1509175;
 Tue, 01 Dec 2026 23:52:30 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xYXeA-0002tS-8i
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 23:52:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYXe8-009PIC-6f
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 00:52:28 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b0f5d85-2eae-0a2a0a5409dd-0a2a4501defe-24
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 00:52:28 +0100
Received: from [209.85.218.53] (helo=mail-ej1-f53.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b0f5dbc-5bcc-0a2a45010019-d155da35e06c-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 00:52:28 +0100
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c4d581da0aaso1682191966b.2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 15:52:28 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796169148; cv=none;
        d=google.com; s=arc-20260327;
        b=SVDG4zCjR2hfsUq1z5egM//490OEpvxSqT23z91KO82tA+pWPu9M/QxVVHZIpaPHDR
         xwZwQ6i7Wj7yla/WdyOiCiiEAPbeD0ZNWkwmETMJeNNxIwcMNQ4InA7faumziupT4bFi
         IGi/UOI0hcCFEF6RAurog+e49xE6kmals9dDZ9XqYY/BBl2SsV6SKU+iEs1tRfwHppJb
         6nNCcOR+CkTbP+XGqMCZiUoG2C6h0almf7O4V47jl46kIG/zU0LoLd109lpd2yaRwPW6
         4eLsuIASnUYZDbcJlSJfWYdBLhSG5Z1/AsvDu40bXJ+8Zl/sEF8H3cKJSDUEwwteSL9u
         DL/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SlzNp67D8TFcuYZuBjMP6eA3sv37lT6duVQ6tr1d0DI=;
        fh=Ch8Oa3OiW5DiVCEj8yV2yNzymjeB6PENeWlwKiZMr5g=;
        b=Uv3cLPVWbngsxUEFmD5KpwOX2jx/ulSSlSfKOMg2L9sbt7GHTFdbIXJAEcChcz0ySb
         Et3WeC6kp24lKWk+Z03POgS8PolMJ0wns0TxFbLG3EhT9Z43jx+lC7zvnUtcFWkZz01o
         opUj0f071YKigXMEJnUjSlxViRpZ2Q6JH2EB7DQEQSVy45bDGvke+MtjUcQLtQvdXFrD
         avLlqTt4uhuC4x/O+xXlmswMDvZkcd47HBSDpleiCA/KemkjJJMaMFLEgowN8OxZRMMy
         9E0WWijENxLstUCtwgGtPCyEzlvWUqtSFt70m1P8W4xYcK0tV5MCAbjfiDgpSw5NTrCH
         e5ew==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796169148; x=1796773948; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SlzNp67D8TFcuYZuBjMP6eA3sv37lT6duVQ6tr1d0DI=;
        b=jeFTjt4yBxhi34Hrgrh/v5kHx4Ii21zdsZoet+wpfGM1Bhu10NMhLx3FED6SKESSpd
         pV+Y2WaDdlri7zRnE3EEf/FLkxHGTxFDOT+8izOqubiDSdOSDX1mzsLXvhHEqFVda2On
         ORBvcH36aU00/rBydknHxMVJbPgwjcE4Zd7H9QGQ7+j6ULaS2bg+FE/odj5zoukKzfYM
         cNFPmbPIiJVAqhXWnklnxlIhFQB/N8xnbRZWdrsRjY1p0nWpca74vqHacvxfH68G6REK
         esV7FNokChtRpe7Z5O58hlgTEKLTHje4ZAr70OKC712w7hI/4G0uvIVJmRgO5vmgCtjY
         hSSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169148; x=1796773948;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SlzNp67D8TFcuYZuBjMP6eA3sv37lT6duVQ6tr1d0DI=;
        b=Lmh+kCFzr02qFP7NymkV4FrYBMSj1VsmobjD0/jL7x+Tf2f2ZegmBJZZ2Fs43YToa6
         WfMNqL9cRQBg7QEJ3zvSi6S6nPA1UdlkCac5I7xqZUHjg6rttwLp62ohCCEpweuwQlcR
         EDD0NEfaTaEA2HVyYehjHSzvRJ3jsvOU/WZqUGqyXjtttnzwnYhVCesKZlShbtiej8mo
         /zeeYRPyofaof93EKsMp35969r4GKA/Dm6UcBZfkErIEMgMkp+BPRlLd7wbh1sDAnr2X
         imtKzHUz0fndDyFiGKZRxX5xOKPzLP0JWwdYR1G6uKyYW6yBLuchdYJvDx0UIo7mrLaO
         zGaw==
X-Forwarded-Encrypted: i=1; AL+hErH6rN2VCyEk8HeYsQQZ70d44jOWjSlkJifCbV0VP1lEM9SODthMgF4tCFR35G9LOaHlF3z7l0PzgAs=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+eAFVECxrmkSA/Pb1jUXLBefpy6hMn0eIn15K2L8NQLguhtRko
	w3iGtuUwblEFq2Lpc2tDYggZMTPhlmSFDm2Ajlbh1H5qqCyclpESGqmMWx3LG+HRKeII+DkKdk1
	uVvAlmLvDzKqFiMSeKNO442ldHARuzsI=
X-Gm-Gg: AZFdTZfXWPaI4YvSIsLMByH1Oulp1WNHvC3pAa6cXT4/m1IoyoNrqJXMWKUHmitmvvd
	8jq37wFQ5R98BxDRIRw6wCWBpY6d/BP5cxwWwDm2TlydvAe5k4ICPsOJ9oBfLuPHI38zrV+Ej31
	5NaUYruqM254d1b6iKGti72JfWapGnY57USjRnCDUOyqFjpkYsYWAQZova9ONf0E4kJnb6UuLLX
	82EhKd5IHyOopDZ0z7JL2gZBpBYV7IdMlBAJyX/DTqiHIKo1JsKu9s8fTfxenzMG0UirfAx5dMw
	gQOXbzFms02CbF+riE7KQB2AywNLgk5c7lUrfDQtFAKP3C5R7mI6Q2usyFJdPTKCbNwX31Az9HC
	gSE56Np6020rmE4Mb32lh8ZddcewIFhlYtw5W6CHswK5ftQ3AAONGM9YCN7M=
X-Received: by 2002:a17:907:d40a:b0:c40:f89f:d91d with SMTP id
 a640c23a62f3a-c513ab2082fmr3040674766b.28.1796169147597; Tue, 01 Dec 2026
 15:52:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
Date: Wed, 2 Dec 2026 00:52:15 +0100
X-Gm-Features: Aa3M54pTpQZutatXIAXnEaW2Xzp2ZwINgtsD0_3oVCG4I6jILBBrR2BKIiGobpQ
Message-ID: <CAJ9nuZQAohsJ==XNHQFMFUOHxg7Hv-m35M2e-idEiU0asvcMtQ@mail.gmail.com>
Subject: xen/arm: picking up the new vGIC GICv3 series
To: mykyta_poturai@epam.com, xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, "Orzel, Michal" <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-d62444/1796169148-4D1535FD-A725E662/0/0
X-purgate-type: clean
X-purgate-size: 602
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

The new vGIC only supports GICv2 for now. Mykyta sent a series in 2023
adding GICv3 support to it [1]. I rebased it on the current staging,
and with NEW_VGIC and GICv3 it builds and boots dom0 on QEMU.

Mykyta, are you still working on it? If not, would you mind if I pick
it up?

If it makes sense to continue it now, I'd split it into smaller series
and address the v1 comments. Longer term, I'd like to keep working on
the new vGIC until it can replace the current one.

[1] https://lists.xenproject.org/archives/html/xen-devel/2023-11/msg00670.html

Best Regards,
Gabriel

