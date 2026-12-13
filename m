Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CF4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eT8maQ7t;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eR1Etdf0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Fm20VPXIinaCg4eMfs3gWHbYAKS+a5n9Gqo6Nce9VEU=; b=eT8maQ7tUwYtN0+8VvuY8hUX/P
	Ss2T7ir8UJnQf7pKoTLCJnDXd04mdrw2VpWLdHUvAWZtvbmwMa5eN+WdyBQC+n9fsxLx1aseLGbhL
	Ngl0ccL3G8ILOW6TM4xkCmo5AIwD6U3dFePatiUZge9slIXE0s3kVQsW2pHEwv6vQ6kYpNmWpQkc/
	mVqfMj16yhLsyjuGvCifdDlbo4Alu5oJ3gSEJru92BqxnDl1IbgRXaRqglEaVVn32gp3uxdZCqEYm
	xmiCVw4YVV8c7jummnSuRoGcAPiDbfgOrcVa7xuQRWtXHiskAK0C08Zk9IWmuw75tij4/X8DW0q1y
	ACD5KRJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjTf-00000004xSD-1RmM;
	Sun, 13 Dec 2026 13:18:59 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjTc-00000004xRp-2dff
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:18:58 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1125394b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 05:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797167934; x=1797772734; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fm20VPXIinaCg4eMfs3gWHbYAKS+a5n9Gqo6Nce9VEU=;
        b=eR1Etdf0MVia+g+QNyJpn5EJ3iO0Fx/fpZGmIVUjIezD+2jvv29FPK0pabj2Yn7gN3
         CyOtygKFgjRoqxrKG05nJfNgMuMDiHoZJolH6fGfQOP1MFgCpXX5RgROAUGOCg/FveKA
         vL9t/YUpeR1U3yPFROz1sa3nnUr3tUm8SExlH5hFluTJHYLtw9p4zgnHbw6NSEQMCRXa
         BEfw2O4b8B1s4oVgUlIm3sRTHbALp4z3qBpZwh+WnwVFdoBHbFXUG5uXHrlH0dJoFhC4
         twe92TeGoAGIsA/eL1QvwJc/85b+UhAlH/Svfa2XBFWiz3WGtxWnYX6TDv7rit/yutlh
         f84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797167934; x=1797772734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fm20VPXIinaCg4eMfs3gWHbYAKS+a5n9Gqo6Nce9VEU=;
        b=CmlBcsiY5XorjOpRcWTQ9K/kTVhtkZQTXkywlDYTDzr+2oSlaT2U0ltFD5vymQhz5v
         VDMJvzdkTuBQKp5cGH2HqBrnBJoChCvWJv9ly1noBdpbnZsF737qiOitLCOLXYk+8R1d
         ZvtGlONQ++WLFI+f+8W5UERLiTNdJ40z9AaxE7crKM03C42Th1ZzCCOl9P5/oZWcuxas
         ZxraEVSCYCFc4iyOfLyBI6wLEJ2YrYyTuJJGsPhe26DFfdZfGxbF/BP+Nqprt5Fw82kr
         CY8FUBCEkVFdzqoIBvMMxAGbua0dbDHxEWNJxA7HEuiyASu7Zc79hSSUZH3A9DL5nkCJ
         lFPA==
X-Forwarded-Encrypted: i=1; AL+hErFq0ZohNtqumohuw/XUmHvZPxVdsLaj5EeVehnC6D+nyi69voRdFznhm4jWQATWk/peGA8j6akDCgju0cNYFiK7@lists.infradead.org
X-Gm-Message-State: AB4q+uGhfs6LxXUpnF8IjLGUfOeJU6njzHbA6gEJUKtOaxcuE9Pexzp7
	NSP0l7eQ2zEhBOLR/LBJTDK5Ysj54hT/hBq7/Iw1KSk4EGv5TSteMvYjC/jHD2dwxg==
