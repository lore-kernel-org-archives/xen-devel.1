Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0945D606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:35 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1509773.1702386 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYh8P-0005zt-1W; Wed, 02 Dec 2026 10:00:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509773.1702386; Wed, 02 Dec 2026 10:00:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYh8O-0005zm-UI; Wed, 02 Dec 2026 10:00:20 +0000
Received: by outflank-mailman (input) for mailman id 1509773;
 Wed, 02 Dec 2026 10:00:19 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien.grall.oss@gmail.com>) id 1xYh8N-0005zg-T1
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 10:00:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYh8L-0086kZ-SR
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:00:17 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <julien.grall.oss@gmail.com>)
 id 6b0fec2e-2eae-0a2a0a5409dd-0a2a4504d206-12
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:00:17 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <julien.grall.oss@gmail.com>)
 id 6b0fec31-b57f-0a2a45040019-d155dd2aa831-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 11:00:17 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so7708777f8f.0
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 02:00:17 -0800 (PST)
Received: from ?IPV6:2a02:8012:3a1:0:992f:cc37:b753:e118?
 ([2a02:8012:3a1:0:992f:cc37:b753:e118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b8b7888sm76364230f8f.42.2026.12.02.02.00.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 02:00:16 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205617; x=1796810417;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xde4+RxxAZRZ07ngaGn8SonIkBKg3l2OfRyevp3UaWg=;
        b=x45cfmQPr/Vi10XLnn90M8SD81kz7IQhd65//dbs7qiuyXztcou0MAUehaE6lsnlZB
         59DHnUy1wrwMM2C1EOrQuWUVts9BOO0D9m3pF/xZ3cp8MeueJz6kvPdv6f7B+D7Xr/vy
         I+9VmYSp9QU5rBWX1ugSp8gRRU9drqCXna1bmA75nhny/ictIJZObbcFwQzB0QH7if2t
         jAT0M1/w1hOLs3SvFpEqNcM6X51bgIdzySLBOgSqGVW5U9VMQZHXcFfwmccwlh8w0wYn
         2o2/AuGwzOgD3z6nY7fYexhXQjHmRvK2i01WpCOySNRwzJ7Ke4tYAospXV6Smpt/yZzs
         PihA==
X-Forwarded-Encrypted: i=1; AL+hErHpSAbKAko6rxDUIpMtXFfziJRFT/ASPy1dc6K/IYV+jPgxI+r91DpwVcCwJ4l+q2b4mlEgrKoQUX8=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/wf94/jT3P7CQ9Y/6k7WTDS+oecPnFqYtsPk1bzsqrhahZoPSt
	jaXuUvjU63dGtdz55MLG8oatOQF63VaPznIZKaiSh1I2YmB8YpfJ3+QkEhFM6A==
X-Gm-Gg: AZFdTZeP2naoIKOhzshFzSZzLVGVKXyiweJK+8wJ/pJQUtHZLsz8GtWlBRFYVPBtMK/
	MdpwegI/BC+1J001gA/DhGWvEmPHe5wB6X4EoIyy1YXuRdi7Q1JlwfYGIy/M9HNp3SHvZbHi7ci
	iCtXM1fpTFZe/cfl+yshNedpchlf5KpZu/agsiE+k5ZUxcQqCeIinfIIlMelpXyw5kKlhkPsv8p
	PkTM9Y26jMXHyCpxfnCsRlhcYbJ5FQcOiyK2hweJOgg7XFvm9100XiEWH5gwsaXBUH4yRhw8Tu3
	cW2I6S6lykJEKBi9WZXh2OVAXywzonwMokTOgzAu7DbbtsRLFYSPh/x89koQGmmuiMqjx43xzbV
	NHzK/oebx+Wko1TakdmtPcaOAe+1haJ9/6RavI93OnZhxWqm6o4OYwy1C4ibz+sZk4PKHFeyjKQ
	aLSUfJWYXefzyOaTxNyv1cSlKpptp3AVp/h/NhNVaBm+/1yH1TpNKpYpNvOWutWBNblg4k3trv6
	BOJppIcI3AlzwV7YnCJyiDP9hjHwu3YZYJS+T+ai9E/5Kh8g5HvI/2qrRROrec4QBQbncJCVeL0
	cNU1ed8Mtp8HqeULV7mxlS9+LvWt/s/leU7EhNRoupjDk/JeyerUZl9ouEP2c2hmcpfwge+NsCB
	fvC19Tg==
X-Received: by 2002:a05:6000:1acb:b0:4bc:38c7:aad1 with SMTP id ffacd0b85a97d-4bc38d6eec8mr44570907f8f.23.1796205617015;
        Wed, 02 Dec 2026 02:00:17 -0800 (PST)
Message-ID: <63197857-b1a1-48c7-b5f5-70fb68a35168@xen.org>
Date: Wed, 2 Dec 2026 10:00:15 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: xen/arm: picking up the new vGIC GICv3 series
To: "Orzel, Michal" <michal.orzel@amd.com>,
 =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>,
 mykyta_poturai@epam.com, xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <CAJ9nuZQAohsJ==XNHQFMFUOHxg7Hv-m35M2e-idEiU0asvcMtQ@mail.gmail.com>
 <32610359-fd46-4aab-ae48-69297ada5b05@amd.com>
Content-Language: en-GB
From: "Grall, Julien" <julien@xen.org>
In-Reply-To: <32610359-fd46-4aab-ae48-69297ada5b05@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1796205617-53AC0B50-6BE7BFC2/0/0
X-purgate-type: clean
X-purgate-size: 1606
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On 02/12/2026 07:18, Orzel, Michal wrote:
> 
> 
> On 02-Dec-26 00:52, Gabriel Quintáns Souto wrote:
>> Hi all,
>>
>> The new vGIC only supports GICv2 for now. Mykyta sent a series in 2023
>> adding GICv3 support to it [1]. I rebased it on the current staging,
>> and with NEW_VGIC and GICv3 it builds and boots dom0 on QEMU.
 >>>> Mykyta, are you still working on it? If not, would you mind if I pick
>> it up?
>>
>> If it makes sense to continue it now, I'd split it into smaller series
>> and address the v1 comments. Longer term, I'd like to keep working on
>> the new vGIC until it can replace the current one.
> It's great that you want to help. One thing to pay attention to was that if I
> remember correctly we were concerned about the performance of the new vs old
> vGIC. Unfortunately I lost the maintainers conversation (Julien, Stefano,
> Bertrand?) but I remember doing the IRQ latency measurements on old vs new vGIC
> (both v2 and v3) and the latency was much higher in the latter case.

Indeed there are some latency problem with the new vGIC. The new vGIC ws 
started because the current one is not spec compliant (see below) and it 
was difficult to update it.

Regarding the issues in the current vGIC, IIRC this were:
    * Properly handling level interrupts
    * Support I{S,C}PENDR and I{S,C)ACTIVER

In the ideal world we want a vGIC that is compliant and have good latency.

As a side question, Gabriel/Mykyta, what's your long term aim with the 
new vGIC? What are you trying to get out of it?

Best regards,

-- 
Julien Grall


