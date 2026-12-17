Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBD4606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q8aQ4vzU;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g5Gnfdq/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LuO/gvbPNk28oBBurRm7hk1GHWRQRMFH2/ELlWqnT58=; b=q8aQ4vzUqRew1/
	mv3GOZu9nG2OuhzPS8/supcbsnuZk6TMFbOpw7ghM8eSJycWV5z5uCz+adg7+HGAyH4VVSZM+j59v
	jvk+PncOvjqoDHYPrgPi8PsLLQaQYadBKlVXM7MxJbQaob365zScWlWVpzM3J3hGf8JaZJC/qqMl0
	23Gxdn6M2EPMLPF4csTyX6udo2vMZ5npf2xrC09qhKVt2Dkzh78gxedt4E0PWdX2oK+aEmn94uu5d
	ZL6UAHRMm0Vi7LLuR6R3w8ZsMp+vt0pTuLq1SVz2o1Rtk0V+5bdkZQmlDbUlmdLD5ftE7XGXG3u4j
	4Hd7N8Kfa2+S8f5NlRCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeADv-0000000Gflo-2lWW;
	Thu, 17 Dec 2026 12:04:39 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeADq-0000000Gfjl-1LFg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:04:35 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f554371927so1843105ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797509073; x=1798113873; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuO/gvbPNk28oBBurRm7hk1GHWRQRMFH2/ELlWqnT58=;
        b=g5Gnfdq/tEGNdTEtO21wyBOrt1Otf9Hss6vJ5snNo2m4pGs9GRNdtX2DZEI8QbWYYN
         oglfQnlDCwYMyZPIdw8PRlxWgQS2+tVr+lFsIgLcpWJnnBQfFFOQdfn6vliG68hr86Dd
         bl4d2mIwgB5z4NJwotcfLnVGMNdSiyrpLViO0NOcPp7VlCdD+/1HQCslBbs97ip8GnoS
         69Ttzs44PnAiJHc4Rq5NsnIPCAtFhrLRMmIClCkEGEKJTNQRbV53sII36iiZ2kdlAr3Q
         NUaodjLHnTBik2vLY4pYv7IX/wFLRK3bLEclQu4d5hotEBt5b0BMk90zU2OkP0g3oRm5
         qYJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509073; x=1798113873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LuO/gvbPNk28oBBurRm7hk1GHWRQRMFH2/ELlWqnT58=;
        b=oOWiox4SQQ1Z1jseVRqyKGG11PJC3z+87hKXNELV6+voCLoodfb3JWJNmRf9zVLTm8
         4N8NtnSFmFQNYt5yHQEahaJbZ/vkN39PRW3TpaxBm6ZuwBvqmI3yls8y1vjDfY2jy4yD
         z98dGyy0zTkFGQqUtYl4FGLG/oEPBM66reNZ31D1Bc8eTTZ3uID5GvizhrF/f2OwHzGe
         yqDeVct8JiTTL/rTtLpityz1lw1B7wnxZlmEA/17okQ9H/+9Ls7QfcXcgOAnOFWj0OiC
         Tm69n925MLIlEoLuES/hwKnuy5J05HaBJkkd+9i2VRwMUGs4+AJdD9hDFjvzFY2I8Veh
         nsxA==
X-Forwarded-Encrypted: i=1; AL+hErHJvVSH85908m8BCGSagMTeC6npklSsSiaK1wr6p9lNudoW6GKMeDBX+Ru1SWdcnO0gY93vhWHwuARI0IB/Esg/@lists.infradead.org
X-Gm-Message-State: AB4q+uHpoEgAq3A1S91RhEDg6esKC6DTSr5xX6CrHxX8/4nBojr1y3ws
	WceLpQUrIKok/gVK6B5WAzENWFmZHyTNQ8isKqKZ00zuUCd5OjTLLbjtEvut/dMoYw==
