Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75126607B8D3
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NF0ESXzV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baTCAthy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a5H6D56KG8YabjFqGVEkW5PfgT+5IZrt7WkSJPzuziU=; b=NF0ESXzVdSsB/r
	1I2MSIP3EwZIovdMEvtRvuxCxZqEVdZ6gAsp4T1Yh9MJP/kmhjNzd2XsHjEyuvsD/N6s0EXxXECiV
	SzWyeidg+QUYhxtTvLVBbq8iINdE8orYAplNjzT1N4XzpuRUTy09JQ+4HvhrCDXsKF8CH//dK0KWV
	TUI4z2WdHbXpnnlpsko40VmskAkeMAUk4oUhjWvYDia8cTCh4K/yHC37YJl6yuSgk5L/wKXfCiOAA
	s5ot2v4uIHQiyYJZU7MpF5INyshwFaFFtz8dgQY8nrRp3kjM6lGzqFbMJLPct1TfB1onqVyvCu1z6
	PJu9W/vPzbdOWm4QjqkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfh05-00000008eb2-136j;
	Mon, 21 Dec 2026 17:16:41 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfh04-00000008eaX-1GtY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:16:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 981736217E;
	Mon, 21 Dec 2026 17:16:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAEF71F000DB;
	Mon, 21 Dec 2026 17:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873399;
	bh=a5H6D56KG8YabjFqGVEkW5PfgT+5IZrt7WkSJPzuziU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=baTCAthyeNJMB8m07Pq6186E9QfyYdvo/a2RV2dD3pH0XRMWUmJq228mNWyN2yGi7
	 WinLOCNn7xOS0woaCWxIgNJAQsPgBvhuYkK1LqLLxR1cNwSHwUQz33e9DQhxH13u+Y
	 5SEbjLcZcJSH2GrzrxBXXpP2klHx7/kFO5oKqMGS3BeMDgYU9ETCYJ8HkipAZAInzA
	 lkrOwBbCJKDiao7BQlaw4EC5tez6J3RXyy5K4MX58FYHXCiUdnrLV1RknxzdnfDNze
	 MfDSI6vOiSIvd2OcQRZ6vC5/Nnqwk1uThcmPLqHO6keGp2Ir6iCdnOqJuR/KLBbSSH
	 dBPivFT9oYobA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	catalin.marinas@arm.com,
	will@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] arm64: defconfig: Enable PMIC5 Gen3 ADC thermal monitor
Date: Mon, 21 Dec 2026 11:50:24 -0500
Message-ID: <20261221171316.1184659-109-sashal@kernel.org>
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

From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

[ Upstream commit 897cf6d54f366885e190e75b3a221e7b3ae35065 ]

All Qualcomm Hamoa-based devices uses PMIC5 Gen3 ADC connected to
thermistors for measuring temperature across the system.

Enable the Qualcomm PMIC Gen3 ADC, and it's associated ADC_TM auxiliary,
drivers to enable these use cases.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Link: https://lore.kernel.org/r/20260905-hamoa-sys-therm-v2-3-1cb8c958c981@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `897cf6d54f36` to the checked-out v7.3.6 tree.** Its arm64
defconfig builds the Qualcomm PMIC temperature-alarm driver but omits
the Gen3 ADC that eight Hamoa alarm nodes now reference. When that
provider is missing, the alarm probe returns `-EPROBE_DEFER` before
registering its thermal zone or requesting its alarm interrupt. Enabling
the ADC as a module corrects that regression. The companion thermal-
monitor module also has consumers in this tree. [Hamoa alarm
node](/home/sasha/linux-cve/arch/arm64/boot/dts/qcom/hamoa-
pmics.dtsi:419) · [IIO provider lookup](/home/sasha/linux-
cve/drivers/iio/inkern.c:158) · [Alarm probe](/home/sasha/linux-
cve/drivers/thermal/qcom/qcom-spmi-temp-alarm.c:788)

### Phase 1 — Commit message

- **1.1 Record:** `arm64: defconfig` · `Enable` · Build the Qualcomm
  PMIC5 Gen3 ADC and its auxiliary thermal monitor as modules.
- **1.2 Record:** `Reviewed-by` Abel Vesa
  `<abel.vesa@oss.qualcomm.com>`, `Acked-by` Krzysztof Kozlowski
  `<krzysztof.kozlowski@oss.qualcomm.com>`, `Tested-by` Shawn Guo
  `<shengchao.guo@oss.qualcomm.com>`, and two `Signed-off-by` entries
  from Bjorn Andersson, `<bjorn.andersson@oss.qualcomm.com>` and
  `<andersson@kernel.org>`. The `Link` identifies the v2 submission.
  There are no `Fixes`, `Reported-by`, or stable `Cc` trailers.
  [Original patch](https://lore.kernel.org/r/20260905-hamoa-sys-
  therm-v2-3-1cb8c958c981@oss.qualcomm.com)
