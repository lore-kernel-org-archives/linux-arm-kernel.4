Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04840606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kKyzB9lv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUTxFkjA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OEWNr11P1os6yV3Hi1I+h0YtYBQ4UlnKDytw0/iPrPA=; b=kKyzB9lviFIafxgucH3P0DvIih
	k1euCupaQOBU2HZGjBH7YHsri+O08UQtcOknbhOhUPPEX1rFGF2sVz5aiw2/HtKxTzpWQoyfG5Tbs
	vOhFqprWj6ns+605WRn47xo4UGOrxhzu4QCzCTkazyccBYQAvVUGkiD3spTu7kgfE1FWZ3l9dFU1C
	5Iqp203C6O5eTQpLJ2dka2pUFMlL0fUOkhzS+bUc8qGrDcW0nO2cXPURHq+pmO81UTmbmT0UrbLwu
	EqpcF42lgjaC93XaloKvlBjweXhfIej1NqVe0YVsOlaV5UUOSSaC9Kcq6RcxdRP+CIiakHZJkaBuE
	VOF/SufA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Pr-000000018M7-0DHq;
	Fri, 11 Dec 2026 15:20:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2Pp-000000018Lv-39fM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:20:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA62061283;
	Fri, 11 Dec 2026 15:20:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069C01F01564;
	Fri, 11 Dec 2026 15:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797002408;
	bh=OEWNr11P1os6yV3Hi1I+h0YtYBQ4UlnKDytw0/iPrPA=;
	h=From:To:Cc:Subject:Date;
	b=YUTxFkjAi0vuHb1GB5wZWKV9iBqqwTW6yZPiEia3tRVlHMvQa/NLK5old8FDqelNh
	 xzTScIYdNK0j+PehWuTjU1BCH2/6WxA0ZX2mlwznbfRUuQ44Sxnv4mNlUnzTn95yM7
	 x9+5aGoDP2rLAmAqm7tIHhKcWQecn5NJdZUJDCJyLG6x/aSBxpvFL5Uw9tLScIK3dj
	 GC8CUyLChwjq+UzBiZA1CRAfq+0F9GK2ikbgUG7eA6iUYnl4aaBs5BGzEH5rtXMHNY
	 VoApCvhLIPM0Lyyn1Dm93z+zQd8RJnpRWgZOIl657upl6FcRRItClNMBwORxPQxyUR
	 W2i8swr9hco+g==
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
Subject: [PATCH net-next v7 0/2] net: stmmac: add SL2610 ethernet support
Date: Fri, 11 Dec 2026 22:59:38 +0800
Message-ID: <20261211145940.9010-1-jszhang@kernel.org>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series add Synaptics SL2610 ethernet support.

A consolidated MAINTAINERS update will follow once the subsystem series
have merged, avoiding overlapping changes to the Synaptics entry.

since v6:
  - collect Acked-by tag
  - update the fallback compatible to snps,dwmac-5.40a, which reflects
    the real IP version.
  - fix the latest netdev-bot+sashiko issues:
    add description to dt-binding to say how RGMII TXC or RMII REF_CLK
    is generated.

    address the issue in syna_dwmac_probe() if the MAC has no MDIO
    child, no phy-handle and no fixed-link.

    add a comment about bit4 of PHY interface selector


since v5:
  - fix the latest sashiko issues:
    Disabled legacy MDIO auto-probing without an enabled mdio child.

    Made ownership and routing checks use plat->mdio_bus_data,
    matching stmmac registration.

    Moved offset validation into probe for both MACs.

    Updated Kconfig and binding descriptions.

  - collect Reviewed-by tags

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


Jisheng Zhang (2):
  dt-bindings: net: Add Synaptics SL2610 DWMAC
  net: stmmac: Add glue layer for Synaptics SL2610 SoC

 .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
 .../bindings/net/syna,sl2610-dwmac.yaml       | 133 +++++++++++++
 drivers/net/ethernet/stmicro/stmmac/Kconfig   |  14 ++
 drivers/net/ethernet/stmicro/stmmac/Makefile  |   1 +
 .../net/ethernet/stmicro/stmmac/dwmac-syna.c  | 174 ++++++++++++++++++
 5 files changed, 323 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
 create mode 100644 drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

-- 
2.55.0


