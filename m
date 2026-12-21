Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA9B6097B17
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lUnhlgQq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bl2e7HU5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JH+drcvJV+Glj26x+JUqXjfqBnLNtMNn1LZiOG4W4Ec=; b=lUnhlgQqbugNMa
	QtruK1i8qq19/n0PPUfUJXpTqHbmYevUZrjFNMtI4ZdDmXcDhbtcGM3WzYRC6U1Hoa0ywM/CPVETP
	NCwzEOagZ+gci8kWkpsvX23pHGwH4Ce5MUQahmolCezmlEQu3lLzpkmY0+HGqy6yuVmHr18OdOSZC
	ywIQzTHImSQ3wxBGh6VekfdS0fL5BWF9a8/9nprmr8x/4ptuugIvrAPe11nCfeJgBnbMhcAg0HAmM
	+reEf0HLdVpgxU7oqw9dbS6UbV7AD+ANJPwe4KjcVN71sO1z4i4EUk1uePwLoK9wuB1yLck1rXjk4
	8yAzYP/TzVYaMwJT1jXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhDQ-00000008j3U-1H9g;
	Mon, 21 Dec 2026 17:30:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhDO-00000008j3B-3hq7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:30:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 476CF62454;
	Mon, 21 Dec 2026 17:30:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A931F000DD;
	Mon, 21 Dec 2026 17:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874226;
	bh=JH+drcvJV+Glj26x+JUqXjfqBnLNtMNn1LZiOG4W4Ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bl2e7HU5iylWFZmKaDKfZpVBdBy+UOHhooIaOETTQ48e1QRWGiSO4Ereq31eh9mh3
	 +W+K/g5Yatt9Q1gapd97TvrudwM38JMYuXaz27PRUgo9QikEglgi3+aDfFpJZGoV2m
	 ToyzHorye/NnDiSjZfnAr1Eh4cw/0zjfDIll2S2Nyznx05FppteaGOHcS50IrMAFCt
	 r63hhujXjusnt94cHSGiIaFil2S2S/F9hpcFOOmiIPe5Sm0rnwhj1fr5rm0RVFAPQd
	 RpfUZ6+NN01iiTBOlFwB16YpYKbQj/9cAHuXxW7gGEIg+icqlouid2qFakvuigWT5n
	 BkngpIlz90apg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: hanzhijian <hanzhijian1991@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	hongxing.zhu@nxp.com,
	l.stach@pengutronix.de,
	lpieralisi@kernel.org,
	bhelgaas@google.com,
	shawnguo@kernel.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] PCI: imx6: Fix pwrctrl device leak on PM runtime setup failure
Date: Mon, 21 Dec 2026 11:57:44 -0500
Message-ID: <20261221171316.1184659-549-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: hanzhijian <hanzhijian1991@gmail.com>

[ Upstream commit 0031f76f73b86f711d0e4e95a967aea1821fb867 ]

In imx_pcie_probe(), after pci_pwrctrl_create_devices() creates the
pwrctrl devices, the error paths for imx_add_pcie_ep() and
dw_pcie_host_init() both jump to err_pwrctrl_destroy to tear them down.
However, the error path for devm_pm_runtime_set_active_enabled() returns
directly, leaking the pwrctrl devices.

Jump to err_pwrctrl_destroy instead so the pwrctrl devices are cleaned
up on this error path too.

Signed-off-by: hanzhijian <hanzhijian1991@gmail.com>
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20260822012205.2459806-1-hanzhijian1991@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The i.MX6 PCIe probe path in this tree still leaks pwrctrl devices when
runtime PM setup fails. The one-line cleanup belongs in v7.3.6.

