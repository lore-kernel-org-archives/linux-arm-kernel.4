Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B39606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iDx+k9TS;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Z0OAzPuk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XARA47CHztPfnl62lOU3Pf45NSs31UvejTKdp5sdhdk=; b=iDx+k9TSwCoFCA
	6W4mX29krLvbqcu3c3KDqZSMjqfcOu8CV8Lg9DUk2s9HGHVLjbEJD7s4txCUVKJR7PhG4mEJ5B9R5
	mtdmxK2FbIkDB6yu9ZrcVlxVi+4WBE1zElGRcjBaEOAjdse7Feqbjcz5uPsPbEtd8o/dm53lUNJnQ
	GNLcXwbEd9/WJCGkH0WebB3qPLMS/N2essYmQrLa8ERuofmjO2I8AZpoxvJAIOmZCuDKk1uIv4dtc
	iLs92yQv0IMHshG2VAV6NmUDmmbDfVABXzmGyUazU1QDoYzv8sHFF5BG6krRA+VTK7coe6G1g00Wj
	YciMWzkGxBKkdfAklH8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8TO-0000000F57T-1GjB;
	Thu, 03 Dec 2026 15:11:50 +0000
Received: from mailout1.samsung.com ([203.254.224.24])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8TI-0000000F53s-3VdK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:11:48 +0000
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261203151141epoutp0105c9e6f4babf5891398d0fec54cbee00~txxDpqbLl2438724387epoutp01Z
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 15:11:41 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261203151141epoutp0105c9e6f4babf5891398d0fec54cbee00~txxDpqbLl2438724387epoutp01Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310701;
	bh=XARA47CHztPfnl62lOU3Pf45NSs31UvejTKdp5sdhdk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Z0OAzPukgY6Qk4AX2SG9XAgn6wBQdsp0cyJImdauYxg2VearbcYz9Hn2oB0ATV7ET
	 319aAJPGP4HzhJjsLMxQWt02/WQ501ZfAw8F5Vgqfpx6UBaRjQvq9L7vD3DlXL9soX
	 qDvV8sY1SzRXQjo9Qr0ryS8CvplyDqeLFkiN60i4=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261203151140epcas5p2c080be48aeaaa3f6405afd5bd778a3e4~txxCjP0du2117821178epcas5p2s;
	Thu,  3 Dec 2026 15:11:40 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.88]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jgJ4W4TQwz3hhT3; Thu,  3 Dec
	2026 15:11:39 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261203145333epcas5p350dec97f0172073655b88ad9b9d5a4a8~txhOQDvB20583205832epcas5p3B;
	Thu,  3 Dec 2026 14:53:33 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145331epsmtip1789f68b2606dbe6ed849716609b958fb~txhL486723131831318epsmtip19;
	Thu,  3 Dec 2026 14:53:31 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 08/14] clk: samsung: exynos8855: add block peris clock
 support
Date: Thu,  3 Dec 2026 20:40:40 +0530
Message-Id: <20261203151046.1562399-9-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261203145333epcas5p350dec97f0172073655b88ad9b9d5a4a8
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145333epcas5p350dec97f0172073655b88ad9b9d5a4a8
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145333epcas5p350dec97f0172073655b88ad9b9d5a4a8@epcas5p3.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071145_215111_BF7DEFCC 
X-CRM114-Status: GOOD (  18.08  )
X-Spam-Score: -4.6 (----)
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UPPERCASE_50_75,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register compatible and cmu_info data to support clocks.
CMU_PERIS, this provides clocks for PERIS

Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 drivers/clk/samsung/clk-exynos8855.c | 179 +++++++++++++++++++++++++++
 1 file changed, 179 insertions(+)

diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/clk-exynos8855.c
index e5b3e4f03b31..70a3206b569e 100644
--- a/drivers/clk/samsung/clk-exynos8855.c
+++ b/drivers/clk/samsung/clk-exynos8855.c
@@ -17,8 +17,10 @@
 
 /* NOTE: Must be equal to the last clock ID increased by one */
 #define CLKS_NR_PERIC	(CLK_GOUT_PERIC_USI05_I2C_IPCLKPORT_IPCLK + 1)