X-Gm-Gg: AZFdTZdQFeUKWV++RQe5VfqpEg+8hMCqdkUQ/oRDWTQ67PiwI0l/IAZHc9s8P2Nez5a
	0rWwZnvbMcT6UzB1zwpNQtmDwoSte1Ge7c0ucZl8Vq4TKVh8KCGSp+wvb8paZExMhata9Ha1W7t
	g3OFxgLcUKM1QVxG+oJhZqT8hPygMa17kQ+B//9T7gJ8RCmKza2fqgY2wyxU//MVv1VjrGS/cHR
	/T2BeCWxewt7SlAWxpdlBHwbVIYk+SxFAPbkkMMxJHgXkJICT2a/mDfLN2owV64B28R7j4Kz9yf
	gqbsR0AQWI3ao20dSSrFn1kJ01KTRpTpzjvIz1sf1FU2H2ekJEal0HQzscK6PKTa/+sD83NA9Db
	PSdvNNSTOQfvcEshDJZtKrwd7BHqg7YlNTeX44ZKCZAoH1yCCOrKOTBlOS5koZYpx5gJ+NpM6UE
	lI+bJ9gW88QmuUT1XkGBhiX/ma3J1vJcYWHp8NZq3IesVhjckmdO/RgEtnTsZpmqh3V455dAyc8
	rB+a456Bi2hr53shL9C7xNN/ZCXM4SEI2ygGHii5rYBFJ2LPcAnJGePxSiK3yGoQcK2wlAlfFp4
	FGvflYDcQYQbDSNKKrvfa+InVWsDaQTgbWJllmg2F07XQD7SjJBOy2vDCvVRPnhAeqbMYNrn2Dt
	Itzhz/T2orfKfPSu7DUSc3IhsLJNty7sv7Zp584Qggg==
X-Received: by 2002:a17:902:fc8f:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f548eb836amr13143695ad.37.1797509073256;
        Thu, 17 Dec 2026 04:04:33 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm73194715ad.61.2026.12.17.04.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:04:32 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Furong Xu <0x1207@gmail.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jose Abreu <Jose.Abreu@synopsys.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 1/2] net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20
Date: Thu, 17 Dec 2026 19:04:20 +0700
Message-ID: <20261217120421.1533890-2-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217120421.1533890-1-jjc@jclark.com>
References: <20261217120421.1533890-1-jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_040434_368281_E6A753AD 
X-CRM114-Status: GOOD (  21.43  )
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

On a Terasic DE25-Nano (Agilex 5, XGMAC core 3.10), enabling PPS
output 1 with PTP_PEROUT_REQUEST leaves it outputting 1 PPS instead of
the requested pulse train. This was observed by looping PPS output 1
back to an external timestamp input.

