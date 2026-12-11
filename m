Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A29A606A682
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A/YFXm1l;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=k6nCiRxA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gsoKLdG2FMW+ofLi4pVQhyCaxl3FBe4XbQO9K7xNFy8=; b=A/YFXm1lFaVROd/6uEuLfIHkFO
	nu2h+1qSmYYPY3Mr8zqBsFMOOpf3doB4s4RM3DpJpi2WzvkGJeoosk3lebGnL4lL8Z/AXvs+oqzrn
	/nqH56r5TlIL5vnL5bXe3ZZruCweo61uaQh/19N3yrfamwtr6Z2e9FeJ39GJfO/395Oiognqj5c02
	RINNczsisRReqY6a9JY1HV5EM9S2mYeX5kSflM7mNh6vwYRZVUSmlL97XNBhRhYua5ZF5IQ5L96AS
	HvAsZY4dZOmZls66xL0tsqqurP+jUorKaLba/3JzqM6mhZWIw1pd58vPeVWiHzPDxv9mZBrkDIxKB
	d8Ubqo3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtpH-0000000HNf8-3yMC;
	Fri, 11 Dec 2026 06:09:51 +0000
Received: from mx0b-0016f401.pphosted.com ([67.231.156.173])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtpE-0000000HNbl-2HMy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:09:49 +0000
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uTwD2296624;
	Thu, 10 Dec 2026 22:09:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=g
	soKLdG2FMW+ofLi4pVQhyCaxl3FBe4XbQO9K7xNFy8=; b=k6nCiRxA0lN8tZ94H
	+f9dIqpxc4WZ+c0UFfU4aX51Rc+2E9lZW6802MTBNkS8O4i4Tfb/7skWf/wNQCql
	N/zK5gMOW98KDgJ5IuwQuz67tmLvrt7VYTMV0slPh4aBm+eTwt65GUbE6zDJC3is
	Yc6SJ3EwuN28FVwuS2ZE6NBK8+qDIPSjeK+IJH24d4hi/HAeqLfOln+F9+tXgNyU
	/gnYEwXlCCYMCcqtLwgGWUUKxdDEj6S4PjBOAfYMJQ0Zq6tHJQJ1HWkpVlISWtov
	09MgmKuD2bMfzS4IKCIj0/Gkv3PdbFd8GfMczmJ9z7kLvcYKijoSUittZVSJ1gWN
	+aAeg==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jfs6c5pnb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:41 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:40 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:40 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id 45C4D3F7091;
	Thu, 10 Dec 2026 22:09:40 -0800 (PST)
From: Shailesh Rokade <srokade@marvell.com>
To: <linux-pci@vger.kernel.org>
CC: <dingwei@marvell.com>, <salee@marvell.com>, <srokade@marvell.com>,
        "Lorenzo Pieralisi" <lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan
 Sadhasivam <mani@kernel.org>,
        "Rob Herring" <robh@kernel.org>, Bjorn Helgaas
	<bhelgaas@google.com>,
        "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>,
        <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH 6/6] PCI: armada8k: Add support to reset Root Port upon link down event
Date: Fri, 11 Dec 2026 06:09:23 +0000
Message-ID: <20261211060925.1324058-7-srokade@marvell.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211060925.1324058-1-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX7BJrW1GWnSQc
 xAI3iR6hCrMO0cA4sNn2b0aVRq2CdaNvmTZ5aF+NhdvHURPljYHzfGF4fJlfLNzBU4CnTJr7Bqj
 5mPwm1JYu/WgANJKFTNNIqSF/nMLiK4=
X-Authority-Analysis: v=2.4 cv=WdOZ+EhX c=1 sm=1 tr=0 ts=6b1b93a5 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8 a=RmKQ0oZI89hQrdj9ZRIA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: rClxAfPFdRFYQVHBGrLz84ywWjwq6omR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX1tfquYJ/CAsJ
 w0M0syHRwq71+G6EX/RD0+c2MtGtsGoCIpeJAepKkIgSw2GbjIptQlS+n2MIsfb/aYeauuCzIf0
 Nv03Dy88to/f4/aXscSzXmma/h5r7CCxmU9NWi3mWWO8HUfxop1vL0xBB02YK3tXbOMvqGRVxif
 7+a9I1+nNe8hu6N1gEL30c+nT3n9mGYa9+OL4OkFi9hEBu3vIrxCQKKzkv39phsy5S7iXkAdEo9
 6SKBoVwOsPg/N+tPPaMKONhaf+PH3mPmXZj2BL/e5prWze+OqOxqA74JRGFDdvfDRVMV7iASaQ0
 F7XHypgG/nKSZXTWYHpYa5fH0lHQHRus5JmCKJhKfG66b/SMj/AWFi2lQjTp31M4Xx8ha0O5dgr
 49i+3xZu7Z6/EDJSa8WHg8KSt7Czsm0clJ/vj3PSFdLgbjda6AXsopFvsUTVcT4/IRWoeoPnsa3
 dl4rUfA8+37WonAVlyQ==
