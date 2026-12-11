Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D56606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xen.org header.i=@xen.org header.a=rsa-sha256 header.s=20200302mail header.b=CSxXVTvG
Received: from list by lists.xenproject.org with outflank-mailman.1523231.1710129 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqyv-0007Pf-3P; Fri, 11 Dec 2026 03:07:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523231.1710129; Fri, 11 Dec 2026 03:07:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqyv-0007PY-0A; Fri, 11 Dec 2026 03:07:37 +0000
Received: by outflank-mailman (input) for mailman id 1523231;
 Fri, 11 Dec 2026 03:07:35 +0000
Received: from mail.xenproject.org ([104.130.215.37])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <julien@xen.org>) id 1xbqyt-0007ON-TG
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 03:07:35 +0000
Received: from xenbits.xenproject.org ([104.239.192.120])
 by mail.xenproject.org with esmtp (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqyt-00000007XYY-0gVi;
 Fri, 11 Dec 2026 03:07:35 +0000
Received: from [158.140.56.121] (helo=[10.30.129.112])
 by xenbits.xenproject.org with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <julien@xen.org>) id 1xbqys-0000000C1G8-3n6i;
 Fri, 11 Dec 2026 03:07:35 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=xen.org;
	s=20200302mail; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID;
	bh=8sL95u+ISc8R5ZeS3ARuvN8kqt+g08GYrC8VLT+ggic=; b=CSxXVTvGTGkr914HT+y+8sxKKD
	1iIWN+1VRuaCLuYLN9aGMo4fXoynBFz8FeqkQYWMZmFk38hEjs+djfBRa6KymaZ3eNSnQ0/4ULyJp
	z1OL8dh4/AqiST0ObpytbeVx+nP+MiFy2v8mEmWgwedxhrss9wqrKQqJyHw4Wq6Sfen4=;
Message-ID: <45d4f646-85b4-47e2-bc1a-2751fef115bd@xen.org>
Date: Thu, 10 Dec 2026 19:07:33 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xen/arm: vITS: ignore supported writes to the whole
 GITS_TYPER
To: Mykola Kvach <Mykola_Kvach@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20261210175329.241496-1-mykola_kvach@epam.com>
 <20261210175329.241496-2-mykola_kvach@epam.com>
Content-Language: en-GB
From: Julien Grall <julien@xen.org>
In-Reply-To: <20261210175329.241496-2-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mykola,

On 10/12/2026 09:53, Mykola Kvach wrote:
> GITS_TYPER is a 64-bit read-only register. The read handler covers both
> halves, but writes use the 32-bit register decoder and width check.
> Consequently a word write to the upper half and a full-width write can
> raise a guest data abort instead of being ignored.

To confirm, this is simply hardening, correct? No sane guest should try 
to write into GITS_TYPER.

> 
> Use the existing 64-bit write-ignore handler, matching the access sizes
> accepted for reads and specified by Arm IHI 0069H.b section 12.1.3.
> 
> Fixes: 4aa2e424061a ("ARM: vITS: add command handling stub and MMIO emulation")
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>

Reviewed-by: Julien Grall <jgrall@amazon.com>

> ---
>   xen/arch/arm/vgic-v3-its.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/arch/arm/vgic-v3-its.c b/xen/arch/arm/vgic-v3-its.c
> index b2103d820d..f5ceceabb0 100644
> --- a/xen/arch/arm/vgic-v3-its.c
> +++ b/xen/arch/arm/vgic-v3-its.c
> @@ -1264,8 +1264,8 @@ static int vgic_v3_its_mmio_write(struct vcpu *v, mmio_info_t *info,
>       case VREG32(GITS_IIDR):
>           goto write_ignore_32;
>   
> -    case VREG32(GITS_TYPER):
> -        goto write_ignore_32;
> +    case VREG64(GITS_TYPER):
> +        goto write_ignore_64;
>   
>       case VRANGE32(0x0018, 0x001C):
>           goto write_reserved;


Cheers,

-- 
Julien Grall


