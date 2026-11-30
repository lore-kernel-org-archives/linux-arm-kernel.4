Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A36606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DuAksLxl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a74YzyzM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=flPJC5TPyfcUaRSjCiXVflWIMov3erhkAc8yqSsIO/A=; b=DuAksLxlo2mcRGj0sRsWnWt2c0
	3uAkijx9lRN8PGpl+D7Hd514Snnzrkhl6hibpjF2e9SduqKvp8q2P/h7qUNUnkN13fOSuY+tjvM2B
	QRNrRlkNv8e9fYVkqrCaLIk177nNFS0WAsj4CHQe83Nbm8QiBOyUNVbhiZxM7RXJjnRy2yvHXdg3b
	1cqXSCiNZUG6ASpt4zFu3akWaa4MxfyiiPdvxq/kdmvDblGOfWw8pQVwwLiIijmG/r7FgubePYfFl
	kYjcLWfTkyq2fKQyCYuuaGIQ0p0WU7M0PU+rOPUD402qQLai4JAWwdnHhIlIhGAXpBjoGmoa1d/QX
	K6Ds526w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0kq-00000004WuN-3LBe;
	Mon, 30 Nov 2026 12:45:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0kk-00000004Ws3-0dE1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:45:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EC0C62036;
	Mon, 30 Nov 2026 12:45:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796042704;
	b=uq0CiSEbozYR82fXyeOtAatkX3JABV7G9sF/UY2BNsogzhZqMZ8MNTF2UH5LGkuZUOHd
	 zjpJLyV0F30viesVWJDOPAS+ymA39u5tlFphGLSkvSIsR/yDRGIhzZUTHbEdArSD1gcHi
	 OGTtXagiqO1YuVPKsH37rsK1aRW/BLpgi7VXkNsysSxomL9DGfEKCnwxkDzmFMV32B4QA
	 g++4DkEt6Cp4dcn8dQF2f/bGg+h0q0myRe+tZw3EOWm7dcLtBLQXkAa/1wE7nvAzEHk4l
	 QbobXczWy8LAJPVxtGIaK1U8vQ8ofggAym0ZF4sGcpJhQylB45gFXLt8FxakalDEAYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796042704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=flPJC5TPyfcUaRSjCiXVflWIMov3erhkAc8yqSsIO/A=;
	b=GjD9lHKYn40fRmqQJbMcNlcUweUX8hgDGYkfspodO3aRxdNEr2xLM7toLsA8tpNUCOjY
	 6uv+Od7RXyPg5uLaMd5uDkr8/w66EA+oILyxdc8US5u3knfMZBxhfMKtCvB7sIdjambPS
	 71L4qe74i5fJ8YsR+dovZ7fMDW6OcF94eG2d8TUBdcSONkyNkch86VQNjB8F4mqgOeFNy
	 0v6YN+YrqvGtw4gYcd9VkJKojimm/F1iYRxpPlnD/ChLaSWyZiMuQzCLhp0H9D04xv2Yy
	 KJReotVt1FL9VjzEUyWrTWKOnr4nTOC9ilFWRFwvGvwMmuqfDyS7RbxJkvbaSElY2qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96A411F00A02;
	Mon, 30 Nov 2026 12:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042704;
	bh=flPJC5TPyfcUaRSjCiXVflWIMov3erhkAc8yqSsIO/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a74YzyzMgmWvka8gqzNz+Hm8OsLt/l+OdynDWRkcjkt9FxV0z4Qq85PVVOyjuvP9k
	 G+opKY3L9sQGQFrM6UIeCmKAlKBn8HYZWU+0hArJDaFbQSz7vlZEsryGWqBSeflniD
	 8RstlHNCV5Ji0sqEeLDt0Qm6aQl33ClmLnYiOgv7GuKsGgfwSXdpP5EvRoKWm/HKeW
	 0wgeN4dJfy50xA3K3wRW1DHH56RF1Xh9sYxcqjLua/RXGqSHlMD+AB9TRwFpZD/XHt
	 PY1ovWWiX+hS+hqYS4Xe1Ui05TcKuJ/28wORFGyeGDCGLx+T7PwfO2aCfX3SR2/ZVT
	 ZyVdUFPfHAxJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26F4B4E850;
	Mon, 30 Nov 2026 12:44:54 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 15:44:55 +0300
