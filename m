Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BBC606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jz7hXvm0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uh/AgZKz
Received: from list by lists.xenproject.org with outflank-mailman.1511648.1704055 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1JP-0001ic-Kb; Thu, 03 Dec 2026 07:33:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511648.1704055; Thu, 03 Dec 2026 07:33:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ1JP-0001iV-HW; Thu, 03 Dec 2026 07:33:03 +0000
Received: by outflank-mailman (input) for mailman id 1511648;
 Thu, 03 Dec 2026 07:33:02 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <philmd@oss.qualcomm.com>) id 1xZ1JO-0001iP-JZ
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 07:33:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ1JN-00Ey4T-KC
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 08:33:01 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <philmd@oss.qualcomm.com>)
 id 6b111b27-8faa-0a2a0a5109dd-0a2a450c8956-14
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:33:01 +0100
Received: from [205.220.180.131] (helo=mx0b-0031df01.pphosted.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <philmd@oss.qualcomm.com>)
 id 6b111b2b-f479-0a2a450c0019-cddcb48315b8-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 08:33:00 +0100
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B36k0Le2837709
 for <xen-devel@lists.xenproject.org>; Thu, 3 Dec 2026 07:32:59 GMT
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78k3f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 07:32:59 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7d2f2df81bbso7872214137.3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 23:32:59 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ceb834dfc5sm4092980f8f.40.2026.12.02.23.32.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 23:32:57 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=qcppdkim1 header.d=qualcomm.com header.i="@qualcomm.com" header.h="Cc:Content-Transfer-Encoding:Content-Type:Date:From:In-Reply-To:Message-ID:MIME-Version:References:Subject:To"; dkim=pass header.s=google header.d=oss.qualcomm.com header.i="@oss.qualcomm.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:Content-Language:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t4JmgVMRIvI33fGOM2Yd5Hndbm164VaZRL1cat0k2zQ=; b=jz7hXvm0Fblbb0oZ
	2UEbRiaTA57K37daAn4ciAN2uZc2vp2+H750955IRVGKhnDa5teTooUK16wH1gGw
	VlLTml8pM6nzh6uAjMc/DaZOcoL4s+V5GdxK8AVONBRhPO54c4gzmqiVtBR1rJWt
	vkC7gWEPlSiVVYx9cc+Ur4wet3yrpu9eehDvMHVyjG51HiN3VudZV9PS+Im2ez8A
	kn/Cpka4rXQNgSJciIh3jxIXSlxmXexUM+b+hUOfg19TMdCmBgQOhzJ9hOhuH/uq
	Q7fsRKxXP4QUmZjNvfBg4tGW0LLD37WPJQAXAoKXgHHHJLEzIa8Wn7VSCSNCN9tQ
	AzyE6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283178; x=1796887978; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4JmgVMRIvI33fGOM2Yd5Hndbm164VaZRL1cat0k2zQ=;
        b=Uh/AgZKzdEatKXqAOLKXRCSf1krQT7g7OEc3YKwW3wiQb8RfvIJIVhPLHoHMAF2nxI
         PygHxyTTNc4gEtvNvcRnpQqOzF0NBkHEFHSQCL/Qtc5pLskRYBNFVVLBxG43SYGYhyz7
         3iMu1WjInprV9w6DiL9/ZzLoQqIG90lS2JW98vqctqCNYCjemFgLo2NiRjYxOYqwW62Y
         7dEpNbca4xailesN7Jw3bGc6r0rylRvTkWf7xMfn58hP2TZKnkZLNcT2qocis1EUkUTO
         XUbsH3TklW29ehez65Cu359Bp1u9+2jYBCSB5sVsHmc9qgW+vJZh/kOaAoE8ueBOo1YX
         j1WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283178; x=1796887978;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4JmgVMRIvI33fGOM2Yd5Hndbm164VaZRL1cat0k2zQ=;
        b=rS4uXh7EU/vlppTGoWKAdnX4fXcdwsh0AGE7vQDLDhiT4PjHR0/TQoiqAa6IB6D2xe
         zL1IoMNoB/Ev8Ie0es1zzeHGbHSZIPmver74ZxJL3XEyN8nCQgkb5Gcs4yTDVLb5Z4rM
         lZOVwDZu5rMDoKn8fU+3FzB4Sh8GnOlMZ1ymOD50Wab7BGw5ImSAHl81vlyVaSlxFpQ1
         U8wuQKRToM0jgcAjU/sew2juhj9F5uSWzeUDmv4FHGx8QrKGoxG5HAJUj56X0/xmi3aJ
         OblottsCQn1cmrYasBrTGm9MHlo9h+bCSg4xnpKjjhU0a+h/XevfaPX2E4mLc14rHczt
         UKRA==
X-Forwarded-Encrypted: i=1; AL+hErFM24zQISD2Ys07FRsIKqtS0XrzM1ZTtiML+VRPecgjC/QAq1LKQGLWoK7TZSxx4HvGR4GheIedZOw=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8AbMwR+uA4B4I19wqPyJ1Z7bjIMmeoaoxLqEg/XZRdpFmxgnW7
	/x0Ssg+/SnklJa0dOObKBaZCNDmNesKcsgnTLF1gmRkAEqqNerbV8JBTKxAHeB1Ljvm6jzrHiY9
	PMtjwop+/bogohy2zZVKez2S0xH0qWAiSMyWkFN6I+WCarGeBZos5WP1/1WyIaUNNWjBb5bpi5T
	hmXg==
