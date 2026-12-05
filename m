Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06438606A681
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 00:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XCKdXFXs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IlBn3ryuhW6gz6LWZQ3tvLGVTIZ2siM7s+5LiQ4de7Y=; b=XCKdXFXsQZS48L
	kRj0RmThFtRqRts2ye84HEuVi0HuZ9Ss9avh8ud+YZikU9YGtDuvcKHRyCaIONtq+tGlhNAUFcykv
	B9ICk/6HSAkGUSsx01IrFuH3DsNfurwCxGXiDPM5gHxYQYKp+ijSxa5f7dL6//0isdtq3VEC1EDOg
	8EcexYVBIgJbYgpMQ49fplBuLrJLLJpUQssd3a5USnLnhjrYFYmAbBRnxWzORRiq5y0mTOBmqiwNb
	HEDXaDYNjOihpQpa3bD2veb70hLvhyzmBWdLvjscHZi3MuDSRcVfD6t0rJpbrrLSokQbL7JTAzSH7
	eRxoWYXsRBstXG0ZMlgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZe2Y-00000001pXG-1hG8;
	Sat, 05 Dec 2026 00:54:14 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZe2R-00000001pLe-0Gtn
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 00:54:08 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Sat, 5 Dec
 2026 08:53:35 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Sat, 5 Dec 2026 08:53:34 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Sat, 5 Dec 2026 08:53:37 +0800
Subject: [PATCH v8 05/10] EDAC/aspeed: Let each chip provide its own
 interrupt handling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261205-edac-v8-5-8a27981a6053@aspeedtech.com>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
In-Reply-To: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796432014; l=3217;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=xgeIpW/gt9xpJgk4IbCWsibyhcgKJagQhQyBWGuYE5Y=;
 b=A2FY1NP4i7kOFtudb+W1jOJbrsz5bpmy0gXuWWMpS2o+pGprBze/rI+deZjEk3cr1IelyR0FJ
 6aDMzWqzYMHDQ4DfeD1yGVfyKaMgdzPREiXOqszGl+dXZkkkp6CJd/W
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_165407_121213_FCF7551B 
X-CRM114-Status: GOOD (  13.06  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for the AST2700, which has separate registers to read, clear
and mask its interrupts, so it can't share the interrupt handler or the
code that enables the interrupt with the older chips.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 92c85fb51e50..faec30dffbcb 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -30,6 +30,8 @@
 #define ASPEED_MCR_INTR_CTRL_CNT_UNREC  GENMASK(15, 12)
 #define ASPEED_MCR_INTR_CTRL_ENABLE     (BIT(0) | BIT(1))
 
+struct driver_priv;
+
 struct aspeed_mc {
 	u32 conf_reg;
 	u32 conf_ecc;
@@ -37,6 +39,8 @@ struct aspeed_mc {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool unlock_needed;
+	irqreturn_t (*irq_handler)(int irq, void *arg);
+	void (*set_irq)(struct driver_priv *priv, bool enable);
 };
 
 struct driver_priv {
@@ -134,7 +138,7 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 	}
 }
 
-static irqreturn_t mcr_isr(int irq, void *arg)
+static irqreturn_t ast2400_irq_handler(int irq, void *arg)
 {
 	struct mem_ctl_info *mci = arg;
 	struct driver_priv *priv = mci->pvt_info;
@@ -180,6 +184,12 @@ static irqreturn_t mcr_isr(int irq, void *arg)
 	return IRQ_HANDLED;
 }
 
+static void ast2400_set_irq(struct driver_priv *priv, bool enable)
+{
+	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL, ASPEED_MCR_INTR_CTRL_ENABLE,
+			enable ? ASPEED_MCR_INTR_CTRL_ENABLE : 0);
+}
+
 static int config_irq(void *ctx, struct platform_device *pdev)
 {
 	struct mem_ctl_info *mci = ctx;
@@ -193,15 +203,15 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
-	rc = request_irq(irq, mcr_isr, IRQF_TRIGGER_HIGH, DRV_NAME, ctx);
+	rc = request_irq(irq, priv->mc->irq_handler, IRQF_TRIGGER_HIGH,
+			 DRV_NAME, ctx);
 	if (rc)
 		return rc;
 
 	priv->irq = irq;
 
 	/* enable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL, ASPEED_MCR_INTR_CTRL_ENABLE,
-			ASPEED_MCR_INTR_CTRL_ENABLE);
+	priv->mc->set_irq(priv, true);
 
 	return 0;
 }
@@ -347,8 +357,7 @@ static void aspeed_remove(struct platform_device *pdev)
 	struct driver_priv *priv = mci->pvt_info;
 
 	/* disable interrupts */
-	mcr_update_bits(priv, ASPEED_MCR_INTR_CTRL,
-			ASPEED_MCR_INTR_CTRL_ENABLE, 0);
+	priv->mc->set_irq(priv, false);
 
 	free_irq(priv->irq, mci);
 
@@ -364,6 +373,8 @@ static const struct aspeed_mc ast2400_mc = {
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
 	.unlock_needed = true,
+	.irq_handler = ast2400_irq_handler,
+	.set_irq = ast2400_set_irq,
 };
 
 static const struct aspeed_mc ast2600_mc = {
@@ -372,6 +383,8 @@ static const struct aspeed_mc ast2600_mc = {
 	.conf_dram_type = ASPEED_MCR_CONF_DRAM_TYPE,
 	.dram_type = { MEM_DDR3, MEM_DDR4 },
 	.mtype_cap = MEM_FLAG_DDR3 | MEM_FLAG_DDR4,
+	.irq_handler = ast2400_irq_handler,
+	.set_irq = ast2400_set_irq,
 };
 
 static const struct of_device_id aspeed_of_match[] = {

-- 
2.34.1


