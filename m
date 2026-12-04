Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F8C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dhyp8w9z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1DTAp5j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SoJZeZyBXBX+hlNACxFkjWZZSsEMnodZIYo/VvPeZD0=; b=Dhyp8w9z3SPXStjKfmRrS//Dwe
	6vjyOsUwVdrLpPiL9RemycjM0FFU7raGpKEMFMs7orvMM2Df0pSUGcuLYZuLCsXlYUvMaaHxF4HMx
	pbEoXk6x6B1AX2lQKDGek/c9sUhwmQkOLj8V5n+tYp11wx+JKiZWUIAf1Rt/t3w2J1/Ilz9IR9D31
	Ye/WsKeNqA35G8DsxHT1i9otpZPNV8fc0Ij3dwCQQ/q8vkyrzVRAq5nryLxlpfH/UtY1DB8r0Szb2
	X6z7Pi5woNmFhpPktkPKTG+EyRaswWVt4iPUcCKf/Rt9DtIWk2LlfcWMfS3StfbIh0unSw6Ny4pPI
	f95/DwPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVX3-00000000pBp-2ib5;
	Fri, 04 Dec 2026 15:49:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVWv-00000000p9Y-33aa
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:49:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C663F61F26;
	Fri,  4 Dec 2026 15:49:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89EF31F0092C;
	Fri,  4 Dec 2026 15:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399340;
	bh=SoJZeZyBXBX+hlNACxFkjWZZSsEMnodZIYo/VvPeZD0=;
	h=From:To:Cc:Subject:Date;
	b=g1DTAp5jVCf5SD1coDodPZargWRp7lBsHM3XmfhQYStxezqAVdjnrt74MytAVedfA
	 rQ/GvSB4bUMAxAe65TycKjXxUp+JYV9oW/ME8pOhAaJJmocjSJ6oeChobqnGeoMuRK
	 801EEDgLJhz/ay6qNhLW4iDUHZBaWDSZKicuzPpSuwJAzZx/jm9V4otztIFSaqkQwd
	 rttSlhsPSAIfywaeO8CVjOcU4TZRp5T+22fbYLm9CVT0fS/mmxhboKBt6bMBkUWnGC
	 JA+EvnkfMtWpCt89iFcZyGDln5c3QfW07yzMPhXCJWOz3zQnzrXtLwNehIKSPH5fe5
	 eUuUz9l2vw4PA==
From: Jisheng Zhang <jszhang@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: [PATCH net-next v5 0/2] net: stmmac: add SL2610 ethernet support
Date: Fri,  4 Dec 2026 23:28:34 +0800
Message-ID: <20261204152836.31432-1-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series add Synaptics SL2610 ethernet support.

A consolidated MAINTAINERS update will follow once the subsystem series
have merged, avoiding overlapping changes to the Synaptics entry.

since v4:
  - fix sashiko issues
  - address Rob's review comments

since v3:
  - use test_and_set_bit() etc. instead of link list + mutex for mdio owner

since v2:
  - remove sl2610 clk IDs, reset IDs dependency from dt-binding's example
  - add mdio owner validation per Andrew suggestion

since v1:
  - switch to one MDIO bus solution instead of MDIO demultiplexer
  - remove patches to add eth nodes to dtsi and enable eth for rdk. They
    will be sent separately
  - add constraints for interrupts, clocks, resets and so on
  - update dt-bindings example
  - use .set_phy_intf_sel()
  - use PHY_INTF_SEL_RGMII and PHY_INTF_SEL_RMII

A consolidated MAINTAINERS update will follow once the subsystem series
have merged, avoiding overlapping changes to the Synaptics entry.



Jisheng Zhang (2):
  dt-bindings: net: Add Synaptics SL2610 DWMAC
  net: stmmac: Add glue layer for Synaptics SL2610 SoC

 .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
 .../bindings/net/syna,sl2610-dwmac.yaml       | 122 +++++++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  11 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 165 ++++++++++++++++++
 5 files changed, 300 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

-- 
2.55.0


