Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E044606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kr3C4Qdc;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=aQrgAtZA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iojBK4CnNuco6PAC7qUOZlYmy6lv0eniFftPkbdjg2U=; b=Kr3C4Qdc6Q2DIq
	kwTSzs0sxsTtVQ6QpG9msGKCD3RlCjTVorFdEHkIoEBpsHP3CBFnKXTlhfphca+5+dPBA3s0sarHt
	09lnRjCgwQRu+/yL8+cnTCldx4Mej8U9iA1SmPcshY+5W6mWCeC9h1II2QAW0IrpDzjYf7KklCJ5R
	kMtVhXzKTfj2yTckTw7HkulI2NI4ozaGpuIhBbfXhMVdNGThLSGNrFVeXQSQKIRbWzLKCTPFqJIIG
	DSoeUxPOBxRM+ElO9cAL8SM6YJ4Ch5heW169KphY0tjMOwjF0Q03kcFrXUclVBpQ04RIE282grbZY
	hoVXku6bR71nSFp5SzCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXjW-0000000DyTO-2iMV;
	Thu, 10 Dec 2026 06:34:26 +0000
Received: from mailout4.samsung.com ([203.254.224.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXjU-0000000DyQl-1M30
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:34:25 +0000
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261210063421epoutp042151ec863bec46c8cee2d8d6df827a43~v0OXOOEta2898628986epoutp04E
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:34:21 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261210063421epoutp042151ec863bec46c8cee2d8d6df827a43~v0OXOOEta2898628986epoutp04E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884461;
	bh=iojBK4CnNuco6PAC7qUOZlYmy6lv0eniFftPkbdjg2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aQrgAtZAXulGKXBMs/e8i5QtXU/yTBeUJbVjR81WziBjFdKEsvJCv0c4K1cBy5imu
	 NANKIonK3SQuKqkEVXeKLzANpUJc+WsCUIWumuyZpfGCvCpnklup/GJUXK0Z15NJhh
	 Ih+RwBvtINrzfjctbYqex8g0nrncTVMZhz3UXA/U=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261210063421epcas5p36832b716b3cc65cb0e731aef1907433d~v0OWroikq0662906629epcas5p3a;
	Thu, 10 Dec 2026 06:34:21 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.88]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jlNGN1Wctz6B9m7; Thu, 10 Dec
	2026 06:34:20 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261210063315epcas5p35554bcfa7b71c28addbb8a3af48ea8e9~v0NZwvqFe1747917479epcas5p3m;
	Thu, 10 Dec 2026 06:33:15 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063313epsmtip1931b8df512944cd04bbea9adfd1fa4a6~v0NXQLJw-2268722687epsmtip1d;
	Thu, 10 Dec 2026 06:33:12 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 10/14] clk: samsung: exynos8855: add block usb clock
 support
Date: Thu, 10 Dec 2026 12:20:19 +0530
Message-Id: <20261210065023.3056582-11-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065023.3056582-1-raghav.s@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261210063315epcas5p35554bcfa7b71c28addbb8a3af48ea8e9
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063315epcas5p35554bcfa7b71c28addbb8a3af48ea8e9
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063315epcas5p35554bcfa7b71c28addbb8a3af48ea8e9@epcas5p3.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_223424_708954_C1580165 
X-CRM114-Status: GOOD (  14.39  )
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UPPERCASE_50_75,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register compatible and cmu_info data to support clocks.
CMU_USB, this provides clocks for USB

Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 drivers/clk/samsung/clk-exynos8855.c | 205 +++++++++++++++++++++++++++
 1 file changed, 205 insertions(+)

diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/clk-exynos8855.c
index 1524969b27ba..4f9edfc55f3e 100644
--- a/drivers/clk/samsung/clk-exynos8855.c
+++ b/drivers/clk/samsung/clk-exynos8855.c
@@ -20,11 +20,13 @@
 #define CLKS_NR_PERIC	(CLK_GOUT_PERIC_USI05_I2C_IPCLK + 1)
 #define CLKS_NR_PERIS	(CLK_GOUT_PERIS_TMU_PCLK + 1)
 #define CLKS_NR_TOP	(CLK_GOUT_CLKCMU_G3D_HTU + 1)
