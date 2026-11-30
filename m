Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EE7606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qs8xtZgv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QVhfigOW
Received: from list by lists.xenproject.org with outflank-mailman.1507975.1701031 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY3QE-00051u-Vs; Mon, 30 Nov 2026 15:36:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507975.1701031; Mon, 30 Nov 2026 15:36:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY3QE-00051n-Sc; Mon, 30 Nov 2026 15:36:06 +0000
Received: by outflank-mailman (input) for mailman id 1507975;
 Mon, 30 Nov 2026 15:36:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <philmd@oss.qualcomm.com>) id 1xY3QE-00051h-6R
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:36:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY3QD-001U68-Ik
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 16:36:05 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <philmd@oss.qualcomm.com>)
 id 6b0d97dc-bab6-0a2a0a5309dd-0a2a450c95f0-26
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 16:36:05 +0100
Received: from [205.220.168.131] (helo=mx0a-0031df01.pphosted.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <philmd@oss.qualcomm.com>)
 id 6b0d97e2-f479-0a2a450c0019-cddca8834f3a-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 16:36:04 +0100
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUD8Oi03703857
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:36:02 GMT
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyh1wr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:36:02 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b4d1e90b9eso85836117b3.3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:36:01 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b33a596f9csm35955926f8f.12.2026.11.30.07.35.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 07:35:59 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=qcppdkim1 header.d=qualcomm.com header.i="@qualcomm.com" header.h="Cc:Content-Transfer-Encoding:Content-Type:Date:From:In-Reply-To:Message-ID:MIME-Version:References:Subject:To"; dkim=pass header.s=google header.d=oss.qualcomm.com header.i="@oss.qualcomm.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Content-Language:From:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=; b=Qs8xtZgv3oucQ3y2
	pYoOlzSs/t9yEa1o8HPOu3sA0GIDuQYuKueW+pRb2FohliMr4sLhuTXo/G/O9otv
	UDkqCuArqoFSu9iTLcw5hTqmRpP0/dwFY1Km3AVnhozN3Mnx/Hy2RteJwJxzXCyj
	y6PC/ydLsMJpO/sbUeW3Lh+FHXy2q/9oqkm228jcz0UDERtec7t8F1xkD8Mxvo+r
	iDRfRqhZGztCy0IyhwxIwU1rK7SK1hKeBbKTmhZK3hS/14xXb4YyXeAWSuPhHq7i
	NtvkYUL4M1V26OeJc9kwvdqfB4z1Kdt5YGvmWE2MRIulmhzLb+5G3HI5KBeJvOnK
	DdHVKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052961; x=1796657761; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=;
        b=QVhfigOWX+pMObgzGNkX5m5uURlu9SDg+9qMDPpS9KaMUh51G3nLcwiAsljXdncQDb
         tRThuNXu/Gfoag28o/bL5Z2a1Tzisniroa1Py0J3gPi4bUD2Ssm8kzjgTfQ0vdtQQLD0
         29twi8iEhmb8/MohtQsroMpjMS+ljQ47FNtGv0slPS2y5JQ2yauHklMhaXISbSqvA+ye
         tguinZgIVRpiZKCRYJVROuxV+X73OM8TWXWAc0GpcRV/hz7EOTol+atYJLZQ9Ek1ZkYi
         qb1qcLZvkWeWd3Ib4/5g3IQUgcDNbLMUluaRJlYM6HYIFYvCKvE46vxMmuboyvncWQGo
         CRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052961; x=1796657761;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=;
        b=gpeCsHYtjBSrDCBI6HRFcfo/rCKewJP9HC6Yxvz1pFPtePrdVTmNGE+apoN0Rv9mG7
         pOPHaU9/7An7KAaP5rcJFmb9+g44eP7RAV69yW4UCYMACMnxKxePj30vFWNHo2gB7zsM
         WflZNFV8WK11CiyKOrafizZclFlfGOTBzEkMsH+OaiBFdE0w5/3EBpryzwBkzidH7zn6
         ceigLNYLR2szMX7W5VPxBvFmtkucA9oorrzWW6k3I/APfVxT12N/sHPEEXly1OsM2uHE
         8rtgXE/WGOw0TI0gx9um2k3s73MdG355ZhsdbnKHsiJ5BzlRob3WXhpj7YCmzYOoLvoB
         F3og==