X-Gm-Gg: AZFdTZehazNt9KTi6FdngOhrPN5FI+bFj/RWZbAlNmcUZtiM3f5NRIA/sY3Xo0sSIbG
	rtN+RXN7Zvs0x8N10ANQookxD7TtX+nymuexkX6h48rlekA0b+lkDH+/cEEfn4zurSFvDtqiCQe
	RlJKrKFKh5Xh+iDPfdwQhEd3yYI+P9YhW6gr6qvBz/Tx7/OGOWEm+CcaAqj7WtvG6MlkTa75L7/
	/UwMzA96Vl8H5CT9cZUOqph8FQW/7NTjHDkH3exfHbbeyIG0RaU/iSb6x0SFkwlWEGez2SDQW2v
	9sWBLJmIhGRGEcnfIglyWK/8JDfrGMLvPFLxba0/lDgiByX1YljGO5Cur4f7luFyfYfyftIqyh+
	OghR/IyClScl8Kj3R2ebWCgdh6jNjMx2NtXKFZe8VWavkfOdSVuNyzo+0VIzt3FVKnS/ujFjqNU
	OhN85wNVsCEqdft/GB/AvDqCJN0q1HZpCRNZntgBw3yCppOmQ/naL/ckI42SgeUkZnsp0vCxUFM
	r9voDs8YFIK+xu1XByWf0dXgolTwQcUpGYGdqdIJ1ciWo5EpstGmv1laX57gxK6lU8z+etCCQIi
	umVcKIrSNcz4yegF6/oPIher6R2tDXsCj546C0mBxCyAZOaHYMxV/9TBF7MPrUSj4n1ygm03JH+
	Sb2+xDr6FITjk7ORopf2nekBAnF6Ok7LlhNLPpaXh
X-Received: by 2002:a17:90b:4406:b0:3b4:a63:d55c with SMTP id 98e67ed59e1d1-3b8e067f01amr3201074a91.30.1797167934402;
        Sun, 13 Dec 2026 05:18:54 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm10984125a91.13.2026.12.13.05.18.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:18:53 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Dinh Nguyen <dinguyen@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Matthew Gerlach <matthew.gerlach@altera.com>
Subject: [PATCH net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock select on Arria 10 and later
Date: Sun, 13 Dec 2026 20:18:47 +0700
Message-ID: <20261213131847.1084001-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_051856_789686_4E038763 
X-CRM114-Status: GOOD (  15.45  )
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

On Arria 10, Stratix 10, Agilex 7 and Agilex 5, setting
altr,f2h_ptp_ref_clk on an EMAC node does not switch its PTP reference
clock to the FPGA: the PHC keeps counting the Clock Manager's clock.

This was found while developing an FPGA PTP clock design for a Terasic
DE25-Nano (Agilex 5) using altr,f2h_ptp_ref_clk on gmac0: checking the
driver against the HPS documentation and reading the System Manager
registers on the board showed tsn_global (0x40) stayed 0 while bit 8 of
tsn0 (0x44) was set instead.

On Arria 10 and later SoCs, all three EMACs share one PTP clock select:
ptp_clk_sel (bit 0) of emac_global at 0x40 (tsn_global on Agilex 5),
rather than Cyclone V's per-EMAC bits. Since commit 40ae25505fe8 ("net:
stmmac: socfpga: fix phy and ptp_ref setup for Arria10/Stratix10"), the
driver never writes emac_global, and instead sets bit 8 of the per-EMAC
register, which on these SoCs is ptp_ref_sel (timestamps from EMAC0).

Set ptp_clk_sel in emac_global for the property while the EMAC is in
reset, rename the bit 8 mask to
SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_SEL_MASK, and stop setting bit 8 for
it. Never clear ptp_clk_sel, as it switches all EMACs (the property
belongs on every enabled EMAC); the clock rate still comes from ptp_ref.
On Stratix 10, Agilex 7 and Agilex 5, System Manager writes go through
TF-A, and upstream TF-A refuses access to emac_global/tsn_global (a fix
for tsn_global on Agilex 5 has been submitted [1]); if the write is
refused, report an error and continue.

Verified on a DE25-Nano with TF-A patched to allow tsn_global [1]. With
a 50 MHz FPGA clock and a 400 MHz ptp_ref, tsn_global became 1, tsn0
bit 8 stayed clear, and eth0's PHC ran at 1/8 rate (versus 1x without
this patch). With an FPGA PLL supplying 400 MHz from the board's 50 MHz
oscillator, eth0's PHC stayed within 1 ppb of an FPGA counter on that
oscillator, about 4.2 ppm from the HPS clock.

