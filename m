Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A42606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t36MHh5w
Received: from list by lists.xenproject.org with outflank-mailman.1520832.1708418 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZFl-0001qQ-Fe; Thu, 10 Dec 2026 08:11:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520832.1708418; Thu, 10 Dec 2026 08:11:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZFl-0001q6-Az; Thu, 10 Dec 2026 08:11:49 +0000
Received: by outflank-mailman (input) for mailman id 1520832;
 Thu, 10 Dec 2026 07:49:19 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <mkdugi@gmail.com>) id 1xbYtz-0004aP-Mg
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 07:49:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbYty-004dAM-Og
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:49:18 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <mkdugi@gmail.com>)
 id 6b1a5969-8faa-0a2a0a5109dd-0a2a450b8240-36
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:49:18 +0100
Received: from [209.85.208.54] (helo=mail-ed1-f54.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <mkdugi@gmail.com>)
 id 6b1a597e-b7e8-0a2a450b0019-d155d036e5ec-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 08:49:18 +0100
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso406541a12.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 23:49:18 -0800 (PST)
Received: from dell5420.lan (55-189-124-188.rev.pro-internet.pl.
 [188.124.189.55]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be6662fb56sm1476860a12.11.2026.12.09.23.49.15
 for <xen-devel@lists.xenproject.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 23:49:17 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="MIME-Version:User-Agent:Content-Type:Date:To:From:Subject:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888958; x=1797493758; darn=lists.xenproject.org;
        h=mime-version:user-agent:content-type:date:to:from:subject
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4hxCuNZhqgizfTU/CbhXijYkpr2NWVHyAMoZRoWX/A=;
        b=t36MHh5wqZXHwGm6cx8kWzYEQsb2HG0ops5ahppP/cvlKtepbfudF1WwkVncSCjA4Z
         mcP95Q/N8kgDS7I82cQehiKSsFcaXRN99PR0NjAytHqYvsMyykJlGsKHg+inqUy1cv6q
         LOatklaGN99awAhisgVOGUrU4G8xjZu6UDG7UKvI3WiLKIHGl1bdzFHdAmU096n2sA/2
         IpOmaeg6IjmZbNSRC79AapiJRXoDZgrga+Mfd63UY2iTIV1FWOkZdBo4MJ0XgbbIr9Mg
         fFKUorRyQZU6n7ouxA+GkU5WBGjpjeNun0P4Stchu5e0gVOFTW7Wo+ZiywViKgoJg5df
         OsNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888958; x=1797493758;
        h=mime-version:user-agent:content-type:date:to:from:subject
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4hxCuNZhqgizfTU/CbhXijYkpr2NWVHyAMoZRoWX/A=;
        b=108JF3BMSSbjocqmRX7uR61FdPwYa4q2wMtmXs843sAx5PHGCVYWgsbMwCPcqKpZ6n
         vxHDaJi/WumL496DTkRf7QdrEa68UdS0JWKV8YoJSO1/x06vkOEfTY3cWubwjRuMwk9G
         MMHdOIDzOXkW8LjIRF9np4x5ZnRlwMW+Kvml2maEkIkOfqhHRVXUmfRpVqPoNpr0wNrc
         d4ffU/4/xXUF/KeecG/9VUULST+Ii/JiVBPfm+5H+si8784PXKcEJDQmO5D5+47Lgi6Q
         0LH1bHEECSpxUlkA4RRZJTpzS89eh8Uj+fjZ1Hqz18AEB8hl2RwyOObyePGZEj6yx0xH
         e6ZQ==
X-Gm-Message-State: AB4q+uHzUEFiicT1lDvJtvBrmMoDe1PNufQFI0T3Az4ZVXI5LKLYwnxr
	jevBjoVCFp9Li2geYASRVZbP8UaDMYJ2JZmVLZhHwURZeJ/cBdI+VbcW6cMcFA==
X-Gm-Gg: AZFdTZd+qH/gzUk/9nex+S8xE0bE9KijWm4BEW+Qqci8fGooRXp7x7HXd0n8VscUd9L
	49Uk47KOmQk1hYVXqt4ZLViVA+6W/hjuTozoswghZuZpDW+Ixqi2Fs64V+txkOX/hvh0TEYsbnb
	SHmZVGGM1MsYV1wPvYbZwPjGF2ClZjuLQ2XcaZA8l/RpDeTXNHUFyWGL8O9z4jWL9lSp1x43Vdw
	B6s2P3f1Jx932TGd7LCkiTSMqsK0/uF/2P2cO+iDoF3N3QGvYRgUI/42iwW96Wd0/XbNDHSUa1M
	YsCvq8+PVgiLxoXDKcskyS+iK9A+lFgPE1S//PiPsI/TwVIOklBdQL9u/G+UbPXxDTCh03NQUDn
	0nep4XdLkCK31L9rBfgfBDk5Qxx52u1mEnk8jSF7pgn0rsLPa0jJpBhpknFQXpvw+vFxBvn9vdG
	2WTtsOEUSj5j17BjwIlYfI0jOX68xYdQnHENB+5GkvIRWo0BJkkvdBCkLuTwV+GOlrOS2vRDkGg
	QpIK1XnhOyHn87inEju4e8ZjgdWIRkcpIEEEgsANIYE4AL0nIxAhJi2LebyDErnUMGZaX23kogb
	C28eCo7kMTPl2Lna5O9A2tEbW4CB62XI3W3fdPSKWPW1tVnSKkMm88mQ3EIy7Ko=
X-Received: by 2002:aa7:da52:0:b0:6b6:f5b0:889a with SMTP id 4fb4d7f45d1cf-6be66023d78mr2270713a12.35.1796888957676;
        Wed, 09 Dec 2026 23:49:17 -0800 (PST)
Message-ID: <5d71cf7a46db8c567566719e367d051a2feef42c.camel@gmail.com>
Subject: [BUG] x86/mce: host panic - BUG() in mc_ec2type() on AMD Zen 3
 (Ryzen 9 5950X) during non-fatal MCA polling
From: "mkdugi@gmail.com" <mkdugi@gmail.com>
To: xen-devel@lists.xenproject.org
Date: Thu, 10 Dec 2026 08:49:15 +0100
Content-Type: multipart/mixed; boundary="=-Oc0YBA8r1jbH1OZhhzLI"
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-purgate-ID: tlsNG-42698a/1796888958-A88C99EA-F6188E2D/0/0
X-purgate-type: clean
X-purgate-size: 12290
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-Oc0YBA8r1jbH1OZhhzLI
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I am seeing repeated host panics on an AMD Ryzen 9 5950X host. The
panic is triggered by the BUG() in mc_ec2type()
(xen/arch/x86/cpu/mcheck/mce_amd.c)
while the periodic non-fatal MCA poll (amd_nonfatal.c,
mce_amd_checkregs) finds an uncorrected error in one of the MCA banks.

As far as I can tell, the same code is still present on the current
staging branch:

    static enum mc_ec_type
    mc_ec2type(uint16_t errorcode)
    {
        if ( errorcode & MC_EC_BUS_TYPE ) ...
        if ( errorcode & MC_EC_MEM_TYPE ) ...
        if ( errorcode & MC_EC_TLB_TYPE ) ...
        /* Unreached */
        BUG();
        ...

The AMD MCA error code format also defines other classes (e.g. internal
unclassified errors, 0000 01UU 0000 0000), so this path seems reachable
on real hardware. I would expect Xen to log such an error and treat it
as non-recoverable, instead of panicking the whole host.

Environment
-----------
- CPU:         AMD Ryzen 9 5950X (Zen 3)
- Mainboard:   Manufacturer: ASUSTeK COMPUTER INC. Product Name: Pro WS
		565-ACE
- BIOS:        Version: 3702 Release Date: 09/04/2024
               (provided by the hosting company, Hetzner; I cannot
		update it)
- Microcode:   (XEN) microcode: CPUXX updated from revision 0xa20102b
		to 0xa20102d, date =3D 2024-08-27
- RAM:         128 GB DDR4 ECC
- Xen:         4.20.5-pre (Debian 13 package 4.20.4+63-g7abfd2bce2-
0+deb13u1)
- Dom0:        Debian 13, 6 domUs (Ubuntu 22.04)
- Xen cmdline: dom0_mem=3D8G,max:8G dom0_max_vcpus=3D4-8
		xpti=3Ddom0=3Dfalse,domu=3Dtrue ucode=3Dscan cpuidle 		max_cstate=3D1 wat=
chdog=3D1watchdog_timeout=3D10loglvl=3Dall		guest_loglvl=3Dall

Observations
------------
- The host hangs/panics randomly, roughly every 1-2 days, always while
  the system is mostly idle=20
- The hosting provider ran a full hardware test (no errors) and then
  replaced all hardware except the disks.
  The problem persists on the new hardware.
- The most recent panic was captured by forwarding the Xen console ring
  to a remote log host (log below).
- The "Reboot in five seconds..." did not result in a reboot; the host
  stayed hung until a hardware reset.
- The hypervisor is tainted with 'S' (CPU out of spec).

Unfortunately the raw MCi_STATUS value is not printed, because the
BUG() is hit before the bank is logged. I am happy to provide more
information or to test a patch.

Panic log
---------
(XEN) Xen BUG at arch/x86/cpu/mcheck/mce_amd.c:100
(XEN) ----[ Xen-4.20.5-pre  x86_64  debug=3Dn  Tainted:      S ]----
(XEN) CPU:    2
(XEN) RIP:    e008:[<ffff82d04028a6f0>]
arch/x86/cpu/mcheck/mce_amd.c#mc_ec2type.part.0+0/0x10
(XEN) RFLAGS: 0000000000010046   CONTEXT: hypervisor
(XEN) rax: 0000000000000001   rbx: 0000000000000441   rcx:
0000000000000000
(XEN) rdx: 0000000000000000   rsi: 0000000000000001   rdi:
0000000000000000
(XEN) rbp: 0000000000000001   rsp: ffff831fe6cf7c38   r8:=20
ffff82d04059af00
(XEN) r9:  0000000000000000   r10: ffff831fe6cfd000   r11:
0000000000000000
(XEN) r12: 0000000000000010   r13: ffff831fd6744048   r14:
ffff831fd6707b70
(XEN) r15: 0000000000000442   cr0: 0000000080050033   cr4:
0000000000b50660
(XEN) cr3: 00000014504f4000   cr2: 00007f8871a560c8
(XEN) fsb: 0000000000000000   gsb: ffff8881b7080000   gss:
0000000000000000
(XEN) ds: 002b   es: 002b   fs: 0000   gs: 0000   ss: e010   cs: e008
(XEN) Xen code around <ffff82d04028a6f0>
(arch/x86/cpu/mcheck/mce_amd.c#mc_ec2type.part.0):
(XEN)  90 90 90 90 90 90 90 90 <0f> 0b 90 90 90 90 90 90 90 90 90 90 90
90 90 90
(XEN) Xen stack trace from rsp=3Dffff831fe6cf7c38:
(XEN)    ffff82d04028a739 ffff82d04028d05d ffff82d0405832d0
ffff831fe6d91ea0
(XEN)    00000441efea4a01 0000000140582301 ffff831fd6707d70
ffff831fe6d91ea8
(XEN)    0001010100000000 0000000000000000 0000000000000000
ffff831fe6cf7ce0
(XEN)    0000000800000001 ffff831fe6cfd000 ffff82d040588f80
0000000000000002
(XEN)    00000000000000fb 0000000000000000 ffff82d040588f80
0000000000000000
(XEN)    ffff82d04028a3fc ffff831fe6cf7d48 ffff831fd62e9c70
ffff82d040588f80
(XEN)    ffff82d040240ecc 00000000000000fb 0000000000000000
ffff82d040312455
(XEN)    ffff831fd62d0130 0000000000000000 80000000efea5558
ffff831fe6cf7d98
(XEN)    ffff831fd62e9c70 ffff82d040256f1f 00001bd4efeac0e4
0000000000000000
(XEN)    0000000000000000 0000000000000000 0000000000000000
ffff831fe6cf7fff
(XEN)    0000000000000000 ffff82d040201915 ffff82d040466760
ffff82d040588f80
(XEN)    00001bd4efeace8c 0000000000000002 ffff831fd6718d90
ffff831fd6718de8
(XEN)    ffff831fd62cfcf8 ffff82d040588f80 0000000000000002
0000000000000002
(XEN)    0000000000000000 0000000000000048 0000000000000000
ffff831fe6cf7ef8
(XEN)    0000000000000048 000000fb00000000 ffff82d04028844a
000000000000e008
(XEN)    0000000000000246 ffff831fe6cf7e38 000000000000e010
00001bd4efeace8c
(XEN)    ffff82d04028884f 0000000000000000 0000000000000000
0000000000000000
(XEN)    00000000000000ff ffff831fd6718a10 ffff82d04025e884
0000000000000002
(XEN)    0000000000000002 ffff82d04046bda0 0000000000007fff
ffff82d040588f80
(XEN)    ffff82d040466760 ffff82d040302d71 ffff82d040589080
ffff82d040582210
(XEN) Xen call trace:
(XEN)    [<ffff82d04028a6f0>] R
arch/x86/cpu/mcheck/mce_amd.c#mc_ec2type.part.0+0/0x10
(XEN)    [<ffff82d04028a739>] S mc_amd_recoverable_scan+0x39/0x40
(XEN)    [<ffff82d04028d05d>] S mcheck_mca_logout+0x42d/0x840
(XEN)    [<ffff82d04028a3fc>] S
arch/x86/cpu/mcheck/amd_nonfatal.c#mce_amd_checkregs+0x1c/0x100
(XEN)    [<ffff82d040240ecc>] S smp_call_function_interrupt+0x4c/0x90
(XEN)    [<ffff82d040312455>] S do_IRQ+0x2a5/0x650
(XEN)    [<ffff82d040256f1f>] S
common/sched/credit2.c#csched2_schedule+0x45f/0x1740
(XEN)    [<ffff82d040201915>] S common_interrupt+0x135/0x150
(XEN)    [<ffff82d04028844a>] S
arch/x86/acpi/cpu_idle.c#acpi_idle_do_entry+0x8a/0x140
(XEN)    [<ffff82d04028884f>] S
arch/x86/acpi/cpu_idle.c#acpi_processor_idle+0x1ef/0x650
(XEN)    [<ffff82d04025e884>] S
common/sched/core.c#schedule+0x1c4/0x260
(XEN)    [<ffff82d040302d71>] S arch/x86/domain.c#idle_loop+0xc1/0x130
(XEN)    [<ffff82d040302cb0>] S arch/x86/domain.c#idle_loop+0/0x130
(XEN)    [<ffff82d040304f5c>] S context_switch+0x1ec/0x900
(XEN)
(XEN) ****************************************
(XEN) Panic on CPU 2:
(XEN) Xen BUG at arch/x86/cpu/mcheck/mce_amd.c:100
(XEN) ****************************************
(XEN)
(XEN) Reboot in five seconds...

Thank you,
Marian Krause

--=-Oc0YBA8r1jbH1OZhhzLI
Content-Disposition: attachment; filename="paniclog.txt"
Content-Transfer-Encoding: base64
Content-Type: text/plain; name="paniclog.txt"; charset="UTF-8"

KFhFTikgWGVuIEJVRyBhdCBhcmNoL3g4Ni9jcHUvbWNoZWNrL21jZV9hbWQuYzoxMDAKKFhFTikg
LS0tLVsgWGVuLTQuMjAuNS1wcmUgIHg4Nl82NCAgZGVidWc9biAgVGFpbnRlZDogICAgICBTIF0t
LS0tCihYRU4pIENQVTogICAgMgooWEVOKSBSSVA6ICAgIGUwMDg6WzxmZmZmODJkMDQwMjhhNmYw
Pl0gYXJjaC94ODYvY3B1L21jaGVjay9tY2VfYW1kLmMjbWNfZWMydHlwZS5wYXJ0LjArMC8weDEw
CihYRU4pIFJGTEFHUzogMDAwMDAwMDAwMDAxMDA0NiAgIENPTlRFWFQ6IGh5cGVydmlzb3IKKFhF
TikgcmF4OiAwMDAwMDAwMDAwMDAwMDAxICAgcmJ4OiAwMDAwMDAwMDAwMDAwNDQxICAgcmN4OiAw
MDAwMDAwMDAwMDAwMDAwCihYRU4pIHJkeDogMDAwMDAwMDAwMDAwMDAwMCAgIHJzaTogMDAwMDAw
MDAwMDAwMDAwMSAgIHJkaTogMDAwMDAwMDAwMDAwMDAwMAooWEVOKSByYnA6IDAwMDAwMDAwMDAw
MDAwMDEgICByc3A6IGZmZmY4MzFmZTZjZjdjMzggICByODogIGZmZmY4MmQwNDA1OWFmMDAKKFhF
Tikgcjk6ICAwMDAwMDAwMDAwMDAwMDAwICAgcjEwOiBmZmZmODMxZmU2Y2ZkMDAwICAgcjExOiAw
MDAwMDAwMDAwMDAwMDAwCihYRU4pIHIxMjogMDAwMDAwMDAwMDAwMDAxMCAgIHIxMzogZmZmZjgz
MWZkNjc0NDA0OCAgIHIxNDogZmZmZjgzMWZkNjcwN2I3MAooWEVOKSByMTU6IDAwMDAwMDAwMDAw
MDA0NDIgICBjcjA6IDAwMDAwMDAwODAwNTAwMzMgICBjcjQ6IDAwMDAwMDAwMDBiNTA2NjAKKFhF
TikgY3IzOiAwMDAwMDAxNDUwNGY0MDAwICAgY3IyOiAwMDAwN2Y4ODcxYTU2MGM4CihYRU4pIGZz
YjogMDAwMDAwMDAwMDAwMDAwMCAgIGdzYjogZmZmZjg4ODFiNzA4MDAwMCAgIGdzczogMDAwMDAw
MDAwMDAwMDAwMAooWEVOKSBkczogMDAyYiAgIGVzOiAwMDJiICAgZnM6IDAwMDAgICBnczogMDAw
MCAgIHNzOiBlMDEwICAgY3M6IGUwMDgKKFhFTikgWGVuIGNvZGUgYXJvdW5kIDxmZmZmODJkMDQw
MjhhNmYwPiAoYXJjaC94ODYvY3B1L21jaGVjay9tY2VfYW1kLmMjbWNfZWMydHlwZS5wYXJ0LjAp
OgooWEVOKSAgOTAgOTAgOTAgOTAgOTAgOTAgOTAgOTAgPDBmPiAwYiA5MCA5MCA5MCA5MCA5MCA5
MCA5MCA5MCA5MCA5MCA5MCA5MCA5MCA5MAooWEVOKSBYZW4gc3RhY2sgdHJhY2UgZnJvbSByc3A9
ZmZmZjgzMWZlNmNmN2MzODoKKFhFTikgICAgZmZmZjgyZDA0MDI4YTczOSBmZmZmODJkMDQwMjhk
MDVkIGZmZmY4MmQwNDA1ODMyZDAgZmZmZjgzMWZlNmQ5MWVhMAooWEVOKSAgICAwMDAwMDQ0MWVm
ZWE0YTAxIDAwMDAwMDAxNDA1ODIzMDEgZmZmZjgzMWZkNjcwN2Q3MCBmZmZmODMxZmU2ZDkxZWE4
CihYRU4pICAgIDAwMDEwMTAxMDAwMDAwMDAgMDAwMDAwMDAwMDAwMDAwMCAwMDAwMDAwMDAwMDAw
MDAwIGZmZmY4MzFmZTZjZjdjZTAKKFhFTikgICAgMDAwMDAwMDgwMDAwMDAwMSBmZmZmODMxZmU2
Y2ZkMDAwIGZmZmY4MmQwNDA1ODhmODAgMDAwMDAwMDAwMDAwMDAwMgooWEVOKSAgICAwMDAwMDAw
MDAwMDAwMGZiIDAwMDAwMDAwMDAwMDAwMDAgZmZmZjgyZDA0MDU4OGY4MCAwMDAwMDAwMDAwMDAw
MDAwCihYRU4pICAgIGZmZmY4MmQwNDAyOGEzZmMgZmZmZjgzMWZlNmNmN2Q0OCBmZmZmODMxZmQ2
MmU5YzcwIGZmZmY4MmQwNDA1ODhmODAKKFhFTikgICAgZmZmZjgyZDA0MDI0MGVjYyAwMDAwMDAw
MDAwMDAwMGZiIDAwMDAwMDAwMDAwMDAwMDAgZmZmZjgyZDA0MDMxMjQ1NQooWEVOKSAgICBmZmZm
ODMxZmQ2MmQwMTMwIDAwMDAwMDAwMDAwMDAwMDAgODAwMDAwMDBlZmVhNTU1OCBmZmZmODMxZmU2
Y2Y3ZDk4CihYRU4pICAgIGZmZmY4MzFmZDYyZTljNzAgZmZmZjgyZDA0MDI1NmYxZiAwMDAwMWJk
NGVmZWFjMGU0IDAwMDAwMDAwMDAwMDAwMDAKKFhFTikgICAgMDAwMDAwMDAwMDAwMDAwMCAwMDAw
MDAwMDAwMDAwMDAwIDAwMDAwMDAwMDAwMDAwMDAgZmZmZjgzMWZlNmNmN2ZmZgooWEVOKSAgICAw
MDAwMDAwMDAwMDAwMDAwIGZmZmY4MmQwNDAyMDE5MTUgZmZmZjgyZDA0MDQ2Njc2MCBmZmZmODJk
MDQwNTg4ZjgwCihYRU4pICAgIDAwMDAxYmQ0ZWZlYWNlOGMgMDAwMDAwMDAwMDAwMDAwMiBmZmZm
ODMxZmQ2NzE4ZDkwIGZmZmY4MzFmZDY3MThkZTgKKFhFTikgICAgZmZmZjgzMWZkNjJjZmNmOCBm
ZmZmODJkMDQwNTg4ZjgwIDAwMDAwMDAwMDAwMDAwMDIgMDAwMDAwMDAwMDAwMDAwMgooWEVOKSAg
ICAwMDAwMDAwMDAwMDAwMDAwIDAwMDAwMDAwMDAwMDAwNDggMDAwMDAwMDAwMDAwMDAwMCBmZmZm
ODMxZmU2Y2Y3ZWY4CihYRU4pICAgIDAwMDAwMDAwMDAwMDAwNDggMDAwMDAwZmIwMDAwMDAwMCBm
ZmZmODJkMDQwMjg4NDRhIDAwMDAwMDAwMDAwMGUwMDgKKFhFTikgICAgMDAwMDAwMDAwMDAwMDI0
NiBmZmZmODMxZmU2Y2Y3ZTM4IDAwMDAwMDAwMDAwMGUwMTAgMDAwMDFiZDRlZmVhY2U4YwooWEVO
KSAgICBmZmZmODJkMDQwMjg4ODRmIDAwMDAwMDAwMDAwMDAwMDAgMDAwMDAwMDAwMDAwMDAwMCAw
MDAwMDAwMDAwMDAwMDAwCihYRU4pICAgIDAwMDAwMDAwMDAwMDAwZmYgZmZmZjgzMWZkNjcxOGEx
MCBmZmZmODJkMDQwMjVlODg0IDAwMDAwMDAwMDAwMDAwMDIKKFhFTikgICAgMDAwMDAwMDAwMDAw
MDAwMiBmZmZmODJkMDQwNDZiZGEwIDAwMDAwMDAwMDAwMDdmZmYgZmZmZjgyZDA0MDU4OGY4MAoo
WEVOKSAgICBmZmZmODJkMDQwNDY2NzYwIGZmZmY4MmQwNDAzMDJkNzEgZmZmZjgyZDA0MDU4OTA4
MCBmZmZmODJkMDQwNTgyMjEwCihYRU4pIFhlbiBjYWxsIHRyYWNlOgooWEVOKSAgICBbPGZmZmY4
MmQwNDAyOGE2ZjA+XSBSIGFyY2gveDg2L2NwdS9tY2hlY2svbWNlX2FtZC5jI21jX2VjMnR5cGUu
cGFydC4wKzAvMHgxMAooWEVOKSAgICBbPGZmZmY4MmQwNDAyOGE3Mzk+XSBTIG1jX2FtZF9yZWNv
dmVyYWJsZV9zY2FuKzB4MzkvMHg0MAooWEVOKSAgICBbPGZmZmY4MmQwNDAyOGQwNWQ+XSBTIG1j
aGVja19tY2FfbG9nb3V0KzB4NDJkLzB4ODQwCihYRU4pICAgIFs8ZmZmZjgyZDA0MDI4YTNmYz5d
IFMgYXJjaC94ODYvY3B1L21jaGVjay9hbWRfbm9uZmF0YWwuYyNtY2VfYW1kX2NoZWNrcmVncysw
eDFjLzB4MTAwCihYRU4pICAgIFs8ZmZmZjgyZDA0MDI0MGVjYz5dIFMgc21wX2NhbGxfZnVuY3Rp
b25faW50ZXJydXB0KzB4NGMvMHg5MAooWEVOKSAgICBbPGZmZmY4MmQwNDAzMTI0NTU+XSBTIGRv
X0lSUSsweDJhNS8weDY1MAooWEVOKSAgICBbPGZmZmY4MmQwNDAyNTZmMWY+XSBTIGNvbW1vbi9z
Y2hlZC9jcmVkaXQyLmMjY3NjaGVkMl9zY2hlZHVsZSsweDQ1Zi8weDE3NDAKKFhFTikgICAgWzxm
ZmZmODJkMDQwMjAxOTE1Pl0gUyBjb21tb25faW50ZXJydXB0KzB4MTM1LzB4MTUwCihYRU4pICAg
IFs8ZmZmZjgyZDA0MDI4ODQ0YT5dIFMgYXJjaC94ODYvYWNwaS9jcHVfaWRsZS5jI2FjcGlfaWRs
ZV9kb19lbnRyeSsweDhhLzB4MTQwCihYRU4pICAgIFs8ZmZmZjgyZDA0MDI4ODg0Zj5dIFMgYXJj
aC94ODYvYWNwaS9jcHVfaWRsZS5jI2FjcGlfcHJvY2Vzc29yX2lkbGUrMHgxZWYvMHg2NTAKKFhF
TikgICAgWzxmZmZmODJkMDQwMjVlODg0Pl0gUyBjb21tb24vc2NoZWQvY29yZS5jI3NjaGVkdWxl
KzB4MWM0LzB4MjYwCihYRU4pICAgIFs8ZmZmZjgyZDA0MDMwMmQ3MT5dIFMgYXJjaC94ODYvZG9t
YWluLmMjaWRsZV9sb29wKzB4YzEvMHgxMzAKKFhFTikgICAgWzxmZmZmODJkMDQwMzAyY2IwPl0g
UyBhcmNoL3g4Ni9kb21haW4uYyNpZGxlX2xvb3ArMC8weDEzMAooWEVOKSAgICBbPGZmZmY4MmQw
NDAzMDRmNWM+XSBTIGNvbnRleHRfc3dpdGNoKzB4MWVjLzB4OTAwCihYRU4pCihYRU4pICoqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioKKFhFTikgUGFuaWMgb24gQ1BVIDI6
CihYRU4pIFhlbiBCVUcgYXQgYXJjaC94ODYvY3B1L21jaGVjay9tY2VfYW1kLmM6MTAwCihYRU4p
ICoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioKKFhFTikKKFhFTikgUmVi
b290IGluIGZpdmUgc2Vjb25kcy4uLgo=


--=-Oc0YBA8r1jbH1OZhhzLI--

