Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD12606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWwGHoDL;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OYyjun+y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/gRlzfkD4x0UeK3rggqKkAF3cgz2AG8P1W9ND38WY6c=; b=FWwGHoDL7NZx7d
	N916phWCTSZ+6auRRRwBgQvIXcPc8ZVmsdbkvH8TvT0Sjyc7hQQCjA+FDkqsZ5ZGENpHyqsmyBoVP
	24wx/l7+G4Lv0ggClZkNScmqNPmgSOdbw4jjwRMG2oGw2iOTf7mEMdnMh4NSgD7G/KJjeN70qUgFy
	LSK/TSBkKrPBHHu3Y3uzIMayWJQ+rttQfVrjW+XBF2ORAToAPMNyxCYxRbIqrvSRcqgGkW4acFIAz
	XBxf3PywAOPtOOrKMvfGaISAyi3etjtDMbSXEyesNFm3Y2nt57rSdG2eNwlkNlbflipj39LMeMIaq
	myKST5CWEsXHPLVa3IyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAzP-00000002FYz-0Gft;
	Sat, 12 Dec 2026 00:29:27 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAzK-00000002FXL-2jzE
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:29:24 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f04bea9a93so13117265ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797035362; x=1797640162; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gRlzfkD4x0UeK3rggqKkAF3cgz2AG8P1W9ND38WY6c=;
        b=OYyjun+yRz0JOy/vG87EcrHw/n2BCtHyx9HXWN4XCgZAjiT8WCXfHhOIvCpQ5y76vW
         LB7aTI1x5tE+Nv01sQcgCiavUdaM15uI85qh3zMaJ1u1BC6Xc1WjdybIANJkjJ0HbAKG
         IYBdWaGabgFyfI8dEhA7mbZTCoY3qdlLwQAYMYcJ1SmzGpacUrKQ2HqU9BPlBCPIZDsl
         /PimJFosuZ5kk5YThctj+99zwWcV81FU1LG/pZ8p5du3hP/hatUeJnlbtKUiUVZ3cSNW
         GXd26PQmPof6reshIrCgUbJ4yGwOLox9nVGs0sstM/d2i5DpvJhIStd6Nz1PmU2JpN8m
         11Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035362; x=1797640162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/gRlzfkD4x0UeK3rggqKkAF3cgz2AG8P1W9ND38WY6c=;
        b=A+qqqGEubN+ANB/wggXSc4wLysw+Dw+grXSpxwEvjsLeAM9uaFKY5SSK14NFSEUDnm
         VjLnaP9Gp2r3RUjZIixOZQHHIhSFIin46QNbi1SgWmr8cR6+yzToxBUjhojmQ6KNUMxD
         h0uV0HyGsRLWYWZbwTQt3phnQlUDKAKHZpNHSBaOQsU8ldS/MxEVelRRKGMk3N5A8QAv
         9/E7XnlrR0VhICYw7e+aLSo5HNR6U9EgObUOQQI+KuPgMkOF5sXRt6DxaaQ1Q4h6xuDn
         EJU6xN/zzjaYvPWhKfbyf4tpwA/ttymzE6H8rTXr1C75ONPQLs1Q85YY63jW9zYfW17c
         AMyQ==
X-Forwarded-Encrypted: i=1; AL+hErFCdi6iY7A7M+0q1pxIootmZuPPAx3jOvn+l2+Fna6tSDJ6MQXFEhCDBpYfYAiVZhrq5J7ve+k7bx+eAiPEIwsP@lists.infradead.org
X-Gm-Message-State: AB4q+uEoawVa1dUzMJGDxNA7jNOkZtdEx5B2r0ZsNWNMHlJsxF1w3/Vw
	Dd8omSf4Sh41lzosP6O9lw5BMW086ME/nRMOwh3v9GO/AT/wS/lAYvgiT/cucg1yTA==
