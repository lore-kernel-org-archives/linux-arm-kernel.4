Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A38E60A263E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xhPG9vwv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E4ampjZpf0dgjznGu/xo/UlgzhLMrl7fJ7HfOn6RjkA=; b=xhPG9vwvMk2Phwyi1gcebIA+FK
	VrTKNTkE32qEl0DTGZ46lGYPPI9inxWRF1Ts88gri0W1pX+yn77q7Qs3DqXl8m935K6giD31NdI7S
	vSpYLd3+iRJ4HXl7I0LGvhT3loR8W5rx0X4inumBfqzZYQ1SWSf/x+mco2A/td4Bl5mpquT56qEDx
	yA4rorT0/AUD0Of7lpQkj585JMT/uW6JSqE9pM/SUqqnhCC2V8B8gyrEmtLgapmQLRi+ofEJd+8PC
	+kWBbepHGx/YBfLIrJ+DWYNgFV7eEkVI5EdKQcfOBuOHpYzLGjIlNDWtZEAYdxSrjEiWsu6h4pYAH
	thVwOYnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNh-00000002qEo-3zlJ;
	Sat, 12 Dec 2026 10:31:10 +0000
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNX-00000002q46-3WRt
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:02 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so1789115e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:30:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071457; x=1797676257;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E4ampjZpf0dgjznGu/xo/UlgzhLMrl7fJ7HfOn6RjkA=;
        b=0k1IQlYXCAS68tJX11CREIKyTjhKeWfxpjUNO5KduQ08HxO9vuPyKMoYhg3c8sry5J
         egY+s5jayKa4rVxkAj93mHlClD603rQ2J09wq0LcQf4EHxtMY+hiABdc8UcxyBUb+dSy
         EGsVhWDaq7OKnqdRt3g3gIcsKJUxDhYoy0t4irexov2bRPHcZxg/jm4mKv86UAfm9qAB
         QWr/TIIfgmwDaJSxcsFrSlsADn3GzeMx5KlEZSLnyC71wYuxgbSBQAMKyZLcQ8ZU7b4Q
         SsgEctKXKMCQbiA4+5uZKKk1YQZW+ghdFTKs6vDNc1zA7TsEBNJD9Z0ntEhqupsQofCZ
         OXmw==
X-Forwarded-Encrypted: i=1; AL+hErGsiL2/0C/qt/6Pw/21BrNm2XCImASAr/n5ImD727mYBBrp/iwaJWrj+yxJwGa5f9f8QOQDHyr9hsAelG5ig8m9@lists.infradead.org
X-Gm-Message-State: APuU4Z+f3FzGX1wXJ/tpR/tky01jU6lYSc5GEXHU2P8kgrKM5DYlEyWQ
	pFJ91aRNF+u4Fxi73L1t4bRZE5ccb5lKB1eZ3h8l53vSVX6K/5jotNYY
X-Gm-Gg: AZFdTZdUcZqo0MRI1BblIQD8iUpDmkIzvmKDdquRBJW1MtIQV9MNB78I0ok1EocBWiT
	XEZObzo4KnxQTdzeovvDeqbqchDXKE9TxkedWOGmY/K1+tnUa8EU0LnYCXqA0imU7c22hC057id
	KBd2vfc6hMCIPV/oPr6Y5NbvpoE0vWh14roXCSkoxSPc6JRIEmT+tbhs/SST6oh1Zg5v6/bV0nx
	s7CohUFIMS0pWQH6xFTJ5aGI6V9vr4f+ryP8jmD6dUGS6Cxkmul+Hbej7ZruQdkDZ0zywsNuzCM
	mHL70+tIpaZcNzUvKYqnVOON3eEdI7T7GEBXJSCI3UfUZCh++DAsBU5DIo8YfkbVNs3BvtcuE25
	zOc6tZ+csvaWe3YZ/0GZdxWqNqRphljCeblyJZmoo+M8KTpfk3MU82dsBccgveUgeFuycnRPkRz
	TBANeYqMK8IyUIzZDoRhj73SzFNY2hx1vjD8UW41JRy8EuwQtTZDbn0ghW4D5ENU/h+5GbvfBrE
	soLcYUsMJ7ggKulpvxh5IcFmCWizKCEtbg9xKRnKDJDxDhHgtqzlWWCI8XG1POcmLkAW09c1kJN
	18GyTeqUKnEpGvP/pYRy/kWeVi8iTI3wHgQ/SmXzS2fBPtn5AYLlEND2YCs/QUn2/vq/rlPVYk1
	Mb6M9tpnpQz9HDA1YCKylsK2K7XGYCUUZJVgScXUbUW6Jgw==