X-Gm-Gg: AZFdTZdvV2zfsb7jsJIDyqAv8mJ6afHd31uC3uKvwTTzqo5qE8R5Nv9NFJXmq0Z4TQD
	EEz3ALphpTsYSMQHidm16x/lLtlpVWofVajoamsyJ6UyYLZ5zFd4uvKZk5NJD6odpURZP9p/kw9
	qq7rvN9xBxrJRzsEObbL9fhBq4bXQc1PtCTOGgvHNUlkuiw0thVFk3AkAh/k5WDSU7hK7bczfDB
	Rxz9GwkfxqXoB6OX2WkQz1TqgEB4QVaHG4T90FOFENs66VCwvKicYRkph72nWOxFwopr0xj2Fa3
	lpdmdybp2lY/Ztp4tiyY2qM0dDMrJYr3NqejDUNVLOAOu8FVFmFLNqdt6HtwdM67MMc+pF4nzjx
	5plrof9Fw6nAMx3Gvk8w6HHuIsntGMF1XirHioypb1zCmZaSxU/bJaUQmbrAajNbF3jupyJEgl/
	hehScA9A==
X-Received: by 2002:a05:6102:3f94:b0:7cc:2674:b78c with SMTP id ada2fe7eead31-7d739391bf3mr27313232137.7.1796283178457;
        Wed, 02 Dec 2026 23:32:58 -0800 (PST)
X-Received: by 2002:a05:6102:3f94:b0:7cc:2674:b78c with SMTP id ada2fe7eead31-7d739391bf3mr27313213137.7.1796283178000;
        Wed, 02 Dec 2026 23:32:58 -0800 (PST)
Message-ID: <76de0429-b03f-436b-bc57-8aeeaf8eb9fd@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 08:32:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Can xenfv-4.2 be removed nowadays?
Content-Language: en-US
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
        Thomas Huth <thuth@redhat.com>,
        QEMU Developers <qemu-devel@nongnu.org>,
        "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
        Anthony PERARD <anthony@xenproject.org>,
        xen-devel@lists.xenproject.org
References: <7b691889-f9a9-48bd-b671-af3f44cb97a7@redhat.com>
 <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org>
 <aw6UY3GpayzOM8CQ@redhat.com>
 <f6f8c821-5c8f-fa39-08cb-d6abfef4c5b7@kernel.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <f6f8c821-5c8f-fa39-08cb-d6abfef4c5b7@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX4wlR9d5MceOR
 0M2vMN0Qmmj4hHp4RrgHCWTmr03wYFBjOYRQ5mLg+qLvELmR8j1IuQaI1BA0MYvi72YeyORp/cA
 XWvWmoT9eF6pwb6CovIYrm9Zy6tLTVFp/JZT+LtKdFxV4z1QZsbNHsDF9ppE3tBpzkukK0ySsrE
 xi8wMqdDGhqrhX/CbGcFbxh7u0uAGzE0n08NBg5RVksiL9i34BVmdh6Hbx9dRGimcyVRhJ98yVX
 nMIVwOVLIXQI800AVwgnhGfdDULD5QcsTScPdCo1kYgjEG/1Y1Im31r93HmkEmBkNp+1QnqiWTI
 OVbwFWOboV7WX1SKq3Q88SkBKLkok1oykLbf041hWoRj1SVqrvmQDdxGq9EZ7vxIZEqMMRgkdXd
 2pvOmy9saxWF1VDEZ5SdAcoqDaxVcteW4qcWaaJvcyV/JT87E2Cysf8tmybtSa5iRhEF1NEUILl
 tD1fDrYy2oc5JeXD49A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX8XDJneF//sYZ
 9Iy672zZRHu09bBuAm4BTnbqMRMi9gtkN7KFIy7Nq6GM57pjMam11AmVRS2vjzDHWQOdN6+HePD
 lmywmi1cE9nS0g0RioqaFZE5LcOP2/8=
X-Proofpoint-ORIG-GUID: dbwETbm8cbsc5kUdsr6sblVUmltAH-eB
X-Proofpoint-GUID: dbwETbm8cbsc5kUdsr6sblVUmltAH-eB
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b111b2b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=LSc-BS0dPzDuajS63LcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030029
X-purgate-ID: tlsNG-d25034/1796283181-76CDBA5B-CAFFC937/0/0
X-purgate-type: clean
X-purgate-size: 1465
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 3/12/26 00:27, Stefano Stabellini wrote:
> On Tue, 1 Dec 2026, Daniel P. Berrangé wrote:
>> On Mon, Nov 30, 2026 at 04:28:12PM -0800, Stefano Stabellini wrote:


>> Compared to the regular i440fx machine type the only differences
>> appear to be
>>
>>      m->max_cpus = HVM_MAX_VCPUS;
>>      m->default_machine_opts = "accel=xen,suppress-vmdesc=on";
>>
>> The default_machine_opts are just syntax sugar, iow, from an machine
>> ABI point of view
>>
>>     -M xenfv-4.2
>>
>> would be functionally identical to
>>
>>     -M pc-i440fx-4.2,suppress-vmdesc=on  -accel xen
>>
>> The 'max_cpus' field is used to provide error checking on the -smp
>> value, and I would have thought the Xen mgmt tools would already
>> sanity check the CPU count before launching QEMU.
>>
>> Unless I'm missing something else that's significant about 'xenfv',
>> it feels like it is redundant and the Xen tools could be updated
>> to use the standard pc-i440fx machine types, allowing us to phase
>> out 'xenfv', after a suitable time has passed to allow updated
>> Xen tools to deploy across the ecosystem.

- TYPE_IGD_PASSTHROUGH_I440FX_PCI_DEVICE is used when
   xen_igd_gfx_pt_enabled() is true,
- xen_igd_reserve_slot(pcms->pcibus) called,
- pci_create_simple(pcms->pcibus, -1, "xen-platform") called.

We need to add "-device xen-platform" to the new command line.

No clue how to setup the IGD passthrough host bridge / slot reservation.