Fixes: 40ae25505fe8 ("net: stmmac: socfpga: fix phy and ptp_ref setup for Arria10/Stratix10")
Link: https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/57900 [1]
Signed-off-by: James Clark <jjc@jclark.com>
---
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
index bd0886058fc1..29092b8ca824 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-socfpga.c
@@ -27,7 +27,9 @@
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_WIDTH 2
 #define SYSMGR_EMACGRP_CTRL_PHYSEL_MASK 0x00000003
 #define SYSMGR_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000010
-#define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK 0x00000100
+#define SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_SEL_MASK 0x00000100
+#define SYSMGR_GEN10_EMAC_GLOBAL_REG	0x00000040
+#define SYSMGR_GEN10_EMAC_GLOBAL_PTP_CLK_SEL	0x00000001
 
 #define SYSMGR_FPGAGRP_MODULE_REG  0x00000028
 #define SYSMGR_FPGAGRP_MODULE_EMAC 0x00000004
@@ -449,6 +451,7 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 	u32 reg_offset = dwmac->reg_offset;
 	u32 reg_shift = dwmac->reg_shift;
 	u32 ctrl, val, module;
+	bool fpga_intf;
 
 	if (socfpga_set_phy_mode_common(phymode, &val))
 		return -EINVAL;
@@ -464,22 +467,31 @@ static int socfpga_gen10_set_phy_mode(struct socfpga_dwmac *dwmac,
 	reset_control_assert(dwmac->stmmac_ocp_rst);
 	reset_control_assert(dwmac->stmmac_rst);
 
+	if (dwmac->f2h_ptp_ref_clk &&
+	    regmap_set_bits(sys_mgr_base_addr, SYSMGR_GEN10_EMAC_GLOBAL_REG,
+			    SYSMGR_GEN10_EMAC_GLOBAL_PTP_CLK_SEL))
+		dev_err(dev, "cannot select the FPGA PTP reference clock\n");
+
 	regmap_read(sys_mgr_base_addr, reg_offset, &ctrl);
 	ctrl &= ~(SYSMGR_EMACGRP_CTRL_PHYSEL_MASK);
 	ctrl |= val;
 
-	if (dwmac->f2h_ptp_ref_clk ||
-	    phymode == PHY_INTERFACE_MODE_MII ||
+	if (phymode == PHY_INTERFACE_MODE_MII ||
 	    phymode == PHY_INTERFACE_MODE_GMII ||
 	    phymode == PHY_INTERFACE_MODE_SGMII) {
-		ctrl |= SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK;
+		ctrl |= SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_SEL_MASK;
+		fpga_intf = true;
+	} else {
+		ctrl &= ~SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_SEL_MASK;
+		fpga_intf = dwmac->f2h_ptp_ref_clk;
+	}
+
+	if (fpga_intf) {
 		regmap_read(sys_mgr_base_addr, SYSMGR_FPGAINTF_EMAC_REG,
 			    &module);
 		module |= (SYSMGR_FPGAINTF_EMAC_BIT << reg_shift);
 		regmap_write(sys_mgr_base_addr, SYSMGR_FPGAINTF_EMAC_REG,
 			     module);
-	} else {
-		ctrl &= ~SYSMGR_GEN10_EMACGRP_CTRL_PTP_REF_CLK_MASK;
 	}
 
 	regmap_write(sys_mgr_base_addr, reg_offset, ctrl);

base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1