X-Gm-Message-State: APuU4Z9dhJ4pA6/4Tc1Vmz9qQcJQ8kk0xwB+0niECnJnfSb1Rdc00cF2
	/uQ6T/mDkGfiASNgr4PlmW1sTZTpTcMfOCO2TJo3RXICHh7nd8me7+VqPIQRM94wWkXqelX8RFR
	dnY/qj9ILUv9R/w8J+1EVqoowTGnsv+a+IfdFpacgE5NSy+2moa3DQZBfqawWSlCl/DNNkQ==
X-Gm-Gg: AZFdTZeTkXu6skMGsdgxXlnbJFSjmQ6sxhH0vyK6eNdHV6RCSX5aos+yYAagmuOhqqh
	2K6U5TEFnAlgcv9pYv8/7z25aa56gCtV0XiVQIQ9bYsrjs0yj3w7h5ykFAo/+esCz+CB50HxpT+
	yXQiRWMTStxYoq2f/7MzGv6FRi7U1KooLUSSzowhyN0IgdyOghAoUGm/dJ+9DQRbqJKUjFb9IIt
	+dFl5zUt7jGEEYtUw6hrONTboHi+Lg+XPDLYxPZVPzyhfoBIBhCw4HUr89SnvM5inTuq96nla6E
	7mZCWYgcW2vigvILt0B40s7Q0Us0lpNacQ5ADLhDOTRXMMy8s1LJ3EYxfxvsWI9JMlyIaQYviR0
	//oeNU5BUobcU5kpTiP4F2o+erD8q2gbAgykSbkAgaQU40sgb8+fMXgjVM4Ts1T/v3ttECeuNt0
	z9RTwhQILSxZ/+gCfDKMaXWj8ksbIt2Qs=
X-Received: by 2002:a05:690c:dc6:b0:8b4:dc5f:a85a with SMTP id 00721157ae682-8b52051ccebmr148871457b3.63.1796052960965;
        Mon, 30 Nov 2026 07:36:00 -0800 (PST)
X-Received: by 2002:a05:690c:dc6:b0:8b4:dc5f:a85a with SMTP id 00721157ae682-8b52051ccebmr148871137b3.63.1796052960326;
        Mon, 30 Nov 2026 07:36:00 -0800 (PST)
Message-ID: <49dc9367-034d-4370-bd02-7d3a92c17795@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:35:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
        Paolo Bonzini <pbonzini@redhat.com>,
        Peter Maydell
 <peter.maydell@linaro.org>, Paul Durrant <paul@xen.org>,
        Stefano Stabellini <sstabellini@kernel.org>,
        Anthony PERARD <anthony@xenproject.org>,
        "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
        "Michael S . Tsirkin" <mst@redhat.com>,
        Richard Henderson <richard.henderson@linaro.org>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
        Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>,
        Hui Peng <benquike@gmail.com>, Mark Syms <mark.syms@citrix.com>,
        Feifan Qian <bea1e@proton.me>, David Woodhouse <dwmw@amazon.co.uk>
References: <20261130143619.219423-1-dwmw2@infradead.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX0S8L9vVxsl5I
 SGvfzDUWJ74iWHvOLWbVfDPQdFXXtRoHIZmtePXuy2ep6gcJMwssiUpffkDwMhze38sDgLcdNoR
 AUVh3TcuIOsfgRimStBzf+U0nTHzDGjizwp+qG3yImyQwXoP6HRkEljENG0qxqcxFnRqjD9yMdP
 lI/sWUkPQyjOOOQ2qwyLYPoycpeT+RqWdwR7MM8jK8BihqMvuctMMbrjv2SWNi1XS9AQlOiNiBY
 3BbK2dVttkZOsURf2DIWCfVXEurFukTDt9xV7fvZ7Nq+11oqKpp+06BNLqhetcR5IMoXrQT0+Qe
 A3mfdaK7ILEade4utjYH//AqAf2nydogPMrHnuRlWVFPhGeYrER+sBaNDOK2EgectPT3jPUDVYj
 L2Iv8g62eMjl7msZH9Zu9D2vohLpw71RN+GgnMFirOuKI1aUU681RorOM+t+HgJjaMSrkMss2Nv
 VW41nWyg7S16mHGIYKA==