Subject: [PATCH v3 3/3] ARM: multi_v7_defconfig: Enable CS7542 board
 peripherals
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-b4-cs7542-peripherals-dts-v3-3-f9da13176728@gmail.com>
References: <20261130-b4-cs7542-peripherals-dts-v3-0-f9da13176728@gmail.com>
In-Reply-To: <20261130-b4-cs7542-peripherals-dts-v3-0-f9da13176728@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Fil Dunsky <filipp.dunsky@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796042692; l=3974;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=vT4krSx42qoR3S8n7cGSEM30fEtc2yONk4X37rZ0GVY=;
 b=vJv3xkf3Vmh9zA8otB41QmDrr79S9yvcfxafRH3Ln+XCePX2VASQtvOtN9XrbO1dH7nqMvpSs
 ZYjpg/ONRcwCLdZ7ZWqvf1L3dWsN7T3iwc8Ahd2ET8jGUzeh5+pYoK5
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UPPERCASE_50_75,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Build the shared providers and boot-critical storage, watchdog and
network support for Almond+. Enable the QCA8337 switch driver and U-Boot
environment NVMEM layout needed for its factory MAC addresses. Existing
generic ath9k/ath10k and xHCI support supplies the PCIe endpoint
drivers.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 23f144359..dde9393ba 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -177,6 +177,7 @@ CONFIG_NFC_S3FWRN5_I2C=m
 CONFIG_PCIEPORTBUS=y
 CONFIG_PCI_MVEBU=y
 CONFIG_PCI_TEGRA=y
+CONFIG_PCIE_CS7542=y
 CONFIG_PCIE_RCAR_HOST=y
 CONFIG_PCI_RCAR_GEN2=y
 CONFIG_PCI_LAYERSCAPE=y
@@ -203,6 +204,7 @@ CONFIG_MTD_CFI_INTELEXT=y
 CONFIG_MTD_PHYSMAP=y
 CONFIG_MTD_PHYSMAP_OF=y
 CONFIG_MTD_RAW_NAND=y
+CONFIG_MTD_NAND_CS752X=y
 CONFIG_MTD_NAND_DENALI_DT=y
 CONFIG_MTD_NAND_OMAP2=y
 CONFIG_MTD_NAND_OMAP_BCH=y
@@ -252,12 +254,14 @@ CONFIG_B53_SPI_DRIVER=m
 CONFIG_B53_MDIO_DRIVER=m
 CONFIG_B53_MMAP_DRIVER=m
 CONFIG_NET_DSA_BCM_SF2=m
+CONFIG_NET_DSA_QCA8K=m
 CONFIG_NET_DSA_RZN1_A5PSW=m
 CONFIG_SUN4I_EMAC=y
 CONFIG_SPI_AX88796C=m
 CONFIG_BCMGENET=m
 CONFIG_BGMAC_BCMA=y
 CONFIG_SYSTEMPORT=m
+CONFIG_CS7542_ETHERNET=y
 CONFIG_MACB=y
 CONFIG_NET_CALXEDA_XGMAC=y
 CONFIG_FTGMAC100=m
@@ -300,6 +304,7 @@ CONFIG_CAN_C_CAN=m
 CONFIG_CAN_C_CAN_PLATFORM=m
 CONFIG_CAN_RCAR=m
 CONFIG_CAN_MCP251X=y
+CONFIG_MDIO_CS75XX=y
 CONFIG_MDIO_MSCC_MIIM=m
 CONFIG_USB_PEGASUS=y
 CONFIG_USB_RTL8152=m
@@ -409,6 +414,7 @@ CONFIG_VIRTIO_CONSOLE=y
 CONFIG_ASPEED_KCS_IPMI_BMC=m
 CONFIG_ASPEED_BT_IPMI_BMC=m
 CONFIG_HW_RANDOM=y
+CONFIG_HW_RANDOM_CS75XX=y
 CONFIG_HW_RANDOM_ST=y
 CONFIG_HW_RANDOM_QCOM=m
 CONFIG_TCG_TPM=m
@@ -423,6 +429,7 @@ CONFIG_I2C_ASPEED=m
 CONFIG_I2C_AT91=m
 CONFIG_I2C_BCM2835=y
 CONFIG_I2C_CADENCE=y