In MAC_PPS_CONTROL on XGMAC cores before 3.20, PPSEN0 switches all PPS
outputs between fixed and flexible mode, and PPSEN1-3 are read-only 0.
While PPSEN0 is clear, every output carries the fixed mode signal set
by PPSCTRL0 (1 PPS after reset). Since commit db456d90a4c1 ("net:
stmmac: xgmac: Enable support for multiple Flexible PPS outputs"),
dwxgmac2_flex_pps_config() sets only the requested output's PPSEN bit,
so outputs 1-3 stay in fixed mode.

On XGMAC cores before 3.20, if PPSEN0 is clear when enabling outputs
1-3, clear output 0's field in MAC_PPS_CONTROL, so PPSCTRL0 is not
taken as a command, and set PPSEN0. This stops the fixed 1 PPS on
output 0, and output 0 stays stopped until it is started.

Pass priv to the flex_pps_config callback in stmmac_ops so
dwxgmac2_flex_pps_config() can read the core version from
priv->synopsys_id.

Give dwxlgmac2_ops its own flex_pps_config callback that shares the
implementation but keeps XLGMAC's existing behaviour. It is not known
whether PPSEN0 switches all PPS outputs on XLGMAC.

Tested on the DE25-Nano: a 0.5 s request on output 1 gives pulses
0.5 s apart instead of 1 PPS.

Fixes: db456d90a4c1 ("net: stmmac: xgmac: Enable support for multiple Flexible PPS outputs")
Signed-off-by: James Clark <jjc@jclark.com>
---
Changes in v2:
- Passed priv to flex_pps_config and checked priv->synopsys_id instead
  of reading MAC_Version, giving dwxlgmac2_ops its own callback to keep
  XLGMAC unchanged (Maxime)
- Noted in the commit message that starting outputs 1-3 stops output 0
  and that XLGMAC is left unchanged (Sashiko)

 drivers/net/ethernet/stmicro/stmmac/common.h  |  1 +
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c  |  4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h  |  4 +-
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   | 47 +++++++++++++++----
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  9 ++--
 5 files changed, 48 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index a972bee66504..53f70dc76490 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -40,6 +40,7 @@
 #define DWMAC_CORE_5_20		0x52
 #define DWXGMAC_CORE_2_10	0x21
 #define DWXGMAC_CORE_2_20	0x22
+#define DWXGMAC_CORE_3_20	0x32
 #define DWXLGMAC_CORE_2_00	0x20
 
 /* Device ID */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index f1bb981cab7c..22f8f2c8da70 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -517,8 +517,8 @@ int dwmac5_rxp_config(void __iomem *ioaddr, struct stmmac_tc_entry *entries,
 	return ret;
 }
 
-int dwmac5_flex_pps_config(void __iomem *ioaddr, int index,
-			   struct stmmac_pps_cfg *cfg, bool enable,
+int dwmac5_flex_pps_config(struct stmmac_priv *priv, void __iomem *ioaddr,
+			   int index, struct stmmac_pps_cfg *cfg, bool enable,
 			   u32 sub_second_inc, u32 systime_flags)
 {
 	u32 tnsec = readl(ioaddr + MAC_PPSx_TARGET_TIME_NSEC(index));
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
index 00b151b3b688..b4b2aaae20f2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.h
@@ -90,8 +90,8 @@ int dwmac5_safety_feat_dump(struct stmmac_safety_stats *stats,
 			int index, unsigned long *count, const char **desc);
 int dwmac5_rxp_config(void __iomem *ioaddr, struct stmmac_tc_entry *entries,
 		      unsigned int count);
-int dwmac5_flex_pps_config(void __iomem *ioaddr, int index,
-			   struct stmmac_pps_cfg *cfg, bool enable,
+int dwmac5_flex_pps_config(struct stmmac_priv *priv, void __iomem *ioaddr,
+			   int index, struct stmmac_pps_cfg *cfg, bool enable,
 			   u32 sub_second_inc, u32 systime_flags);
 
 #endif /* __DWMAC5_H__ */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index c43e8c597a09..49c9cd44aaab 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -1154,9 +1154,10 @@ static int dwxgmac2_get_mac_tx_timestamp(struct mac_device_info *hw, u64 *ts)
 	return 0;
 }
 
-static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
-				    struct stmmac_pps_cfg *cfg, bool enable,
-				    u32 sub_second_inc, u32 systime_flags)
+static int __dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
+				      struct stmmac_pps_cfg *cfg, bool enable,
+				      u32 sub_second_inc, u32 systime_flags,
+				      bool ppsen0_global)
 {
 	u32 tnsec = readl(ioaddr + XGMAC_PPSx_TARGET_TIME_NSEC(index));
 	u32 val = readl(ioaddr + XGMAC_PPS_CONTROL);
@@ -1181,16 +1182,22 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 
 	/* XGMAC Core has 4 PPS outputs at most.
 	 *
-	 * Prior XGMAC Core 3.20, Fixed mode or Flexible mode are selectable for
-	 * PPS0 only via PPSEN0. PPS{1,2,3} are in Flexible mode by default,
-	 * and can not be switched to Fixed mode, since PPSEN{1,2,3} are
-	 * read-only reserved to 0.
-	 * But we always set PPSEN{1,2,3} do not make things worse ;-)
+	 * Prior XGMAC Core 3.20, only PPSEN0 is writable: PPSEN{1,2,3} are
+	 * read-only reserved to 0. PPSEN0 selects Fixed mode or Flexible mode
+	 * for every output: while it is clear, PPS{1,2,3} carry the Fixed mode
+	 * signal of PPS0 rather than their own pulse train. So set PPSEN0 for
+	 * any output, clearing the rest of the PPS0 field first so that
+	 * PPSCTRL0 is not taken as a command: PPS0 is then stopped.
+	 * Setting PPSEN{1,2,3} does not make things worse ;-)
 	 *
 	 * From XGMAC Core 3.20 and later, PPSEN{0,1,2,3} are writable and must
 	 * be set, or the PPS outputs stay in Fixed PPS mode by default.
 	 */
 	val |= XGMAC_PPSENx(index);
+	if (ppsen0_global && index && !(val & XGMAC_PPSENx(0))) {
+		val &= ~XGMAC_PPSx_MASK(0);
+		val |= XGMAC_PPSENx(0);
+	}
 
 	writel(cfg->start.tv_sec, ioaddr + XGMAC_PPSx_TARGET_TIME_SEC(index));
 
@@ -1219,6 +1226,28 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,
 	return 0;
 }
 
+static int dwxgmac2_flex_pps_config(struct stmmac_priv *priv,
+				    void __iomem *ioaddr, int index,
+				    struct stmmac_pps_cfg *cfg, bool enable,
+				    u32 sub_second_inc, u32 systime_flags)
+{
+	return __dwxgmac2_flex_pps_config(ioaddr, index, cfg, enable,
+					  sub_second_inc, systime_flags,
+					  priv->synopsys_id < DWXGMAC_CORE_3_20);
+}
+
+/* Whether PPSEN0 switches every PPS output on XLGMAC is not known, so leave
+ * it unchanged when starting outputs 1-3.
+ */
+static int dwxlgmac2_flex_pps_config(struct stmmac_priv *priv,
+				     void __iomem *ioaddr, int index,
+				     struct stmmac_pps_cfg *cfg, bool enable,
+				     u32 sub_second_inc, u32 systime_flags)
+{
+	return __dwxgmac2_flex_pps_config(ioaddr, index, cfg, enable,
+					  sub_second_inc, systime_flags, false);
+}
+
 static void dwxgmac2_sarc_configure(void __iomem *ioaddr, int val)
 {
 	u32 value = readl(ioaddr + XGMAC_TX_CONFIG);
@@ -1499,7 +1528,7 @@ const struct stmmac_ops dwxlgmac2_ops = {
 	.rss_configure = dwxgmac2_rss_configure,
 	.rxp_config = dwxgmac3_rxp_config,
 	.get_mac_tx_timestamp = dwxgmac2_get_mac_tx_timestamp,
-	.flex_pps_config = dwxgmac2_flex_pps_config,
+	.flex_pps_config = dwxlgmac2_flex_pps_config,
 	.sarc_configure = dwxgmac2_sarc_configure,
 	.config_l3_filter = dwxgmac2_config_l3_filter,
 	.config_l4_filter = dwxgmac2_config_l4_filter,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 8ae95e91a36a..b625cfe96bb1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -388,9 +388,10 @@ struct stmmac_ops {
 	int (*rxp_config)(void __iomem *ioaddr, struct stmmac_tc_entry *entries,
 			  unsigned int count);
 	/* Flexible PPS */
-	int (*flex_pps_config)(void __iomem *ioaddr, int index,
-			       struct stmmac_pps_cfg *cfg, bool enable,
-			       u32 sub_second_inc, u32 systime_flags);
+	int (*flex_pps_config)(struct stmmac_priv *priv, void __iomem *ioaddr,
+			       int index, struct stmmac_pps_cfg *cfg,
+			       bool enable, u32 sub_second_inc,
+			       u32 systime_flags);
 	/* Loopback for selftests */
 	void (*set_mac_loopback)(void __iomem *ioaddr, bool enable);
 	/* RSS */
@@ -477,7 +478,7 @@ struct stmmac_ops {
 #define stmmac_rxp_config(__priv, __args...) \
 	stmmac_do_callback(__priv, mac, rxp_config, __args)
 #define stmmac_flex_pps_config(__priv, __args...) \
-	stmmac_do_callback(__priv, mac, flex_pps_config, __args)
+	stmmac_do_callback(__priv, mac, flex_pps_config, __priv, __args)
 #define stmmac_set_mac_loopback(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_mac_loopback, __args)
 #define stmmac_rss_configure(__priv, __args...) \
-- 
2.56.1