+#define CLKS_NR_PERIS	(CLK_GOUT_PERIS_TMU_IPCLKPORT_PCLK + 1)
 #define CLKS_NR_TOP	(CLK_GOUT_CLKCMU_G3D_HTU + 1)
 
+#define EXYNOS8855_PERIS_GATE_DBG_OFFSET	0x2004
 #define EXYNOS8855_PERIC_GATE_DBG_OFFSET	0x2024
 #define EXYNOS8855_TOP_GATE_DBG_OFFSET		0x20A0
 
@@ -2155,6 +2157,180 @@ static const struct samsung_cmu_info peric_cmu_info __initconst = {
 	.memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
 };
 
+/* ---- CMU_PERIS --------------------------------------------------------- */
+
+/* Register Offset definitions for CMU_PERIS (0x10030000) */
+#define PLL_CON0_MUX_CLKCMU_PERIS_NOC_USER	0x0600
+#define PLL_CON1_MUX_CLKCMU_PERIS_NOC_USER	0x0604
+#define PLL_CON0_MUX_CLK_PERIS_GIC_USER	0x0610
+#define PLL_CON1_MUX_CLK_PERIS_GIC_USER	0x0614
+#define CMU_PERIS_CONTROLLER_OPTION0_CMU_CTRL                  0x800
+#define CLKOUT_CON_CMU_PERIS_CLKOUT0	0x0810
+#define CLK_CON_MUX_CLK_PERIS_GIC	0x1000
+#define CLK_CON_DIV_CLK_PERIS_NOCP	0x1800
+#define CLK_CON_DIV_CLK_PERIS_OTP	0x1804
+#define CLK_CON_GAT_BLK_PERIS_UID_GIC_IPCLKPORT_GICCLK	0x2004
+#define CLK_CON_GAT_BLK_PERIS_UID_CMU_PERIS_IPCLKPORT_PCLK	0x201c
+#define CLK_CON_GAT_BLK_PERIS_UID_D_TZPC_PERIS_IPCLKPORT_PCLK	0x2020
+#define CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_PCLK	0x2024
+#define CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_PCLK	0x2028
+#define CLK_CON_GAT_BLK_PERIS_UID_PWM_IPCLKPORT_I_PCLK_S0	0x202c
+#define CLK_CON_GAT_BLK_PERIS_UID_SPC_PERIS_IPCLKPORT_PCLK	0x203c
+#define CLK_CON_GAT_BLK_PERIS_UID_SYSREG_PERIS_IPCLKPORT_PCLK	0x2040
+#define CLK_CON_GAT_BLK_PERIS_UID_TMU_IPCLKPORT_PCLK	0x2044
+#define CLK_CON_GAT_BLK_PERIS_UID_WDT0_IPCLKPORT_PCLK	0x2048
+#define CLK_CON_GAT_BLK_PERIS_UID_WDT1_IPCLKPORT_PCLK	0x204c
+#define CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_I_OSCCLK	0x2050
+#define CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_I_OSCCLK	0x2054
+#define DMYQCH_CON_DFTMUX_PERIS_QCH	0x3000
+#define QCH_CON_GIC_QCH			0x3004
+#define QCH_CON_CMU_PERIS_QCH		0x3020
+#define QCH_CON_D_TZPC_PERIS_QCH	0x3024
+#define QCH_CON_PWM_QCH			0x3028
+#define QCH_CON_SPC_PERIS_QCH		0x3034
+#define QCH_CON_SYSREG_PERIS_QCH	0x3038
+#define QCH_CON_TMU_QCH			0x303c
+#define QCH_CON_WDT0_QCH		0x3040
+#define QCH_CON_WDT1_QCH		0x3044
+#define QCH_CON_OTP_CON_SUB_QCH		0x3048
+#define QCH_CON_OTP_CON_TOP_QCH		0x304c
+
+static const unsigned long peris_clk_regs[] __initconst = {
+	PLL_CON0_MUX_CLKCMU_PERIS_NOC_USER,
+	PLL_CON1_MUX_CLKCMU_PERIS_NOC_USER,
+	PLL_CON0_MUX_CLK_PERIS_GIC_USER,
+	PLL_CON1_MUX_CLK_PERIS_GIC_USER,
+	CMU_PERIS_CONTROLLER_OPTION0_CMU_CTRL,
+	CLKOUT_CON_CMU_PERIS_CLKOUT0,
+	CLK_CON_MUX_CLK_PERIS_GIC,
+	CLK_CON_DIV_CLK_PERIS_NOCP,
+	CLK_CON_DIV_CLK_PERIS_OTP,
+	CLK_CON_GAT_BLK_PERIS_UID_GIC_IPCLKPORT_GICCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_CMU_PERIS_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_D_TZPC_PERIS_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_PWM_IPCLKPORT_I_PCLK_S0,
+	CLK_CON_GAT_BLK_PERIS_UID_SPC_PERIS_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_SYSREG_PERIS_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_TMU_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_WDT0_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_WDT1_IPCLKPORT_PCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_I_OSCCLK,
+	CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_I_OSCCLK,
+	DMYQCH_CON_DFTMUX_PERIS_QCH,
+	DMYQCH_CON_DFTMUX_PERIS_QCH,
+	QCH_CON_GIC_QCH,
+	QCH_CON_CMU_PERIS_QCH,
+	QCH_CON_D_TZPC_PERIS_QCH,
+	QCH_CON_PWM_QCH,
+	QCH_CON_SPC_PERIS_QCH,
+	QCH_CON_SYSREG_PERIS_QCH,
+	QCH_CON_TMU_QCH,
+	QCH_CON_WDT0_QCH,
+	QCH_CON_WDT1_QCH,
+	QCH_CON_OTP_CON_SUB_QCH,
+	QCH_CON_OTP_CON_TOP_QCH,
+};
+
+/* List of parent clocks for Muxes in CMU_PERIS */
+PNAME(mout_clkcmu_peris_noc_user_p) = { "oscclk", "dout_clkcmu_peris_noc" };
+PNAME(mout_clk_peris_gic_p) = { "oscclk", "mout_clkcmu_peris_gic_user" };
+PNAME(mout_clkcmu_peris_gic_user_p) = { "oscclk", "dout_clkcmu_peris_gic" };
+
+static const struct samsung_mux_clock peris_mux_clks[] __initconst = {
+	MUX(CLK_MOUT_PERIS_NOC_USER, "mout_clkcmu_peris_noc_user",
+	    mout_clkcmu_peris_noc_user_p, PLL_CON0_MUX_CLKCMU_PERIS_NOC_USER, 4, 1),
+	MUX(CLK_MOUT_PERIS_GIC, "mout_clk_peris_gic",
+	    mout_clk_peris_gic_p, CLK_CON_MUX_CLK_PERIS_GIC, 0, 1),
+	MUX(CLK_MOUT_PERIS_GIC_USER, "mout_clkcmu_peris_gic_user",
+	    mout_clkcmu_peris_gic_user_p, PLL_CON0_MUX_CLK_PERIS_GIC_USER, 4, 1),
+};
+
+static const struct samsung_div_clock peris_div_clks[] __initconst = {
+	DIV(CLK_DOUT_PERIS_NOCP, "dout_clkcmu_peris_nocp",
+	    "mout_clkcmu_peris_noc_user", CLK_CON_DIV_CLK_PERIS_NOCP,
+	    0, 4),
+	DIV(CLK_DOUT_PERIS_OTP, "dout_clkcmu_peris_otp",
+	    "oscclk", CLK_CON_DIV_CLK_PERIS_OTP,
+	    0, 4),
+};
+
+static const struct samsung_gate_clock peris_gate_clks[] __initconst = {
+	GATE(CLK_GOUT_PERIS_CMU_PERIS_PCLK, "gout_peris_cmu_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_CMU_PERIS_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_SYSREG_PERIS_PCLK, "gout_peris_sysreg_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_SYSREG_PERIS_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_WDT0_PERIS_PCLK, "gout_peris_wdt0_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_WDT0_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_WDT1_PERIS_PCLK, "gout_peris_wdt1_peris_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_WDT1_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_GIC_IPCLKPORT_GICCLK, "gout_peris_gic_ipclkport_gicclk",
+	     "mout_clk_peris_gic",
+	     CLK_CON_GAT_BLK_PERIS_UID_GIC_IPCLKPORT_GICCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_D_TZPC_PERIS_IPCLKPORT_PCLK,
+	     "gout_peris_d_tzpc_peris_ipclkport_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_D_TZPC_PERIS_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_OTP_CON_SUB_IPCLKPORT_PCLK,
+	     "gout_peris_otp_con_sub_ipclkport_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_SUB_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_OTP_CON_TOP_IPCLKPORT_PCLK,
+	     "gout_peris_otp_con_top_ipclkport_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_OTP_CON_TOP_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_PWM_IPCLKPORT_I_PCLK_S0,
+	     "gout_peris_pwm_ipclkport_i_pclk_s0",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_PWM_IPCLKPORT_I_PCLK_S0,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_SPC_PERIS_IPCLKPORT_PCLK,
+	     "gout_peris_spc_peris_ipclkport_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_SPC_PERIS_IPCLKPORT_PCLK,
+	     21, 0, 0),
+	GATE(CLK_GOUT_PERIS_TMU_IPCLKPORT_PCLK, "gout_peris_tmu_ipclkport_pclk",
+	     "dout_clkcmu_peris_nocp",
+	     CLK_CON_GAT_BLK_PERIS_UID_TMU_IPCLKPORT_PCLK,
+	     21, 0, 0),
+};
+
+static const unsigned long dcrg_sysreg[] __initconst = {
+	EXYNOS8855_DRCG_EN_OFFSET,
+};
+
+static const struct samsung_cmu_info peris_cmu_info __initconst = {
+	.mux_clks               = peris_mux_clks,
+	.nr_mux_clks            = ARRAY_SIZE(peris_mux_clks),
+	.div_clks               = peris_div_clks,
+	.nr_div_clks            = ARRAY_SIZE(peris_div_clks),
+	.gate_clks              = peris_gate_clks,
+	.nr_gate_clks           = ARRAY_SIZE(peris_gate_clks),
+	.nr_clk_ids             = CLKS_NR_PERIS,
+	.clk_regs               = peris_clk_regs,
+	.nr_clk_regs            = ARRAY_SIZE(peris_clk_regs),
+	.sysreg_clk_regs	= dcrg_sysreg,
+	.nr_sysreg_clk_regs	= ARRAY_SIZE(dcrg_sysreg),
+	.clk_name               = "bus",
+	.auto_clock_gate        = true,
+	.gate_dbg_offset        = EXYNOS8855_PERIS_GATE_DBG_OFFSET,
+	.option_offset          = CMU_PERIS_CONTROLLER_OPTION0_CMU_CTRL,
+	.drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
+};
+
 static int __init exynos8855_cmu_probe(struct platform_device *pdev)
 {
 	const struct samsung_cmu_info *info;
@@ -2170,6 +2346,9 @@ static const struct of_device_id exynos8855_cmu_of_match[] = {
 	{
 		.compatible = "samsung,exynos8855-cmu-peric",
 		.data = &peric_cmu_info
+	}, {
+		.compatible = "samsung,exynos8855-cmu-peris",
+		.data = &peris_cmu_info,
 	}, {
 		.compatible = "samsung,exynos8855-cmu-top",
 		.data = &top_cmu_info,
-- 
2.34.1