+CONFIG_I2C_CS75XX=y
 CONFIG_I2C_DAVINCI=y
 CONFIG_I2C_DESIGNWARE_CORE=y
 CONFIG_I2C_DIGICOLOR=m
@@ -480,6 +487,7 @@ CONFIG_SPI_XILINX=y
 CONFIG_SPI_SPIDEV=y
 CONFIG_SPMI=y
 CONFIG_PINCTRL_AS3722=y
+CONFIG_PINCTRL_CS7542=y
 CONFIG_PINCTRL_MCP23S08=m
 CONFIG_PINCTRL_MICROCHIP_SGPIO=y
 CONFIG_PINCTRL_OCELOT=y
@@ -492,6 +500,7 @@ CONFIG_PINCTRL_QCOM_SSBI_PMIC=y
 CONFIG_PINCTRL_RZA2=y
 CONFIG_PINCTRL_RZN1=y
 CONFIG_GPIO_ASPEED_SGPIO=y
+CONFIG_GPIO_CS75XX=y
 CONFIG_GPIO_DAVINCI=y
 CONFIG_GPIO_DWAPB=y
 CONFIG_GPIO_EM=y
@@ -568,6 +577,7 @@ CONFIG_UNIPHIER_THERMAL=y
 CONFIG_DA9063_WATCHDOG=m
 CONFIG_XILINX_WATCHDOG=y
 CONFIG_ARM_SP805_WATCHDOG=y
+CONFIG_ARM_TWD_WATCHDOG=y
 CONFIG_AT91SAM9X_WATCHDOG=y
 CONFIG_SAMA5D4_WATCHDOG=y
 CONFIG_S3C2410_WATCHDOG=m
@@ -1018,6 +1028,7 @@ CONFIG_EDAC_HIGHBANK_L2=y
 CONFIG_RTC_CLASS=y
 CONFIG_RTC_DRV_AC100=y
 CONFIG_RTC_DRV_AS3722=y
+CONFIG_RTC_DRV_CS75XX=y
 CONFIG_RTC_DRV_DS1307=y
 CONFIG_RTC_DRV_HYM8563=m
 CONFIG_RTC_DRV_MAX8907=y
@@ -1097,6 +1108,7 @@ CONFIG_CHROME_PLATFORMS=y
 CONFIG_CROS_EC=m
 CONFIG_CROS_EC_I2C=m
 CONFIG_CROS_EC_SPI=m
+CONFIG_COMMON_CLK_CS7542=y
 CONFIG_COMMON_CLK_MAX77686=y
 CONFIG_COMMON_CLK_RK808=m
 CONFIG_COMMON_CLK_SCMI=y
@@ -1223,14 +1235,17 @@ CONFIG_PWM_TIECAP=m
 CONFIG_PWM_TWL=m
 CONFIG_PWM_TWL_LED=m
 CONFIG_PWM_VT8500=y
+CONFIG_CS75XX_INTC=y
 CONFIG_KEYSTONE_IRQ=y
 CONFIG_RESET_MCHP_SPARX5=y
 CONFIG_RESET_SCMI=y
+CONFIG_RESET_CS7542=y
 CONFIG_RESET_TI_SCI=m
 CONFIG_RESET_TI_SYSCON=m
 CONFIG_PHY_SUN4I_USB=y
 CONFIG_PHY_SUN9I_USB=y
 CONFIG_PHY_BRCM_USB=m
+CONFIG_PHY_CS7542_PCIE=y
 CONFIG_PHY_HIX5HD2_SATA=y
 CONFIG_PHY_BERLIN_SATA=y
 CONFIG_PHY_BERLIN_USB=y
@@ -1264,6 +1279,7 @@ CONFIG_NVMEM_RMEM=m
 CONFIG_NVMEM_ROCKCHIP_EFUSE=m
 CONFIG_NVMEM_STM32_ROMEM=m
 CONFIG_NVMEM_SUNXI_SID=y
+CONFIG_NVMEM_U_BOOT_ENV=y
 CONFIG_NVMEM_VF610_OCOTP=y
 CONFIG_FSI=m
 CONFIG_FSI_MASTER_GPIO=m

-- 
2.53.0



