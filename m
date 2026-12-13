Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02299606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 17:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XByHehJd;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lcJBBXDQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DClja3SBxlpDGl/B6MMfnFO0+yYtRWuQmPdGhrUU7+M=; b=XByHehJd79aC3WEAO6XL25cvaR
	qWewsHpU7ngkDmF+LTCpYbMx5XeleVH5At88UXyogwogcjq68uC82AIAbHrT3UpUCPoBxBtHJzKjP
	uzZJkk5wDw6CT4M13LrMHWT4ns5WmZn0vXAtbBXmMwd3XE+WCAr9U9LN10V/D1ZWpIXZATFCJEO0D
	OGGq+H7cA7J7UFlTcln/c0zPYnPfPdvlPNm1maN+xDxQg+z01NlCfa7nP833pw428kkaWrLY7iuAW
	gW6jEbz5VwaPaXqZWRZPm4Z2pRiUJUmnZ7hAHgJOe8nhe4Px47kR09T4l21IuZn2FrZZodK3mBQ80
	RM6+kGPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnAU-00000005PvP-17cX;
	Sun, 13 Dec 2026 17:15:26 +0000
Received: from out-68.mta1.migadu.com ([2001:41d0:203:375::44] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnAR-00000005PuW-3PA1
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 17:15:25 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=iWqW/vbVIWO/rQQWB4BBIWgU1Fwinu2OJspClMHG47c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797182121; v=1; x=1797786921;
 b=lcJBBXDQSlwIrvq7EJZ+V0nlIpvFwL6gempVd7SL5+07wCOzqD1IFmEcE6rRxoDv+pykVZAx
 c7nLXju0DJKJj+4zRl0CGQdec0/zK9cIWssERNV0JKKP4s8Qw8Huu0Tvz4oD/zUCHxnvKREcapo
 ZulaiXk3wWvi126uArYk/KZw=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id a494c448cf8d2a70;
	Sun, 13 Dec 2026 17:15:18 +0000
X-Mizu-Trace-ID: a494c448cf8d2a70
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Phil Elwell <phil@raspberrypi.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH v2 0/4] Add Raspberry Pi RP1 ADC support
Date: Mon, 14 Dec 2026 01:14:33 +0800
Message-ID: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.48.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_091523_987418_6CEBA541 
X-CRM114-Status: GOOD (  14.45  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a DT binding, a hwmon driver and the DT nodes for the
ADC in the RP1 I/O controller on the Raspberry Pi 5.

I have picked up v1 series from Stanimir with his agreement and kept
him as the author [1].

This series is based on hwmon-next, commit cae3ab0f40e8.

Changes in v2:
- dt-bindings:
  - Add #io-channel-cells. (Conor)
  - Describe the ADC interrupt (required) and its DMA request
    (optional).
  - Fix the typo in title.
- hwmon:
  - Explain in the commit message why this is not part of
    raspberrypi-hwmon. (Guenter)
  - Avoid 64-bit divisions, which do not link on 32-bit ARM. (Guenter)
  - Drop the mutex, the hwmon core serializes the callbacks. (Guenter)
  - Use devm_clk_get_enabled() and
    devm_regulator_get_enable_read_voltage(), drop .remove(), so the
    hwmon device goes away before its clock and supply. (Guenter)
  - Add Documentation/hwmon/rp1-adc.rst. (Guenter)
  - Report in*_input in millivolts, not raw ADC counts.
  - Enable the ADC before registering the hwmon device.
  - Use hwmon_ops.visible instead of .is_visible().
  - Drop the unused register definitions.
  - Drop the error message after devm_platform_ioremap_resource(),
    which prints its own.
  - Set up the ADC registers again on resume, in case RP1 lost power.
  - Sort the includes.
  - Kconfig: allow COMPILE_TEST, sort next to SENSORS_RASPBERRYPI_HWMON.
  - Add me to MODULE_AUTHOR.
- rp1 dts:
  - Sort the ADC node by address.
  - Add the ADC interrupt (52, from the Raspberry Pi downstream rp1.h).
- rpi-5 dts:
  - Move the vref regulator and the enablement to bcm2712-rpi-5-b.dts,
    as the -ovl-rp1 board variant is gone.
  - Use a generic node name for the regulator.
- Add a MAINTAINERS entry with Stanimir and me as maintainers, and
  add me to the binding maintainers.
- Link to v1:
  https://lore.kernel.org/all/20250925000416.2408457-1-svarbanov@suse.de/

[1]: https://lore.kernel.org/all/9df1cbb1-0fb2-4d4c-b243-d761173d7419@suse.de/

Stanimir Varbanov (4):
  dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
  hwmon: Add Raspberry Pi RP1 ADC driver
  arm64: dts: broadcom: rp1: Add ADC node
  arm64: dts: broadcom: rpi-5: Enable RP1 ADC

 .../bindings/hwmon/raspberrypi,rp1-adc.yaml   |  65 +++++
 Documentation/hwmon/index.rst                 |   1 +
 Documentation/hwmon/rp1-adc.rst               |  35 +++
 MAINTAINERS                                   |   9 +
 .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     |  13 +
 arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |   8 +
 drivers/hwmon/Kconfig                         |  11 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/rp1-adc.c                       | 243 ++++++++++++++++++
 9 files changed, 386 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
 create mode 100644 Documentation/hwmon/rp1-adc.rst
 create mode 100644 drivers/hwmon/rp1-adc.c


base-commit: cae3ab0f40e84120855ade87ac4d8aacaf95006e
-- 
2.56.0


