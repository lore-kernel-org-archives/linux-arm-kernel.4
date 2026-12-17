Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B72606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AGwVRQJ/;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=mHew6QEi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=O4y1Raq2ClXUwVbDKRwv1lwErwX0haNheg4zzohFkTA=; b=AGwVRQJ/AbUIiDv1At+eEa5ytS
	8/nw0Z1NUmWVmEDCqOp0HuTg75nzr1J/L3PO3ZAck1hp3rwTOkaez1JrLEhPZHoRhBm/hoUmph//1
	xGrsdb7UveqJQOH84DO3hSqRL8uyC4/DGVhBYgdFUdyS54AAMVTyjFJEHtldyqMCO4WP+Ad9ct86t
	LrK2GiVX1/5LJax6klaGTxy8XnbsUzX5eC562etFFMDrmyQERLCOjSHZ72Tjg4HyiWs1EzSiKNK9I
	nh6T4BphNnXc90JCosxBvLG8+EofN/3SEOKCvR2e17tP5mwdqNjRB8z/LkicR+LbWe3qGhR2ZSYEc
	o09ipgyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAgB-0000000GjHN-2DJp;
	Thu, 17 Dec 2026 12:33:51 +0000
Received: from out-160.mta1.migadu.com ([2001:41d0:203:375::a0] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAg7-0000000GjFS-34l5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:33:49 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=vCN2W35p4wmO+ul7P6QXsq8u0PXsnX4YsOzc1PSAWug=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797510824; v=1; x=1798115624;
 b=mHew6QEidLMTFm/LpCHkYFt3cLAwoGvliFdtBtmgnkbmyzxFXfaYpeFH/yVMd+9bp3E6iXrn
 uyTnlbxRcoIMrFyf3+vQP4Z9RpVH73FOAhzLj9TntSAIG7UMYFw2aJGLB29fWEg35UyblwkFKM4
 STjyhzGXCvvkbS3Vt+W/W06UlKRv8CmaMg8MsQLMgU6nnYovpn4Z24eifFLJqgCCb7y2E9ujRWG
 z3rwumV4scxWQcV6zWv50gE6ngEMP/E4pkkcgWvZ2/2SEUxDlvyY7KFTFjSZfefyyJOAsamkp34
 ICCpQr5LIEdotTMBpfMBwKlx/80lw0TIKUUxAwpMKK1lw==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id c1ba010690d5fad4;
	Thu, 17 Dec 2026 12:33:43 +0000
X-Mizu-Trace-ID: c1ba010690d5fad4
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
Subject: [PATCH 0/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K (soul)
Date: Thu, 17 Dec 2026 14:33:12 +0200
Message-ID: <20261217123324.454337-1-david@daika.dev>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_043348_202646_9500E5DD 
X-CRM114-Status: UNSURE (   9.10  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Notes on testing and limitations:
- Bindings and the compiled DTB were validated cleanly with
  dt_binding_check, dt-validate (full kernel schema), and checkpatch.pl
  --strict.
- Hardware configuration (eMMC, memory layout, PWM regulators/LED, and
  GPIOD_6 / GPIOD_10 Wi-Fi/BT power and reset lines) was derived from the
  vendor DTB and verified on real Xiaomi TV Stick 4K hardware running a
  downstream 6.18 Amlogic kernel that carries out-of-tree S4 USB nodes.
- Because S4 USB/xHCI nodes are not yet present in upstream
  meson-s4.dtsi, this mainline DTB has not been boot-tested end-to-end on
  mainline yet (the stick boots external Linux installations over USB
  OTG). For reference, once upstream S4 USB support lands, the Corigine
  xHCI controller node will also need "usb2-lpm-disable" to prevent
  MT7663U bulk endpoint timeouts during firmware download.

Tooling disclosure (per Documentation/process/generated-content.rst):
An AI coding assistant was used during vendor DTB analysis, hardware
bring-up debugging (including USB LPM diagnosis via usbmon), and drafting
the initial DTS and commit text. All changes were reviewed and verified
by the submitter.

David Lishchyshen (2):
  dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
  arm64: dts: amlogic: add Xiaomi TV Stick 4K

 .../devicetree/bindings/arm/amlogic.yaml      |   1 +
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 192 ++++++++++++++++++
 3 files changed, 194 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts

-- 
2.56.1


