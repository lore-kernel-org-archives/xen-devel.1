Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F37606A335
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=FwMXrvAT
Received: from list by lists.xenproject.org with outflank-mailman.1552164.1723837 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiYKN-0004co-Ps; Tue, 29 Dec 2026 14:37:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552164.1723837; Tue, 29 Dec 2026 14:37:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiYKN-0004ch-M0; Tue, 29 Dec 2026 14:37:27 +0000
Received: by outflank-mailman (input) for mailman id 1552164;
 Tue, 29 Dec 2026 14:37:26 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiYKM-0004cb-Bb
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 14:37:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiYKL-00A39L-2H
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 15:37:25 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b33c59f-8faa-0a2a0a5109dd-0a2a4509ea86-10
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 15:37:24 +0100
Received: from [74.6.130.40] (helo=sonic308-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b33c5a3-be1a-0a2a45090019-4a068228a3f5-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 15:37:24 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic308.consmr.mail.bf2.yahoo.com with HTTP; Tue, 29 Dec 2026 14:37:01 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID deba48e361e9a60216f0abfc7fec7799; 
 Tue, 29 Dec 2026 14:36:59 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798555021; bh=wr+EtdHLOgtK7lEbeo/4FaTILwkBUwPH+voMEld/Cmk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=FwMXrvATN1Rmn8+cV/oQW4KcgvlVkgu+pxN7xAzgsqi3blo6PWPwwxbJ+agZ+Uc62lQCX+m08v5
 R0BlHjewZj+tGCVw0/uTdbOLStOpDVSg0s/nUbFzsZeNt1W+x8K+810aW9UGjR3FitHk1YO+A6cQm
 OS8Rx3eU+sg2aGFKMjvuJpToKEyGND64BGDpN1rlsgNYGrn7V1kiBlk0W0//1fw138P0FoTnaeXEH
 T8WTIzhUJ/esx/Sp+JHhZ/O56lEgvacFLCnGVJ9SPDiNWjhNKpRWfgUJKbilRLxGQ+EvIIn5yLbP2
 9QusBR+fb7GsGZWw0Ya+qZh0OyQeiGHR5sdQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798555021; bh=i5txwUTob6KbPR7gGqnlQY0HVtssovC5bWoX8FdiUcy=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=f2hP3cTaewbTmAWzxNuTGZOCpUK
 VpOYRBYUJ2QcwbZOBskYdWnicK3TQnLsc7Jb/oWakIeqJ+kThKmZFKw+EcH547xNXBhzMUahDWAGD
 y7JzLRo4kVA0U5u9hn7Dm3XQ6YMLpv1+w3q9PMdOpEr411G5udVajp+/RBoc3QPe2gIBNW6DC13Wz
 JufAwf8/zDFZNN6O+LG2PbJ+rFcJRe0lZOKpkhl7Xy+Y5V8vQ8UuCWKNpS8hqKgbeKx/RPNSJkDRA
 AqjzZAmUFObGaf7Wzr46BvEjbYGXP/ms27gIc51xqdGMw5fKUk0GnSre4U/wToXjrSADcvMR+1T4q
 PL1J99A==
X-YMail-OSG: T0LEaZwVM1mKa5FVxSwwiz0fu.c_v87w0y0BbDRdtv5nXvCJ4RIopJWhNYr3lcX
 aYAyXoKIWKTe0s8BqAOJR32AEsMVrLNMZraunxjDFAUvzMMYoSqq5Tih61R8ZuyT5mAxy908Ut4L
 F9kj7086xVrqtU8r1K2fpRb6_s_U9qa13jr1cX6OaINS8k8VO8f5vETRkGDbIQkuPkSVyw5GA_fO
 0YpGxm7YKz8x7ioW2ARcHE8gchkRILMrSHCZAkO0ouwpmkWYDFt.NDqGQ48flsE4g2kB7RmX4jGb
 SMsOfvdI0bjP6lvEGf19tQ_3CZRnzajy9s_xeHyMahwix9Po7d4D0b6X3Gfkzf89uoL6I0AqcgwV
 WskRLI.MKiSyC1pWG1rZ55tPq8c5TFVWSFS4uF52uEcV2_Z6ZCecei1tsEV2eGYZ73psoioDCjFi
 2mt0c8rHhPF6jpx4i_S88zL9rxQrNc1cY2YAyGGgGDcO8Rr3sW2OqZVV3B7kfsvxYj9lBcIJlMIi
 nvSn.CHTAGsRkM0QngKrQCGRehhtDRwq56BGyunClAuiw5Rn.ZM5dbDJyxDuJvRMH0NvcYA6nz5q
 Ey0Rpon2MkH08JR6HJmu75MqOmpsBgXF37nReqgfuM6Zvlm5QQaKwvAX_b53dG3625K_1.XMY_L3
 9UjFtnRz4tkcpEo5QYep3KJuq_12HJOX2w9BlUXOBBWRjENRBxAOgdOoxPIeKQTee9aa.7WShnVh
 YvUm.UbEwL4NCNM274nFTpOtg1urAJd0GG.bo80cs9HZ2VCXcah62x3_BX5dDZT4sM6NVTUnzpjN
 hVgjzqoUeI7_OP.w9BMLq1UYKkNA1Ko9FUVKqDOmvFxHBt5NxSAtQiYiHOYMys5AI5RmhQql5kM5
 gaDPHQMPruTC6D.w8G4E3hfh8IIOTUM615kToglsFlwPhW99wVuc0hxHcZOAGrqOCan3uauzQC40
 RXgGixR6EKlyHLpUfZTKLz2fVZIJHc0nt9U9VI0UEHZjU38HyTc9HWbCv44cH8b5b2KaRmZh9oSe
 JilzPCRM6UmCS7b7KxuD14R2BIh0568H6ZvU5803xFSl8PgjTRURCmeHMAxgnwTvm1L2A9lcSsMr
 8sZHFQr9l3dbF0mFw5VL7WXyNHZXoR_GQNkPehN8fGohp4wjZQSj42BI2_JHfA9ILv0eGJzD4inp
 MbB_A8iji07sQDq.BAkbQUQR71VaGF46FEllrvkMDgQluUTusFJjD1N92BwQxeV2.P28R_CwJisK
 jccinyezd5m4RzyAPS6hzr2vW7vkEwt62STYCxJOMdom7gBLGBQCxV25NcUSyGETOxxeqXivwPBj
 hQschxZhF_xn77XCKsHf4z5SQzHVZ6A5korU3SldeD8a2C10hAb9r2ubzd_G1BjxYvfKcU8he2bV
 TmIjvZtU9xvt7nqOhMDT_pVltK9BbCAmUr.GCN27Ivv.RCN4.LqRwIJy_bchxOMPBqmVdV0CDnWN
 JD35kCL7WvbUr2Vt9wfypFyevvpKxvrXzhXq7lfLwxTLuno6c0Ar8mtwLLOSos8Q3XJlz4Vd3J6u
 BVX8YhsiN9GbVPXJMlxjhD5wHZnS6_lpcGHkrRwFveSKcN.BFh6mLAnyGhF6qsiNfALvBDAUFohO
 dyzzd9eyQwc9r99.wkEND1kYRsPjmmjhnW010tlYy9gNWBthck1ZL9K9DtqcJN66UiPtb4hZInWF
 z9RQPZbKGhNXNaI8g3owCXTqwci46MnQpL8onqqsPdoRp8MnD5dOIM1XLN8iYWLL8AsPWp3bBHlJ
 xpT65BU6u0MrX8YI.BAJEt3DNydgBu1pbYojfzb6oBw6VfDxrPLsRGgSDVJ3X.EPqho_2Jf6gyVj
 f78Jgm2QN1mj5h8G0aNMSOiZXx19rptT6DBj0qHl51Rk37BfZNyxv.bcm0_LqAjAzxi2iiLQ7yF.
 A53n5Rq9mKKjLK9Fbhmgg4Vzcq3jTK8u_VuXi0qKq_RfEdKxowI5g52SYhmo7ZQLj3_TdrVo4F2_
 Q.m_59zuZXdwnlsVxVCrf1EUhLArtjPPqmJnfdnF4Y4d1RMH5IlAovZIfuBZm9khmzNJf1ZNW1il
 Mo9vHczcGguesmpEV0HA1V5NQ7NjF4relAmw7tUNnrZsU8IMTaGyTS0jZtVphYSRmaFU1fJQL5uy
 9p69_oFPikAYlluOa.VZzm0hJREjEWRxfj.RXxXsOUygL3efPL43bkBDlqOolM.ynFv25zWN3LNs
 LMT7VrUjWUz.MntI2fkMtCMCzeVoidz.9yPQyMlzr1d9T5Qjm4qWPZLWU24Q-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: c69f13d3-72ed-485a-9de9-c5fdd86e82fe
Message-ID: <7ab97bd2-5430-4366-9990-51678ee3f849@aol.com>
Date: Tue, 29 Dec 2026 15:36:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/30] xen/arm: acpi: Parse CPU NUMA node information
 from MADT and SRAT
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: michal.orzel@amd.com, jbeulich@suse.com,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-13-taka@valinux.co.jp>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261221112107.338468-13-taka@valinux.co.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-bad1c0/1798555044-3A2C4034-4F150695/0/0
X-purgate-type: clean
X-purgate-size: 812
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21.12.2026 12:20, Hirokazu Takahashi wrote:
> During Xen boot, extract the NUMA node assignment for each CPU
> using the ACPI MADT GICC and SRAT GICC Affinity structures.
> 
> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> ---
> Changes in v4:
> - Support passing NUMA information to Xen when booting via ACPI as well.
> 
>  xen/arch/arm/acpi/boot.c        | 60 +++++++++++++++++++++++++++++++++
>  xen/drivers/acpi/Makefile       |  2 ++
>  xen/drivers/acpi/cpu-acpiid.c   | 36 ++++++++++++++++++++
>  xen/drivers/acpi/cpu-topology.c | 15 +--------
>  xen/include/xen/acpi.h          | 17 ++++++++--
>  5 files changed, 114 insertions(+), 16 deletions(-)
>  create mode 100644 xen/drivers/acpi/cpu-acpiid.c
For the non-Arm parts:
Acked-by: Jan Beulich <jan@xenproject.org>

Jan

