Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121A9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wN7SehWn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfZ+5qDH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uhba0ZajJK+9SGqGfUeXS9qGxbcCm0YeI8JyTFgQNv4=; b=wN7SehWnN3K5bfnRMHUv6yDtND
	sB/B8NkMhbBV1W5/21bdCMORWPI1LT+GgJ/4qpkMUWEMzoEJnALDAR4jbNYZCPFx0gNZa/CHAi9Ag
	HSDQZFIxrYucJGbt+RWoXYYmPHbs8/rREyzhAauB/oQEUnRClFJR7fLLq3v87geJtfTYQ1IFIvaMq
	TaAlAO0w0u9o2xhuJg6PAM0Uwm/he6b+a9aLLvJWDs79UeaETb8e2ny7nja+ndcT7AkkQYN2gKxLd
	oMU8XrWvXHhoWWkX749xEc5dcrZtmNSmOupeSZMQDbawY1mTR9r1GjffvBipjDTTRKg3KziILceRl
	tYPFi7CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhTa-0000000B8nb-0ADS;
	Wed, 02 Dec 2026 10:22:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhTY-0000000B8nJ-3Jr1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:22:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F6E640BCD
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 10:22:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E138C1F00893;
	Wed,  2 Dec 2026 10:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206931;
	bh=uhba0ZajJK+9SGqGfUeXS9qGxbcCm0YeI8JyTFgQNv4=;
	h=From:To:Cc:Subject:Date;
	b=XfZ+5qDHM2gEMNl/+Q46hGVcNIbuErZdcvJIm//ivstCpCuvQka5DOx9h5LsCI9pQ
	 /I+P63h9siHP07DCvFq8nUOdZ6ciRpwFv8/1eDHIY9jwVVeQRO1AB21VphtfY9qyEC
	 1wz3py6hcAkYaRn7cRmXlmRxa6e4R7fDeqS2/Z/04CbIl/UIBPQHDSMeFerpTj+F/Z
	 J/MyB1QwSiSaMx7is+GweyElFn1dzSbZXIXPWHj1UEtKHj/iTZkEqVnl+tlvIvhPNa
	 7ZcxEA14Yo/IrNUSI6ZMkHhGSze1js3CrtT3rKhpHKcaGwfDpYHdn5b7EuV2qcwAkc
	 e3SGCz10uDOVg==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: SoC Team <soc@lists.linux.dev>,
	arm-scmi@vger.kernel.org,
	ALKML <linux-arm-kernel@lists.infradead.org>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Arnd Bergmann <arnd@kernel.org>
Subject: [GIT PULL] firmware: arm: Updates for v7.5
Date: Wed,  2 Dec 2026 10:21:28 +0000
Message-ID: <20261202102136.2959764-1-sudeep.holla@kernel.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi ARM SoC Team,

Please pull !

Regards,
Sudeep

-->8
The following changes since commit 09fd63fe687ffa2d6594cd31d6fcf5fa7740a63c:

  Merge branches 'for-next/smccc/fixes', 'for-next/scmi/fixes', 'for-next/ffa/fixes' and 'for-next/juno/fixes' of git://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux (2026-11-02 11:33:33 +0000)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux.git tags/arm-fw-updates-7.5

for you to fetch changes up to 37032253839ac81fbb28555688a5b8ed7e94585f:

  firmware: arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency (2026-12-01 10:56:59 +0000)

----------------------------------------------------------------
firmware: arm: Updates and fixes for v7.5 

First and foremost, this consolidates all Arm firmware interface drivers
under drivers/firmware/arm/, moving FF-A, PSCI, RMM, SCMI, SCPI, SDEI,
and SMCCC, while updating build, maintainer, and documentation paths.

