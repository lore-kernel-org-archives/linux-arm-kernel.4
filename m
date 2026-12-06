Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A759606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 18:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Qv1+L5r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z+oWDGp0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H0K9JBONbW3ExNAUmfomMSErV8kCnQqP3ZAie7KKNHg=; b=2Qv1+L5rSY0sN9ghU0dPSNFcmy
	0fJC5V0Cz5LIWNK1ICH5KMzL7BiCMjwkV2CbuOfxVzUPeUkzheTVOO5D0uQ+sXCAEUhc5Xy9cmYCI
	Z2UFO0PXCPdnSDSwqTAPiT0Ns8q57bP52D1XB97WFPT+fWrp3L9LK2yMr/E65bxahOGIDWxNe+APX
	SCxaGlVjXqZYYwkS54+JahsJQOr5qLoIcyPCzt79W0r8hd4v0mL+H0YLM4A9x0buhhRq1qGb0F5S/
	opin+sb4Gq0Xv0kVx4zp5TxzbgVwBLVr5d0ENS8Akcob3OKvp8+67tqKVZG1tV1fObLHRsTzMXW7E
	K0S2YoEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGuC-00000003vYZ-0VYg;
	Sun, 06 Dec 2026 18:24:12 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGu9-00000003vYC-0fcT
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 18:24:10 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-385c497bf94so628713eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 10:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581447; x=1797186247; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0K9JBONbW3ExNAUmfomMSErV8kCnQqP3ZAie7KKNHg=;
        b=z+oWDGp0ROSaZGfKoI0wuyNP1F1nUoudJcp0t8WGVFVM4+esAZid0GaVior9+Tw+aS
         U0pLwmr+T1EixVIaGcZNDOR5RwSYB7WIVZ5CEalliq7A2RHObjuUBFq9a3Uc+JrO/PYZ
         1nbnXUNeJWHhQyE05vYW8nJ6CHJVT+DaSswVWGu9jvL6M9pAUytWzP7nXOu7NMzQsYJD
         EZBbJPZY67UrGqXCWF6VRa+eTqzeobFAJ+cYtN/cxH6/ipLR1N4h+9AxGWD+q+Kgdfvw
         aSiX8HZF8gSzlylxtGneDyhh0bli+l+M0ZzqMQ4125sdqZYtMjYefo9G/AXFY2mkaVdi
         ZLtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581447; x=1797186247;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H0K9JBONbW3ExNAUmfomMSErV8kCnQqP3ZAie7KKNHg=;
        b=UNPU2XUqT+XnyGbru+VxoCrR264Wt45WNUUx6hpmV7hKcu0pMdzyvosMRQGE4vhI7o
         VDsZqxvtQ2woY6j7YoM0HRTlS8u5Spd+vuaN/RuKuK5okPyPuVvYHBLpfC1xISXSO0Mt
         P1UyADg/yM9Z2HrKHcU1IIQbn/SjV0+4mybsF7GFVFc3ZG2+IIpHP93eIdOKvHAxxux7
         /jc1ouj1SxUJAIQvbK2BdJw2cwcUMnYLK9LN/bw2F4lZJYDHhdt8s3vjcHVMACxzEO9C
         nR74TawrwO6bIWPyJy6FEauccM+BezJCCcQP6Txox1hNwWun1Y03qwWcKHjH+9LWIr8R
         J4IA==
X-Forwarded-Encrypted: i=1; AL+hErGtmM5BlB2B3WgHWnAdwbonIHtqZJEWvXpWye7OaTfQ9mGOaK8pPLiP7DJfbootMlm0prXYnBjs1UCwjz5xHwJy@lists.infradead.org
X-Gm-Message-State: AB4q+uFElo3dzCDhp7YNvW91NeLUXRkvfCgw+Fr6BdC7fEyUFpkyuHu3
	sBVqB/LjEVZFDweNEo/KWSVkeBdv2mFYNzowYyCLgPMASXz/zk+J7Oe3m84Shg==
X-Gm-Gg: AZFdTZd6M0Uon5zpeUEFacu14CV5usbwmIoKtq3BS3cRUrnEFlK8G0IrMJ7WrHyN6xL
	WdhivSEqX/oDvsoENmVHm8fsntgAyVL1vNFrHbew7j1sw6JK0a4lthbrJm4whxY02byk+KKgvEE
	XNS7D3oiP65G1lZlir6l7HWGbl853CsBo8R6wRCloapzMP7uQ4jJ9UuX+ZaZwbNczG+0GCHPQYU
	i4SiSFwK3xSDMlW7mX/IYUB20wyflRH7Xzsyg2ge3CDyQJDTGkTBtUZgFlv6nHtn/uyxTjk1GZA
	cqm4sQtQkcbRG4O/nv6fqIMxNClNylWzK1haSTtBa8JqPi+h6owU2x5IAT0mY0XAPN/W+ENtmWB
	80U98WIum20/sD0EIlXe1lChgjIiXrLTwp2LnoJawHakLLqukfqXolayKYKH86ef61l67aLPCq+
	JrbCL5iwzveE6HmFEYgdXqATxHkjy5emuODccy0OKKH8TsskIzD52B/QJVVnRyeuBrebUSVGGQB
	LLu4/dOZwjRig6opQ043MbXOIqgsQnmy8SlGpkdNcuE3Zfwc1USK3XBm+MyP4rzX6T8LUZMgTXP
	e12tOpf8pSOcJJuHb8bZAvHq5NN8+3P1b5Zpu5yCkVMUEl2k
X-Received: by 2002:a05:7301:4294:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-387521d24d9mr8406632eec.27.1796581447320;
        Sun, 06 Dec 2026 10:24:07 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:06 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 0/6] ASPEED AST2600 SSP remoteproc bring-up on B650D4U