+#define CLKS_NR_USB	(CLK_GOUT_USB_USB20DRD_TOP_I_USB20DRD_REF_CLK_40 + 1)
 
 #define EXYNOS8855_HSI_GATE_DBG_OFFSET		0x2000
 #define EXYNOS8855_PERIS_GATE_DBG_OFFSET	0x2004
 #define EXYNOS8855_PERIC_GATE_DBG_OFFSET	0x2024
 #define EXYNOS8855_TOP_GATE_DBG_OFFSET		0x20A0
+#define EXYNOS8855_USB_GATE_DBG_OFFSET		0x2004
 
 #define EXYNOS8855_DRCG_EN_OFFSET	0x104
 #define EXYNOS8855_MEMCLK_OFFSET	0x108
@@ -2366,6 +2368,206 @@ static const struct samsung_cmu_info hsi_cmu_info __initconst = {
 	.memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
 };
 
+/* ---- CMU_USB --------------------------------------------------------- */
+
+/* Register Offset definitions for CMU_USB (0x13000000) */
+
+#define PLL_CON0_MUX_CLKCMU_USB_NOC_USER	0x0600
+#define PLL_CON1_MUX_CLKCMU_USB_NOC_USER	0x0604
+#define PLL_CON0_MUX_CLKCMU_USB_USB20DRD_USER	0x0610
+#define PLL_CON1_MUX_CLKCMU_USB_USB20DRD_USER	0x0614
+#define CMU_USB_CONTROLLER_OPTION0_CMU_CTRL	0x0800
+#define CLKOUT_CON_CMU_USB_CLKOUT0		0x0810
+#define CLK_CON_MUX_CLK_USB_USB20DRD		0x1000
+#define CLK_CON_DIV_CLK_USB_NOC_DIV3		0x1800
+#define CLK_CON_GAT_BLK_USB_UID_CMU_USB_IPCLKPORT_PCLK		0x2000
+#define CLK_CON_GAT_BLK_USB_UID_D_TZPC_USB_IPCLKPORT_PCLK	0x2004
+#define CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_ACLK	0x200c
+#define CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_PCLK	0x2010
+#define CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_PMMU0_USB_IPCLKPORT_CLK	0x201c
+#define CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_USB_IPCLKPORT_CLK	0x2020
+#define CLK_CON_GAT_BLK_USB_UID_S2PC_USB_IPCLKPORT_PCLK		0x2024
+#define CLK_CON_GAT_BLK_USB_UID_SPC_USB_IPCLKPORT_PCLK		0x202c
+#define CLK_CON_GAT_BLK_USB_UID_SYSREG_USB_IPCLKPORT_PCLK	0x2030
+#define CLK_CON_GAT_BLK_USB_UID_URAM_IPCLKPORT_ACLK		0x2034
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_CTRL_PCLK	0x2038
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBLINK_ACLK	0x203c
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBSUBCTL_APB_PCLK	0x2040
+#define CLK_CON_GAT_BLK_USB_UID_AS_APB_EUSBPHY_USB_IPCLKPORT_PCLKM	0x2050
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_APB_CLK	0x2058
+#define CLK_CON_GAT_BLK_USB_UID_BLK_USB_FRC_OTP_DESERIAL_IPCLKPORT_I_CLK	0x205c
+#define CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40	0x2060
+#define QCH_CON_CMU_USB_QCH		0x3000
+#define QCH_CON_D_TZPC_USB_QCH		0x3004
+#define QCH_CON_PPMU_D_USB_QCH		0x3010
+#define QCH_CON_S2MPU_S0_PMMU0_USB_QCH_S0	0x3014
+#define QCH_CON_S2MPU_S0_USB_QCH_S0		0x301c
+#define QCH_CON_S2PC_USB_QCH		0x3020
+#define QCH_CON_SPC_USB_QCH		0x302c
+#define QCH_CON_SYSREG_USB_QCH		0x3030
+#define QCH_CON_USB20DRD_TOP_QCH_S_EUSBCTL	0x303c
+#define QCH_CON_USB20DRD_TOP_QCH_S_SUBCTRL	0x3040
+#define QCH_CON_USB20DRD_TOP_QCH_S_EUSBPHY	0x3048
+#define QCH_CON_USB20DRD_TOP_QCH_S_LINK		0x304c
+
+static const unsigned long usb_clk_regs[] __initconst = {
+	PLL_CON0_MUX_CLKCMU_USB_NOC_USER,
+	PLL_CON1_MUX_CLKCMU_USB_NOC_USER,
+	PLL_CON0_MUX_CLKCMU_USB_USB20DRD_USER,
+	PLL_CON1_MUX_CLKCMU_USB_USB20DRD_USER,
+	CMU_USB_CONTROLLER_OPTION0_CMU_CTRL,
+	CLKOUT_CON_CMU_USB_CLKOUT0,
+	CLK_CON_MUX_CLK_USB_USB20DRD,
+	CLK_CON_DIV_CLK_USB_NOC_DIV3,
+	CLK_CON_GAT_BLK_USB_UID_CMU_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_D_TZPC_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_ACLK,
+	CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_PMMU0_USB_IPCLKPORT_CLK,
+	CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_USB_IPCLKPORT_CLK,
+	CLK_CON_GAT_BLK_USB_UID_S2PC_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_SPC_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_SYSREG_USB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_URAM_IPCLKPORT_ACLK,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_CTRL_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBLINK_ACLK,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBSUBCTL_APB_PCLK,
+	CLK_CON_GAT_BLK_USB_UID_AS_APB_EUSBPHY_USB_IPCLKPORT_PCLKM,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_APB_CLK,
+	CLK_CON_GAT_BLK_USB_UID_BLK_USB_FRC_OTP_DESERIAL_IPCLKPORT_I_CLK,
+	CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40,
+	QCH_CON_CMU_USB_QCH,
+	QCH_CON_D_TZPC_USB_QCH,
+	QCH_CON_PPMU_D_USB_QCH,
+	QCH_CON_S2MPU_S0_PMMU0_USB_QCH_S0,
+	QCH_CON_S2MPU_S0_USB_QCH_S0,
+	QCH_CON_S2PC_USB_QCH,
+	QCH_CON_SPC_USB_QCH,
+	QCH_CON_SYSREG_USB_QCH,
+	QCH_CON_USB20DRD_TOP_QCH_S_EUSBCTL,
+	QCH_CON_USB20DRD_TOP_QCH_S_SUBCTRL,
+	QCH_CON_USB20DRD_TOP_QCH_S_EUSBPHY,
+	QCH_CON_USB20DRD_TOP_QCH_S_LINK,
+};
+
+/* List of parent clocks for Muxes in CMU_USB */
+PNAME(mout_clkcmu_usb_noc_user_p) = { "oscclk", "dout_clkcmu_usb_noc" };
+PNAME(mout_clkcmu_usb_usb20drd_user_p) = { "oscclk", "dout_clkcmu_usb_usb20drd" };
+PNAME(mout_clk_usb_usb20drd_p) = { "oscclk_usb_link", "mout_clkcmu_usb_usb20drd_user" };
+
+static const struct samsung_mux_clock usb_mux_clks[] __initconst = {
+	MUX(CLK_MOUT_USB_NOC_USER, "mout_clkcmu_usb_noc_user",
+	    mout_clkcmu_usb_noc_user_p, PLL_CON0_MUX_CLKCMU_USB_NOC_USER, 4, 1),
+	MUX(CLK_MOUT_USB_USB20DRD_USER, "mout_clkcmu_usb_usb20drd_user",
+	    mout_clkcmu_usb_usb20drd_user_p, PLL_CON0_MUX_CLKCMU_USB_USB20DRD_USER, 4, 1),
+	MUX(CLK_MOUT_USB_USB20DRD, "mout_clk_usb_usb20drd",
+	    mout_clk_usb_usb20drd_p, CLK_CON_MUX_CLK_USB_USB20DRD, 0, 1),
+};
+
+static const struct samsung_div_clock usb_div_clks[] __initconst = {
+	DIV(CLK_DOUT_USB_NOC_DIV3, "dout_clkcmu_usb_noc_div3",
+	    "mout_clkcmu_usb_noc_user", CLK_CON_DIV_CLK_USB_NOC_DIV3,
+	    0, 4),
+};
+
+static const struct samsung_gate_clock usb_gate_clks[] __initconst = {
+	GATE(CLK_GOUT_USB_CMU_USB_PCLK, "gout_usb_cmu_usb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_CMU_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_SYSREG_USB_PCLK, "gout_usb_sysreg_usb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_SYSREG_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_D_TZPC_USB_PCLK,
+	     "gout_usb_d_tzpc_usb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_D_TZPC_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_PPMU_D_USB_ACLK,
+	     "gout_usb_ppmu_d_usb_aclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_PPMU_D_USB_PCLK,
+	     "gout_usb_ppmu_d_usb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_PPMU_D_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_S2MPU_S0_PMMU0_USB_CLK,
+	     "gout_usb_s2mpu_s0_pmmu0_usb_clk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_PMMU0_USB_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_S2MPU_S0_USB_CLK,
+	     "gout_usb_s2mpu_s0_usb_clk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_S2MPU_S0_USB_IPCLKPORT_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_S2PC_USB_PCLK, "gout_usb_s2pc_usb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_S2PC_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_SPC_USB_PCLK, "gout_usb_spc_usb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_SPC_USB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_URAM_ACLK, "gout_usb_uram_aclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_URAM_IPCLKPORT_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_I_EUSB_CTRL_PCLK,
+	     "gout_usb_usb20drd_top_i_eusb_ctrl_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_CTRL_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_I_USBLINK_ACLK,
+	     "gout_usb_usb20drd_top_i_usblink_aclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBLINK_ACLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_I_USBSUBCTL_APB_PCLK,
+	     "gout_usb_usb20drd_top_i_usbsubctl_apb_pclk",
+	     "mout_clkcmu_usb_noc_user",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USBSUBCTL_APB_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_AS_APB_EUSBPHY_USB_PCLKM,
+	     "gout_usb_as_apb_eusbphy_usb_pclkm",
+	     "dout_clkcmu_usb_noc_div3",
+	     CLK_CON_GAT_BLK_USB_UID_AS_APB_EUSBPHY_USB_IPCLKPORT_PCLKM,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_I_EUSB_APB_CLK,
+	     "gout_usb_usb20drd_top_i_eusb_apb_clk",
+	     "dout_clkcmu_usb_noc_div3",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_EUSB_APB_CLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_USB_USB20DRD_TOP_I_USB20DRD_REF_CLK_40,
+	     "gout_usb_usb20drd_top_i_usb20drd_ref_clk_40",
+	     "mout_clk_usb_usb20drd",
+	     CLK_CON_GAT_BLK_USB_UID_USB20DRD_TOP_IPCLKPORT_I_USB20DRD_REF_CLK_40,
+	     21, 0, 0),
+};
+
+static const struct samsung_cmu_info usb_cmu_info __initconst = {
+	.mux_clks               = usb_mux_clks,
+	.nr_mux_clks            = ARRAY_SIZE(usb_mux_clks),
+	.div_clks               = usb_div_clks,
+	.nr_div_clks            = ARRAY_SIZE(usb_div_clks),
+	.gate_clks              = usb_gate_clks,
+	.nr_gate_clks           = ARRAY_SIZE(usb_gate_clks),
+	.nr_clk_ids             = CLKS_NR_USB,
+	.clk_regs               = usb_clk_regs,
+	.nr_clk_regs            = ARRAY_SIZE(usb_clk_regs),
+	.sysreg_clk_regs	= dcrg_memclk_sysreg,
+	.nr_sysreg_clk_regs	= ARRAY_SIZE(dcrg_memclk_sysreg),
+	.clk_name               = "bus",
+	.auto_clock_gate        = true,
+	.gate_dbg_offset        = EXYNOS8855_USB_GATE_DBG_OFFSET,
+	.option_offset          = CMU_USB_CONTROLLER_OPTION0_CMU_CTRL,
+	.drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
+	.memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
+};
+
 static int __init exynos8855_cmu_probe(struct platform_device *pdev)
 {
 	const struct samsung_cmu_info *info;
@@ -2387,6 +2589,9 @@ static const struct of_device_id exynos8855_cmu_of_match[] = {
 	}, {
 		.compatible = "samsung,exynos8855-cmu-peris",
 		.data = &peris_cmu_info,
+	}, {
+		.compatible = "samsung,exynos8855-cmu-usb",
+		.data = &usb_cmu_info,
 	}, {
 	},
 };
-- 
2.34.1


