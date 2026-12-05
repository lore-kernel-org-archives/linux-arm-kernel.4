Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0C6606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 08:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c7FoNWA/;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kLaGBzXK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hZTH5ZfbLkIA/C7tU0u4sbEsaRm0/OtvGarRNCzPeRg=; b=c7FoNWA/7vRB4A
	1z0K74NbqlDftUZwk4HDRGaLXeFHRkm4TDR3uORSbXCfW1/5rModGpkUllp4H/AE+h2itT51ULEa9
	XUJJFQ5FLCnnMtzkN5CSjupgYVLDFul6qAzNQn4hxUe/5YXZIvIgb/04ulAPZKWlCUN8xXS7VGktE
	eJodOlE6kvF3vRTCB8mAr2jpD1+/pdiovCZZkP/uPJXmKC5xrE4jfqZsyEKUBkNDtUgd5rjI5CGlp
	Q23/RdL3eKLAA3hPa3qjTzEMGSjevgv3Uhu7XuQGTLPinZ95cljkzk5yT/8rszFx+LsgNRXwpEEx/
	UqPfoAZBrpbMrPzZHJFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlTo-00000002CnR-0GPi;
	Sat, 05 Dec 2026 08:50:54 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlTl-00000002CmR-2WEA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 08:50:50 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f1a4443407so10748965ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 00:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796460649; x=1797065449; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hZTH5ZfbLkIA/C7tU0u4sbEsaRm0/OtvGarRNCzPeRg=;
        b=kLaGBzXKGLXvn7XWWDKQkRVnu1XJuGf7ORqmXWD1jBOuEKQYwWwIdgxqFk+bqWp/YN
         0RKtSoXWEjaw4xx9bMcx+eDebbKu1MJAt3RPYF0OhfWGkMRiy6dHjF9a7Q8FkdfVcaI2
         dZk+22AMpThK+QEq+QzBm5h0d/WCJL5fH8c17pLf7U0P78zCe025bRiDlHxduGLvNlzO
         JyXRdVBrgHY/dwM5tMkBfvLeqbnHFpPPLsSJN9P1I6N1glWjmzIxtB1w4f121lnGow3k
         2pcjiQqWbJlww3gGfMm2khjDQp2O+JdlDSI6YjgAoXkokIy/r9iNWQ5j0MrRPLQwDieO
         /Cww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460649; x=1797065449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hZTH5ZfbLkIA/C7tU0u4sbEsaRm0/OtvGarRNCzPeRg=;
        b=g3QvY2hZOevaU3sj1pYYROoF4wYEUbjMA+5Pl97OT//TKMomfKowNi5D6aYQZL82dK
         f/xylYYWdtydIyoYtHuKk8iCDsqD3OGOVEa4YHWjxbfWg1CMENztKC5xpuhvwMeABi7e
         vd0CsxPSisCcysAdod4nKAoSoG66EPXZ8WUK+Erokz3sYf6Q+o7IwiQdf40qzNT27cZO
         jK2HtdRkinB3jyCkOQO5+LPcQi+ehE3RPjxUY8cQ3UJV74VxIzpfro87/OPoRyGLQ6Al
         S5U1GjwbqXCV5uzx+l4PlsKgUWodLXM3+yvUXE2cblQPzgyIFpVz2d95uyGKhmeDZ9E0
         yYnA==
X-Forwarded-Encrypted: i=1; AL+hErHdG8paSaxoY0A84R45GidAnC2c5TTPu3Yls/0A9OcKPXJWiMiziDQwbSQjGsZVRBWjWmqOyRblWhYCNS9zrk3W@lists.infradead.org
X-Gm-Message-State: AB4q+uF+5Ez8cZi4uCik2jDqWQyZmmsoDsANV9P/M3OlP+vp2HeX4BJ5
	N7Q4go/KNP8qS2cWq/1z8Au3zAi1+oiJ+cA3r2dLCFJARzz23mnviqObeEm1KhyJeg==
X-Gm-Gg: AZFdTZe+XugJDVNn0lmG1HdY/MmHcmVcgl6PuqIJDEogGfOwmEkou52pP+jJdbLKkb4
	Jb6oNG25ayeSkYqSbf7luUPv3kXDeT5ufbCNGOgZWxnQaOJlYJy53wh9Ej3lJUvwu15PvefCGaV
	zo6Ca5t9hnVUxGDp9ugh19+FzEL349pR4v78V85eXKLeBFKom0btFHQYVDnRsp2GAYuceKZS0fC
	JTJusGB229cLIM/gAXzJkpRA265cKQ56sHRYq9MpEM0YqUcqanL+PuoHyHV0LbonZTH6pIAo5Jg
	CwOJyXYT7NYRQONjSbS4ZJpm6fCMLzxrgozbDnCzDYp88QKIU8JlAoC+n4WefN0e8hkw5yuDC/U
	iOkKbwtxSLzug62hHyERYowZcn1vA9n/1cM/sf8SwgDIIkgH3bo4UWefuMF2j7s0S0c+ElJXUFw
	h/wOwp7BK5DzxxiW2AINRbsIytjhLxf4IiHfepBBLTDIrO/VVKm+MMibMDG2LEYKTK8XE7IEk8p
	5sj4Y8zJqKPH9C5qXCYxo14brrC4nlbpb3ocUFXS8/fKke/32L/4DeOBOcUpYuWrwfwZmAcQdYh
	0W+5Bk2tPXshVjlVhnE/QIYO2k0e1VSbdQANNocjgUlFjOG2Mc/wWZrdBISr16gFi0rjRVWcd/c
	Q457P+0XpAssOCtbJLQBzZFQ8jfKW3k2NgHYj4mX+
X-Received: by 2002:a17:903:3788:b0:2f1:6bb:55e0 with SMTP id d9443c01a7336-2f1ba2255femr39130305ad.47.1796460648714;
        Sat, 05 Dec 2026 00:50:48 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm24884125ad.39.2026.12.05.00.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:50:48 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next v2 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat,  5 Dec 2026 15:50:32 +0700
Message-ID: <367360b84b5f2ab80a55da37c9f59428e680a019.1796460469.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796460469.git.jjc@jclark.com>
References: <cover.1796460469.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_005049_651657_25F09C74 
X-CRM114-Status: GOOD (  17.63  )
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
---
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 76922cbc4526..921ba831edfd 100644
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
 	const struct socfpga_dwmac_ops *ops;
 };
 
@@ -154,6 +156,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
 	}
 
 	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
+	dwmac->f2h_ptp_aux_trig =
+		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
 
 	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
 	if (np_splitter) {
@@ -493,6 +497,21 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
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
@@ -703,7 +722,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
 };
 
 static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
-	.set_phy_mode = socfpga_gen10_set_phy_mode,
+	.set_phy_mode = socfpga_agilex5_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
 };
 
-- 
2.56.1