X-Received: by 2002:a05:600c:468a:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bc34d7e6cbmr23235575e9.33.1797071457309;
        Sat, 12 Dec 2026 02:30:57 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:56 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/9] Add USB support for the Amlogic T7
Date: Sat, 12 Dec 2026 10:30:46 +0000
Message-ID: <20261212103055.170862-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023100_013919_95582809 
X-CRM114-Status: GOOD (  20.25  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 (A311D2) has the G12A USB 2 PHY, the G12A USB3 + PCIe
combo PHY, and two Corigine dual-role USB controllers. In the host role
each controller is a plain xHCI. This series adds the host role for both
controllers, both USB 2 PHYs and the USB 3 lane of the combo PHY, and
enables the three USB ports of the Khadas VIM4.

Patches by tree:
 - phy: 1, 2 (USB 2 PHY), 7, 8 (USB3 + PCIe combo PHY)
 - usb: 3, 4 (controller binding, xhci-plat)
 - amlogic: 5, 6, 9 (device tree)

The series is based on next-20261208. Patches 1 and 2 build on the S4
support in the phy tree ("phy: amlogic: meson-g12a-usb2: add S4
support"); the T7 PHY is close to the S4 one. Patch 6 only has context
from the VIM4 thermal changes in the amlogic tree.

Notes for review:
 - Each USB 2 port has a small block of control registers (power-on
   reset, host mode, PHY ready) at 0xfe03a000 + 0x20 * port. The vendor
   driver handles them in its PHY driver, and so does this series: they
   are the second register range of each USB 2 PHY node. The USB 3
   registers of the same block (0xfe03a080) are the second range of the
   combo PHY node. No range is shared between nodes.
 - The controllers can also be USB devices. Mainline has no driver for
   the Corigine device controller, so only the host role is supported.
   The binding already includes usb-drd.yaml and the board sets
   dr_mode = "host", so device mode can be added later without changing
   existing device trees.
 - The controllers report 64-bit addressing but use only the lower 32
   bits (patch 4, XHCI_NO_64BIT_SUPPORT, as on R-Car).
 - A warm reboot left the USB 2 PHY stuck; a reset pulse does not clear
   it, holding the reset does (patch 2). The combo PHY gets the same
   treatment (patch 8).
 - Patch 8 sets bits 18:17 of combo PHY register 0x18 to 2, as the
   vendor driver does. Neither the vendor code nor the datasheet names
   this field.

Tested on the Khadas VIM4: on next-20261130 without clk_ignore_unused,
also after unbinding and binding the host controller; on next-20261127
after warm reboots; and on v7.4-rc4 after a cold boot:
 - USB 3.0 socket: SuperSpeed, 99-110 MB/s read from a USB 3 flash drive
 - USB 2.0 socket (on-board hub): 44 MB/s read with the same drive
 - USB-C port, host role through a powered hub: flash drive (41 MB/s),
   network adapter (287/343 Mbit/s with iperf3), card reader
 - hot plug; no errors in the log

Changes since v1:
 - patch 3: clocks before interrupts, and power-domains right after
   interrupts, in properties, required and the example (Rob, Sashiko)
 - patch 5: the controller node properties follow the same order
 - Reviewed-by from Rob on patches 1, 3 and 7
 - rebased on next-20261208

v1: https://lore.kernel.org/all/20261129092810.146043-1-tanure@linux.com/

Lucas Tanure (9):
  dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb2: add T7 support
  dt-bindings: usb: add the Amlogic T7 USB controller
  usb: host: xhci-plat: add Amlogic T7 support
  arm64: dts: amlogic: t7: add the USB controllers
  arm64: dts: amlogic: khadas-vim4: enable the USB ports
  dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
  phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
  arm64: dts: amlogic: t7: add the USB3 PHY

 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   |  53 ++++++---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       |  46 +++++++-
 .../bindings/usb/amlogic,t7-usb.yaml          |  78 +++++++++++++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  14 +++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   |  63 ++++++++++
 drivers/phy/amlogic/phy-meson-g12a-usb2.c     |  95 +++++++++++++--
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 drivers/usb/host/xhci-plat.c                  |   7 ++
 8 files changed, 432 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml


base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.56.1


