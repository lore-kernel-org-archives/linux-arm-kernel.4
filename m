Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B33A606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kivr7m/S;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tSzm/oTh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OZNFquBsX2Ywpi+ZU2pH0UNjARC0+vZn8UDee7dxrg4=; b=Kivr7m/Szy9aat
	8LJcTN8BSNV0ipK9fV0M9Zu6riBKaXSs+mfEuMIRLc5tHX9yLMr5vuN5E8IM3r8h3OUQ612l36eeY
	A4GzHMvaFlLyGkyOIkBffT6748da+GGCVAgmzUlMB+11ZBW6/V9710lO5Att3IBaOeWqs2vf2L9Bn
	lpLSAFN0FvYP78pGl0E+TVKHh8OUxhl6Fy0zn1E6MLQadvYQtbjTLhI7U9WPkqBhb5YKrjjrdOOYk
	lMjSxAcu7A2m+VmEmVFBVL25qUWR+HAATrpenwrzBwRkwjX/205kMj959WRJT8K7iz//40KPPfco/
	Tpt69llWJVSKHFwuu72Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJF8-000000070mG-2nNr;
	Tue, 01 Dec 2026 08:29:42 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJF6-000000070l4-1LuL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:29:41 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b40d23e1adso7510193a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796113779; x=1796718579; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZNFquBsX2Ywpi+ZU2pH0UNjARC0+vZn8UDee7dxrg4=;
        b=tSzm/oThX0wBRXaR0/0q/wVDCfdCgaLadowMDhGspH+bRimL3Gq+UvZ51TPAQwsdn2
         Bkv3ayKsuIcyfEgMwiBOLWqlixvDF7okv6RckmlXp+AKQsOrJE6KIZIyFno24gey33ui
         +l5uDcPuYsRAyFJmR7+LPQgwtu/5K859bnecLwIzTJmoTO8PsC4fKdy4pbKeUzg2ERsx
         DS38kik2qMVPApZdEMHWG0NVxmu8QRT2BGSYR1AfskO8egudzPslIpDFxWy10GlCRpU9
         zRs0h5psvfqjMcBaQZy6XSrGfbgR/c6RjFeZa9ioH0Pw8XY0E8enK2xuypKpfCqgJC1L
         tv1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113779; x=1796718579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OZNFquBsX2Ywpi+ZU2pH0UNjARC0+vZn8UDee7dxrg4=;
        b=pL9jyGTyrpxHPpts1u4w7011xTH3r1l7I6hDHezJfQ6GlB2FPLuNQ6W5l1BDi3Un5X
         qWliMGBB/xC06kpHM6z1Db2gZKYc0ABdzGIw215zuU6vESKYekIMiuOFISJJr+MZuCM4
         mDIrlfMv7bXjTYjR0Zt6O8elODOj7Rf19cdD69I6Qe05hG6Bb+X2KgazOFLUi1cSfB/8
         fa2pCRgcwlWYctJTrDmyNOeb5EQHFO8ZoIg+fQGHjhOBzorfUjEBOeU9MC/5xztAofde
         RELbA2A5HB2HCRMt95u60tyeLiC2Wfq+1OpLt5TBOdxOClV6RGKR4WU1z/0KdPvJjdb3
         v4ew==
X-Forwarded-Encrypted: i=1; AL+hErF49LSzl3PPphikRFb+/TFSca8NeR5yeS3lQRuXPRDWNczNoIzJx5eXb8UoNqr1NZwQN2Okp+BK33tRcOl6+3sH@lists.infradead.org
X-Gm-Message-State: APuU4Z+DYbIx1EqZSCNNoOJEQwXXHGwkEL8L8Mq6YImYlO6nKhWA4p5j
	wzE81vOE6dhg/2WNSWCH4rxb8rBF7RW68NQllKduukSO20+VRLJ5kMYBmlycZGOwdg==