This tree is Linux 7.3.6 (`1a0388846138e`). Commit `0031f76f73b8` ("PCI:
imx6: Fix pwrctrl device leak on PM runtime setup failure") is not an
ancestor of HEAD. The buggy `return ret` is still in `imx_pcie_probe()`,
and the patch applies cleanly here (one hunk, 33 lines of offset).

## Phase 1: Commit message forensics

**Step 1.1**
Record: [PCI: imx6] [Fix] [pwrctrl devices leaked when PM runtime setup
fails in probe]

**Step 1.2**
Record: Signed-off-by: hanzhijian \<hanzhijian1991@gmail.com\>; Signed-
off-by: Manivannan Sadhasivam
\<manivannan.sadhasivam@oss.qualcomm.com\>; Link: https://patch.msgid.li
nk/20260822012205.2459806-1-hanzhijian1991@gmail.com. No Fixes:,
Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc: stable tag.
That absence is expected for a commit under manual review.

**Step 1.3**
Record: After `pci_pwrctrl_create_devices()` succeeds, failures from
`imx_add_pcie_ep()` and `dw_pcie_host_init()` jump to
`err_pwrctrl_destroy`. A failure from
`devm_pm_runtime_set_active_enabled()` returns immediately, so those
pwrctrl platform devices stay registered. No stack trace, reproducer, or
version range is in the message. Root cause is a missed error-path jump.

**Step 1.4**
Record: This is an explicit bug fix, not a cleanup disguised as one.

## Phase 2: Diff analysis

**Step 2.1**
Record: `drivers/pci/controller/dwc/pci-imx6.c`, +1/−1. Function:
`imx_pcie_probe()`. Scope: single-file, one-line error-path fix.

**Step 2.2**
Record: In the `IMX_PCIE_FLAG_PM_RUNTIME` block, `if (ret < 0) return
ret;` becomes `goto err_pwrctrl_destroy`. That label destroys pwrctrl
devices unless `ret == -EPROBE_DEFER`, then returns `ret`. Affected
path: i.MX95 host probe, after pwrctrl devices have been created and
runtime PM setup fails.

**Step 2.3**
Record: [Error-path resource leak] `pci_pwrctrl_create_devices()`
registers platform devices via `of_platform_device_create()`. The early
return skips `pci_pwrctrl_destroy_devices()`, so those devices and the
`OF_POPULATED` flag remain. The same label is already used for the two
neighboring failures.

**Step 2.4**
Record: Obviously correct and minimal. `devm` runtime-PM state is
released by devres on any probe error, including this `goto`. For
`-EPROBE_DEFER`, the label intentionally keeps the devices, which
matches the other probe failures and matches
`pci_pwrctrl_create_device()` being idempotent when the device already
exists. No API or locking change.

## Phase 3: Git history

**Step 3.1**
Record: The early `return ret` was added by `c2b9620359b759` ("PCI:
imx6: Add runtime PM support for i.MX95", Richard Zhu, 2026-07-15).
`pci_pwrctrl_create_devices()` and `err_pwrctrl_destroy` were added by
`2c5768344f88b8` (Sherry Sun, 2026-07-13). Both commits are ancestors of
HEAD. `git blame` still attributes lines 2009–2011 to `c2b9620359b759`.

**Step 3.2**
Record: No Fixes: tag. The leak exists only once both of those commits
are present, which they are in v7.3.6.

**Step 3.3**
Record: `5e42da3737b9d` ("PCI: imx6: Fix resource leaks in probe error
paths") is already in this tree. Its message names this exact early
return, but its diff only adds `imx_pcie_detach_pd_action()` for power
domains. Upstream `1e184f38851ff` has parent `0031f76f73b8` and already
contains `goto err_pwrctrl_destroy`; that line was never part of
`1e184f`'s own diff, so the 7.3 backport left `return ret` in place.
Standalone one-line fix, not a multi-patch series.

**Step 3.4**
Record: hanzhijian also authored the power-domain leak fix above.
Manivannan Sadhasivam, a PCI controller maintainer, committed
`0031f76f73b8` on 2026-09-01.

**Step 3.5**
Record: No prerequisite commit is required. `git apply --check` of
`0031f76f73b8` succeeds at line 2008 (offset 33). It does not depend on
code that is missing here. The devm power-domain cleanup already in this
tree runs on every failed probe return, so the `goto` does not
reintroduce the domain leak the bot asked about.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig -c 0031f76f73b8` found https://patch.msgid.link/20260822
012205.2459806-1-hanzhijian1991@gmail.com (lore: https://lore.kernel.org
/all/20260822012205.2459806-1-hanzhijian1991@gmail.com/). One revision
only. Thread is the patch, a sashiko-bot reply, and "Applied, thanks!"
from Manivannan Sadhasivam on 2026-09-01 (`0031f76f73b8`). No NAK. The
bot did not object to the `goto`; it pointed at two pre-existing issues
(power-domain leak, and `imx_add_pcie_ep()` ignoring
`imx_pcie_host_init()`). The domain leak is what `1e184f38851ff` later
fixed. No reviewer asked for Cc: stable.

**Step 4.2**
Record: Original To/Cc included Richard Zhu, Lucas Stach, Lorenzo
Pieralisi, Krzysztof Wilczyński, Manivannan Sadhasivam, Bjorn Helgaas,
Frank Li, Rob Herring, linux-pci, linux-arm-kernel, and imx. The
maintainer who applied it is the PCI DWC maintainer.

**Step 4.3**
Record: No user bug report and no syzbot report. The bot reply is a
review of this patch, not an independent crash report. Severity is from
code inspection: leaked pwrctrl platform devices on a failed probe.

**Step 4.4**
Record: Single patch. The later resource-leak commit is a separate
follow-up whose upstream parent is this fix. This change does not need
the follow-up in order to be correct.

**Step 4.5**
Record: A lore stable search for this subject did not turn up a stable-
list thread about the patch. No recorded reason to keep it out.

## Phase 5: Code semantics

**Step 5.1**
Record: `imx_pcie_probe()` only.

**Step 5.2**
Record: Called as `.probe` of `imx_pcie_driver` (`imx6q-pcie`),
registered from `device_initcall(imx_pcie_init)`. `suppress_bind_attrs =
true`. Boot-time probe of `fsl,imx95-pcie`, not a syscall hot path.

**Step 5.3**
Record: On this path the function calls `pci_pwrctrl_create_devices()`,
`pm_runtime_no_callbacks()`, `devm_pm_runtime_set_active_enabled()`,
and, after the fix, `pci_pwrctrl_destroy_devices()` via
`err_pwrctrl_destroy`. `devm_pm_runtime_set_active_enabled()` can fail
from `__pm_runtime_set_status()` (`-EAGAIN` if runtime PM is already
enabled, `-EBUSY` if the parent is not runtime-active, or a supplier
`pm_runtime_get_sync()` error) and from `devm_add_action_or_reset()`
(`-ENOMEM`). `devm_pm_runtime_enable()` also ends in
`devm_add_action_or_reset()`.

**Step 5.4**
Record: Reachable on every i.MX95 root-complex probe.
`IMX_PCIE_FLAG_PM_RUNTIME` is set only on `IMX95` host mode; the
endpoint variants, including `IMX95_EP`, do not take this branch. An
unprivileged user cannot trigger it.

**Step 5.5**
Record: The two other failures after `pci_pwrctrl_create_devices()`
already use `err_pwrctrl_destroy`. This is the remaining direct return.

## Phase 6: This tree

**Step 6.1**
Record: The bug is present at `drivers/pci/controller/dwc/pci-
imx6.c:2009-2011`. It arrived with the July 2026 i.MX95 runtime-PM
commit, which is in v7.3.6. `git describe HEAD` is `v7.3.6`.

**Step 6.2**
Record: Clean apply with a line offset. Context around
`devm_pm_runtime_set_active_enabled()` matches. `git apply --check`
reported "Hunk #1 succeeded at 2008 (offset 33 lines)."

**Step 6.3**
Record: No other commit in this tree changes that `return ret`.
`0031f76f73b8` is not an ancestor of HEAD (`git merge-base --is-
ancestor` failed). Upstream, `1e184f38851ff` already sits on top of this
fix and still has the `goto`.

## Phase 7: Subsystem

**Step 7.1**
Record: PCI DesignWare i.MX host driver (`CONFIG_PCI_IMX6_HOST`, built-
in). Criticality: IMPORTANT for i.MX95 PCIe, platform-specific rather
than core kernel.

**Step 7.2**
Record: Active through 2026 (runtime PM, pwrctrl move, probe-leak
fixes). The buggy block is new in this series, and the fix missed v7.3
while landing in the v7.4 PCI queue (`tags/pci-v7.4-changes`).

## Phase 8: Impact and risk

**Step 8.1**
Record: Platform-specific. i.MX95 PCIe host with `CONFIG_PCI_IMX6_HOST`,
and only when runtime PM setup fails after pwrctrl devices were created.

**Step 8.2**
Record: Trigger is probe failure of
`devm_pm_runtime_set_active_enabled()`, not the normal success path.
Deferred probe (`-EPROBE_DEFER`) keeps today's behavior because
`err_pwrctrl_destroy` skips teardown for that code. Hard failures
(`-EAGAIN`, `-EBUSY`, supplier resume errors, `-ENOMEM`) leak once per
failed probe. Not triggerable by an unprivileged user.

**Step 8.3**
Record: Orphaned pwrctrl platform devices for the rest of the boot.
`slot_pwrctrl_probe()` grabs regulators and an optional clock but does
not enable them; `power_on` runs later, which this failure never
reaches. Failure mode is a device leak, not a panic or stuck rails.
Severity: MEDIUM.

**Step 8.4**
Record: Benefit is real for i.MX95 boards that fail this probe:
registered children and `OF_POPULATED` are cleared, consistent with the
other error paths. Risk is very low (one line, existing helper, devres
still tears down runtime PM and power domains). Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: real leak of devices created by `pci_pwrctrl_create_devices()`; the
fix matches the two existing jumps to `err_pwrctrl_destroy`; one line;
maintainer applied it; it is already the parent of the resource-leak
commit that v7.3.6 backported without this line; `git apply --check`
succeeds on this tree.
Against: i.MX95 host only, error path only, no crash or data corruption,
no user or syzbot report, no Tested-by.
Unresolved: none that affect the verdict. No stable-list discussion was
found.

**Step 9.2**
1. Obviously correct and tested? PASS. The change is the same cleanup
   the function already uses; the PCI maintainer applied it. There is no
   separate Tested-by.
2. Fixes a real bug that affects users? PASS. Failed i.MX95 probe leaves
   pwrctrl platform devices registered.
3. Important issue? PASS as an "oh, that's not good" resource leak
   (stable-kernel-rules). Severity is MEDIUM, not a crash.
4. Small and contained? PASS. One line in one function.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. `git apply --check` succeeded.

**Step 9.3**
Record: Not a device-ID, quirk, DT, build, or documentation exception.
It is a straight error-path leak fix.

**Step 9.4**
v7.3.6 contains the bug and the neighboring cleanup, and it already took
the follow-up that was committed on top of this fix upstream. The
missing line is the actual pwrctrl teardown. It should be backported.

Verification:
- [Phase 1] Parsed the commit message: leak of pwrctrl devices when
  `devm_pm_runtime_set_active_enabled()` fails; tags are two Signed-off-
  by lines and one Link.
- [Phase 2] Diff is one line in `imx_pcie_probe()`: `return ret` to
  `goto err_pwrctrl_destroy`.
- [Phase 2] Read `err_pwrctrl_destroy`: destroys devices only when `ret
  != -EPROBE_DEFER`.
- [Phase 3] `git blame`: early return from `c2b9620359b759`;
  create/destroy label from `2c5768344f88b8`. Both are ancestors of
  HEAD.
- [Phase 3] `git merge-base --is-ancestor 0031f76f73b8 HEAD` is false.
  Parent of that commit is `v7.3-rc1`. `name-rev` places it in
  `tags/pci-v7.4-changes`.
- [Phase 3] `1e184f38851ff` parent is `0031f76f73b8`. That tree already
  has the `goto`. Its 7.3 backport `5e42da3737b9d` does not change the
  `return ret` line. Current file still has `return ret` at lines
  2009–2011.
- [Phase 4] `b4 dig -c 0031f76f73b8` matched the Aug 22 patch. Full mbox
  has three messages; Manivannan Sadhasivam applied it on 2026-09-01.
  Bot review did not reject the change.
- [Phase 4] Stable lore search found no thread about this fix.
- [Phase 5] `imx_pcie_probe` is the platform probe from
  `device_initcall`. `IMX_PCIE_FLAG_PM_RUNTIME` is only on the IMX95
  host entry. `devm_pm_runtime_set_active_enabled()` failure returns
  come from `__pm_runtime_set_status()` and
  `devm_add_action_or_reset()`.
- [Phase 5] `pci_pwrctrl_create_device()` uses
  `of_platform_device_create()`; destroy uses `of_device_unregister()`
  and clears `OF_POPULATED`. Generic pwrctrl probe does not enable
  regulators; `power_on` is a later callback.
- [Phase 6] `git describe HEAD` is `v7.3.6`. `git apply --check` of
  `0031f76f73b8` succeeded at offset 33.
- [Phase 8] Failure mode is a one-time device leak on i.MX95 host probe
  failure, severity MEDIUM. Not reachable from an unprivileged syscall
  (`suppress_bind_attrs` is set).

**YES**

 drivers/pci/controller/dwc/pci-imx6.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
index 59b23eb8e9562..9c8f39420b362 100644
--- a/drivers/pci/controller/dwc/pci-imx6.c
+++ b/drivers/pci/controller/dwc/pci-imx6.c
@@ -2008,7 +2008,7 @@ static int imx_pcie_probe(struct platform_device *pdev)
 			pm_runtime_no_callbacks(dev);
 			ret = devm_pm_runtime_set_active_enabled(dev);
 			if (ret < 0)
-				return ret;
+				goto err_pwrctrl_destroy;
 		}
 
 		if (imx_check_flag(imx_pcie, IMX_PCIE_FLAG_SKIP_L23_READY))
-- 
2.53.0