X-Gm-Gg: AZFdTZeTfYj+Hcv0033HsOpJD+oFLyxnraipAriK8CosFhP0o2h20NEqSGThYHODcBK
	tJ23pFGfldx7odLxd8cemcU8BM+CC5YsQKMbMxdaGBSRTVT5ENAiK4AuqmvS3ZSGsCmsWD+EWKh
	dHGXqLAws+vcz62AW3y41wG/dBHRYLFBVugUH1nsJRqPv9QkyRXni+rYfb9/NHvFXmLI6AzfcOv
	NMJShyOLIR6RS62XTZ2ZRatIUqwQIFGfsA1y70WTA8bIX7cS1CRjZKgpkHOaVibVzqmj69joGvh
	Zzoa7aVcjLVfAWEgeRrL1lqKlYxuUJiwpNsEGAFOAl+zJOHxZ6fgXkoAtuHuyXMXGwVbiQr2Lr+
	YcVYLCVFdG47GnRFuqEGBrUMMfLZcTjWCeuCzljr0jN0LtIxNGOpnj39HWqObwKat1zf5OhgLv8
	nw9Z1D0QiXszfW9DjnHvifHKOPFda9HgWO/lRyVFbmq37xuMzJYu/dPXYictXw8H5ATDd5ZHh1e
	ujWogK2vjhxHxgBSTnTjfyusQ0kPhDDpDddGCU+s7Ih/kO8essEoi/CCSK0zBprDJ3wN2UQf/el
	xLfQ+tFiKvMA65I+W5/3lKuVmjVrkgGgoUFWYmmBQ+SIt6GCr82DOem9Xh4p354B8o0ucXPPQfO
	/6p+DsHYsYgJrwCpHb38=
X-Received: by 2002:a17:903:22c8:b0:2ef:ddd6:716a with SMTP id d9443c01a7336-2f47ba0b837mr45608405ad.50.1797035361713;
        Fri, 11 Dec 2026 16:29:21 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm28102965ad.31.2026.12.11.16.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:29:21 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net-next v3 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat, 12 Dec 2026 07:29:04 +0700
Message-ID: <d92d24a3bb46b3534e693fd1042194f899eb8fa2.1797033254.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797033254.git.jjc@jclark.com>
References: <cover.1797033254.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_162922_699364_8D1DA2F3 
X-CRM114-Status: GOOD (  17.69  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC.

The EMAC's trigger input takes its signal from an HPS pin unless the
ppstrig_sel bit (bit 4) of the EMAC's tsn register in the System
Manager selects the FPGA fabric. Nothing in the kernel sets that bit.

Add a set_phy_mode() for Agilex 5 that sets ppstrig_sel when the device
tree has altr,f2h-ptp-aux-trig, clears it otherwise, and then calls the
gen10 set_phy_mode().

Tested on a Terasic DE25-Nano, with a separate series that makes
external timestamps work on XGMAC: with the property, external
timestamp channel 1 reports one event per pulse from a header pin.
The EMAC's FPGA interface (fpgaintf_en_3) was disabled during the test.

Signed-off-by: James Clark <jjc@jclark.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index bd0886058fc1..f2f60d6a51a0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -28,6 +28,7 @@
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
 #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
 #define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
+#define SYSMGR_AGILEX5_TSN_PPSTRIG_SEL BIT(4)
 
 #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
 #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
@@ -69,6 +70,7 @@ struct socfpga_dwmac {
 	void __iomem *tse_pcs_base;
 	void __iomem *sgmii_adapter_base;
 	bool f2h_ptp_ref_clk;
+	bool f2h_ptp_aux_trig;
 	phy_interface_t mac_interface;
 	const struct socfpga_dwmac_ops *ops;
 };
@@ -155,6 +157,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
 	}
 
 	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
+	dwmac->f2h_ptp_aux_trig =
+		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
 
 	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
 	if (np_splitter) {
@@ -494,6 +498,21 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 	return 0;
 }
 
+static int socfpga_agilex5_set_phy_mode(struct socfpga_dwmac *dwmac,
+					struct device *dev)
+{
+	/* Take the trigger of auxiliary snapshot 1 from the FPGA fabric, or
+	 * from the HPS I/O pin multiplexer. This must be set before the EMAC
+	 * leaves reset, which socfpga_gen10_set_phy_mode() does last.
+	 */
+	regmap_update_bits(dwmac->sys_mgr_base_addr, dwmac->reg_offset,
+			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL,
+			   dwmac->f2h_ptp_aux_trig ?
+			   SYSMGR_AGILEX5_TSN_PPSTRIG_SEL : 0);
+
+	return socfpga_gen10_set_phy_mode(dwmac, dev);
+}
+
 static int socfpga_dwmac_pcs_init(struct stmmac_priv *priv)
 {
 	struct socfpga_dwmac *dwmac = priv->plat->bsp_priv;
@@ -706,7 +725,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
 };
 
 static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
-	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.set_phy_mode = socfpga_agilex5_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
 };
 
@@ -729,7 +748,7 @@ static void socfpga_agilex5_tsn_gmac_setup_plat_dat(struct socfpga_dwmac *dwmac)
 }
 
 static const struct socfpga_dwmac_ops socfpga_agilex5_tsn_gmac_ops = {
-	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.set_phy_mode = socfpga_agilex5_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_tsn_gmac_setup_plat_dat,
 };
 
-- 
2.56.1