X-Proofpoint-ORIG-GUID: rClxAfPFdRFYQVHBGrLz84ywWjwq6omR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220948_705703_02DBF8A1 
X-CRM114-Status: GOOD (  20.30  )
X-Spam-Score: -2.8 (--)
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

Handle the PCIe PHY link down interrupt. On link down,
disable LTSSM and mask the interrupt, then,
from the threaded handler, call pci_host_handle_link_down()
for the Root Port. The PCI core then calls
the reset_root_port callback, which reinitializes the host,
sets up the Root Complex and restarts link training.
If the link comes back up, rescan the bus to
re-enumerate the endpoints.

Select PCI_HOST_COMMON, which provides
pci_host_handle_link_down().

Co-developed-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Shailesh Rokade <srokade@marvell.com>
---
 drivers/pci/controller/dwc/Kconfig         |   1 +
 drivers/pci/controller/dwc/pcie-armada8k.c | 100 ++++++++++++++++++++-
 2 files changed, 99 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/dwc/Kconfig b/drivers/pci/controller/dwc/Kconfig
index 0a0d56fcf0ac..cb7b942fc905 100644
--- a/drivers/pci/controller/dwc/Kconfig
+++ b/drivers/pci/controller/dwc/Kconfig
@@ -232,6 +232,7 @@ config PCIE_ARMADA_8K
 	depends on ARCH_MVEBU || COMPILE_TEST
 	depends on PCI_MSI
 	select PCIE_DW_HOST
+	select PCI_HOST_COMMON
 	help
 	  Say Y here if you want to enable PCIe controller support on
 	  Armada-8K SoCs. The PCIe controller on Armada-8K is based on
diff --git a/drivers/pci/controller/dwc/pcie-armada8k.c b/drivers/pci/controller/dwc/pcie-armada8k.c
index 62237b8733ff..b92966bcff91 100644
--- a/drivers/pci/controller/dwc/pcie-armada8k.c
+++ b/drivers/pci/controller/dwc/pcie-armada8k.c
@@ -26,6 +26,8 @@
 #include <linux/regmap.h>
 #include <linux/resource.h>
 
+#include "../../pci.h"
+#include "../pci-host-common.h"
 #include "pcie-designware.h"
 
 #define ARMADA8K_PCIE_MAX_LANES PCIE_LNK_X4
@@ -60,6 +62,10 @@ struct armada8k_pcie {
 #define PCIE_INT_C_ASSERT_MASK		BIT(11)
 #define PCIE_INT_D_ASSERT_MASK		BIT(12)
 
+#define PCIE_GLOBAL_INT_CAUSE2_REG	(PCIE_VENDOR_REGS_OFFSET + 0x24)
+#define PCIE_GLOBAL_INT_MASK2_REG	(PCIE_VENDOR_REGS_OFFSET + 0x28)
+#define PCIE_INT2_PHY_RST_LINK_DOWN	BIT(1)
+
 #define PCIE_ARCACHE_TRC_REG		(PCIE_VENDOR_REGS_OFFSET + 0x50)
 #define PCIE_AWCACHE_TRC_REG		(PCIE_VENDOR_REGS_OFFSET + 0x54)
 #define PCIE_ARUSER_REG			(PCIE_VENDOR_REGS_OFFSET + 0x5C)
@@ -79,6 +85,8 @@ struct armada8k_pcie {
 
 #define to_armada8k_pcie(x)	dev_get_drvdata((x)->dev)
 
+static int armada8k_pcie_host_init(struct dw_pcie_rp *pp);
+
 static void armada8k_pcie_disable_phys(struct armada8k_pcie *pcie)
 {
 	int i;
@@ -192,6 +200,36 @@ static void armada8k_pcie_mac_reset(struct dw_pcie *pci)
 	udelay(1);
 }
 
+static int armada8k_pcie_reset_root_port(struct pci_host_bridge *bridge,
+					 struct pci_dev *pdev)
+{
+	struct pci_bus *bus = pdev->bus;
+	struct dw_pcie_rp *pp = bus->sysdata;
+	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
+	struct armada8k_pcie *pcie = to_armada8k_pcie(pci);
+	struct device *dev = pcie->pci->dev;
+	int ret;
+
+	ret = armada8k_pcie_host_init(pp);
+	if (ret) {
+		dev_err(dev, "failed to initialize host\n");
+		return ret;
+	}
+
+	ret = dw_pcie_setup_rc(pp);
+	if (ret) {
+		dev_err(dev, "failed to setup rc\n");
+		return ret;
+	}
+
+	dw_pcie_start_link(pci);
+	dw_pcie_wait_for_link(pci);
+
+	dev_dbg(dev, "Root Port reset completed\n");
+
+	return 0;
+}
+
 static int armada8k_pcie_host_init(struct dw_pcie_rp *pp)
 {
 	u32 reg;
@@ -252,6 +290,13 @@ static int armada8k_pcie_host_init(struct dw_pcie_rp *pp)
 	       PCIE_INT_C_ASSERT_MASK | PCIE_INT_D_ASSERT_MASK;
 	dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_MASK1_REG, reg);
 
+	/* Also enable link down interrupts */
+	reg = dw_pcie_readl_dbi(pci, PCIE_GLOBAL_INT_MASK2_REG);
+	reg |= PCIE_INT2_PHY_RST_LINK_DOWN;
+	dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_MASK2_REG, reg);
+
+	pp->bridge->reset_root_port = armada8k_pcie_reset_root_port;
+
 	return 0;
 }
 