SCMI: 
 - Add the SCMI v4.0 Telemetry protocol binding and new error code
   definitions, moving SCMI errors into a dedicated header. These are
   preparatory patches; actual support will follow later.
 - Improve SCMI reply and iterator handling: detect truncated replies,
   validate multipart responses, and match clock reply sizing to the
   protocol version.
 - Extend SCMI notifications to support events whose sizes are known
   only at runtime, and refactor event-handler registration.
 - Fix SCMI initialisation and driver issues, including cleanup after
   setup failures, missing ID tables, shared-memory I/O defaults, pinctrl
   short-name fallback, and OPP turbo marking when firmware reports no
   sustained frequency.
 - Improves SCMI pin control by adding single-pin function assignment,
   reporting pin-only and GPIO-capable function flags, and preventing
 - Quirk/handle firmware replies that omit latency information in clock
   driver.

FF-A: 
 - Add ACPI FFH support for FF-A direct request 2 calls, and share FF-A
   register field definitions between FFH and the transport driver.

Misc:
 - Fix PSCI and SMCCC compiler warnings.

----------------------------------------------------------------
Clément Le Goffic (3):
      firmware: arm: scmi: Stop reading past PINCTRL_LIST_ASSOCIATIONS replies
      firmware: arm: scmi: Report the pin-only and GPIO flags of functions
      firmware: arm: scmi: Add an operation to set the function of a single pin

Cristian Marussi (12):
      firmware: arm: scmi: Invoke proper protocol cleanup on failure
      firmware: arm: scmi: Refactor protocol allocation
      firmware: arm: scmi: Harden iterators state parsing
      firmware: arm: scmi: Additional iterators consistency checks
      firmware: arm: scmi: Make Clock attributes size deterministic
      firmware: arm: scmi: Add centralized detection of truncated replies
      firmware: arm: scmi: Introduce a dedicated SCMI Errors header
      firmware: arm: scmi: Add new SCMIv4.0 error codes definitions
      firmware: arm: scmi: Allow registration of unknown-size events/reports
      firmware: arm: scmi: Refactor __scmi_event_handler_get_ops helper
      dt-bindings: firmware: arm,scmi: Add support for telemetry protocol
      firmware: arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency

Dale Whinham (1):
      firmware: arm: scmi: Don't mark OPPs as turbo without a sustained frequency

Philip Radford (2):
      firmware: arm: scmi: Default shared memory I/O ops
      firmware: arm: scmi: Reject drivers without an ID table

