Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD4F606A6A9
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nuoQP9Sw;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=JAfp+syR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qWRhXTmmuQjl6ktcc80IrKGKwfuIx5YRt2CvzrDZfM4=; b=nuoQP9Swb6C72/5SkJeaTD9/uP
	RvA5/1NJdOIAZQ0dCP4lrwv/dERCObZVEIJBwiOiUprAdqtbTxlDeKS5BT03Ycd9UzGSoHxIitbu2
	aYYtKS5V4jI8zdaeTn3a/CTjxXFEgcUNRO+ya55mpH43FvKO6mvJHWjx0x4qAD9o5qvg8/iyd/DNW
	oxhVEWBtrQHxJZNuK1+VZv4ttnjYqPvt/nymfZdoLG21CYIzeBr7Y3jU9pebG90OONcu1DSZjBTa6
	wPLGpNlA3wF4ynm40JnvsMDaFPv+rbt0n0moQymlQnRUe/IEiz3t2h8O55Y9YDPRz4M8cEGusmZTZ
	0fGenqKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtpH-0000000HNeS-2HNn;
	Fri, 11 Dec 2026 06:09:51 +0000
Received: from mx0b-0016f401.pphosted.com ([67.231.156.173])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtp8-0000000HNWR-0jxE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:09:43 +0000
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4v9aK2193956;
	Thu, 10 Dec 2026 22:09:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=q
	WRhXTmmuQjl6ktcc80IrKGKwfuIx5YRt2CvzrDZfM4=; b=JAfp+syRgBFliapqx
	sZ/w7BdFhUQ9Z1KLnpfUbCbyStzrJlAFozjYNdk5eaNZGu/pBlyWRM8W6J1WfDfU
	yLy05VtV4R2BojJGrEr7/0Y1AyCQ9o0t8yIJZ8nQLrlJJN8rV/+Wh072ELeYZiY7
	3KsZMqEOHAW/pTZVnrTvFeeB+GmYNJyE15BLrc1trMZ5RbuZE0GhmkER6FZYCUK8
	VxdE155mlLUi6j/OZRwwUj4LnwTTCmUrvljlkE5zC4DlOj2qqGwBBUAOceuEbRnl
	4+cF9NAFcjyt+ROB4BSjdJ7AUz5K8M+jIYfM3VwwJ7QpHJLdspqO/MA8KHpzqrqR
	v63qw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jg65q1c3r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 22:09:36 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 22:09:36 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 22:09:36 -0800
Received: from sjc4ccscust-vm06.sclab.marvell.com (unknown [10.110.24.76])
	by maili.marvell.com (Postfix) with ESMTP id F3C3F3F7091;
	Thu, 10 Dec 2026 22:09:35 -0800 (PST)
From: Shailesh Rokade <srokade@marvell.com>
To: <linux-pci@vger.kernel.org>
CC: <dingwei@marvell.com>, <salee@marvell.com>, <srokade@marvell.com>,
        "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,
        Lorenzo Pieralisi
	<lpieralisi@kernel.org>,
        =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=
	<kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "Rob
 Herring" <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH 4/6] PCI: armada8k: Add support for MAC reset
Date: Fri, 11 Dec 2026 06:09:21 +0000
Message-ID: <20261211060925.1324058-5-srokade@marvell.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211060925.1324058-1-srokade@marvell.com>
References: <20261211060925.1324058-1-srokade@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Proofpoint-GUID: 0I-2OwCyNxl6PUnNWmzKt7arpR8o8TwY
X-Proofpoint-ORIG-GUID: 0I-2OwCyNxl6PUnNWmzKt7arpR8o8TwY
X-Authority-Analysis: v=2.4 cv=ce9HPXDM c=1 sm=1 tr=0 ts=6b1b93a0 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8 a=rzYGyvY088CZT_6UBdkA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX7wSGVcvMG66+
 6R4Kr6tiFdVzsczbrNpHobt1lpyLY2/T982TgD7Ebtkk8BTFSt21n5PnlOojUc4VXGQwAs22pC3
 eAqfqiFpjB4rIiLiq0gj2tL9XX71pug6TbZfbLsNo+eisxwvHPrruXV/wgkt3JO7KQKg2g8qzMl
 LuJUs3CAaiZgfw2GcZMVKpNBhuO/jbrhn08mdl49o/YAG7En9yk0xCAa/Z+qPlW1c/0fk50uCHC
 Vfod1ElvC6sehIW2fyXUlVvFEElGQSNuDqa3U14yqXvp+jxi2MWHqxK0Q1pfe/24+ymE6I6o7Uv
 X71izKPKxC4rhn483uJxAaP3FzoySMeTOq3ShbLA0HY/S/ds9crsJqLOnwgcVjTV+QVnAZsCpjH
 gEzBPIaoi58ebqrYG3hpGa5xxpVWMfzV9MIC6w/3Ad4LpIttE/cXJk1jk+aL2L8SMxUwbfGLBDD
 cuAQqzUQD/KBktrVqlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX9JNyaGrn4Uml
 97n1bAj6FWuSeXiaGqxYPwN0jc9156oimD9nQ9BAw77/551uNOkRxFkGgluDj6JFPTwJqlIOvh4
 59x/aOymlfIWPHA9Hv+Dt+BAgG5dVUg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220942_354691_94924DFB 
X-CRM114-Status: GOOD (  21.23  )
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