Date: Sun,  6 Dec 2026 23:52:58 +0530
Message-ID: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_102409_221658_0D667173 
X-CRM114-Status: GOOD (  17.41  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When OpenBMC Linux stops making progress, platform reliability
engineers need evidence of what happened before the BMC was reset.
A proposed recorder on the AST2600 Cortex-M3 Secondary Service
Processor (SSP) would track an A7 heartbeat and record a stall with
the last breadcrumbs published by Linux. OpenBMC could retrieve the
record after recovery if the reset path preserves it. This RFC asks
for feedback on using remoteproc to load and manage that firmware.
The counter ELF is a bring-up fixture for the interface.

The ASPEED SDK loader, introduced by e2eb082ff25b in the downstream
tree, copies a raw image before its first SSP control write. The A3
datasheet v1.2 (pp. 526–527) describes SCUA04 mapping the DDR base to
M3 address zero in 1 MiB units. Its reset logic and reset event log
leave open when outstanding DDR transactions complete or are
canceled. The RFC requires that condition before every overwrite,
including reload.

The driver walks all PT_LOAD entries before returning success from
sanity checking. It checks file and device-address bounds before
computing segment ends, then checks for overlap. The stack and
observation record are outside the loadable window. The core calls
.prepare() after sanity checking and before resource parsing or
segment loading. The rejecting .load() keeps rproc_alloc_ops() from
installing the default ELF operations and replacing the SSP-specific
.sanity_check. Both load and start are blocked.

Questions for review

  1. On A3, what stop or reset completion condition guarantees that
     outstanding SSP DDR transactions have completed or been canceled
     for a previously active core? If a status bit or delay is required,
     what does it guarantee and what bounds it? Do the SDK's 1 ms
     delays cover DDR completion or control timing? What ordering and
     cache handling are required for reload?
  2. Is .prepare() the appropriate boundary for taking ownership and
     establishing quiescence before loading? How should a future
     driver handle a failed stop during unbind or teardown?
  3. Does the draft binding describe the SCU and reserved DDR resources
     appropriately? The 32 MiB window and 16 MiB allocation alignment
     are SDK lab choices. The default board DTB has no lab SSP node.

The first two patches carry the B650D4U board prerequisites for
Linux 7.4-rc1. The remaining four cover the SSP binding, fail-closed
driver, counter source and opt-in lab DTS.

Validation

  * Physical ASRock Rack B650D4U, AST2600 A3, with
    7.4.0-rc1-ssp-rfc-v1-g2409f80e903a. The lab FIT RAM-booted and
    reserved 0x99000000–0x9affffff (32 MiB, no-map), clear of the live
    16 MiB CMA pools at 0x9d000000 and 0x9e000000.
    remoteproc0 registered as secondary-service-processor. The
    66,200-byte counter ELF matched its SHA-256. One manual start
    reached .prepare(), logged "SSP DDR quiescence is unverified",
    returned -EOPNOTSUPP (-95), and left state offline. This verifies
    the rejection path. Counter execution, DDR quiescence and record
    retention remain untested.
  * On the 7.4-rc1 rebase, offline ARM W=1 driver-object builds,
    default and lab DTB builds, SSP schema validation, counter ELF
    build and vector inspection, and the QEMU gate test passed. The
    later Kconfig help-only edit was outside the board-tested FIT.
    This copy of the RFC was reconstructed from the surviving sources
    after the original temporary patch directory was lost.
  * Earlier physical 6.18.47 lab run
    (6.18.47-ssp-lab-00196-gd899c05edb9d-dirty): the same fail-closed
    outcome. This is separate from the 7.4-rc1 result.

To build the counter from the root of the tree:

  fw=tools/testing/selftests/firmware/ast2600-ssp
  arm-none-eabi-gcc -mcpu=cortex-m3 -mthumb -I drivers/remoteproc \
      -c "$fw/counter.S" -o counter.o
  arm-none-eabi-gcc -E -P -x assembler-with-cpp -I drivers/remoteproc \
      "$fw/counter.lds.S" -o counter.lds
  arm-none-eabi-ld -T counter.lds counter.o -o ast2600-ssp-counter.elf

Build aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dtb explicitly and
enable CONFIG_REMOTEPROC and CONFIG_ASPEED_AST2600_SSP_REMOTEPROC.
With the counter ELF available to the firmware loader, one manual
start on the SSP instance should return -EOPNOTSUPP at prepare.

AI assistance was used, Driver Design Decisions & Development, offline checks and
patch text & The board runs were performed by the submitter.

Prasanth Kumar Padarthi (6):
  dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
  ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
  dt-bindings: remoteproc: Add ASPEED AST2600 SSP
  remoteproc: Add fail-closed AST2600 SSP bring-up driver
  selftests: firmware: Add AST2600 SSP counter test image
  ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB

 .../bindings/arm/aspeed/aspeed.yaml           |   1 +
 .../remoteproc/aspeed,ast2600-ssp.yaml        |  35 +++++
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../aspeed-bmc-asrock-b650d4u-ssp-lab.dts     |  26 ++++
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 135 ++++++++++++++++++
 drivers/remoteproc/Kconfig                    |  13 ++
 drivers/remoteproc/Makefile                   |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       |  98 +++++++++++++
 drivers/remoteproc/aspeed_ast2600_ssp_elf.h   |  84 +++++++++++
 .../remoteproc/aspeed_ast2600_ssp_layout.h    |  12 ++
 .../selftests/firmware/ast2600-ssp/counter.S  |  40 ++++++
 .../firmware/ast2600-ssp/counter.lds.S        |  18 +++
 12 files changed, 464 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_elf.h
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_layout.h
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.S
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3