@@ -269,6 +314,56 @@ static irqreturn_t armada8k_pcie_irq_handler(int irq, void *arg)
 	val = dw_pcie_readl_dbi(pci, PCIE_GLOBAL_INT_CAUSE1_REG);
 	dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_CAUSE1_REG, val);
 
+	/* Now clear the second interrupt cause. */
+	val = dw_pcie_readl_dbi(pci, PCIE_GLOBAL_INT_CAUSE2_REG);
+	dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_CAUSE2_REG, val);
+
+	if (PCIE_INT2_PHY_RST_LINK_DOWN & val) {
+		/*
+		 * The link went down. Disable LTSSM immediately to kick
+		 * off the flush mode.
+		 */
+		val = dw_pcie_readl_dbi(pci, PCIE_GLOBAL_CONTROL_REG);
+		val &= ~(PCIE_APP_LTSSM_EN);
+		dw_pcie_writel_dbi(pci, PCIE_GLOBAL_CONTROL_REG, val);
+
+		/*
+		 * Mask link down interrupts. They can be re-enabled once
+		 * the link is retrained.
+		 */
+		val = dw_pcie_readl_dbi(pci, PCIE_GLOBAL_INT_MASK2_REG);
+		val &= ~PCIE_INT2_PHY_RST_LINK_DOWN;
+		dw_pcie_writel_dbi(pci, PCIE_GLOBAL_INT_MASK2_REG, val);
+
+		return IRQ_WAKE_THREAD;
+	}
+
+	return IRQ_HANDLED;
+}
+
+static irqreturn_t armada8k_pcie_irq_thread(int irq, void *arg)
+{
+	struct armada8k_pcie *pcie = arg;
+	struct dw_pcie *pci = pcie->pci;
+	struct dw_pcie_rp *pp = &pci->pp;
+	struct device *dev = pci->dev;
+	struct pci_dev *port;
+
+	dev_dbg(dev, "hot reset or link-down reset\n");
+	for_each_pci_bridge(port, pp->bridge->bus) {
+		if (pci_pcie_type(port) == PCI_EXP_TYPE_ROOT_PORT)
+			pci_host_handle_link_down(port);
+	}
+
+	if (armada8k_pcie_link_up(pci)) {
+		msleep(PCIE_RESET_CONFIG_WAIT_MS);
+		dev_dbg(dev, "Link is recovered. Starting enumeration!\n");
+		/* Rescan the bus to enumerate endpoint devices */
+		pci_lock_rescan_remove();
+		pci_rescan_bus(pp->bridge->bus);
+		pci_unlock_rescan_remove();
+	}
+
 	return IRQ_HANDLED;
 }
 
@@ -290,8 +385,9 @@ static int armada8k_add_pcie_port(struct armada8k_pcie *pcie,
 	if (pp->irq < 0)
 		return pp->irq;
 
-	ret = devm_request_irq(dev, pp->irq, armada8k_pcie_irq_handler,
-			       IRQF_SHARED, "armada8k-pcie", pcie);
+	ret = devm_request_threaded_irq(dev, pp->irq, armada8k_pcie_irq_handler,
+					armada8k_pcie_irq_thread,
+					IRQF_SHARED, "armada8k-pcie", pcie);
 	if (ret) {
 		dev_err(dev, "failed to request irq %d\n", pp->irq);
 		return ret;
-- 
2.25.1