Reset the PCIe MAC through the system controller's
soft reset register before link training, so the
controller starts from a known state after PERST
or a link down. The reset bit depends on the PCIe
instance and is selected from the comphy used by
the port. If the optional "marvell,system-controller"
property is missing, the MAC reset is skipped.
Also wait 100 ms when no reset GPIO is present.

Co-developed-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Wilson Ding <dingwei@marvell.com>
Signed-off-by: Shailesh Rokade <srokade@marvell.com>
---
 drivers/pci/controller/dwc/pcie-armada8k.c | 74 +++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-armada8k.c b/drivers/pci/controller/dwc/pcie-armada8k.c
index b6564373d9ce..62237b8733ff 100644
--- a/drivers/pci/controller/dwc/pcie-armada8k.c
+++ b/drivers/pci/controller/dwc/pcie-armada8k.c
@@ -17,11 +17,13 @@
 #include <linux/gpio/consumer.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
+#include <linux/mfd/syscon.h>
 #include <linux/of.h>
 #include <linux/of_pci.h>
 #include <linux/pci.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/regmap.h>
 #include <linux/resource.h>
 
 #include "pcie-designware.h"
@@ -35,6 +37,8 @@ struct armada8k_pcie {
 	struct phy *phy[ARMADA8K_PCIE_MAX_LANES];
 	unsigned int phy_count;
 	struct gpio_desc *reset_gpio;
+	struct regmap *sysctrl_base;
+	u32 mac_reset_bit_mask;
 };
 
 #define PCIE_VENDOR_REGS_OFFSET		0x8000
@@ -71,6 +75,8 @@ struct armada8k_pcie {
 #define AX_USER_DOMAIN_MASK		0x3
 #define AX_USER_DOMAIN_SHIFT		4
 
+#define UNIT_SOFT_RESET_CONFIG_REG	0x268
+
 #define to_armada8k_pcie(x)	dev_get_drvdata((x)->dev)
 
 static void armada8k_pcie_disable_phys(struct armada8k_pcie *pcie)
@@ -168,6 +174,24 @@ static int armada8k_pcie_start_link(struct dw_pcie *pci)
 	return 0;
 }
 
+static void armada8k_pcie_mac_reset(struct dw_pcie *pci)
+{
+	struct armada8k_pcie *pcie = to_armada8k_pcie(pci);
+
+	if (!pcie->sysctrl_base || !pcie->mac_reset_bit_mask)
+		return;
+
+	dev_dbg(pci->dev, "resetting mac\n");
+
+	regmap_write_bits(pcie->sysctrl_base, UNIT_SOFT_RESET_CONFIG_REG,
+			  pcie->mac_reset_bit_mask, 0x0);
+	udelay(1);
+
+	regmap_write_bits(pcie->sysctrl_base, UNIT_SOFT_RESET_CONFIG_REG,
+			  pcie->mac_reset_bit_mask, pcie->mac_reset_bit_mask);
+	udelay(1);
+}
+
 static int armada8k_pcie_host_init(struct dw_pcie_rp *pp)
 {
 	u32 reg;
@@ -194,7 +218,11 @@ static int armada8k_pcie_host_init(struct dw_pcie_rp *pp)
 			msleep(100);
 			/* Deassert #PERST */
 			gpiod_set_value_cansleep(pcie->reset_gpio, 0);
-		}
+		} else
+			mdelay(100);
+
+		/* Reset the MAC */
+		armada8k_pcie_mac_reset(pci);
 	}
 
 	/* Set the device to root complex mode */
@@ -283,6 +311,41 @@ static const struct dw_pcie_ops dw_pcie_ops = {
 	.start_link = armada8k_pcie_start_link,
 };
 
+static void armada8k_mac_reset_init(struct armada8k_pcie *pcie)
+{
+	u32 comphy_id;
+	int ret;
+
+	if (!pcie->sysctrl_base || !pcie->phy_count)
+		return;
+
+	ret = of_property_read_u32(pcie->phy[0]->dev.of_node,
+				   "reg",
+				   &comphy_id);
+	if (ret)
+		return;
+
+	if (pcie->phy_count == 1) {
+		switch (comphy_id) {
+		case 0:
+			pcie->mac_reset_bit_mask = BIT(13); /* PCIE x4 instance */
+			break;
+		case 4:
+			pcie->mac_reset_bit_mask = BIT(11); /* PCIE x1 instance 0 */
+			break;
+		case 5:
+			pcie->mac_reset_bit_mask = BIT(12); /* PCIE x1 instance 1 */
+			break;
+
+		default:
+			break;
+		}
+	} else if (pcie->phy_count == 2 || pcie->phy_count == 4) {
+		if (comphy_id == 0)
+			pcie->mac_reset_bit_mask = BIT(13); /* PCIE x4 instance */
+	}
+}
+
 static int armada8k_pcie_probe(struct platform_device *pdev)
 {
 	struct dw_pcie *pci;
@@ -341,6 +404,15 @@ static int armada8k_pcie_probe(struct platform_device *pdev)
 	if (ret)
 		goto fail_clkreg;
 
+	pcie->sysctrl_base = syscon_regmap_lookup_by_phandle(dev->of_node,
+							     "marvell,system-controller");
+	if (IS_ERR(pcie->sysctrl_base)) {
+		dev_warn(dev, "failed to get system controller\n");
+		pcie->sysctrl_base = NULL;
+	}
+
+	armada8k_mac_reset_init(pcie);
+
 	platform_set_drvdata(pdev, pcie);
 
 	ret = armada8k_add_pcie_port(pcie, pdev);
-- 
2.25.1