X-Gm-Gg: AZFdTZfnl01Rg1yXxoCxF0x9xbHsbYOSXY6Nf4FFiEh4RfLGQTbRdGTsAPbiORdkGI3
	Pb9vt8QYWJ3aDOnzojNfTmuvaTUZELlYBmMg84Xy4faOLzW3EJW17Lm69LVWc0Y6NFGfZGGgMow
	wFIWQ2sOel+Aj6vNrsRRkVErAelUPdA6CjiyG0WdcSCq6XNTTmLeDHCiRObpgdYVL4MBa6uZyg/
	JMZjORDWsVF4OpX6RRre1xgpDv3g0Hasrvj22PE57CsjNIsBlQe8WMxGL9NmISnqzVbDfsMzrdC
	7SwoSHFlXCulJRtuJZZG8NMER9WeQBqm1hM6A9m6pfGszGdwNcE3XNFT40LEQcNKwXkXY2AN5ch
	McI2o6y60JhrEeodOXZCDATzTfB69GTNGrObba138pH6aiNtM24DtLaZF+TYzmG9E1UyIpsEK6K
	m3wiNxiExpXt2S0GYpa2sYqmQPj1iTSxFOnlVlXJH7JpnwEUSIZ4T9NHLKzy2x0P0RaNKFZbAJr
	8+Sw9EydvehSoVm3NBMYr7Mzg2+INBSvTnQHzt/MZvjIox86agITPt6XGm29oH8s3eSXD8QZeit
	/q8JwJTbKu7ZY3s9iJtetVH8HIJV92C/gf6cmvopFNBuVA3yUwH+mwaRUEncdJIb/huf1ghIA1c
	nlj+8BseeHavJt2qSAQ==
X-Received: by 2002:a17:90b:4d0a:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3b41c8fe203mr38606915a91.11.1796113779354;
        Tue, 01 Dec 2026 00:29:39 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm41081844a91.5.2026.12.01.00.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:29:39 -0800 (PST)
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
Subject: [PATCH net-next 2/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Tue,  1 Dec 2026 15:29:23 +0700
Message-ID: <c0bc9280fa492b03753d6eea686fe387e4373df5.1796106489.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796106489.git.jjc@jclark.com>
References: <cover.1796106489.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002940_366779_00EADCA0 
X-CRM114-Status: GOOD (  18.64  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Set the bit when the device tree has altr,f2h-ptp-aux-trig, and clear
it otherwise. It has to be written while the EMAC is in reset, which is
where the PHY mode is written to the same register.

Tested on a Terasic DE25-Nano, with a separate series that makes
external timestamps work on XGMAC: with the property, external
timestamp channel 1 reports one event per pulse from a header pin.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index 4e0187ffe0d3..0a706624d285 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -28,6 +28,7 @@
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
 #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
 #define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
+#define SYSMGR_AGILEX5_TSN_PPSTRIG_SEL BIT(4)
 
 #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
 #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
@@ -56,6 +57,8 @@ struct socfpga_dwmac_ops {
 	int (*set_phy_mode)(struct socfpga_dwmac *dwmac_priv,
 			    struct device *dev);
 	void (*setup_plat_dat)(struct socfpga_dwmac *dwmac_priv);
+	/* The control register has the ppstrig_sel bit */
+	bool has_ppstrig_sel;
 };
 
 struct socfpga_dwmac {
@@ -69,6 +72,7 @@ struct socfpga_dwmac {
 	void __iomem *tse_pcs_base;
 	void __iomem *sgmii_adapter_base;
 	bool f2h_ptp_ref_clk;
+	bool f2h_ptp_aux_trig;
 	const struct socfpga_dwmac_ops *ops;
 };
 
@@ -154,6 +158,8 @@ static int socfpga_dwmac_parse_data(struct socfpga_dwmac *dwmac, struct device *
 	}
 
 	dwmac->f2h_ptp_ref_clk = of_property_read_bool(np, "altr,f2h_ptp_ref_clk");
+	dwmac->f2h_ptp_aux_trig =
+		of_property_read_bool(np, "altr,f2h-ptp-aux-trig");
 
 	np_splitter = of_parse_phandle(np, "altr,emac-splitter", 0);
 	if (np_splitter) {
@@ -481,6 +487,16 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 		ctrl &= ~SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK;
 	}
 
+	/* Take the trigger of auxiliary snapshot 1 from the FPGA fabric, or
+	 * from the HPS I/O pin multiplexer
+	 */
+	if (dwmac->ops->has_ppstrig_sel) {
+		if (dwmac->f2h_ptp_aux_trig)
+			ctrl |= SYSMGR_AGILEX5_TSN_PPSTRIG_SEL;
+		else
+			ctrl &= ~SYSMGR_AGILEX5_TSN_PPSTRIG_SEL;
+	}
+
 	regmap_write(sys_mgr_base_addr, reg_offset, ctrl);
 
 	/* Deassert reset for the phy configuration to be sampled by
@@ -702,6 +718,7 @@ static const struct socfpga_dwmac_ops socfpga_gen10_ops = {
 static const struct socfpga_dwmac_ops socfpga_agilex5_ops = {
 	.set_phy_mode = socfpga_gen10_set_phy_mode,
 	.setup_plat_dat = socfpga_agilex5_setup_plat_dat,
+	.has_ppstrig_sel = true,
 };
 
 static const struct of_device_id socfpga_dwmac_match[] = {
-- 
2.56.1