- **1.3 Record:** The author describes system thermistors wired to the
  ADC on Hamoa devices. The message gives no affected release, crash
  trace, or report of overheating.
- **1.4 Record:** There is a fix behind the enablement wording. Local
  commit `f969097d49663` added named ADC references to *existing* PMIC
  alarms. Before that change the alarm driver could proceed without an
  ADC. With a named but unregistered provider, it must defer.

### Phase 2 — Diff

- **2.1 Record:** One file, `arch/arm64/configs/defconfig`, two
  additions, zero removals. No function changes.
- **2.2 Record:** The first hunk selects
  `CONFIG_QCOM_SPMI_ADC_TM5_GEN3=m`. The second selects its provider,
  `CONFIG_QCOM_SPMI_ADC5_GEN3=m`. Generating the defconfig before and
  after the patch confirmed both modules become enabled.
- **2.3 Record:** The defect is a configuration mismatch between a
  device-tree consumer and its provider. The older `QCOM_SPMI_ADC5`
  driver already selected by defconfig has a different OF match table
  and cannot bind `qcom,spmi-adc5-gen3`. [Older
  driver](/home/sasha/linux-cve/drivers/iio/adc/qcom-spmi-adc5.c:805) ·
  [Gen3 driver](/home/sasha/linux-cve/drivers/iio/adc/qcom-spmi-
  adc5-gen3.c:542)
- **2.4 Record:** Both additions select existing drivers. The change
  introduces no interface or thermal thresholds. Its runtime risk comes
  from activating those drivers on matching hardware. One known multi-
  instance limitation is recorded in Phase 8.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the adjacent older-generation
  defconfig entries to `57d6ca98ba38` and `2dcb404529f4`. The relevant
  regression dates to `f969097d49663`, which added `io-channels` to
  alarm nodes that already existed. Ancestry places it in v7.3 starting
  with v7.3-rc1.
- **3.2 Record:** There is no `Fixes` target to follow. Comparing
  `f969097d49663` with its parent independently identified the change in
  probe behavior.
- **3.3 Record:** The ADC implementation (`baff45179e902`), shared-
  interrupt support (`b39f9b4b21df8`), thermal-monitor support
  (`948ee3a74f356`), and its missing-source-file correction
  (`cebe359188013`) are all ancestors of local `HEAD`.
- **3.4 Record:** `MAINTAINERS` lists Bjorn Andersson as an ARM/Qualcomm
  maintainer. His path-limited history includes other Qualcomm defconfig
  work, including `3871b51a6842`, and both Hamoa device-tree companions
  in this series. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:3432)
- **3.5 Record:** The two config selections stand alone for the existing
  PMIC alarms. The series’ Hamoa CRD board-level throttling policy
  separately needs `aac6b2ca472ee` and `4d80ac275534f`. Neither is in
  this checkout, so that policy earns no credit in this verdict.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched patch 3/3 by patch ID. It found v1 on
  August 30 and v2 on September 5. Both contained the same two config
  additions. Krzysztof suggested wording changes and acknowledged the
  patch. Review concerns about fan behavior and trip points concerned
  the companion device-tree policy, which changed in v2. I found no
  objection to the config selections in either retrieved thread. [v1 rev
  iew](https://lore.kernel.org/r/06e15a0c-d87c-4e0d-8f04-
  9e25dfc5021a@kernel.org) · [v2 thread](https://lore-
  kernel.gnuweeb.org/all/20260905-hamoa-sys-
  therm-v2-0-1cb8c958c981@oss.qualcomm.com/T/)
