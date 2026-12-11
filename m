Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05332606A329
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/oZhSns
Received: from list by lists.xenproject.org with outflank-mailman.1525104.1711169 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8oU-0008Eg-Mc; Fri, 11 Dec 2026 22:10:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525104.1711169; Fri, 11 Dec 2026 22:10:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8oU-0008EF-JK; Fri, 11 Dec 2026 22:10:02 +0000
Received: by outflank-mailman (input) for mailman id 1525104;
 Fri, 11 Dec 2026 22:10:01 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xc8oT-0007uv-In
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:10:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8oS-00DHFP-SF
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 23:10:00 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c7465-bab6-0a2a0a5309dd-0a2a45049396-46
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:10:00 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c74b7-b57f-0a2a45040019-aceafc1fed5a-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 23:10:00 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E432402AE;
 Fri, 11 Dec 2026 22:09:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17B51F01562;
 Fri, 11 Dec 2026 22:09:55 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026998;
	bh=bpHa77FaSyF4K22L53hj/hED4KD55QFH4+tPe4VfaDQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=a/oZhSnscciZY3n/sE5lQfvllD//pHBVK1OL/bMoZdAJ2fBpnQaXZHCQHz8iDmViH
	 Fh6RJpEhACL2G+/YcS/i+NKdxQx+9fN+PEkAttwRtUwkQ3V0mNM0PiUtQxizrWNRh4
	 BIOB/6au6VsRq54YDCF4+wGcXtbw93iuk3W3VZoxYGkzgWJbzsGbRMHw9nbPQry7do
	 WUZWXkEmqC78eIA/9zSMUWSnytq8453vKHbXpulR407JueVkLEe09uUv/fLrn5ZDxR
	 fCuAUm/17QF8/Q1mPaJEgPF7t8XY6mGjyXHGluURdGXkTYvrPVGlt7+Kd99WdALTbk
	 FSUPb8BsaZnfQ==
Date: Fri, 11 Dec 2026 14:09:54 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
cc: xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Connor Davis <connojdavis@gmail.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Alejandro Vallejo <alejandro.garciavallejo@amd.com>, 
    Zhang Zheng <zhangzheng@iscas.ac.cn>, Denis Mukhin <dmukhin@ford.com>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Hiago De Franco <hfranco@baylibre.com>
Subject: Re: [PATCH v4 5/7] automation/qtb: add QTB framework README
In-Reply-To: <1796982378.8631fc262581453bbf619ec5b2062170.1a2647f111e000607d@vates.tech>
Message-ID: <839d734d-5dfd-6877-dacb-4cc438df0cc5@kernel.org>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech> <1796982378.8631fc262581453bbf619ec5b2062170.1a2647f111e000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ebf023/1797027000-502E4B50-97DC4E5F/0/0
X-purgate-type: clean
X-purgate-size: 6485
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Baptiste Le Duc wrote:
> Document the qtb riscv64 test framework in a README.
> 
> It covers:
>   - the core concepts: a test type is a pytest module under tests/, a test
>     is a function parametrizing the `machine` fixture with what it boots
>   - the source files layout
>   - the prerequisites and how to run the tests with pytest, with logs and
>     a JUnit report as CI does
>   - how to run them in the CI container
>   - how to add a test and how to add a new test type.
> 
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Reviewed-by: Hiago De Franco <hfranco@baylibre.com>


Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

with a couple of minor changes I'll make on commit:

- pass -p no:cacheprovider in the "what CI does" command, as the CI
  job does, so that no .pytest_cache is left in the tree
- wrap the lines over 80 columns

Also keep in mind that debian:13-riscv64-qtb is not pushed yet


