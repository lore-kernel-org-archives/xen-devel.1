Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424FE606A32D
	for <xen-devel@archiver.kernel.org>; Sat, 19 Dec 2026 01:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=EQLScOBs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kyouzM0S
Received: from list by lists.xenproject.org with outflank-mailman.1541342.1718600 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xejQG-0002Cj-4K; Sat, 19 Dec 2026 01:39:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1541342.1718600; Sat, 19 Dec 2026 01:39:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xejQG-0002Cc-1J; Sat, 19 Dec 2026 01:39:44 +0000
Received: by outflank-mailman (input) for mailman id 1541342;
 Sat, 19 Dec 2026 01:39:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ben@invisiblethingslab.com>) id 1xejQE-0002CW-DR
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 01:39:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xejQD-00GVXb-C3
 for xen-devel@lists.xenproject.org; Sat, 19 Dec 2026 02:39:41 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ben@invisiblethingslab.com>)
 id 6b25e02c-8faa-0a2a0a5109dd-0a2a450aa19c-8
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 02:39:41 +0100
Received: from [202.12.124.151] (helo=fout-b8-smtp.messagingengine.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ben@invisiblethingslab.com>)
 id 6b25e05b-f2d2-0a2a450a0019-ca0c7c97ad73-3
 for <xen-devel@lists.xenproject.org>; Sat, 19 Dec 2026 02:39:40 +0100
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.stl.internal (Postfix) with ESMTP id 321B61D0005F
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 20:39:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 20:39:39 -0500
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 20:39:38 -0500 (EST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=fm1 header.d=invisiblethingslab.com header.i="@invisiblethingslab.com" header.h="Cc:Content-Type:Date:From:Message-ID:MIME-Version:Subject:To"; dkim=pass header.s=fm1 header.d=messagingengine.com header.i="@messagingengine.com" header.h="Cc:Content-Type:Date:Feedback-ID:From:Message-ID:MIME-Version:Subject:To:X-ME-Proxy:X-ME-Sender"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797644379; x=1797730779; bh=Zo
	/aupUtt71uwdcACJ8blR2uM9oFR3teT79Bz2BZBpg=; b=EQLScOBsg7+An8lnIu
	6c2zwRgxIpXcYr+/1h86CD+y+pk6NtEs51SQthbCvQjh8kzHLpl6nAMNN5QhjlR4
	atLE2MPHy6IHliDgoP68D1MXpVz0F3waxAYVuX6Gt62ltE0oiMUQO6uJeFyXhaAb
	xgPYN4ISnAZVeOa6tJnhvJ1IAhcw7lD3iJyCxRi3y1IuLeMNAu1n4Ss235ikngNr
	zoenq+LQTfhh6y2aVyl4MKElOOsOycbHChJfjZ4ddZZf/2BDIcIWNs1d1+lSAJW9
	wZAZcqYKcNFe2V5PzbRAPDB7++hYWqYLop4vqlyQe1Fwu7BfSM1emfOPorJqsTmF
	RSzA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797644379; x=
	1797730779; bh=Zo/aupUtt71uwdcACJ8blR2uM9oFR3teT79Bz2BZBpg=; b=k
	youzM0SiAz5VeQuqLuxEnEuFG7hWy5cj9aHbauEdChZchHXhyppB4irFhlOjo38g
	h77z+QxgoGxbhXnGRXJyK8x9wKpKTsqMc12+905HeCiwF1ZemsPvirV2wLe0iN3e
	XzmQy8EkE8EtfFTHgzm+gHapRoZK7OqZo/dILtXKfE0tiZGuNw7nxnwhIokiNWhs
	ARPK/gJIcnzsyUhV5kfVYiislBLLQu8klTXLcOpROirOZazDJXJmy1czl2rEUbg1
	5Wlna3rSKZlkyL4pFE/mCXa6Rmm3WSEisqY05rwObO94xGd3uBPHoSE14JrBZyPy
	Mot6QT3NV1FYS7LfKcnzg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797644379; d=invisiblethingslab.com;
	mf=PGJlbkBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHhlbi1kZXZlbEBsaXN0cy54ZW5wcm9qZWN0Lm9yZz4=;
	s=fm1:rsa-sha256:qPx7aYOkJKDXmERVpBDYYiQOPuI3byYHcgUBMC2uuDFSGyj
	BucuML/50iWgEbwPJY5xYBU7eVlthm071JbrQAp3zm57/mjORhAzw8E7GNa7W4pl
	QLRYphr2jTucCFePqS7L6G+ZJ5Cu9w5E7yVTLu8jyY49GGzpQX4keYGXXrhIceVA
	QoUkb5JP5qGsIpbBuZqjwceOn74jnBdGc2od+LEj4oOpjyU767Hf4fI5EuxnIiLc
	Kdsy+3P0aF0V4WIB28QrEGFuaO5v/6svdbrD5gJrOeIALKb2v9TgO75R2lJFZCLR
	JOnVQHBX5ec8lGbKzb9K+xRBR7PIti/bhUF+9DA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:6w1QSCtGdsw3yDzFKuZCdRfkyvwYijsAZ6SOthDVpOk=:VAflmN3tq0WxVmyjrGNY3hZUpx6bmeu6+fudn7cWFiM=;
X-ME-Sender: <xms:WuAla7bo-I6I5kaQbzjTRAikwqMjFPMtrSURouPY7HcZJkkxbgaT4w>
    <xme:WuAlawY5arWmm8rW5ISBMURkRa3M6UEkxiBX8idJxLF7VXJzIUUrHve4-kF8HMPno
    2AguA7u6nPKwoZTPaNov76A_Hwpqn053NPHyFDEUPpDnAS2QSED>
X-ME-Received: <xmr:WuAla7mhRqcv3qNiCccmrbuA0sjjVHl-fmSktG5ZPLva0l8IR-px9ATRmJ7EGSTm8kmSdxtCYSpES4o>
X-ME-Proxy-Cause: dmFkZTGrOEoVCEgDTcRkajIALCEr/BaKzGqXzD6LfCZhoMoWGOS5Z79fC6QHOsPO4eMN96
    2g9tRNn3Zw5/9BX79ZgLGcPggzPCTXFFft0LTTBniApSo3LRJ8IVjeNJ71KzDOxyLPl90t
    OE9ue2UttAIY6zwLdoiPkm3BT3RXCma07DTRcsGOLJa8mBl/hk1E9E/tETFcQfkhmJjgqe
    HVD520D3tO235RN2TVgYLU7z/rrN3TxBGxuzSZJuUbSssGaPRogQaSDErhKVWlsH2/5U5Y
    oIyGycW0pb28M26B8N8U1RYKqNqg65TIahZk3FnmAMSpYXL3JRJ8ZJtrvWChfrAjAGUhSi
    vbHrRGwpMcLIuM5aa/AJp98VJmHKMD8dtGiGk40ex3UOdhpdAdkEIvAkNCJu/KtveTwszj
    MbcoWoA50RNfGUpsyfyKo3tboAO0T0ylTyHI4nkjHelf76wm4flXBUgovNcn8jxM+i0haJ
    9ayp3N7H9lnYJ8v64Z8CuC5XfJSN/QiN2SnofGkEfDwm6BGH0sOgn8PIpzRzPvqFptFhc7
    P9dqd/8jR1co2XbBKnnPJWr+3sXn35nSaIPEo6vN874gpSkjyw0aumaC1STmL2mGXJfP0z
    2IKRQWcj42kRBHXyRVKSQRU4jyxeKjIYwEwcS49f0V5LtPbYeGkJtILw8OdA
X-ME-Proxy: <xmx:WuAla8xaxVo6z-yx3C5VSGQfGZW-Efey7jf42e4OdXMDKfje_VWPOA>
    <xmx:WuAla5NucXvsnacuwnDejR1m7Dw35nWoQZzdZTpzhywLCV-WtvG2Ag>
    <xmx:WuAlawQSwH92eWfnK-H6eb9IJbsstjV6cVS8lwmDiJV_zbRWd9QDag>
    <xmx:WuAla3b2O-S0hx15uqfl9yuEnkaLZRBVwf8XhEoGdrN--K19Oa7oaA>
    <xmx:W-AlazcN1W_NqDd2Plknz7EL2XUv7ID6lq_tonGVbjiWcfO0bIf1jgi9>
Feedback-ID: iee06481b:Fastmail
Date: Sat, 19 Dec 2026 02:39:30 +0100
From: Ben Grande <ben@invisiblethingslab.com>
To: xen-devel@lists.xenproject.org
Cc: marmarek@invisiblethingslab.com
Subject: Uncooperative domain tricks shutdown control
Message-ID: <ayXgSreE0VA-bgrA@ThlF9djB>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="NrMt8Riud2T9uR5h"
Content-Disposition: inline
X-purgate-ID: tlsNG-4011c0/1797644381-59FDECFC-50DCF949/0/0
X-purgate-type: clean
X-purgate-size: 10164
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--NrMt8Riud2T9uR5h
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Date: Sat, 19 Dec 2026 02:39:30 +0100
From: Ben Grande <ben@invisiblethingslab.com>
To: xen-devel@lists.xenproject.org
Cc: marmarek@invisiblethingslab.com
Subject: Uncooperative domain tricks shutdown control

Hi,

This is my first message to xen-devel. I hope to have formatted things
properly and made the message clear.

I am getting weird results with the shutdown behavior. In our (Qubes)
case, it is fine if domain is uncooperative and refuses to shutdown and
returns non-zero exit code, we can react to the return code and retry at
a later time, or destroy the domain. However, I am seeing some cases
where domain swallows/ignores the shutdown request, but `xl` returns `0`
as if it succeeded. In other cases, it does shutdown, but isn't
destroyed at the end of the shutdown sequence.

In the examples, I will be using an HVM to demonstrate, because I can
resume from OS suspend using `xl trigger hvm power`.


Domain shuts down, but isn't destroyed
--------------------------------------

If I suspend, attempt shutdown, and later resume, it half "works",
console says it powered down, but domain stays in state `---s--`
`(shutdown)`, instead of destroying the domain at the end. This is
undesirable on our side.

	dom0$ xl suspend hvm

	# hvm console
	Freezing user space processes
	Freezing user space processes completed (elapsed 0.001 seconds)
	OOM killer disabled.
	Freezing remaining freezable tasks
	Freezing remaining freezable tasks completed (elapsed 0.000 seconds)
	xen:manage: Using freeze/restore/thaw for sleep/wakeup

	dom0$ xl shutdown -F hvm
	Shutting down domain 66
	# Hangs here

	dom0$ xenstore-read /local/domain/$(xl domid hvm)/control/shutdown
	poweroff

	dom0$ xl resume hvm

	# hvm console
	xen:grant_table: Grant tables using version 1 layout
	OOM killer enabled.
	Restarting tasks: Starting
	Restarting tasks: Done
	...
	systemd-logind[568]: The system will power off now!
	...
	Reached target final.target - Late Shutdown Services.
	systemd[1]: Reached target umount.target - Unmount All Filesystems.
	Finished systemd-poweroff.service - System Power Off.
	systemd[1]: Reached target final.target - Late Shutdown Services.
	Reached target poweroff.target - System Power Off.
	systemd[1]: systemd-poweroff.service: Deactivated successfully.
	systemd[1]: Finished systemd-poweroff.service - System Power Off.
	systemd[1]: Reached target poweroff.target - System Power Off.
	systemd[1]: Shutting down.
	systemd-shutdown[1]: Syncing filesystems and block devices.
	systemd-shutdown[1]: Sending SIGTERM to remaining processes...
	systemd-journald[224]: Received SIGTERM from PID 1 (systemd-shutdow).
	systemd-shutdown[1]: Sending SIGKILL to remaining processes...
	systemd-shutdown[1]: Unmounting file systems.
	...
	systemd-shutdown[1]: All filesystems unmounted.
	systemd-shutdown[1]: Deactivating swaps.
	systemd-shutdown[1]: All swaps deactivated.
	systemd-shutdown[1]: Detaching loop devices.
	systemd-shutdown[1]: All loop devices detached.
	systemd-shutdown[1]: Stopping MD devices.
	systemd-shutdown[1]: All MD devices stopped.
	systemd-shutdown[1]: Detaching DM devices.
	systemd-shutdown[1]: All DM devices detached.
	systemd-shutdown[1]: All filesystems, swaps, loop devices, MD devices and =
DM devices detached.
	systemd-shutdown[1]: Syncing filesystems and block devices.
	systemd-shutdown[1]: Powering off.
	ACPI: PM: Preparing to enter system sleep state S5
	reboot: Power down

	dom0$ xenstore-read /local/domain/$(xl domid hvm)/control/shutdown
	# nothing

	# xc.domain_getinfo(72, 1)
	[{'domid': 72, 'online_vcpus': 1, 'max_vcpu_id': 1, 'hvm': 1, 'dying': 0, =
'crashed': 0, 'shutdown': 1, 'paused': 0, 'blocked': 0, 'running': 0, 'mem_=
kb': 3574584, 'cpu_time': 27621532876, 'maxmem_kb': 3591948, 'ssidref': 0, =
'shutdown_reason': 0, 'cpupool': 0, 'handle': [196, 65, 243, 179, 228, 145,=
 68, 128, 155, 96, 76, 220, 199, 175, 178, 84]}]


Domain ignores shutdown
-----------------------

If I suspend from inside the domain, attempt to shutdown, and power on
the domain, it wakes up from suspend, but ignores the shutdown request.
`xl` return code is 0. Also undesirable, a non-zero- return code would
be safer.

	hvm$ echo freeze >/sys/power/state

	# hvm console
	PM: suspend entry (s2idle)
	Filesystems sync: 0.008 seconds
	Freezing user space processes
	Freezing user space processes completed (elapsed 0.002 seconds)
	OOM killer disabled.
	Freezing remaining freezable tasks
	Freezing remaining freezable tasks completed (elapsed 0.000 seconds)
	PM: suspend devices took 0.073 seconds

	dom0$ xenstore-read /local/domain/$(xl domid hvm)/control/shutdown
	# nothing

	dom0$ xl shutdown -F hvm
	# Hangs expectedly

	dom0$ xenstore-read /local/domain/$(xl domid hvm)/control/shutdown
	poweroff

	dom0$ xl trigger hvm power

	PM: resume devices took 0.073 seconds
	OOM killer enabled.
	Restarting tasks: Starting
	Restarting tasks: Done
	random: crng reseeded on system resumption
	PM: suspend exit

	dom0$ xenstore-read /local/domain/$(xl domid hvm)/control/shutdown
	# nothing


Domain shutdown times out
-------------------------

If I don't trigger power after freeze, `xl` times out. That is fine for
me, as it returns non-zero exit code. Attempting to power on the domain
does shutdown the domain and destroys it, possibly because the
control/shutdown remained "poweroff". This behavior seems fine.

	 hvm$ echo freeze >/sys/power/state

	dom0$ xl shutdown -F hvm
	Shutting down domain 66
	# Hangs here
	libxl: error: libxl_domain.c:887:pvcontrol_cb: guest didn't acknowledge co=
ntrol request: -9
	shutdown failed (rc=3D-9)

	dom0$ xenstore-read /local/domain/$(xl domid hvm)/control/shutdown
	poweroff

	dom0$ xl trigger hvm power

	# hvm console
	PM: resume devices took 0.068 seconds
	OOM killer enabled.
	Restarting tasks: Starting
	Restarting tasks: Done
	random: crng reseeded on system resumption
	PM: suspend exit
	...
	systemd[1]: Shutting down.
	systemd-shutdown[1]: Syncing filesystems and block devices.
	systemd-shutdown[1]: Sending SIGTERM to remaining processes...
	systemd-journald[222]: Received SIGTERM from PID 1 (systemd-shutdow).
	qubesdb-daemon[257]: terminating
	systemd-udevd[308]: Failed to remove file descriptor "config-serialization=
" from the store, ignoring: Connection refused
	systemd-shutdown[1]: Sending SIGKILL to remaining processes...
	systemd-shutdown[1]: Unmounting file systems.
	...


Details
-------

HVM domain kernelopts:

	swiotlb=3D2048 xen_scrub_pages=3D0 systemd.journald.forward_to_console=3D1=
 systemd.journald.max_level_console=3Ddebug sysctl.vm.mem_profiling=3D1 no_=
console_suspend

HVM OS: Fedora 44

HVM packages (Qubes build):

	$ dnf list --installed | grep xen
	edk2-ovmf-xen.noarch                                 20260812-10.fc44     =
               updates
	qubes-libvchan-xen.x86_64                            4.2.8-1.7.fc44       =
               qubes-testing
	xen-hypervisor.x86_64                                4.21.2-6.fc44        =
               updates
	xen-libs.x86_64                                      4.21.2-6.fc44        =
               updates
	xen-licenses.x86_64                                  4.21.2-6.fc44        =
               updates
	xen-runtime.x86_64                                   4.21.2-6.fc44        =
               updates


Default control values:

	dom0:~$ xenstore-ls /local/domain/$(xl domid hvm)/control
	shutdown =3D ""
	feature-poweroff =3D "1"
	feature-reboot =3D "1"
	feature-suspend =3D "1"
	feature-s3 =3D ""
	feature-s4 =3D ""
	sysrq =3D ""
	platform-feature-multiprocessor-suspend =3D "1"
	platform-feature-xs_reset_watches =3D "1"

xl info:

	host                   : dom0
	release                : 7.4.0-0.rc6.1.qubes.1001.fc41.x86_64
	version                : #1 SMP PREEMPT_DYNAMIC Mon Dec  7 12:31:57 UTC 20=
26
	machine                : x86_64
	nr_cpus                : 16
	max_cpu_id             : 21
	nr_nodes               : 1
	cores_per_socket       : 16
	threads_per_core       : 1
	cpu_mhz                : 2995.191
	hw_caps                : bfebfbff:77fafbff:2c100800:00000121:0000000f:239c=
27eb:994007ac:00000100
	virt_caps              : pv hvm hvm_directio pv_directio hap iommu_hap_pt_=
share vmtrace gnttab-v1
	total_memory           : 16020
	free_memory            : 184
	sharing_freed_memory   : 0
	sharing_used_memory    : 0
	outstanding_claims     : 0
	free_cpus              : 0
	xen_major              : 4
	xen_minor              : 22
	xen_extra              : .0
	xen_version            : 4.22.0
	xen_caps               : xen-3.0-x86_64 hvm-3.0-x86_32 hvm-3.0-x86_32p hvm=
-3.0-x86_64
	xen_scheduler          : credit2
	xen_pagesize           : 4096
	platform_params        : virt_start=3D0xffff800000000000
	xen_changeset          :
	xen_commandline        : placeholder console=3Dvga,xhci loglvl=3Dall guest=
_loglvl=3Dall dbgp=3Dxhci@pci00:14.0,share=3Dyes noreboot sync_console dom0=
_mem=3Dmin:1024M dom0_mem=3Dmax:4096M ucode=3Dscan smt=3Doff gnttab_max_fra=
mes=3D2048 gnttab_max_maptrack_frames=3D4096 no-real-mode edd=3Doff
	cc_compiler            : gcc (GCC) 14.3.1 20251022 (Red Hat 14.3.1-4)
	cc_compile_by          : mockbuild
	cc_compile_domain      : [unknown]
	cc_compile_date        : Tue Dec  8 00:00:00 UTC 2026
	build_id               : 0996e8ad9f9b3b3cc52d4f59fe29404eec3576d5
	xend_config_format     : 4

--=20
Best regards,
Benjamin Grande
Invisible Things Lab

--NrMt8Riud2T9uR5h
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEARYKAB0WIQRklnEdsUUe50UmvUUbcxS/DMyWhwUCayXgUwAKCRAbcxS/DMyW
h+zbAP0TK5nYlk3MBtI87rwDo6c02+TIcWqJbYAFCN4DIUYBwgD/WjW5WTpQX0pj
aldwf10dZWKlAsJ8hInJimea21mgLws=
=ygL6
-----END PGP SIGNATURE-----

--NrMt8Riud2T9uR5h--