- **4.2 Record:** `b4 dig -w` identified Qualcomm maintainers Bjorn
  Andersson and Konrad Dybcio, DT maintainers Rob Herring, Krzysztof
  Kozlowski and Conor Dooley, and the `linux-arm-msm`, `devicetree`, and
  `linux-kernel` lists. Abel Vesa reviewed the config patch. Shawn Guo
  explicitly reported testing it on **Nord**. [Tester’s
  reply](https://lore.kernel.org/r/apjg5Ta-PatEeqC3@QCOM-aGQu4IUr3Y)
- **4.3 Record:** The commit links to the submission. The retrieved
  discussion supplies a platform test, but no incident report or
  affected-user count for the Hamoa probe regression.
- **4.4 Record:** Patch 1 declares the Hamoa ADC a thermal-sensor
  provider. Patch 2 supplies seven CRD thermistor zones and board
  cooling policy. Patch 3 selects the drivers. The first two patches are
  unnecessary for the existing alarms’ IIO channel lookup. [Series and
  diffs](https://lore-kernel.gnuweeb.org/all/20260905-hamoa-sys-
  therm-v2-0-1cb8c958c981@oss.qualcomm.com/T/)
- **4.5 Record:** Neither retrieved thread contained a stable nomination
  or objection. Direct stable-archive queries returned errors, and an
  indexed search yielded no stable-specific discussion. The wider
  stable-list history remains **unverified**.

### Phase 5 — Code semantics

- **5.1 Record:** The diff changes no functions. The relevant existing
  entry points are `adc5_gen3_probe()`, `qpnp_tm_probe()`, and
  `adc_tm5_probe()`.
- **5.2 Record:** The SPMI PMIC driver populates its DT children as
  platform devices. The ADC and PMIC alarm bind through platform-driver
  match tables. The Gen3 thermal monitor binds through the auxiliary
  bus. [PMIC child enumeration](/home/sasha/linux-cve/drivers/mfd/qcom-
  spmi-pmic.c:284)
- **5.3 Record:** `adc5_gen3_probe()` registers the IIO provider. It
  creates the auxiliary device when it finds channels marked `qcom,adc-
  tm`. `adc_tm5_probe()` registers the corresponding thermal zones and
  requests interrupts. [ADC probe](/home/sasha/linux-
  cve/drivers/iio/adc/qcom-spmi-adc5-gen3.c:801) · [Thermal monitor
  probe](/home/sasha/linux-cve/drivers/thermal/qcom/qcom-spmi-adc-
  tm5-gen3.c:342)
- **5.4 Record:** The decisive path is `qpnp_tm_probe()` →
  `devm_iio_channel_get("thermal")` → firmware-node lookup →
  `-EPROBE_DEFER` when the IIO provider is absent. The probe returns
  before zone registration and IRQ setup. Device probing triggers the
  failure. Userspace observes the missing temperature zone. [Probe
  return](/home/sasha/linux-cve/drivers/thermal/qcom/qcom-spmi-temp-
  alarm.c:793) · [Zone and IRQ registration](/home/sasha/linux-
  cve/drivers/thermal/qcom/qcom-spmi-temp-alarm.c:867)
- **5.5 Record:** The compiled local SM8650 QRD device tree contains one
  Gen3 ADC and seven `qcom,adc-tm` channels. Its skin, camera-flash, and
  other thermal zones give the auxiliary module a concrete use
  independent of the missing Hamoa CRD policy. [SM8650 QRD
  zones](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/sm8650-qrd.dts:162)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138e`. Its generated arm64 defconfig has
  `QCOM_SPMI_TEMP_ALARM=m` and the Gen3 ADC disabled. The compiled
  X1E80100 CRD device tree contains eight references to that ADC and
  zero `qcom,adc-tm` flags. The provider alone resolves the missing
  dependency for those alarms.
- **6.2 Record:** `git apply --check --verbose` accepted both hunks. The
  second applied with a three-line offset. With the exact patch applied
  to an isolated copy, both driver objects cross-compiled for AArch64.
- **6.3 Record:** The generated baseline configuration, current match
  tables, and path-limited defconfig history show no equivalent local
  fix. The later `e5f18210c8e8c` corrects temperature-map indexing in
  the alarm driver and leaves the missing provider untouched.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT, platform-specific.** The affected
  functions are Qualcomm PMIC temperature measurement and Linux thermal-
  alarm handling. The changed file is the arm64 default build
  configuration.
- **7.2 Record:** The local history shows active development in both the
  defconfig and Qualcomm thermal drivers, including the Gen3
  implementation, shared-IRQ support, and subsequent alarm-driver fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is arm64 defconfig users
  booting a DT with these Qualcomm devices. A kernel configuration that
  already builds the provider avoids this omission.
- **8.2 Record:** Normal device enumeration is sufficient. A declared
  ADC channel and an absent provider produce the deferral without a
  race, an unprivileged action, or a thermal trip.
- **8.3 Record:** **High functional impact on affected hardware.** Linux
  loses monitoring and alarm IRQ handling for the affected PMIC zones.
  For example, `pm8550-thermal` already declares a 95°C passive trip and
  a 115°C hot trip. Actual overheating, a shutdown failure, or a crash
  was not verified. [Local trip definitions](/home/sasha/linux-
  cve/arch/arm64/boot/dts/qcom/hamoa-pmics.dtsi:15)
- **8.4 Record:** **High benefit on affected boards, low backport
  risk.** One limitation is real: the local driver gives auxiliary
  devices the same instance ID. Later commit `25d15b4192b9a` fixes a
  collision when two ADC instances both have monitored channels. Each of
  the two compiled board DTs examined here has only one Gen3 ADC. That
  later fix is independent of restoring the Hamoa alarm provider. [Local
  auxiliary-device creation](/home/sasha/linux-cve/drivers/iio/adc/qcom-
  spmi-adc5-gen3.c:613)

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the existing alarm
  regression, an independent in-tree consumer of the auxiliary module, a
  clean apply, successful object builds, and a reported platform test.
  The limits are the absent CRD board policy and the multi-instance
  issue. Runtime behavior on local v7.3.6 hardware and the number of
  affected users remain unverified.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Kconfig resolves both symbols,
  both objects compile, and Shawn Guo tested the change on Nord. |
  | Fixes a real user-visible bug | PASS | A missing named provider
  prevents registration of existing PMIC thermal zones. |
  | Important issue | PASS | The affected alarm drivers cannot provide
  temperature monitoring or handle their IRQs. |
  | Small and contained | PASS | Two additions in one defconfig. |
  | No new feature or API implementation | PASS | Both drivers and their
  interfaces exist in v7.3.6. |
  | Applies to this tree | PASS | Both hunks apply without modification.
  |

- **9.3 Record:** No special exception is needed. This qualifies under
  the ordinary real-bug criterion. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)
- **9.4 Record:** The existing Hamoa alarm dependency justifies taking
  the candidate on its own. The SM8650 QRD device tree provides a
  separate reason to retain the second module selection.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the exact non-merge subject on `origin/master`. `git show`
verified commit `897cf6d54f36`, its body, author, and trailers. |
| 2 | Inspected `git show --numstat`, both diff hunks, both Kconfig
definitions, the Kbuild object mappings, and the legacy and Gen3 OF
match tables. |
| 3 | Blamed both defconfig insertion points and the Hamoa alarm
properties. Compared `f969097d49663` with its parent. Used path-limited
file and author histories, release-tag ancestry, and `git merge-base
--is-ancestor` for the driver and DT commits. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, retrieved the v1 mailbox,
and read both revisions and replies. A thread mirror confirmed v2.
Direct lore requests and stable searches returned access or server
errors. |
| 5 | Semcode was unavailable. Traced the PMIC enumeration, IIO lookup,
probe returns, thermal registration, IRQ requests, and sysfs temperature
read in local source. Compiled and decompiled both board DTs to check
their resolved references. |
| 6 | Verified the tag and Makefile version, checked patch application,
generated baseline and patched arm64 defconfigs, and compared them with
`scripts/diffconfig`. The initial out-of-tree build encountered existing
generated files in the checkout. An isolated source export, completed
with the required build inputs, produced both AArch64 driver objects.
The tracked checkout remained clean. |
| 7 | Checked `MAINTAINERS` and recent path-limited histories for arm64
defconfig and Qualcomm thermal drivers. |
| 8 | Checked the eight Hamoa ADC references, the PM8550 trip
definitions, and the seven SM8650 QRD monitor flags. Compared local
auxiliary-ID handling with `25d15b4192b9a`. No local hardware boot or
thermal test was performed. |
| 9 | Compared the verified failure, scope, test evidence, and
applicability with this checkout’s `Documentation/process/stable-kernel-
rules.rst`. |

**YES**

 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 6ec8d3a69c98e..08ff68643e216 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -800,6 +800,7 @@ CONFIG_TEGRA_BPMP_THERMAL=m
 CONFIG_GENERIC_ADC_THERMAL=m
 CONFIG_QCOM_TSENS=y
 CONFIG_QCOM_SPMI_ADC_TM5=m
+CONFIG_QCOM_SPMI_ADC_TM5_GEN3=m
 CONFIG_QCOM_SPMI_TEMP_ALARM=m
 CONFIG_QCOM_LMH=m
 CONFIG_UNIPHIER_THERMAL=y
@@ -1699,6 +1700,7 @@ CONFIG_MEDIATEK_MT6359_AUXADC=m
 CONFIG_MEDIATEK_MT6577_AUXADC=m
 CONFIG_QCOM_SPMI_VADC=m
 CONFIG_QCOM_SPMI_ADC5=m
+CONFIG_QCOM_SPMI_ADC5_GEN3=m
 CONFIG_ROCKCHIP_SARADC=m
 CONFIG_RZG2L_ADC=m
 CONFIG_RZT2H_ADC=m
-- 
2.53.0


