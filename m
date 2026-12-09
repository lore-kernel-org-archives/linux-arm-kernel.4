Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F202606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pr9tOGI+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hvpq/WxJ;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=SytqidGS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XJsvac/ZyNZlWadthQBsHJ2f8zj2MIpfjP6RcBrQGDA=; b=pr9tOGI+bHhH7y
	fmagsd5z9YFatBnBsZbfET7dkHeNdlxbLAowRbNVpdrO6nNv1Aappb1R9G5oXAt3Bx5B7fxh0TmYW
	xvsK+wgs0iyLPr+ERg9GPXxY7ejh4brywGTCZeBQBElOJ3Mt1SOt7RjYmGlpq/+189Gy0ipYvJ5aB
	7SKNWBh3BarASAxJ6EHDwYfYlHQPQnrJMfr1TvVYaXUSdGQzUp2lVPDkBI2XqsVyyN4sMxEiG36aT
	lniODSleINjqUv8A7rZ+UBX8HZgg40l5Mts1p4YAD6+UStJl0oqaUf7GHDrHxLQPIED8mDiUUYek7
	saB74cwtBzKOpOG0Gs+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeT-0000000By7g-3aF4;
	Wed, 09 Dec 2026 12:20:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeP-0000000By4Z-1Dd4
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 12:20:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=XJsvac/ZyNZlWadthQBsHJ2f8zj2MIpfjP6RcBrQGDA=; b=hvpq/WxJoLPQus3WM+FLkradCz
	iNdcfX/sjcCc6Gw2fNMecNzWwoInAkjyr+3RdqAUqXNmQUvWFIU1Q2xSKRSbpwM4Ol+q7DWJPk2DR
	mjJCFgVVdDsM77iC20loXLY65innf6dDEEDFUM+Ww42dMOZD4W4USgEzXwOZJUaR6F33tYMXNE2Nz
	rmo/Mn2VlM2aZZ4gTvt101un96YmSeME53HNAHQnKe+MxWyVyZtK0PsfZ8LMh2UWaGiX+SI1mZjEr
	cDYKOUIfguPzoSJzXnndV+Q9JSqSxxwJ+E/kUms4zkRTeDuB3HclIPvlA2LQLuUpVBenlZpv7cH1e
	WQSIXQ6w==;
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeM-00000000fuH-0BYs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:20:00 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4aa5833c263so782160f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818795; x=1797423595; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJsvac/ZyNZlWadthQBsHJ2f8zj2MIpfjP6RcBrQGDA=;
        b=SytqidGS0LPTXXeX6/lJ9iNb6VQQqwnpNQ6aA70lZJF0VBYV62kHwl2n5koyKzQfJZ
         45ntCn8dvFMDvswL1iVtBdzBzUQM9Qj+YwxpJ1BV7Uyi+HagFG0l81E2zPJqIHURD85A
         XIB4htkujJZJVFotXAwYTGjIp5DaOWRfSwny38UR769Zc4TaMvHPXauxsjBBbGw5bwtn
         oJlMndGHu4iL53IlRxPte/aW4YccwsTuLf3pocL0MVxzCxSQw/nux2f047mehh80gQxz
         EZNjcGhaRWDSLdobhw4cq6d1YzDUSjU4frZUwj8vcbBL3Kg22yhj8tgo2AoSkO3R3Ve8
         zI8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818795; x=1797423595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJsvac/ZyNZlWadthQBsHJ2f8zj2MIpfjP6RcBrQGDA=;
        b=jmEbWmwe3hXAfOzB9ukitOB2IuBD3ZJhj/b3t8X1EeaQFUBjKspApE7s5dU7LmdeOx
         9taaWs25mUfisWrS1gvx9ovgZuxKs/chCanOeblOncrGA2t9E82DstdMr1zY5OI/ggZm
         tXc/65FRX1GhzkTcqj6aTUX1dahx+m1PQHzsT7XGDPO5ypL4X6FZgMafcZZUgVFrKfCr
         hzjPo2cxUZoMrPz+uk4Z8tWDaN5sr03z2v63RYDUCXzCKB0I5Sr/BDqy1X4q24CY02md
         gX+kY7vRGxzjODb1fwzY+9yT8Ai6UgAN0FrgD6QpZTRO1qilQwNYiE3CJwgpxPFgvVZU
         OTpA==
