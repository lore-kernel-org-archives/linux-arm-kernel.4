Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFC7606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 19:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PkGJzRaS;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=DVhL1Ns5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JZTc0slONAf/6oM+PEBH+cSLeTsePmFmdJMu1aPu7O4=; b=PkGJzRaSnyyHnz61ulvcVZ9MkZ
	my8DF9G4q8kRUVewWRQGKvaV3Cf3zhK5yZB1sBUH2mVuc1TATRJMCT14fhr3bjjUR7FTrG0upsPTC
	nwPXRvqcw0gqLKrkMC4Ed5Co1uxrgpoAu4VTkM/8igQgTG7ovGbXfach78wsdAjhvy8JOMqlKhgm/
	WWVSh+hSrQBKvtb47aecguLuFmOxEULf0Usu7h1iaWDdnToo3PW97Cly9bIIzaHdfPdbrbDFggZ2b
	FOuJ2Fr8IY/etLGaYg2eW9qynnWMFsG+5/VkOHdPGKTfVGYWvaHEduIItX0yZFaTO2NHsyHrS6l/x
	N8mPqg/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5tZ-0000000BP6E-29Bz;
	Tue, 22 Dec 2026 19:51:37 +0000
Received: from out-204.mta0.migadu.com ([2001:41d0:1004:224b::cc] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5tW-0000000BP4y-1inv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 19:51:35 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=dK86DzhBQaTuzoLswurm+Yp3B0iLqo/1Kq/Kce5IQSE=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797969090; v=1; x=1798573890;
 b=DVhL1Ns5tH358pb3xu0ow5SyuPJF3ehHPL8FnC52WDFEGQglU6tRWk4jAwK+hf9F6t/xEdU1
 w3oy6hmQto09OOtt9FqvxAMHtfqcMXFowxzDuOmDapVL5ABNwhysPq7tVJNrSmY/W2+FjWsoaXl
 cC3mTNL1LOCiv82lWzs2DFi0zt0aVxndGMBEk7hYXMvhi4vmWbwB0SLm3m44OG847jV5Iqt14uP
 +LQQJhWle2eZJXmtLJAkUx4K8O5upt1F0QK/OpFy380LN/1ySLlKepTKHXObEj4sNXg7ZR+g9x5
 co3ODE9SwZ2c+72IYxHYtg4n3/DH5ki5WA0NQa1BZmh/Q==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 6e010f2472170aac;
	Tue, 22 Dec 2026 19:51:30 +0000
X-Mizu-Trace-ID: 6e010f2472170aac
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 0/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K (soul)
Date: Tue, 22 Dec 2026 21:50:55 +0200
Message-ID: <20261222195107.440675-1-david@daika.dev>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_115134_787158_09F6BCFF 
X-CRM114-Status: GOOD (  11.05  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial Device Tree binding and board support for the
Xiaomi TV Stick 4K (codename "soul", model MDZ-27-AA), based on the
Amlogic Meson S4 S905Y4 SoC.

Device specifications:
- Amlogic S905Y4 (Meson S4) quad-core Cortex-A35 SoC
- 2 GiB LPDDR4 RAM
- 8 GiB eMMC storage
- Onboard MediaTek MT7663U USB2 Wi-Fi 5 / Bluetooth 5.0 combo chip
- White PWM status LED (PWM_G)
- Micro-USB power/OTG port and HDMI output

Changes since v1:
- Patch 1:
  - Collected Acked-by from Conor Dooley.
- Patch 2 (addressing Sashiko AI review feedback):
  - Drop permanent gpio-hogs for MT7663U power (GPIOD_6) and BT reset
    (GPIOD_10) so they do not block proper power/reset management once
    upstream S4 USB support is added.
  - Fix vddcpu regulator supply property from vin-supply to pwm-supply.
  - Drop unused pwm-dutycycle-range from vddcpu (voltage-table mode is
    used).
  - Bind pwm_j_pins via pinctrl-0 on &pwm_ij.
  - Rename pwm-leds node to generic led-controller.

Notes on testing and limitations:
- Bindings and the compiled DTB were validated cleanly with
  dt_binding_check, dt-validate, and checkpatch.pl --strict.
- Hardware configuration (eMMC, memory layout, PWM regulators/LED) was
  derived from the vendor DTB and verified on real Xiaomi TV Stick 4K
  hardware running a downstream 6.18 Amlogic kernel carrying out-of-tree
  S4 USB nodes.
- Because S4 USB/xHCI nodes are not yet present in upstream
  meson-s4.dtsi, this mainline DTB has not been boot-tested end-to-end
  on mainline yet (the stick boots external Linux installations over USB
  OTG and has no exposed UART console header).

Tooling disclosure (per Documentation/process/generated-content.rst):
An AI coding assistant was used during vendor DTB analysis, hardware
bring-up debugging, and drafting the DTS and commit text. All changes
were reviewed and verified by the submitter.

David Lishchyshen (2):
  dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
  arm64: dts: amlogic: add Xiaomi TV Stick 4K

 .../devicetree/bindings/arm/amlogic.yaml      |   1 +
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 172 ++++++++++++++++++
 3 files changed, 174 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts

-- 
2.98.0


