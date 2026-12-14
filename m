Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C4C606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEEJh+dg
Received: from list by lists.xenproject.org with outflank-mailman.1530337.1712993 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Nr-0003Hy-3W; Mon, 14 Dec 2026 16:58:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530337.1712993; Mon, 14 Dec 2026 16:58:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Nr-0003Hr-0t; Mon, 14 Dec 2026 16:58:43 +0000
Received: by outflank-mailman (input) for mailman id 1530337;
 Mon, 14 Dec 2026 16:58:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xd9Np-0003Hl-M6
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:58:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9Np-000X0L-1f
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:58:41 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b20202a-e002-0a2a0a5209dd-0a2a4505a0e2-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:58:41 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b202040-4cb1-0a2a45050019-d155802eac7f-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:58:40 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so9444255e9.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:58:40 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a152790sm11559542f8f.5.2026.12.14.08.58.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 08:58:40 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267520; x=1797872320; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nMB3BXtE7CO9cyclvVgnb2vwq0xHal1F4n+brjk9svE=;
        b=SEEJh+dgYlJwixbvalPYofYtP9MPd5FZ4upLQiRiudZ9FCHFa5+BVblEhmdrfclBOd
         4InGU0RliIpPKKB96IxWfthCK30ioSD8JA2L0PNyF2/XL1dKYvzuoewSGlkWh0xWFqlM
         e7Cw2He7DlcluePXPeZlloyJa/Keyoait26aGG/eM3GcvFzrJKlvZAx5piPlK2b35qA9
         OqSHOIKGTJilrVa6NJ9ai3ZEB/3ih2atxDwCv7MrkQKk4w3iiMTmcUc1w4V2yKRzOcPz
         GCq1fOzWDQ2O3kuSv8BCGyk3Z8xIi3g2jd3jvtsCaPA9yCSfdVEu35eAJsRsjSOsbK5/
         T6PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267520; x=1797872320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMB3BXtE7CO9cyclvVgnb2vwq0xHal1F4n+brjk9svE=;
        b=D6jPxgCjOJo3AUKKydKXjjeyNs/JSpCSTvxnZoxPpom3JPblzwizWY23+E/I0NXHsv
         3Lp6CZBzfMBTubXRg2LEL2KSoKTk41SRcbq3Sg69SgOVmsohEDMoFo+z4tVc4+yNcaol
         u4laPh+Z6sKCbaDEJC8Nt2rMzdsQWhUzuEtuaTUnVODBhIU8TMHZma31HvBMyypWJBuA
         Qbow4jeh9YnUFNpEiHLy9lYnGeFYbHK4hywCyuAR+LHxtht7BfuqXVD+NZm0Afzcj52I
         F/C6M9d3WeTJ+X4QsF91ZFufpfUNcHXHqwtJeqL3kIYc448WZ5SbZ+aBg8lAwdo3CPST
         l1yg==
X-Forwarded-Encrypted: i=1; AL+hErHClHJrBtRGiEPWKxRG8vv26TynLwrPB57hUlHJAwOdqV1AT5zOi/srxYLH4K+czVxX0dSwG9jCFos=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/dMT9kAmDlHWDdtPX1Wyn/zKxd2rJS8ewIfBmF5c8i4PZg97mT
	FKlqHxPx5LisTtjxarD1kbGNbIWOHLy4fWXWq7k02wTKgSWxL8SwmwLg
X-Gm-Gg: AZFdTZd0OjwG3zzDZc1AT9UfmP+SnO+4fVLM8AiDvJ1qc2juzUFfrDtSWvCq3EC652i
	UmslU3pl22OiScnXuvdvThdYbfpg8N9+hT91P5ctqfnZE7ceQqXQQFBdAt2i9AZu7VLY6+ba2gR
	dvO6nSlU4AkGvaaNGiZvKnwwrUdAXIL1M0yHrAdhUMH91yldxCiRmrI30XtqTOPmv3A2VNEBU5v
	gugT81u+wf3B+NzpYdVzzns2ZQC+UutnmtHK1OOjKkwpmUKbPQ+fNhV4AJJB/L2z7VaOZLy5JKL
	OI4Twqryu6OaDhViY1f3u9ayJa/7Oo5ZOtbvmynCkmvUNQT/AGhkyXAJQxUBZmQfPfL7x8MQxFD
	U5MiFZ2IfkzuHO2xVX3QhKj6c8qPKuaOzi6ps6OL8lHf3GKQVgPZGPNz3f7M7116HvWeW4LQ1DE
	6WRh6ZIuGPQA4zhlCc6ECcGD9WVOqyTm+XSsPDeXy1SyKs3DECeqeDCMOLQ9g5lsqDDw/rc1MGZ
	IUysjXziMKRjWx8hsSZ5+s4nxodbELCanBJPNZlIE33qPUJCx+KkdJdLkPjXzPE3977TpaDYbth
	05IMCAbh404I9n6/J8u+PWPfyFhFROM6q9TBeU190TaG3tTXozEToIrzKXVra/75bKTDTopOfeH
	q/nN2paZwqtoTrHXTk8m4yQ0=
X-Received: by 2002:a05:600c:64c7:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bd828c258fmr68075495e9.22.1797267520363;
        Mon, 14 Dec 2026 08:58:40 -0800 (PST)
Message-ID: <6222f26a-fb1d-4209-9029-7187ae6bbf09@gmail.com>
Date: Mon, 14 Dec 2026 17:58:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] RISCV/extable: Correct swap_ex() section
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>
References: <20261214164709.1487135-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261214164709.1487135-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1797267521-247132A1-F8B7A874/0/0
X-purgate-type: clean
X-purgate-size: 490
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 5:47 PM, Andrew Cooper wrote:
> swap_ex()'s single user, sort_exception_table(), is init_or_livepatch.
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
> ---
> CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Generally, looks good to me so:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

The one small question: don't we need here Amends: or Fixes: 
a651dabf873d ("xen/riscv: add exception table support") ?

Thanks.

~ Oleksii

