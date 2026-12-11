Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D63606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwHS8E1Q
Received: from list by lists.xenproject.org with outflank-mailman.1525088.1711152 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8cn-0003wB-Fs; Fri, 11 Dec 2026 21:57:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525088.1711152; Fri, 11 Dec 2026 21:57:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc8cn-0003w4-Cl; Fri, 11 Dec 2026 21:57:57 +0000
Received: by outflank-mailman (input) for mailman id 1525088;
 Fri, 11 Dec 2026 21:57:56 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xc8cm-0003vw-B6
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:57:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc8cl-007ZMy-H7
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 22:57:55 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c71a7-bab6-0a2a0a5309dd-0a2a4508ba44-20
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:57:55 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1c71e1-f659-0a2a45080019-aceafc1feb7e-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 22:57:55 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0FA5244175;
 Fri, 11 Dec 2026 21:57:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0B41F01562;
 Fri, 11 Dec 2026 21:57:50 +0000 (UTC)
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
	s=k20260515; t=1797026272;
	bh=IjAOO6zx60NucKRdc9c3VU79muEMwKMbOvAEVN62aYg=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ZwHS8E1QJ5HjjhICQARz8ITJTGPMS/9GtturTPHB2SzbenDoa587T+kTaiZQqMDRh
	 GIuq1TnR8OeqMInNp6N7YTauH1E8QF0LYzlaNVKagN+2cXuzGQhnKDjFyo77U0Hokm
	 MS9vSnAAqMRVFiZbvGVxQjPPlt/lANTEufuBjfxe1EdujcgTTGVWUYHj0y4tkffpMy
	 pbhVhDhSQDCP/d0tsTn8EcemqXluaxGZzCju8BiHGzqOCDyQpwz+fzsxNZSbHpBSqt
	 j2hRA5kHhjwkUWKfiF5sKVh92ArVXR4h/WdP19BJu6xhfqX4hpYdGh6s8tKvr0lrsl
	 +WwtSLaHeHSig==
Date: Fri, 11 Dec 2026 13:57:49 -0800 (PST)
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
Subject: Re: [PATCH v4 3/7] automation/qtb: add the QTB machine for riscv64
In-Reply-To: <1796982377.8631fc262581453bbf619ec5b2062170.1a2647f0c7d000607d@vates.tech>
Message-ID: <6792b460-a778-a7da-28e8-9893671e8397@kernel.org>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech> <1796982377.8631fc262581453bbf619ec5b2062170.1a2647f0c7d000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797026275-CDF4787B-E262494F/0/0
X-purgate-type: clean
X-purgate-size: 8238
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, Baptiste Le Duc wrote:
> The QTB (QEMU Test Bench) Python package drives a QEMU process over QMP and
> qtest through QtbMachine, which leaves the QEMU binary (_resolve_binary())
> and the machine part of its command line (_machine_args()) to a subclass.
> 
> Add RiscvTestMachine, the riscv64 implementation of QtbMachine, with:
>   - HostConfig, the test-agnostic description of the host (Xen) to boot:
>     for now, the pCPU count and the RAM size.
>   - The QEMU command line that boots Xen on the virt machine in
>     aia=aplic-imsic mode, using the distribution's qemu-system-riscv64,
>     found in PATH, and the OpenSBI it bundles. Xen is resolved from the
>     binaries directory before QEMU starts, so a missing one fails the
>     test without launching QEMU for nothing.
>   - expect_console() waits for a string on a console and turns a timeout or
>     a closed console into an AssertionError, which pytest reports as a test
>     failure.
>   - Xen's console is mirrored to stdout, so a failing test shows where Xen
>     stopped without fetching its log from the artifacts.
> 
> QtbEnv (qtb/env.py) holds the directories shared by every test, and
> qtb/utils.py holds the generic path helpers.
> 
> Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> Reviewed-by: Hiago De Franco <hfranco@baylibre.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>

with a couple of minor changes I can make on commit:

- env.py: drop "prepared by the launcher" from the docstrings
- machine.py: the console parameter of expect_console() should be
  "GuestConsoleSession | None"
- machine.py, utils.py: wrap the three lines over 80 columns