> ---
> Changes in v4:
> - Add Reviewed-by from Hiago.
> - Drop the Assisted-by: tag, which has been removed from the contribution
>   rules.
> ---
> Changes in v3:
> - Rewrite for the pytest-based framework.
> ---
>  automation/scripts/qtb/riscv/README.md | 127 +++++++++++++++++++++++++++++++++
>  1 file changed, 127 insertions(+)
> 
> diff --git a/automation/scripts/qtb/riscv/README.md b/automation/scripts/qtb/riscv/README.md
> new file mode 100644
> index 0000000000..f074a70c4a
> --- /dev/null
> +++ b/automation/scripts/qtb/riscv/README.md
> @@ -0,0 +1,127 @@
> +qtb riscv64 test framework
> +==========================
> +
> +A small pytest framework built on qtb (QEMU Test Bench), a Python package that
> +controls a QEMU process over QMP and qtest and gives access to its consoles.
> +Each test drives Xen and its guests through these interfaces and turns what
> +it observes into a pass/fail verdict.
> +
> +Prerequisites
> +-------------
> +
> +- `qemu.qtb`: the QEMU Test Bench Python package. It is not upstream yet, so
> +  install it with its `[qtb]` extra (which pulls `pexpect`) from the `python/`
> +  directory of the `QEMU_REPO` fork, at the `QEMU_COMMIT` pinned in
> +  `automation/build/debian/13-riscv64-qtb.dockerfile`.
> +- `pytest`.
> +- `qemu-system-riscv64` in PATH, with its bundled OpenSBI.
> +- A riscv64 `xen` binary, in the directory given with `--binaries-dir`.
> +
> +The simplest way to get the Python ones is to use the CI container, see
> +"Running in the container" below.
> +
> +Running the tests
> +-----------------
> +
> +Run from the top level of the source tree, as CI does. Here the binaries are
> +in `binaries/`:
> +
> +```
> +T=automation/scripts/qtb/riscv/tests
> +
> +# List every test:
> +python3 -m pytest $T --collect-only -q
> +
> +# Run every test, one file, one test, or by name substring:
> +python3 -m pytest $T --binaries-dir binaries
> +python3 -m pytest $T/test_console.py --binaries-dir binaries
> +python3 -m pytest $T/test_console.py::test_host_boot --binaries-dir binaries
> +python3 -m pytest $T -k 1pcpu --binaries-dir binaries
> +
> +# With logs and per-test results as JUnit XML (what CI does):
> +python3 -m pytest $T --binaries-dir binaries --log-dir qtb-logs \
> +    --junitxml tests-junit.xml
> +```
> +
> +pytest finds the `qtb` package on its own, as `automation/scripts/` is the
> +first directory above the tests without an `__init__.py`.
> +
> +The `machine` fixture understands the following options.
> +
> +- `--binaries-dir DIR`: The directory holding the binaries. It is required to
> +  boot a test.
> +
> +- `--log-dir DIR`: The directory collecting the logs, in one
> +  `<module>/<test>/` subdirectory per test. It holds QEMU's stdout/stderr
> +  (`riscv64-qtest-<pid>.log`, named after the host) and Xen's console as
> +  `con0.log`. Without it, no logs are written.
> +
> +`--log-cli-level=DEBUG` shows the debug logs live.
> +
> +Running in the container
> +------------------------
> +
> +Build the CI container once, then run the tests in it with `containerize`,
> +which mounts the Xen tree as the working directory. In this example, we assume
> +the binaries were copied to `binaries/` at the top of the tree.
> +
> +```
> +make -C automation/build debian/13-riscv64-qtb
> +CONTAINER=trixie-riscv64-qtb ./automation/scripts/containerize \
> +    python3 -m pytest automation/scripts/qtb/riscv/tests --binaries-dir binaries
> +```
> +
> +Layout
> +------
> +
> +```
> +qtb/env.py                   QtbEnv: directories handed to each host
> +qtb/utils.py                 Generic helpers, not riscv specific
> +
> +qtb/riscv/                   This framework
> +  machine.py                 HostConfig: what a host boots; RiscvTestMachine:
> +                             QEMU command line, console helpers
> +
> +  tests/                     The QEMU tests, one module per test type
> +    conftest.py              `machine` fixture and its options
> +    test_console.py          console-test
> +```
> +
> +Test types and tests
> +--------------------
> +
> +A test type is one module under `tests/`. Each test is a short function
> +taking the `machine` fixture, which it parametrizes indirectly with the
> +pCPU counts it runs on:
> +
> +```
> +@pytest.mark.parametrize(
> +    "machine",
> +    [pytest.param(1, id="1pcpu")],
> +    indirect=True,
> +)
> +def test_a(machine):
> +    ...
> +```
> +
> +Before the test body runs, the `machine` fixture launches QEMU with Xen. Once
> +the test body returns, QEMU is shut down.
> +
> +An exception raised before the test body (a bad parameter, a missing binary,
> +QEMU not starting) is reported by pytest and JUnit as an *error*. An
> +exception raised in the test body (an `expect_console` timing out) is
> +reported as a *failure*.
> +
> +Adding a test
> +-------------
> +
> +Add a function to the module of the test type, parametrize `machine`
> +indirectly with the machines it runs on, and check their consoles.
> +
> +Adding a test type
> +------------------
> +
> +Add `tests/test_<type>.py`, holding the logic of the type in one function
> +that takes the machine and the parameters of the type, and the tests that
> +call it. Host-side helpers shared between types go to `RiscvTestMachine` or
> +`machine.py`. State the requirements of the type in the module docstring.
> 
> -- 
> 2.56.1
> 

