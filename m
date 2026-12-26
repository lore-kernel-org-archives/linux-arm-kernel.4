Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB48606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 00:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zvchmlRk;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A6d5R6q8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=s8L5fW/boTtaTbZb1Qwg2SklG7WMbtc2Rk4VABELQC4=; b=zvchmlRk8Yl9mrZnirTmkOF5S9
	IixVrPHNcNPoYS4vYLtA/GJE9aPm6HnRewNGGKSV0hMX44wMyM3hSoAaW4a8+vI7lQGuttJ1drZ1o
	Zwmob5si1Pza98M3Rmu083Ehm5fGncOV86DmQ8F7nQb+yQxLUg9hbkv73BtwJFdYBvB90nfqGJn7d
	l28Y5w5soIAD9jZMQR1I5sGSFVP8O4lXfu6jlYrf7HX4iZv1FlyKv5F3nhvpZ1IrLWW6PWVIuP0cC
	xMfdLQSlGQup+nAmekRIkuOmIZlUA2qhL1ACigN9Rac1LXCCrPstl4b1DIhFREDSPiwtrO2AEIp0d
	7DUOyn6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFrK-0000000GsSs-2VeU;
	Sat, 26 Dec 2026 00:42:06 +0000
Received: from smtpcmd10102.aruba.it ([62.149.156.102])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFrH-0000000GsS7-0xDF
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 00:42:05 +0000
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id hFrBxwRoBW41bhFrBxdrvb; Sat, 26 Dec 2026 01:41:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798245717; bh=e4vwTxuSFzwns5PUSyA+iaN3lJDXJeAPdK3BrNgRduc=;
	h=From:To:Subject:Date:MIME-Version;
	b=A6d5R6q8gnZXjKpEhObmUyGq6QzwOhdf83nUCmGQmepzyUbDhEJrfb8Ocq9fM/9bG
	 UbOVAU/ST7dhYaMiDrq/nb7+jD/rHFPjObRRxMMEB6ZVLPiSbLoCC3RXoeyu32sCvJ
	 dDcuLjDUa98ExTQfnQuP4rx7CA5gCZClAEjIn9M5Jr+uR5gUcTNkaKrEvjR1K1PcUp
	 umXAavWYAtpaHY7WwZDaT9MvxCplNqy8vhq5lLVQTkKlJSyG6WVFAAIT5ZBGFlDgvJ
	 /WTnkkcj08FaflgxBg4ZhHnwrjcvEYCkHY3HPDscHDsJFMUTLMTfZwAUYHRJxFK83g
	 9rDZ/g9xHh5Tw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Quentin Schulz <quentin.schulz@cherry.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: [PATCH] arm64: dts: rockchip: fix Ethernet PHY not found on PX30 EVB
Date: Sat, 26 Dec 2026 01:41:56 +0100
Message-ID: <20261226004156.160282-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfJVw9lzDRa3dJ/rhIADIEoodWpMeTDXUraDtKY6UQUqDqpxrJW3oFjhBGmos68PngnW+VasSlgAPfedagfRfi15LTXsjrnNGbvLSHZXPEIlKuNoYqMio
 Kbjts4SF6JLckGopS7h4Z4QyJc8bH87NuvYFF/VxGIuS6KO9eFykkxvoAKG/3LZw3gjXB3CJDQEDYblSKLf0TlzP+sNNDloCefvgpdm462RMiv4JgQdshcZV
 1soxFZbT4fUsVHBqko3etKON+pO0hDWq1y8xindCsp5LcLpQt4iMH83A2ehwQbm7CyJvuQK6DDgX1QEqfPBr/lLipaodmi1zWw3+Rv48ltR0BrpfZO/7pEDm
 0sdXtPQOUrccfOpGRVHp/A49yaCgTLKxhTRy4ofMkXqNrYhU7hBuVkmWSub2g+u/aN0MLMi47A7Z0PAprcBAUt5FkqfEvELXsV20OSDlKWesHrKVe78Dxn69
 bTrOOBR2N7GkT6+vwiG0FcSQAjmFQstdUnZBStM0M/apLzHqvZs9vn1eGUCFbUmZHsn0KBH5s9plb2Wsd0J+FNYAbI2Sh/fQGbKYttVTSZKkKeBwGuXBYdET
 Efs=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_164203_742302_BA40A414 
X-CRM114-Status: GOOD (  12.61  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the px30 gmac got an mdio subnode, the MDIO bus is registered
with of_mdiobus_register(), which only probes the PHYs described in
the device tree instead of scanning the whole bus. The PX30 EVB does
not describe its RTL8201F PHY, so no PHY is found and Ethernet no
longer works:

  rk_gmac-dwmac ff360000.ethernet eth0: no phy found

Describe the PHY, at address 0 on the MDIO bus, and point the gmac
to it.

Fixes: ede4837a504c ("arm64: dts: rockchip: add basic mdio node to px30")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Tested on a PX30 Mini EVB with Linux 7.3.9: the RTL8201F is found,
the link comes up at 100Mbps/Full and DHCP and ping work.

AI assistance: Claude Code (Anthropic) was used to find the cause from the
driver code, to write the change and this commit message, and to run
checkpatch and dtbs_check. I reviewed and tested it on the board.

 arch/arm64/boot/dts/rockchip/px30-evb.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/px30-evb.dts b/arch/arm64/boot/dts/rockchip/px30-evb.dts
index 85d1642eb9be..5e161250aea5 100644
--- a/arch/arm64/boot/dts/rockchip/px30-evb.dts
+++ b/arch/arm64/boot/dts/rockchip/px30-evb.dts
@@ -169,6 +169,7 @@ &emmc {
 
 &gmac {
 	clock_in_out = "output";
+	phy-handle = <&rtl8201f>;
 	phy-supply = <&vcc_rmii>;
 	snps,reset-gpio = <&gpio2 13 GPIO_ACTIVE_LOW>;
 	snps,reset-active-low;
@@ -497,6 +498,13 @@ &isp_mmu {
 	status = "okay";
 };
 
+&mdio {
+	rtl8201f: ethernet-phy@0 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
 &pinctrl {
 	headphone {
 		hp_det: hp-det {
-- 
2.47.3