Sudeep Holla (7):
      firmware: arm: Group interface drivers under arm/
      firmware: arm: scmi: Fix fallback to short name in scmi_pinctrl_attributes()
      firmware: arm: psci: Fix unused variable warning
      firmware: arm: smccc: Mark smccc_soc_id_{version,revision} as static
      firmware: arm: ffa: Share FF-A register field definitions
      ACPI: FFH: Support FF-A direct request 2 calls
      Merge tag 'scmi-pinmux-updates-7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux

 .../devicetree/bindings/firmware/arm,scmi.yaml     |   8 +
 Documentation/tee/ts-tee.rst                       |   2 +-
 MAINTAINERS                                        |  18 +-
 drivers/acpi/arm64/ffh.c                           | 235 +++++++++++++++++++++
 drivers/firmware/Kconfig                           |  55 +----
 drivers/firmware/Makefile                          |   9 +-
 drivers/firmware/arm/Kconfig                       |  56 +++++
 drivers/firmware/arm/Makefile                      |  11 +
 drivers/firmware/{arm_ffa => arm/ffa}/Kconfig      |   0
 drivers/firmware/{arm_ffa => arm/ffa}/Makefile     |   0
 drivers/firmware/{arm_ffa => arm/ffa}/bus.c        |   0
 drivers/firmware/{arm_ffa => arm/ffa}/common.h     |   0
 drivers/firmware/{arm_ffa => arm/ffa}/driver.c     |  48 ++---
 drivers/firmware/{arm_ffa => arm/ffa}/smccc.c      |   0
 drivers/firmware/{ => arm}/psci/Kconfig            |   0
 drivers/firmware/{ => arm}/psci/Makefile           |   0
 drivers/firmware/{ => arm}/psci/psci.c             |   2 +-
 drivers/firmware/{ => arm}/psci/psci_checker.c     |   0
 drivers/firmware/{arm_rmm => arm/rmm}/Kconfig      |   0
 drivers/firmware/{arm_rmm => arm/rmm}/Makefile     |   0
 drivers/firmware/{arm_rmm => arm/rmm}/rmi.c        |   0
 drivers/firmware/{arm_rmm => arm/rmm}/rsi.c        |   0
 drivers/firmware/{arm_scmi => arm/scmi}/Kconfig    |   4 +-
 drivers/firmware/{arm_scmi => arm/scmi}/Makefile   |   0
 drivers/firmware/{arm_scmi => arm/scmi}/base.c     |   0
 drivers/firmware/{arm_scmi => arm/scmi}/bus.c      |   6 +
 drivers/firmware/{arm_scmi => arm/scmi}/clock.c    |  32 ++-
 drivers/firmware/{arm_scmi => arm/scmi}/common.h   |  39 +---
 drivers/firmware/{arm_scmi => arm/scmi}/driver.c   | 114 +++++++---
 drivers/firmware/arm/scmi/errors.h                 |  56 +++++
 drivers/firmware/{arm_scmi => arm/scmi}/msg.c      |   0
 drivers/firmware/{arm_scmi => arm/scmi}/notify.c   | 102 ++++++---
 drivers/firmware/{arm_scmi => arm/scmi}/notify.h   |   8 +-
 drivers/firmware/{arm_scmi => arm/scmi}/perf.c     |  10 +-
 drivers/firmware/{arm_scmi => arm/scmi}/pinctrl.c  |  59 +++++-
 drivers/firmware/{arm_scmi => arm/scmi}/power.c    |   0
 drivers/firmware/{arm_scmi => arm/scmi}/powercap.c |   0
 .../firmware/{arm_scmi => arm/scmi}/protocols.h    |  15 ++
 drivers/firmware/{arm_scmi => arm/scmi}/quirks.c   |   2 +
 drivers/firmware/{arm_scmi => arm/scmi}/quirks.h   |   1 +
 drivers/firmware/{arm_scmi => arm/scmi}/raw_mode.c |   1 +
 drivers/firmware/{arm_scmi => arm/scmi}/raw_mode.h |   0
 drivers/firmware/{arm_scmi => arm/scmi}/reset.c    |   0
 .../{arm_scmi => arm/scmi}/scmi_power_control.c    |   0
 drivers/firmware/{arm_scmi => arm/scmi}/sensors.c  |   0
 drivers/firmware/{arm_scmi => arm/scmi}/shmem.c    |  11 +-
 drivers/firmware/{arm_scmi => arm/scmi}/system.c   |   0
 .../{arm_scmi => arm/scmi}/transports/Kconfig      |   0
 .../{arm_scmi => arm/scmi}/transports/Makefile     |   0
 .../{arm_scmi => arm/scmi}/transports/mailbox.c    |   0
 .../{arm_scmi => arm/scmi}/transports/optee.c      |   0
 .../{arm_scmi => arm/scmi}/transports/pcc.c        |   0
 .../{arm_scmi => arm/scmi}/transports/smc.c        |   0
 .../{arm_scmi => arm/scmi}/transports/virtio.c     |   0
 .../{arm_scmi => arm/scmi}/vendors/imx/Kconfig     |   0
 .../{arm_scmi => arm/scmi}/vendors/imx/Makefile    |   0
 .../scmi}/vendors/imx/imx-sm-bbm.c                 |   0
 .../scmi}/vendors/imx/imx-sm-cpu.c                 |   0
 .../scmi}/vendors/imx/imx-sm-lmm.c                 |   0
 .../scmi}/vendors/imx/imx-sm-misc.c                |   0
 .../{arm_scmi => arm/scmi}/vendors/imx/imx95.rst   |   0
 drivers/firmware/{arm_scmi => arm/scmi}/voltage.c  |   0
 drivers/firmware/{arm_scpi.c => arm/scpi.c}        |   0
 drivers/firmware/{arm_sdei.c => arm/sdei.c}        |   0
 .../firmware/{arm_sdei_nmi.c => arm/sdei_nmi.c}    |   0
 drivers/firmware/{ => arm}/smccc/Kconfig           |   0
 drivers/firmware/{ => arm}/smccc/Makefile          |   0
 drivers/firmware/{ => arm}/smccc/bus.c             |   0
 drivers/firmware/{ => arm}/smccc/kvm_guest.c       |   0
 drivers/firmware/{ => arm}/smccc/smccc.c           |   4 +-
 drivers/firmware/{ => arm}/smccc/soc_id.c          |   0
 include/linux/arm_ffa.h                            |  19 ++
 include/linux/scmi_protocol.h                      |   8 +-
 73 files changed, 698 insertions(+), 237 deletions(-)
 create mode 100644 drivers/firmware/arm/Kconfig
 create mode 100644 drivers/firmware/arm/Makefile
 rename drivers/firmware/{arm_ffa => arm/ffa}/Kconfig (100%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/Makefile (100%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/bus.c (100%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/common.h (100%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/driver.c (97%)
 rename drivers/firmware/{arm_ffa => arm/ffa}/smccc.c (100%)
 rename drivers/firmware/{ => arm}/psci/Kconfig (100%)
 rename drivers/firmware/{ => arm}/psci/Makefile (100%)
 rename drivers/firmware/{ => arm}/psci/psci.c (99%)
 rename drivers/firmware/{ => arm}/psci/psci_checker.c (100%)
 rename drivers/firmware/{arm_rmm => arm/rmm}/Kconfig (100%)
 rename drivers/firmware/{arm_rmm => arm/rmm}/Makefile (100%)
 rename drivers/firmware/{arm_rmm => arm/rmm}/rmi.c (100%)
 rename drivers/firmware/{arm_rmm => arm/rmm}/rsi.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/Kconfig (97%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/Makefile (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/base.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/bus.c (99%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/clock.c (97%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/common.h (95%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/driver.c (97%)
 create mode 100644 drivers/firmware/arm/scmi/errors.h
 rename drivers/firmware/{arm_scmi => arm/scmi}/msg.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/notify.c (96%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/notify.h (93%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/perf.c (98%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/pinctrl.c (93%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/power.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/powercap.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/protocols.h (95%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/quirks.c (98%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/quirks.h (95%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/raw_mode.c (99%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/raw_mode.h (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/reset.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/scmi_power_control.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/sensors.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/shmem.c (97%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/system.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/Kconfig (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/Makefile (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/mailbox.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/optee.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/pcc.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/smc.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/transports/virtio.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/Kconfig (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/Makefile (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx-sm-bbm.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx-sm-cpu.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx-sm-lmm.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx-sm-misc.c (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/vendors/imx/imx95.rst (100%)
 rename drivers/firmware/{arm_scmi => arm/scmi}/voltage.c (100%)
 rename drivers/firmware/{arm_scpi.c => arm/scpi.c} (100%)
 rename drivers/firmware/{arm_sdei.c => arm/sdei.c} (100%)
 rename drivers/firmware/{arm_sdei_nmi.c => arm/sdei_nmi.c} (100%)
 rename drivers/firmware/{ => arm}/smccc/Kconfig (100%)
 rename drivers/firmware/{ => arm}/smccc/Makefile (100%)
 rename drivers/firmware/{ => arm}/smccc/bus.c (100%)
 rename drivers/firmware/{ => arm}/smccc/kvm_guest.c (100%)
 rename drivers/firmware/{ => arm}/smccc/smccc.c (95%)
 rename drivers/firmware/{ => arm}/smccc/soc_id.c (100%)

