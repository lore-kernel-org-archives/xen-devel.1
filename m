Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AB8606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHA1i8en
Received: from list by lists.xenproject.org with outflank-mailman.1512070.1704374 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4Rh-0008E8-BB; Thu, 03 Dec 2026 10:53:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512070.1704374; Thu, 03 Dec 2026 10:53:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ4Rh-0008E1-8M; Thu, 03 Dec 2026 10:53:49 +0000
Received: by outflank-mailman (input) for mailman id 1512070;
 Thu, 03 Dec 2026 10:53:48 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xZ4Rg-0008Dn-CW
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 10:53:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ4Rf-00BkMH-PA
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 11:53:47 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b114a1a-2eae-0a2a0a5409dd-0a2a45089314-34
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:53:47 +0100
Received: from [209.85.218.52] (helo=mail-ej1-f52.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b114a3b-f659-0a2a45080019-d155da34a579-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 11:53:47 +0100
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c50933bdf4bso166919066b.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 02:53:47 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796295227; cv=none;
        d=google.com; s=arc-20260327;
        b=sqgAUhtRkJ2kQUOYWdfLxwdCgZniRNd/WM46F0cM9jxGmMotcUtB7HsHf6gen8kyt1
         f/mZvIeslUs1et6ROP04gvcPvmIMzLubqbRf5oWhs0Rr4bmbIOl3OeaLYzzc2r9hPCo1
         q29F28p/USrucNZZm11djyNEl4sIen+xYIkq/EE2HIUkFilJW5JOYghHaApWpfky/OlM
         fpqWvuFpACJ8n/UFnMI3xs+W211buxU2a8leW5B8+G8bzO5/1CkbYyOvHOtaiynwMuRX
         98d29rb0+w9p+ztMMDGN/8B7H0ILQxc834PwyH3Fe9NSA5bLi/C0qf80UqEOUCTbTkoG
         XrXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=p8IYqYO/lZfQE+5J7ox72nVQPW88Gx4N4hrDeAkyAPQ=;
        fh=5jxDvpRZnmsDnjHRA82Q18B1XlzP4IgIqbhOeOTWgQM=;
        b=FHzhdiTUm+9ttqhBzsbobLfDs1pOs3KcvBCnEaQ1H542GldnyjhjG6EyE286/mI7fl
         tZWCM9Qo/KAbRzMi8BV1AB0ad0FNC2RKKnuqZcG5LCaBPngyVZLmgFmyUIaAXMXBYD/I
         a72D9T8UQUkrdSCwdBXw+b8d4my1cB6MRov1t293npNlz4tC4mpEZqLey/kCpvLrjnQ/
         Xk9ucL6vpBRVhy58RY+Hdl3GB0aQfsc/e0jFxCuP9w8R9qIHnt2YQbk1nVYAQMQ5mX6R
         Xu+55GOW1jp31bvrzeFSvC8/V8xF7FeFtw9RSOwZDedyuVsc2i1BHIxurg0plv/dDpxd
         aLXA==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295227; x=1796900027; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8IYqYO/lZfQE+5J7ox72nVQPW88Gx4N4hrDeAkyAPQ=;
        b=KHA1i8enLUUebUJmyW/Y3YfoOQHqOt4ixIy1mZ6exXijXVPSGjDuu+66TGpNFC5+q0
         irCrez79FjYDThmvFfBqvWXUEW49XNgVrndNSVTVLyxI0hEvKrVFXmQNagySl7tcCjVr
         dsJGL4qjeNH6fXOI478TKEsNjxlGBnOnpFdqRFPbjDkTdD8R0HnVxvLTsi2FD3kwlwr6
         75PdRPQdEFVfMVyIMR7zeffGKABcYHIZpKo4gVYXEK9h5n6TA0PtdtYlfo62ByGiX60u
         39kuY2lYRSw49NYafaSzauct+bizuCNoeySANo5vU375v0XKTo/mcZFlArACYNrK1Dsj
         9leg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295227; x=1796900027;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p8IYqYO/lZfQE+5J7ox72nVQPW88Gx4N4hrDeAkyAPQ=;
        b=IzqCZefeQEiF0I5/lhjN/omiRBoXWMQz+wfAJ3HJqCL/bPfpsK/RhPFamuIWr4/R+m
         GCZ44w07uYXjsRtYcIvQfG+EEfXmK8MuTUSL93Fo4d15vXsZ/UoKvrtQKDH5hx2FPQSL
         B90wHOz0/r5dEz+9zrOnj0TfXTaJYqcBnn24oWXALzoSgAOKt450chQgJwGehQpc3qBR
         KoATY+xm0nBkG9itG6HH+7rVf++Islex+cRKvmTKbUPDVSPb1qTHcYyHgVMToePgkC4V
         FxwwlcPpcO5k5Yc4ALClwYmChbGjWm+2LpbWdNWrWc03YAbknhxumby3Oja8s9P3Bx4x
         DLTw==
X-Forwarded-Encrypted: i=1; AL+hErGAnvMDkqso10/H/6SsGXSP+iUqLFjARDAF9MZEfa4CLWy7tF1EFGtdvjpbBjtcF3lvBhORsDXF2CQ=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+0wi/MhoZ0rJlUT4MIbZgnBUtfd9Gk+ir610ca5jdbViEg4SQK
	bpjwDXXWzDbsg3LYb/jPMGZHSWqxKQj7PcrHZnFm7hLOe1PKUdsmlN1Pxn5+/nousvpoqSfdzgX
	kwScVDgyeHe4RDIBnRN1RPUiiWqNunJg=
X-Gm-Gg: AZFdTZdHcp3+RAl2E6hU7O1PJkIA8Lhwo54GDQTQJJ1ITkolvwKaGX+GoVlm4mAuqQU
	1yAaNGXA9WwMV0MYiFqcYcgdJzqS+YAiJq7jpqoH+mhCxqvk2Cq3SUyYZHWLM6UyLu9DnBzsBnR
	4KbkNdtW5QhyOy5CdCU0jiekdXrzvaMfSoMlQeH3SfmjP7j1athEzLe+turPFw+tWoiaCPp1cF4
	8TzHRKlnYAag87N08shpqehE5oPlKoXO/ftNvk+WCJLxg69m9hkpPmyxEc47zcZSp0JAypQCF6+
	DBqj+V9x+ZCdOrLKhiivx7p5HHVG2ESFZw5usClKzofQgLKjeERmw3cjFUMRctRXAE4TVedsKYM
	AyzYP/GqKJk15tmxVTxR9tSqYOaejaNSN74si
X-Received: by 2002:a17:907:d8b:b0:c46:78af:6150 with SMTP id
 a640c23a62f3a-c5248f5868emr130141466b.2.1796295227087; Thu, 03 Dec 2026
 02:53:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127222049.128481-1-balaandeguefrancoislionnel@gmail.com> <20261203043613.238744-1-stephen.cheng@citrix.com>
In-Reply-To: <20261203043613.238744-1-stephen.cheng@citrix.com>
From: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?= <balaandeguefrancoislionnel@gmail.com>
Date: Thu, 3 Dec 2026 11:53:36 +0100
X-Gm-Features: Aa3M54oz9811LW0cHTZM9ROWe7DzM4oQWxFg-k89EGFVewmsWDBIL49wwwFWmMo
Message-ID: <CABqoPO4rgbLpfdEXsXBHMTOWh_noeSqRq5tQibW_gGi-UKAPHA@mail.gmail.com>
Subject: Re: [PATCH] tools/xenconsoled: fix detection of sscanf() failure in xs_gather()
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: anthony.perard@vates.tech, xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-c1860d/1796295227-CE54487B-14939AEF/0/0
X-purgate-type: clean
X-purgate-size: 303
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 05:36, Stephen Cheng wrote:
> Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>

Thanks for the review, Stephen.

Agreed, this can't happen with nodes written by libxl, as the guest
only has read access. The patch is only about not using a value that
was never parsed.

Bala

