Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479C3606A329
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 04:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACVQtGPG
Received: from list by lists.xenproject.org with outflank-mailman.1529321.1712223 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcxHc-0007Sg-TU; Mon, 14 Dec 2026 04:03:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529321.1712223; Mon, 14 Dec 2026 04:03:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcxHc-0007SZ-Pz; Mon, 14 Dec 2026 04:03:28 +0000
Received: by outflank-mailman (input) for mailman id 1529321;
 Mon, 14 Dec 2026 04:03:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xcxHb-0007ST-U7
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 04:03:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcxHb-005BF8-3e
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 05:03:27 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f6a75-2eae-0a2a0a5409dd-0a2a4501bd32-16
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:03:27 +0100
Received: from [209.85.167.45] (helo=mail-lf1-f45.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f6a8e-5bcc-0a2a45010019-d155a72dc840-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:03:27 +0100
Received: by mail-lf1-f45.google.com with SMTP id
 2adb3069b0e04-5c3a3e8548fso2081793e87.2
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 20:03:26 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797221006; cv=none;
        d=google.com; s=arc-20260327;
        b=eezVhJu5k5wA0HW6cSL+XkH3v3mn6BSXUdqN7Sfn+Vr6i0jDwrJ2bAgXdbBf+1JzXw
         eBRXPNlnK5NYbD/VcFFTa9P7BYu23wGinzcpinju3TX5ERP9mWAPdfjENIQndx0jELfH
         dCe189jBSHuqfBt+qOK487yyE7c4kXPWqniiXmWx5e011pBpO/upCna2714YXZAOYSH+
         n9JAEOXocL/zX9SFgnvI0TQRhZQVFIixmX42NVv1PMIArBcVby7eiNmViq+e5/19iQYu
         GVqTGycWZFB2LNWa/cRiz80rVaf33J2AIU9f6B91PL/EnttnJqk8bTDxFMRLyLjrGQUg
         95ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rXOH/natG+h2dZh8y1STbQmd5Irznasci/0cO1WgN+Y=;
        fh=P+qXe+gJbAc4x0iIrQdVlLJmubNrviwBSZzs+BoFbGE=;
        b=dCdDqBFGjolf75xAIedpvpyVOsxu1wpr+Ya7N6M0DOfV7CzgZUGne12OSF+PYbVVNe
         VYklMYf9RISskx+IBAt2/1UZ98KadRI7p12NOvlbLVSlIiVhZFuUDgqMv6Mi/KDBIFSA
         35cU+Zr1ipdGKDiEDo/kGjZpOXzI6vI6gHqTVjM8fM2CwtvkeoW53RUcgPoSdBZkcoGo
         IZCTzglLuIPRZtth0ny4QWYtoL1HN9F4sJ1n8G56/Pr67E5c5ljZ0T9e004c3KHOpO1L
         v/hUXEImTo9kKqMtimgltZC3MZ/Ll5o/U9LouyIjAnmWqnQvHmdep7ftdSk9kCY/c2Xn
         xWCA==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221006; x=1797825806; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rXOH/natG+h2dZh8y1STbQmd5Irznasci/0cO1WgN+Y=;
        b=ACVQtGPG5kBccNu2lSJCnMIHq00S110ooSDjCY4RHNk228UpW7dgFcfTVr/Tr4vcQd
         Sc2F3tPBfNrTLGwOY5PLeL3/XU5TAvydEcraY96Zgih8ZydHpddn+AvVpHiug/Cm55jn
         dBGK9sxeVgKid5WKqoVwK6/5sUzbu6KKtq2kKQr+ll69f6jmwZFDubSNAey+IYVxePTn
         fkvoolNhZKo5Uswf875CD/5ZLG66nX4xqsvIRoONbevTCWi7dSUDy9rwcyXg6kfDbYXL
         Rx1GYL4P9+ydncSPr4gtxc8rbkJAw6qwUkbfv3qpJHi89aviYAwNIBn70DBE36/b9tgs
         f44g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221006; x=1797825806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXOH/natG+h2dZh8y1STbQmd5Irznasci/0cO1WgN+Y=;
        b=SUYL/V1gfg0r8v2q6DdcpFiTr7SnYrSHr2utCvslKp72/evr98Y5EG0G5BF1JDPRBA
         j+eY7Kg/LtR3TAM6TMNcAfZcJwKhHS8ywqr0Kl+BFOfpv/we978bjBld/Z4XEeo0lACK
         8rqkkhCyZ3bUq/yr3UrQ/PDbiHflWo39XadiijtR6aRhVezYk7aWXtc8JSJBnPGLF0q3
         mkfpGRIE6+nAhNnkktqksE7jRZwQOagOSkaPEiOfQwd/vYku6SnUeUvQr4MaZOvBs48v
         +ikKJix45yH/gQysfrlFisqyjzL1syGgPaV46oAJfZ198E1bkvNe0l0Lo8f8wY+VYiDL
         6Clg==
X-Gm-Message-State: AB4q+uEoghqtmtfBv/yOE6SnGbVV25UXl9nKlT/db5JtEI/dOEvgZILa
	JNOcxSta6lEe6nV+VAEfhQQm9POJSRHvCKXF0LKyMlBagCxLnlzCNWYjWuDzQz7mBcBTTh8QYH0
	u+HcM3lCPiamoSZp4cvJdlqP9KQKjao4=
X-Gm-Gg: AZFdTZdxioBAxj5FepQl0nmOJrRh9EZ7K8ExMwpjXxhhItJDZiiMDw9nisvjKXh5hGq
	Km0QSKRMk2iRPCAeypDV8oUw3pglNTf15B6qWJX6fkvLWoHa8fvBy8uRZjnrFaqEC18udsBH6at
	GeAKWV/uj338o2P/fJNNVk9YWOhdiY1aTAyym4UQfhhPamQdsnzXnG8NNuVNqKeRmvYOJnA+hxg
	X5E9MCP1tHyARag+KnUuA9xGt1LSdtvU2w2MXL3huXG4mf3U4JRUpEIUeSGZY67JjrcuBBtENEE
	VpIraVrc4f7cRzBwC6XhYiCNLO0k0Fw34E5j24N7jpfGxUTDrTLcFncfdBRaof+c6XPwS6jTdqU
	P5GlAkyHWVeJfQkocdn3OCfB2ZADAzzrKIrbu0Us=
X-Received: by 2002:a05:6512:33cc:b0:5c3:bbf6:48bd with SMTP id
 2adb3069b0e04-5c515f7ac02mr1164121e87.67.1797221006198; Sun, 13 Dec 2026
 20:03:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <6340fb19c3067df38d9d5e82fe60ea8deba27700.1793726692.git.milan_djokic@epam.com>
In-Reply-To: <6340fb19c3067df38d9d5e82fe60ea8deba27700.1793726692.git.milan_djokic@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 06:03:15 +0200
X-Gm-Features: Aa3M54rgR3uk-wbgNmx1yOAY0ii8eSJz7olz4CbUGgpTVBk8UHW12raQIn3v8-Y
Message-ID: <CAGeoDV9HWrFeY4aveYAx616S7cgnVhLnQVCUWWL4j-hHy0r-9Q@mail.gmail.com>
Subject: Re: [PATCH v5 03/22] xen/arm: smmuv3: Alloc io_domain for each device
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul Singh <rahul.singh@arm.com>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, 
	Julien Grall <julien@xen.org>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d62444/1797221007-BCAE05FD-26970C38/0/0
X-purgate-type: clean
X-purgate-size: 1261
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 3, 2026 at 7:30=E2=80=AFPM Milan Djokic <milan_djokic@epam.com>=
 wrote:
>
> From: Rahul Singh <rahul.singh@arm.com>
>
> In current implementation io_domain is allocated once for each xen
> domain as Stage2 translation is common for all devices in same xen
> domain.
>
> Nested stage supports S1 and S2 configuration at the same time. Stage1
> translation will be different for each device as linux kernel will
> allocate page-table for each device.
>
> Alloc io_domain for each device so that each device can have different
> Stage-1 and Stage-2 configuration structure.
>
> The stage-2 configuration is now shared between devices belonging to
> the same domain. Update io_domain initialization to create a new stage-2
> configuration only if a VMID has not already been allocated for the
> target Xen domain. Similarly, update io_domain teardown to free the
> VMID only when no other devices are assigned to the target domain.
> Also optimize the IOTLB flush procedure to invalidate each VMID only
> once.
>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

With Stefano's fixes applied,

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

Best regards,
Mykola

