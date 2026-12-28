Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65828606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 15:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUF0F4Ac
Received: from list by lists.xenproject.org with outflank-mailman.1551769.1723569 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiCWg-0002A1-O9; Mon, 28 Dec 2026 15:20:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551769.1723569; Mon, 28 Dec 2026 15:20:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiCWg-00029t-K4; Mon, 28 Dec 2026 15:20:42 +0000
Received: by outflank-mailman (input) for mailman id 1551769;
 Mon, 28 Dec 2026 15:20:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiCWe-00029n-Uq
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 15:20:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiCWd-007i1T-RW
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 16:20:39 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b327e33-2eae-0a2a0a5409dd-0a2a4508df66-48
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 16:20:39 +0100
Received: from [209.85.221.52] (helo=mail-wr1-f52.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b327e47-f659-0a2a45080019-d155dd34ac04-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 16:20:39 +0100
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so3057705f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 07:20:39 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef8425c812sm53167188f8f.24.2026.12.28.07.20.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 07:20:38 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798471239; x=1799076039; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E8DWM1jqTJfGKQ73dqt/9zAYJ+Addbk40clQ+nME9gc=;
        b=cUF0F4AcgsyGFz20yDjR9VD7jwTPut/awLH/gLvwJqu/QzqXbChXlGB7gm+MFAn65i
         uzDqQf23mJDO0nFzvj5L0tESj3uwe3lUew4RUiW9hMFimIfitW3fv8hYYJNK+romdo1d
         cevyY2kOJhEndHRU4/OmMVZfQpBYwtgAGCV3bdmyy8NroeUCNwCmAiYPKFJZn06MJqcc
         BKwRVK6ZXqISfkhdFjhdQgVOPj9sO0z91FwWYdK2tmwjl1CWc66rYa7VZsjmXGkM633W
         qWRo/caRwFEk1p2eGh0flNXi81e65T5rRw0Zs83hQY9OtwF4LabEs4OPLbS8EShFd1n9
         HG2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471239; x=1799076039;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E8DWM1jqTJfGKQ73dqt/9zAYJ+Addbk40clQ+nME9gc=;
        b=x47UzqQRDnEqEks/sUf9FLFmo/xssvlzLLMMh5zWvkrULofIxbfPUbhk026G6CfyZ8
         N10R5WAtLxpIvF3LKKM9nNjxs7h46u2+AFaLpkWT3/Elnt49JGILbhhQHwk+JpdPjmN+
         Ps5ccJRKCKp8W/vB17jNUMEmqjx8jltA6i8YOiXhIiu5AFJHloBjOZSGS+gZzg+yctPu
         Ppe6gHk5ChRQhj7AK+CGrBx95KFqVgGL0Q/Ub6wv0G+tcl2dxu3HYS6hfj0X5+Dki4eJ
         irnfh6ZBhR0M2QKN8wmhDae/pJWQ06dDAkDOqDR09GVnDdhJg8t+8vVb+OyDQWDpniRV
         xu/w==
X-Forwarded-Encrypted: i=1; AL+hErGDtpROjjYT01TBZDa1/Nr0F1o6mI65w9SBjMeArDwfdx7lSAtSwSGjBSmhE9LwR0sZedb6o7TEfLo=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFk1+GipkQZ/irCIWNl6umm1GZI5Fu5NydZuxjt22z7porfbxeQ
	1H8qmDSME0rb9OR9Tyn58zLmzE71nz8/9Pn/Tov51q+Dps4PCogIdYFd
X-Gm-Gg: AZFdTZdlAs38prL9Rg6XD2qV46LHFVEdMUt+IgzuB8rfYaPx9yRD2B6UQWiETSdrIvf
	3ZVgwINjYpuIhoUgD45t2q0xVFUPuK/KqcXudFPHnbAGFBhv1NLkeoDgSd4AUxa/UO0J42p16JW
	KhmUl7uCLrxyp41mTZ31Z7Kp08yF25Wd9cs221v1u+9SMh608qgeNBUnkBkz2Wm8X73eJC/75ck
	1WGz8E9dEzP+Pwqm6BtW1xxBYGeUKG4ixGcMlKxSLVxzm4lD776Jv8b+LMwpav2lAqFZc62z9DT
	wKKbyEwwUnnnUf36LM/9pvtSvMKUyYcNigkOYNONrJkEKnF7gJgV6n1qSBIjwQkhZqfQ49ItWcT
	56cx/gW89EWWBZbwgh+N6M4ZA+Z60PkbJb6q8GUosHjGtY7xcXM7fVmoIsDKG40wBbHS9sPtudy
	B7PcxGE1UCGz9Hes0Ag8QkJPAv6yay2A3DoME461sWittOjGHlCXIyjH1lDOyIXkLFf1pbECDhe
	Z+WX5t18i96HRTUBf2ICzgsNlc/T5qP0C++eA/WKSCX6QqV5pySrvCVTnGTjh3z82nBYspGsvet
	s6Vw3Gdcb4KsiMFMn/JtctqqCltjTfLs+h58OboFep1+uqyWBuCvd4AQiSUhVaopRluhyWvNRr6
	kyEhegil9/3Axi5SvIsX5wizthl4lRUKz9+1+q8/O3mnSkw==
X-Received: by 2002:a05:6000:2085:b0:4f1:5b83:6e34 with SMTP id ffacd0b85a97d-4f15b83710emr13724527f8f.4.1798471239065;
        Mon, 28 Dec 2026 07:20:39 -0800 (PST)
Message-ID: <16d5aacd-7156-4143-8f65-1dada7fbe299@gmail.com>
Date: Mon, 28 Dec 2026 16:20:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-4.22] update CHANGELOG.md for
 VCPUOP_register_{vcpu_time,runstate}_phys_area
To: Jan Beulich <jbeulich@aol.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <0aa894bc-2411-40e2-ab5b-0858e2bc79ff.ref@aol.com>
 <0aa894bc-2411-40e2-ab5b-0858e2bc79ff@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <0aa894bc-2411-40e2-ab5b-0858e2bc79ff@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1798471239-D674387B-78561D65/0/0
X-purgate-type: clean
X-purgate-size: 1382
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 1:37 PM, Jan Beulich wrote:
> Record the behavioral change from XSA-552 here as well.
> 
> Take the opportunity and also update the original release's URL.
> 
> Amends: a00279bc19a8 ("xen: restrict registration of guest physical areas to the current vCPU")
> Signed-off-by: Jan Beulich <jan@xenproject.org>
> ---
> I have respective patches also queued for 4.21 and 4.20; I won't
> post them separately unless explicitly asked to.

No need to post them separately, from my point of view.

> 
> --- a/CHANGELOG.md
> +++ b/CHANGELOG.md
> @@ -4,7 +4,13 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
>   
>   The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
>   
> -## [4.22.0](https://xenbits.xenproject.org/gitweb/?p=xen.git;a=shortlog;h=staging) - 2026-07-30
> +## [4.22.2](https://xenbits.xenproject.org/gitweb/?p=xen.git;a=shortlog;h=RELEASE-4.22.2)
> +
> +### Changed
> + - VCPUOP_register_{vcpu_time,runstate}_phys_area is no longer allowed against
> +   remote vCPUs.
> +
> +## [4.22.0](https://xenbits.xenproject.org/gitweb/?p=xen.git;a=shortlog;h=RELEASE-4.22.0) - 2026-07-30
>   
>   ### Changed
>    - Users of XEN_DOMCTL_createdomain/xc_domain_create() must now pass DOMID_ANY

LGTM:

Acked-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

~ Oleksii