X-Forwarded-Encrypted: i=1; AL+hErF+naAwgP1Lmx8mw5z+4RHGNJk/F5j1GXM1T7d2qTGQyz7TfARoPq6nTGDQjj4rfWKt3gD7K4w0OCDolFhueB5g@lists.infradead.org
X-Gm-Message-State: APuU4Z/2cC4hMvhbfGtOhvxMEr0KwTfvyZ58cyviMAUcsDouFoGruFFl
	ukS1xMiKcE8FpM2xBOnp/1A/V7RHuktGwgAvcIcZRQqKNvrV0RrEggZqqCltR9f3WLo=
X-Gm-Gg: AZFdTZc9gG7PMSLJ7TMSqi7LjxlyBETh3H4VZW6jDaDaPv0QOAcaFIAUWXKXYpi4s7f
	f49LSY6U5I0OmmwUzhi99MHAZtSRNdjTqj8JxN/zgIfBj0kC0qsH/04XWMPqTZ0tcx9NSuLmKvu
	ayIRJ1u2MODpiCDfEi3pYt3jFNSc8eQd0sZs4oflhdQEXg3cH2wuQidEj/yZIF5eK1M6b+FdBHf
	Ce/+zlGaK32U2rIuhjti4yN6Zj2+fnSWLHPVzNa46NQO0pZhSEoCCHbCpbhLr7jYLlffXbhAgHc
	rurGMzlokiy8oTtB3lIT/w8FvoL39KBDT/z1nNHcXvrgv+MxPiHt1FsYalheQwzqUdLoUirApYT
	NG13On3orhz/nkABfeoUOi1nRte/SN9OWuiCm1xXOdkSFoK+IQHyV61bOXMKxbEVxLVaPclFvGK
	tL2ppPMMzjDtvYfq4ONID06wbHCcqzfrlrX0Yqu/y/5zuLDqGBHzYJOn4Y2BubgAgMgCbTOss+K
	XDczRSE94PJn7QLJG13CWIR7NqMDouyt2D8cpf35Te4aXw4tVmJEWrccTYMYSUWtHca3fZmAI9H
	BONXr6ozmGXVaunE6m+HJv+sXrslM4lPhV4EwS2gnqfHdEmIoLCENkkjN+Jg90Evkcd+Mq0YBJK
	MGy8vAirdTRy8E9MZbSG58eWBuIvPT77eMqf4c5THhVoDBcP2xuYqc1OGrbCKh4X/i4vK1Gj3XC
	AomAj/BIvS8qS7ug==
X-Received: by 2002:a05:600c:a118:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bc0ed42ff7mr39036295e9.26.1796818795374;
        Wed, 09 Dec 2026 04:19:55 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:54 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:13 +0000
Subject: [PATCH net-next 8/8] net: stmmac: add PFC per-priority counter
 reporting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-8-f3b1ba984b65@riscstar.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6168; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=RVPHbJ3VrHqeC4Yej3ImanHskfNPrPKG5qWFnSnpru8=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUdVvFDc3rguTliJGk/rBqCaH+neA3ptRdUpy
 IBcicmKPROJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHVQAKCRB84yVdOfeI
 oaA5D/0YIoxDmE5KuOjVDVQEVMIFKqFXziSW/S0wlvt+SonW853X1hYSnijmLU9zHNz6aEzhDeI
 /z0bsvZk+bWCwxpG+RzVuiazIdrfXJ5WumibGYlDIMqG0INzoMYPUkSFYEpQwRCUJhqSAL1l8CC
 utaNj+HcYPyG066dfzobyBr5FSDhlm9jYhuDOnKnfk+AIQGjn8A0VOQV5WZAfPF4YgN5e/BqgVy
 7FIYJltLDiBN1AYxuXwy7M7Br4jcvFdVTIZNGzXLfO5bQWJEkBrpXftEqUkSZEyNwsp4Do061Oa
 HnykmADHh7r2SjCfnrDpjhyAFT41eE18fV5yRYvM9wKUBs/ilimOGY9yssFZByLSs0p3du0zsJM
 vhzKI0QWNqW40+40nx8xNFb8CQ3UGtIKKr4IuB0UsR6n9eSIQYFJHT7UgfZbvN6hSRt88SA3iRy
 CtH+4IT0IuBHR7FPBEY4VUpdb7JmP41o4vmQKrldyvEPzsPKB7kNdl8ntM/d9et/vSJN2jt8bMV
 enK/Ymyujf+eoF1hWH/BcFdMNm5Qq5qu+qEBVICvpiQp7lniWc4cLs/65XyVldkPUmbvc9aGqGK
 yewuDlnIAjf/o0TCCWUfRfB+At2trBltST0DXDxMsiRhRTvchGFd3cjGNEZX3okh6UeE7dDwopd
 zr+YXNA3PTblSIA==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_121958_486588_6B4D617C 