X-Proofpoint-ORIG-GUID: IDa_satHO7Wtch263gtQTOr2LbZrKlM0
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d97e2 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=JfrnYn6hAAAA:8 a=pBOR-ozoAAAA:8
 a=ybZ21GXEuUM7c93FlmIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX06fMU8el5RFq
 cqyYVwOHsBA0Z6MNpEBbmbgcAu206cRcNar74JhNJyNUZ4hqq1jmHkqX85LqYp2XDUKjZhTdeF5
 b+H9erzXYNZ6nGaQeSZL60Rna4SZnUk=
X-Proofpoint-GUID: IDa_satHO7Wtch263gtQTOr2LbZrKlM0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300062
X-purgate-ID: tlsNG-d25034/1796052965-014C7A5B-B65D9AEF/0/0
X-purgate-type: clean
X-purgate-size: 3998
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/26 15:35, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
> 
> The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:
> 
>    Merge tag 'pbouvier/pr/fixes_11.2-20261127' of https://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)
> 
> are available in the Git repository at:
> 
>    git://git.infradead.org/users/dwmw2/qemu.git tags/pull-xen-20261130-1
> 
> for you to fetch changes up to 48dd923e01abb4afd56dda31596455df5c5888a6:
> 
>    hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ (2026-11-30 13:50:20 +0000)
> 
> ----------------------------------------------------------------
> KVM/Xen fixes for 11.2
> 
> Round up a bunch of open tickets in time for the 11.2 release. As noted in
> https://lore.kernel.org/all/20261124232247.23169-1-dwmw2@infradead.org/ I
> used AI for almost all of this. I was hoping the policy change would go in

Should these use the AI-used-for: tag?

> first, but I'm offering these for inclusion in time for 11.2 anyway.
> 
> Most notably, this fixes:
> 
>   • CVE-2026-61403: xen_xenstore get_req() copies a full header length
>     regardless of how much was already consumed, so a guest feeding the
>     header in two parts overshoots req_offset and the next length
>     calculation underflows: a guest-controlled linear heap overwrite.
>   • CVE-2026-123069: the per-vCPU Xen timers survive ACPI ejection of
>     their vCPU, with the freed CPUState as the callback opaque.
>   • CVE-2026-123070: PHYSDEVOP_eoi and irq_status_query index the PIRQ
>     tables with no bounds check (OOB read).
>   • CVE-2026-123071: the xen-console output trim underflows when the
>     frontend sets a small enough 'limit' — up to ~2 KiB of
>     guest-controlled bytes written *before* the buffer.
>   • CVE-2026-123072: xen-9p-backend re-reads the guest's ring indices
>     after validating the request, so the iovecs can reach up to 1 MiB
>     past the end of the ring mapping (OOB read, disclosable via Twrite).
>   • CVE-2026-123074: grant copy segments weren't validated against the
>     page size. I don't believe this one is guest-reachable in-tree
>     (xen-block already bounds its segments), so this is hardening to
>     match Xen's GNTST_bad_copy_arg.
> 
> ----------------------------------------------------------------
> David Woodhouse (21):
>        hw/xen: Fix partial request header handling in emulated XenStore
>        i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
>        i386/xen: Free Xen vCPU timers when a vCPU is destroyed
>        hw/xen: Publish backend features before setting state to InitWait
>        hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs()
>        hw/xen: Validate grant copy segments against the page size
>        hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations
>        hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
>        i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
>        hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
>        hw/i386/kvm/xen: Don't leak gnttab handle on reset
>        hw/i386/kvm/xen_xenstore: Apply offset before truncation in xs_append_strings()
>        hw/char/xen_console: Fix buffer trim when size exceeds twice the limit
>        hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs
>        hw/9pfs/xen-9p-backend: Validate the request header size field
>        hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters
>        hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
>        hw/net/xen_nic: Bound the TX and RX rings' producer index
>        hw/xen: Bound the rep count of PIO and MMIO ioreqs
>        hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
>        hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ


