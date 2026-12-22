Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AD8606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tOdShDFs
Received: from list by lists.xenproject.org with outflank-mailman.1544887.1720015 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfw51-0002lS-JJ; Tue, 22 Dec 2026 09:22:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544887.1720015; Tue, 22 Dec 2026 09:22:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfw51-0002lL-GV; Tue, 22 Dec 2026 09:22:47 +0000
Received: by outflank-mailman (input) for mailman id 1544887;
 Tue, 22 Dec 2026 09:22:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xfw50-0002lF-F3
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:22:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfw4z-00C4gd-Az
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 10:22:45 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a4146-2eae-0a2a0a5409dd-0a2a4508e294-40
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 10:22:45 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a4165-f659-0a2a45080019-d1558035e442-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 10:22:45 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so4166535e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 01:22:45 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcebd9c2csm36350905e9.2.2026.12.22.01.22.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 01:22:44 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797931365; x=1798536165; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8mbYVNS+UD9n6qD5XJ9U+KI6Bc88zFAQfT3s/xnQNo=;
        b=tOdShDFs1Rf6CpP4zt83RGvPJw76vTnf4P3gplybuLEawA8sWPEMe7WxCOZM0vsvCE
         RuyiqUCVOuSgaS3KFl9Ls579TROju4qg9b0z8Re+NPsvLpm3+GDt8abT34UWXLjvv1fs
         d1Jqv2jJrMzqJBjykfc+69g+7Vs7HccE6OtxqgRLJwnfLmQQxBCqMsVFVSE85saBNH3F
         DFLQK6ZQSHYeaQApc4xjZPwr47MaTocexU7Aw9xz0pnV+Kb0nM1TFscn2cJlR1L96lR5
         6MUXjwmKCBgAh1zxWcZMRwDweZPRiwShPY90fpV+Mde2LS7SFbsyF5XHrMkGpNsyuUYl
         5W2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931365; x=1798536165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8mbYVNS+UD9n6qD5XJ9U+KI6Bc88zFAQfT3s/xnQNo=;
        b=2xye93M7apqSNTxovNyBj0wECdhhkOesWUAq68X69UUW8BJeUhoIzvau4zlzNgkCRe
         GEJsiRqFXPyJ89PJJ61K1erGFXHXnLwr+V+M8eDU8EowPr/nPItdpgd7F0S4DKbkt0rv
         eXG4rerDUipO7eBp3KJpGtyFB8YsXkWEllYQylV2ttVS6VmzcMWr6+oXuQpcQTdM8sNb
         wv6i0bQp/H8lWD7oU2MMcVdDu6Lya33HvGqpSL3CVqdRxiedBGAl3Bu8txf3h/QdJpJY
         wwseVg68lNIzeY1h3ZquMajI8a/aIwfeGGs48Hr8Kj8BXneMX1O79IKCGPE3BAAPUzbt
         nYzw==
X-Forwarded-Encrypted: i=1; AL+hErHfJn9VYeUb48NkKVc6dcx/FvMhsKEQ/XQKEWZIR9VLKwTwCGWKF2pAXDERc6G7T6TScfsJdo/RRAI=@lists.xenproject.org
X-Gm-Message-State: AB4q+uE9KsqQScX2Bo0eK8+iWpuY2h6DXBP7Ca+uF11z1Cjgc+q+nKVU
	naxAPF+XsGE8k+ftCWScAZe0SrjWAifrjT6aR6GhLZF+E/YGUdk538OA
X-Gm-Gg: AZFdTZeKN2gwZKvAz5H+vjONguATtSmfY1vNWs/VN3lQv0lvdl6Jb7grQb9P1ZWE5hl
	bDGgC4j+bnYuAkRI87WHnDHwChy9PwtGyApqw9SHO3ZM7/o7ShAaq4nc6FdjvqdKG9VZ0x+gFcC
	lWJAbym0WV0eondakEY+ipN6sTKl/XgPfFkCSSHGjXiV1OYaMH+pHeA0cfFoa4141dz1l2jLF9t
	lP9LzQmhATXoNHj5hR7fYqm39ZBsplUehY003fBgml1nPXvn57vVCRfAZ+gbPvRqo07/IrKxHk5
	Pgv7fM/qOidQfm13/rqO7gBSVYAqGbA919Px+ou6CCTg7Sc3xoJfKhuRP7jfbOqptz4em2jE5eh
	YI7nlpOvrYkK/X9U5DRuNJbFzraCvm2EuvGC5cMyqVW1xYnv+oloPuK+V3BKDWeCpgCjnhCeU2R
	h7K6ZIbEOXjzxCzcaQqA8TBZ9QspRycI3tkoOYTITGreSSfrogjsj1+imbb9OaZYJRtKWqyFa0T
	bRnIFZ7DuNULkuksIagH5lZ+Y4bbGVChlPENCeTRE4HJKvAi/FkwEMQy/ujliNaMajMAcPBCSia
	ycgp5HU9zBinMWznIDlT3NNTDyRZPFm5mxXDBu9RQCRjJ2M/Iqepzhv2hndvJpwQRhEuneR+ZCg
	vXLIfflx0KXtl0YRcEGiKN/c=
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr20821945e9.14.1797931364502;
        Tue, 22 Dec 2026 01:22:44 -0800 (PST)
Message-ID: <476de782-8027-4397-bf64-91a646dead5f@gmail.com>
Date: Tue, 22 Dec 2026 10:22:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: use the SBI SRST extension to power off in
 machine_halt()
To: Anandu Padinhare <Anandu.Padinhare@electrifex.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "Orzel, Michal" <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <MA0PR01MB9217C5C2D22325A14A11B077FD592@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <MA0PR01MB9217C5C2D22325A14A11B077FD592@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1797931365-DFED287B-769FDC0B/0/0
X-purgate-type: clean
X-purgate-size: 1996
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 10:57 AM, Anandu Padinhare wrote:
> machine_halt() only uses the legacy SBI v0.1 SHUTDOWN call, which the
> SBI specification deprecates in favour of the System Reset (SRST)
> extension. Commit 5cf9c567c40d ("xen/riscv: use the SBI SRST extension
> to reboot in machine_restart()") already moved machine_restart() to
> SRST.
> 
> Request the shutdown through SRST first, and keep the legacy call as a
> fallback for when SRST isn't available or the call returns. Firmware
> that implements SRST but not the legacy extension (e.g. RustSBI) now
> powers off instead of hanging. If the SRST shutdown fails, an error is
> printed before the fallback. Without SRST, only the legacy call is
> made, as before. This also applies when machine_restart() falls back
> to machine_halt() after a failed reboot.
> 
> As Arm and x86 do, call console_start_sync() before the SBI calls, so
> that pending console output is flushed. panic() and machine_restart()
> already do this before calling machine_halt(), but start_xen() doesn't.
> 
> Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
> ---
> Tested in QEMU (virt, OpenSBI v1.8, debug and release builds), also
> with OpenSBI built without the legacy extension. With SRST, halt powers
> off through SRST and the legacy call isn't reached. Without the legacy
> extension, the old code hangs and this powers off. When the SRST
> shutdown isn't supported, the error is printed and the legacy call is
> still made. Without SRST, behaviour is unchanged. Not tested on
> hardware.
> 
> I left the TODO in machine_halt() as is. It is now only reached when
> neither SBI call powered the system off. Should it stay, or be dropped?

I think it is still be presented as thereotically it still could be a 
case that sbi_shutdown() isn't implemented (even it is low chance case).

Changes itself looks good to me:
  Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Thanks.

~ Oleksii