X-CRM114-Status: GOOD (  21.28  )
X-Spam-Score: -0.2 (/)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently we have PFC support but cannot easily test it because there is
not per-priority pause packet counting. Let's add support for that.

hwif does all the heavy lifting to add PFC per-priority counter reporting.
The counter registers are banked making accessing them more complex than
some of the other XGMAC counters. Nevertheless there's little in this patch
that you couldn't figure out directly from the hardware manual!

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/hwif.h       |  4 ++++
 drivers/net/ethernet/stmicro/stmmac/mmc.h        | 11 ++++++++++
 drivers/net/ethernet/stmicro/stmmac/mmc_core.c   | 27 ++++++++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c |  9 ++++++++
 4 files changed, 51 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 88075430db8830ba9c1ac4c6430df2a954564e78..8dd627e680876a04e955f053ec94c63eb6a88979 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -625,6 +625,8 @@ struct stmmac_mmc_ops {
 	void (*ctrl)(void __iomem *ioaddr, unsigned int mode);
 	void (*intr_all_mask)(void __iomem *ioaddr);
 	void (*read)(void __iomem *ioaddr, struct stmmac_counters *mmc);
+	void (*read_pfc_counters)(void __iomem *ioaddr,
+				  struct stmmac_counters *mmc);
 };
 
 #define stmmac_mmc_ctrl(__priv, __args...) \
