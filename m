Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B2B606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1JJuxoI
Received: from list by lists.xenproject.org with outflank-mailman.1545091.1720224 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfzBH-0007Dg-Fz; Tue, 22 Dec 2026 12:41:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545091.1720224; Tue, 22 Dec 2026 12:41:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfzBH-0007DZ-BF; Tue, 22 Dec 2026 12:41:27 +0000
Received: by outflank-mailman (input) for mailman id 1545091;
 Tue, 22 Dec 2026 12:41:25 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xfzBF-0007DJ-PM
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:41:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfzBF-002u2m-6J
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:41:25 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2a6ff2-bab6-0a2a0a5309dd-0a2a450cb84c-6
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:41:25 +0100
Received: from [209.85.128.45] (helo=mail-wm1-f45.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2a6ff4-f479-0a2a450c0019-d155802dec70-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:41:25 +0100
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso6917395e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 04:41:25 -0800 (PST)
Received: from localhost ([139.47.60.222]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc8598d1fsm70049005e9.4.2026.12.22.04.41.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 04:41:24 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="In-Reply-To:References:To:From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943284; x=1798548084; darn=lists.xenproject.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RXvLyayiGRcZG88f3JAKaY5G4r1dy2YQZ5Omy2Ep17o=;
        b=m1JJuxoIKRF7kcjUL3HsZ4Q50UeYvf2OLSAUCDdg8nuZ64memRcXbQi801HOhp2SoU
         HwZ0oGt0Q9ti7LAhd/aAGCXx66VzBl09nTKShUQtIH5FYMi14ViiXME9Jd0Ki+mt0CcF
         Znecw/GJv0pE7vAFWsxkMV8tO40OSgWdBmD0KOYuMdrlFcLMt38pwaVOVoYHNXVbPi8J
         H4XuO36QuiiO/MJAzUqXcXwQgaqpWxzGa/Zr++ye+cDl/XtUyJVKEqifyuhmj907Fafp
         RO+QWUg/xPIY+807yda1YvDg0DCZMdb6pZKDeYB2bRRmorWHbULxqnEyD1lCr6vpagMv
         ttJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943284; x=1798548084;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RXvLyayiGRcZG88f3JAKaY5G4r1dy2YQZ5Omy2Ep17o=;
        b=xTVc0MdxpzjF+XtvkNh38qLuAHllcGbAm90nzTqD6+QLMY19lS5RCAsLHg9NGWfvrb
         IdQpJnWroThF+XXkPfYoXVRzJ/2UHbJdmTU6+AUb6euv6sF5DoWb0Z+lGbRFqZBqMniW
         wUjqkBm0Y/QpvTDq9PgGJ0wR6wz/tEbat/XQyUKDBIZ8CaIoR57RFa7SE0oqQLCGGO61
         bqq5wpNTjTNnduZCQTAa57y/gBLaP86D60lAKvXB/RgUVdzh0wodffnAx7L5+XnjYKto
         AeAk/aK8Td7CDMbqCF6By8aoZUZ2EHBtFMB2gtZiT3EwlqZ/jFhvJxmuhDt7M91po2DA
         KGFQ==
X-Forwarded-Encrypted: i=1; AL+hErHNspxtfkdcBzjROqrR10Ke+oARBGORgysYFCbZrEkUggAypwPngV2yj6S2LF5DCxrQf6INORMRxO0=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGjPIK64c2njlfS5noEkooWALXdvdgMi9q+Mh0R3JwVtDlY9dT3
	lxwsyLjHyEMBlY/T/zfFilZIfriXoYExvtIBRCaw+gZxk8P6g3m5ifMh
X-Gm-Gg: AZFdTZd3SrHeD4Qf2SwA75znB3+aJJv0gogxybtbC6oHbmgUt1sSsttXTMMFPG3mRg4
	Ddyg9ttCpLp87CTTFheIZabKg9AS/N98WIFzmhHO17KxlrpyX2L2WXqKodl3rvBFEEfo35/OVny
	d9BlJgKwOZMd4vqJg5j9vzCvDcbnBoQuRnIu8GLkx+TL+6vL/FRNlJ6adG5vt4XT6fIb2oTmf+d
	ydohx3Iz4uIDWuf688vUt32XjPyFcaayG/t3G/B6YftDdWBuGZouS0vP2ilaNPvC6FqKvP9xte/
	3ce4crPjpU4jCJZrOXJrkHlGfPdmxzMFYNVB8yFUsLR8whT91N2NPZBTT4aswLxZ8Pxf9TidrqW
	9Pq8se5JYZE6EL68TVprOHIbC9d73NxsSe302lQlsMxN6PcYmFGBMFik7k2oqTZ48+6KWvrLxAD
	b3M0Icn2iE3Ww/VwbYazJV77ataB6Cxer8Otradeim42k7bLGUb/sjqgoEBRD18fHXWTn/ccNH0
	DcgwoO4LKX6MYYwIJKpWq2dUOFgSqrQC1c3171ntrOx8eefT3K4Q4SINbw7+gZXCYfNE7Zff6l0
	4PftJfIEdnddW1wgw4p9OgOZYroiIeXuReUhWmoXjT7nyB39vQ==
X-Received: by 2002:a05:600c:a46:b0:4bd:d23e:5ada with SMTP id 5b1f17b1804b1-4bdd2aab0c8mr28790915e9.22.1797943284528;
        Tue, 22 Dec 2026 04:41:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 13:41:23 +0100
Message-Id: <DNR9P9R12O6N.22UP9QMHR0DJS@gmail.com>
Cc: "Stefano Stabellini" <sstabellini@kernel.org>, "Julien Grall"
 <julien@xen.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>, "Michal
 Orzel" <michal.orzel@amd.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>, "Anas Nadukandiyil"
 <Anas.Nadukandiyil@electrifex.com>
Subject: Re: [PATCH] xen/arm: resume relinquish_memory() where it stopped
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
To: "Saajid Basheer" <Saajid.Basheer@electrifex.com>,
 =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
X-Mailer: aerc 0.22.1
References: <MA0PR01MB842091ED0ED2A719D2503F47FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM> <DNR8YPYBHRKJ.2HBC9X78UWZX9@gmail.com> <MA0PR01MB842049D30EF1081B1C74B1D6FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To: <MA0PR01MB842049D30EF1081B1C74B1D6FE58A@MA0PR01MB8420.INDPRD01.PROD.OUTLOOK.COM>
X-purgate-ID: tlsNG-d25034/1797943285-5093EA5B-7023AC63/0/0
X-purgate-type: clean
X-purgate-size: 617
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Saajid,

On Tue Dec 22, 2026 at 1:22 PM CET, Saajid Basheer wrote:
> Hello Gabriel,
>
> Should I send it as another email and change the subject to [PATCH V2]?
[...]

Yes, whenever you send a new version of a patch, please send it as a
new thread. If you use git format-patch -v2 and git send-email, the
subject is set for you and the patch goes out as plain text. A short
changelog below the --- line, describing what changed since v1, is
also appreciated.

It would also help if you could reply to the list in plain text, as
HTML mails are hard to read in the archives.

Best regards,
Gabriel

