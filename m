Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB23606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LCCukK4c
Received: from list by lists.xenproject.org with outflank-mailman.1536549.1716600 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6j0-00030H-Th; Thu, 17 Dec 2026 08:20:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536549.1716600; Thu, 17 Dec 2026 08:20:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6j0-00030A-R3; Thu, 17 Dec 2026 08:20:30 +0000
Received: by outflank-mailman (input) for mailman id 1536549;
 Thu, 17 Dec 2026 08:20:30 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xe6j0-000303-GF
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:20:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6iz-003zTb-P5
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:20:29 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b239b4d-8faa-0a2a0a5109dd-0a2a450ad250-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:20:29 +0100
Received: from [209.85.208.41] (helo=mail-ed1-f41.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b239b4d-f2d2-0a2a450a0019-d155d029c834-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:20:29 +0100
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6b894a5ce3dso557797a12.2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 00:20:29 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cafbe7825bsm536708a12.26.2026.12.17.00.20.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 00:20:28 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797495629; x=1798100429; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H66tBIw67LvidbArDpphRSLMgZoFsUE/XfiU5Yxk+cU=;
        b=LCCukK4cuujL5+OxIbdvpJ64TpGlktPEbub8JCnnJN97sO8ZwxWoyvTTyDDnynZw+U
         a26dqtpf0F5L/knqUThpm+bdcytsQkVt7qYtytCPDqy8eXsphbYXWIsERJm0zyoAFuMG
         arHL18AS+DYVtJBzb84dsTWSyh771uOGQic/sZTTvD7SgE6vesueCj/1U48fZLJjs/Z0
         y7bGIolHGGwfdbYWdHlNJLQAMCHVGshbV/b61NWjhGTz/6Zbps8Eg8XfjIn7s3bSgYOu
         Td6jHNRONZ87aHg64t2eir0iIQvZcYWufqYJ74QkOXPLtcmIXXjLsozW8ElSvXioHewJ
         FyDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495629; x=1798100429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H66tBIw67LvidbArDpphRSLMgZoFsUE/XfiU5Yxk+cU=;
        b=st3iwl1yxsWAqdtYlwYwiV0aN2tSII5UHsHqy9UD/LIM4CxeLEvXLWVbzG/jKFOPxh
         Z8B5pqT5zvl1DerFzvccgBBxqlU7kSsZDaPmQRxZbagUH/bG1A1HYAV+Zt6Y0/xgX5Jd
         qaI+wcd0OeXp9v/jeuDYxaWSZ9MQVR9vL7nIcoFYrf4+EaDZ/RVHKbWEGUSHtu/uSdCA
         q3kz050fBXxywao4N0bKYBCfMfMG6endlMzZ/S4aNhyegbJj75Wf9ktTH84AAV/d1R0c
         jTrDpdPC3n5KGVAzubB2PxkfyfxxI5fvPoI6w394Xf744P3xc9h/6/b0c3gjQENZUOCq
         7mbw==
X-Forwarded-Encrypted: i=1; AL+hErFdqvNXDDrp50HYKW2g94BkKqNIXqOD609zGERGBlu6NrQjyvqj60gADdgldeoOH/Rk9u5gc1Y43hg=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFmdpyxKMJ+O57aIHrrzCXbMndalSRGO2+dUdPzKrABFW25IXvI
	pRBGBTcVq98SL0ER8xJedtWS5k7ktQy2lxQCh3dlPgsbrBOw0hhko9Ed
X-Gm-Gg: AZFdTZcOcnwh4D6F8nfXzAsBomhd95qQLENAOXwNCW64BOZ4kD6TPuUG9C6FJSYu8Lm
	ChSx0TuR7jBKVpJCd0nXUwsgUTHcId2RBsXd9On+FYCgVWltD06VAA9r1aMJdsVN7GuRKtRlUwG
	fBBEZOP0rX9wtutp82lAz8+XjxmA/z45UjqfOsBSOALIqRqNy2Mr0K3/J+M9rPdCq8GtjD2m2Ar
	k9tG+asc1nL/n/ktF17W1Q7yIktpw9Qc1H5mMqe7sqKsT7U+Mm9EgE+0IKOxup7qGXS6VuHQ0Gn
	z74pM5+QEuXyxayJV4ZKmqSFvllzAd+QjA5EQ9UpQPpeFtCVhEfiWSSFbse19uwCLmkTj/pbr9y
	w+/tO+udP39tVr09igq4PWQDsQFX8dBQ8NC0FEk+vnw8RXO7bGo8NxDuXPiwRL5SNyvT+AeocPj
	vXKmro3XS9SckkEcYe+dzf+CvZ43n90sw7V4+xtixBm9+/nIMgk7VGLlkeRdKlMTwFUZ/uJPVK6
	u+5p3B7G8MqlJ0c+Ne342pWyHYQtGFhmXi3J2LSmG/3VEkriN/0cCs3CNDTa3lz5bFDO95dXo5w
	utSuYPS/WObR6EPqNMSgNCCISKtvj78GtUE8eaxlHoRYW1Tdt4Qb5ENcggeks0kXwd0zMetcPho
	s1UYfGH9hE4wQiQqWYGHK7uDkmc+W6WZd2HACbqVrIl9Y
X-Received: by 2002:a05:6402:1d4c:b0:6bc:d91e:19fc with SMTP id 4fb4d7f45d1cf-6cb344da5c3mr621743a12.7.1797495628906;
        Thu, 17 Dec 2026 00:20:28 -0800 (PST)
Message-ID: <04c78669-50fa-41aa-9a8a-f6cd75ea1892@gmail.com>
Date: Thu, 17 Dec 2026 09:20:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/link: Move HYPFS_PARAM into .data.read_mostly
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Timothy Pearson <tpearson@raptorengineering.com>,
 Ross Lagerwall <ross.lagerwall@citrix.com>
References: <20261216185519.1828868-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261216185519.1828868-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1797495629-520C1CFC-D969FA12/0/0
X-purgate-type: clean
X-purgate-size: 465
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 7:55 PM, Andrew Cooper wrote:
> When introduced, HYPFS_PARAM was inserted direct into .data.read_mostly on
> x86, but into .data on ARM.  ARM was then copied for RISC-V and PPC.
> 
> For ARM, RISC-V and PPC, move it back to live with the other read_mostly data.
> 
> No functional change.
> 
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
> ---
LGTM:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

~ Oleksii