@@ -633,6 +635,8 @@ struct stmmac_mmc_ops {
 	stmmac_do_void_callback(__priv, mmc, intr_all_mask, __args)
 #define stmmac_mmc_read(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mmc, read, __args)
+#define stmmac_mmc_read_pfc_counters(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mmc, read_pfc_counters, __args)
 
 struct stmmac_est_ops {
 	int (*configure)(struct stmmac_priv *priv, struct stmmac_est *cfg,
diff --git a/drivers/net/ethernet/stmicro/stmmac/mmc.h b/drivers/net/ethernet/stmicro/stmmac/mmc.h
index 1cba39fb2c44ccce9a1ebd7d893fed112bb5e76f..05840e254aecec3f041cc31aac8855193d95794e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/mmc.h
+++ b/drivers/net/ethernet/stmicro/stmmac/mmc.h
@@ -11,6 +11,8 @@
 #ifndef __MMC_H__
 #define __MMC_H__
 
+#include <linux/dcbnl.h>
+
 /* MMC control register */
 /* When set, all counter are reset */
 #define MMC_CNTRL_COUNTER_RESET		0x1
@@ -22,6 +24,12 @@
 #define MMC_CNTRL_PRESET		0x10
 #define MMC_CNTRL_FULL_HALF_PRESET	0x20
 
+/* PRMMCSEL[18:16]: pages the per-priority counter window onto one of
+ * the eight banks
+ */
+#define MMC_CNTRL_PRMMCSEL_SHIFT	16
+#define MMC_CNTRL_PRMMCSEL		(0x7 << MMC_CNTRL_PRMMCSEL_SHIFT)
+
 #define MMC_GMAC4_OFFSET		0x700
 #define MMC_GMAC3_X_OFFSET		0x100
 #define MMC_XGMAC_OFFSET		0x800
@@ -137,6 +145,9 @@ struct stmmac_counters {
 	unsigned int mmc_rx_packet_smd_err_cntr;
 	unsigned int mmc_rx_packet_assembly_ok_cntr;
 	unsigned int mmc_rx_fpe_fragment_cntr;
+
+	unsigned int mmc_tx_pfc_prio[IEEE_8021QAZ_MAX_TCS];
+	unsigned int mmc_rx_pfc_prio[IEEE_8021QAZ_MAX_TCS];
 };
 
 extern const struct stmmac_mmc_ops dwmac_mmc_ops;
diff --git a/drivers/net/ethernet/stmicro/stmmac/mmc_core.c b/drivers/net/ethernet/stmicro/stmmac/mmc_core.c
index d81581dfa1a7e594bf97167ee00f36032eaa412b..ab723ad469f50e4cac2d9a9e1e298711a8d2eae1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/mmc_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/mmc_core.c
@@ -156,6 +156,8 @@
 #define MMC_XGMAC_TX_LPI_USEC		0xa4
 #define MMC_XGMAC_TX_LPI_TRAN		0xa8
 
+#define MMC_XGMAC_TX_PER_PRIO_PFC	0xd8
+
 #define MMC_XGMAC_RX_PKT_GB		0x100
 #define MMC_XGMAC_RX_OCTET_GB		0x108
 #define MMC_XGMAC_RX_OCTET_G		0x110
@@ -185,6 +187,8 @@
 #define MMC_XGMAC_RX_DISCARD_OCT_GB	0x1b4
 #define MMC_XGMAC_RX_ALIGN_ERR_PKT	0x1bc
 
+#define MMC_XGMAC_RX_PER_PRIO_PFC	0x1dc
+
 #define MMC_XGMAC_SGF_PASS_PKT		0x1f0
 #define MMC_XGMAC_SGF_FAIL_PKT		0x1f4
 #define MMC_XGMAC_TX_FPE_INTR_MASK	0x204
@@ -597,8 +601,31 @@ static void dwxgmac_mmc_read(void __iomem *mmcaddr, struct stmmac_counters *mmc)
 			     &mmc->mmc_rx_icmp_err_octets);
 }
 
+static void dwxgmac_mmc_read_pfc_counters(void __iomem *mmcaddr,
+					  struct stmmac_counters *mmc)
+{
+	u32 value = readl(mmcaddr + MMC_CNTRL);
+	int prio;
+
+	for (prio = 0; prio < IEEE_8021QAZ_MAX_TCS; prio++) {
+		/* The counter registers are banked based on PRMMCSEL. We
+		 * rely on holding the RTNL mutex to avoid interference
+		 * when reading the stats.
+		 */
+		value &= ~MMC_CNTRL_PRMMCSEL;
+		value |= prio << MMC_CNTRL_PRMMCSEL_SHIFT;
+		writel(value, mmcaddr + MMC_CNTRL);
+
+		mmc->mmc_tx_pfc_prio[prio] +=
+			readl(mmcaddr + MMC_XGMAC_TX_PER_PRIO_PFC);
+		mmc->mmc_rx_pfc_prio[prio] +=
+			readl(mmcaddr + MMC_XGMAC_RX_PER_PRIO_PFC);
+	}
+}
+
 const struct stmmac_mmc_ops dwxgmac_mmc_ops = {
 	.ctrl = dwxgmac_mmc_ctrl,
 	.intr_all_mask = dwxgmac_mmc_intr_all_mask,
 	.read = dwxgmac_mmc_read,
+	.read_pfc_counters = dwxgmac_mmc_read_pfc_counters,
 };
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
index b9d3d54311ca2769681a81879bb8edba8a504769..46188aaccfd3660e643640ef7e3c116a6f8befa3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -262,12 +262,21 @@ static int stmmac_ieee_setpfc(struct net_device *ndev, struct ieee_pfc *pfc)
 static int stmmac_ieee_getpfc(struct net_device *ndev, struct ieee_pfc *pfc)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
+	int i;
 
 	/* The capacity is the constant TC capacity, not state */
 	pfc->pfc_cap = min_t(u8, priv->plat->tx_queues_to_use,
 			     priv->plat->rx_queues_to_use);
 	pfc->pfc_en = priv->pause.pfc_en;
 
+	if (priv->dma_cap.rmon && priv->hw->mmc->read_pfc_counters)
+		stmmac_mmc_read_pfc_counters(priv, priv->mmcaddr, &priv->mmc);
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++) {
+		pfc->requests[i] = priv->mmc.mmc_tx_pfc_prio[i];
+		pfc->indications[i] = priv->mmc.mmc_rx_pfc_prio[i];
+	}
+
 	return 0;
 }
 

-- 
2.47.3