> ---
> The machine is unused on its own: the pytest fixture booting it and the
> first test come in the next patch.
> ---
> Changes in v4:
> - Add Reviewed-by from Hiago.
> - Drop the Assisted-by: tag, which has been removed from the contribution
>   rules.
> ---
> Changes in v3:
> - New patch, split out of v2 "automation/qtb: add Python QTB framework
>   with the console-test type".
> - Mirror Xen's console to stdout, so pytest shows it in the report of a
>   failing test.
> - Map pexpect timeouts and EOF to AssertionError (a pytest failure)
>   instead of a dedicated TestFailure exception.
> - Keep the host at 2GB.
> - Drop the Jinja2 host device tree.
> ---
>  automation/scripts/qtb/__init__.py       |  2 +
>  automation/scripts/qtb/env.py            | 15 ++++++
>  automation/scripts/qtb/riscv/__init__.py |  2 +
>  automation/scripts/qtb/riscv/machine.py  | 92 ++++++++++++++++++++++++++++++++
>  automation/scripts/qtb/utils.py          | 15 ++++++
>  5 files changed, 126 insertions(+)
> 
> diff --git a/automation/scripts/qtb/__init__.py b/automation/scripts/qtb/__init__.py
> new file mode 100644
> index 0000000000..a0e6e76cb2
> --- /dev/null
> +++ b/automation/scripts/qtb/__init__.py
> @@ -0,0 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +"""QTB (QEMU Test Bench) test frameworks."""
> diff --git a/automation/scripts/qtb/env.py b/automation/scripts/qtb/env.py
> new file mode 100644
> index 0000000000..7887d6af23
> --- /dev/null
> +++ b/automation/scripts/qtb/env.py
> @@ -0,0 +1,15 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +"""Run environment prepared by the launcher and shared by every test."""
> +
> +from __future__ import annotations
> +
> +from dataclasses import dataclass
> +from pathlib import Path
> +
> +
> +@dataclass(frozen=True)
> +class QtbEnv:
> +    """Directories prepared by the launcher and shared by every test."""
> +
> +    binaries_dir: Path  # Build artifacts (xen, ...) the hosts boot.
> +    log_dir: Path | None = None  # Logs, kept after the run.
> diff --git a/automation/scripts/qtb/riscv/__init__.py b/automation/scripts/qtb/riscv/__init__.py
> new file mode 100644
> index 0000000000..7a0218c73c
> --- /dev/null
> +++ b/automation/scripts/qtb/riscv/__init__.py
> @@ -0,0 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +"""QTB riscv64 test framework package."""
> diff --git a/automation/scripts/qtb/riscv/machine.py b/automation/scripts/qtb/riscv/machine.py
> new file mode 100644
> index 0000000000..1c5e3b0d9e
> --- /dev/null
> +++ b/automation/scripts/qtb/riscv/machine.py
> @@ -0,0 +1,92 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +"""QtbMachine for riscv64."""
> +
> +from __future__ import annotations
> +
> +import shutil
> +from collections.abc import Sequence
> +from dataclasses import dataclass
> +
> +import pexpect
> +from qemu.qtb import GuestConsoleSession
> +from qemu.qtb import QtbMachine
> +
> +from qtb.env import QtbEnv
> +from qtb.utils import resolve_under
> +
> +
> +@dataclass(frozen=True)
> +class HostConfig:
> +    """The test-agnostic description of what to boot."""
> +
> +    pcpu: int
> +    memory: int = 2048  # MB
> +
> +
> +class RiscvTestMachine(QtbMachine):
> +    arch_name = "riscv64"
> +    gdb_arch = "riscv:rv64"
> +
> +    qemu_bin = "qemu-system-riscv64"
> +
> +    def __init__(
> +        self,
> +        host_config: HostConfig,
> +        *,
> +        env: QtbEnv,
> +    ) -> None:
> +        self.host = host_config
> +        self.env = env
> +        # Resolved before QEMU starts, so a missing binary fails early.
> +        self.xen = resolve_under("xen", env.binaries_dir)
> +        super().__init__(
> +            memory=self.host.memory,
> +            cpus=self.host.pcpu,
> +            mirror_console=True,
> +            # Default expect timeout
> +            timeout=30,
> +            log_dir=str(env.log_dir) if env.log_dir else None,
> +        )
> +
> +    # Implements QtbMachine._machine_args()
> +    def _machine_args(self, memory: int, cpus: int) -> Sequence[str]:
> +        machine_opt = "virt,aia=aplic-imsic"
> +        cpu_opt = "rv64,svpbmt=on"
> +        return [
> +            "-M",
> +            machine_opt,
> +            "-cpu",
> +            cpu_opt,
> +            "-smp",
> +            str(cpus),
> +            "-m",
> +            str(memory),
> +            "-kernel",
> +            str(self.xen),
> +        ]
> +
> +    # Implements QtbMachine._resolve_binary()
> +    @classmethod
> +    def _resolve_binary(cls) -> str:
> +        qemu = shutil.which(cls.qemu_bin)
> +        if qemu is None:
> +            raise FileNotFoundError(f"{cls.qemu_bin} not found in PATH")
> +        return qemu
> +
> +    def get_host_console(self) -> GuestConsoleSession | None:
> +        return self.console
> +
> +    @staticmethod
> +    def expect_console(
> +        console: GuestConsoleSession, expected: str, timeout: int
> +    ) -> None:
> +        """Wait for `expected` on console and fail if it does not show up
> +        within `timeout`, which overrides the default one from QtbMachine."""
> +        if console is None:
> +            raise RuntimeError("Xen console not wired up, host not launched?")
> +        try:
> +            console.expect_exact(expected, timeout=timeout)
> +        except pexpect.TIMEOUT:
> +            raise AssertionError(f"{expected!r} not seen within {timeout}s") from None
> +        except pexpect.EOF:
> +            raise AssertionError(f"console closed before {expected!r}") from None
> diff --git a/automation/scripts/qtb/utils.py b/automation/scripts/qtb/utils.py
> new file mode 100644
> index 0000000000..cce5936acb
> --- /dev/null
> +++ b/automation/scripts/qtb/utils.py
> @@ -0,0 +1,15 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +"""Generic helpers shared by the QTB test frameworks."""
> +
> +from __future__ import annotations
> +
> +from pathlib import Path
> +
> +
> +def resolve_under(file_name: str, base: Path) -> Path:
> +    """Resolve `file_name` against `base`, absolute paths pass through."""
> +    p = Path(file_name)
> +    path = p if p.is_absolute() else base / p
> +    if not path.exists():
> +        raise FileNotFoundError(f"cannot resolve {str(path)!r}: does not exist")
> +    return path
> 
> -- 
> 2.56.1
> 

