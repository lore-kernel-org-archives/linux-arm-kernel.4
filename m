Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99398606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t9IWMHYN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=47qeDH69pSG1MWw2GdhMIwzMPgE3ResUhRjW/a9ZJxc=; b=t9IWMHYN+isAtK
	jvOKFbjTYXkQHILMNwb50uZ/+z0R+B3D0i6sUjGb0hRUDnUDWVMDZypB1V8utDpSd3JFA1jp3QtXj
	gWWwOTmFAnblGLCYBcwzSB9wDknskMcuUkYhhR3TVZ2mvmWnivfhve3aW+kj1PycpwdkG4tQlAYwv
	jfPPwDfTZiTsEaTBL1sz39u7K3eXm+uJjyGENZMoWqsF36Bdrz6ZWqkVOplO69StYMOV8TZENTvAP
	CGgWBLZDDFzyzsWtptlYsSXv1DBfcJUEPLVJRDsiKTChebxaIPA9yQnCbwlNEajoiCIrsKVzhYLH4
	kOx2G+ABRic35cQWaz9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbWM-0000000BnaD-2JxV;
	Tue, 15 Dec 2026 23:01:22 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVp-0000000Bn2y-04nu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:50 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so2181505e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:00:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375647; x=1797980447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47qeDH69pSG1MWw2GdhMIwzMPgE3ResUhRjW/a9ZJxc=;
        b=nevNLHXzIJVGDY5JyuXbzl90UDbucs9bvLUamvSgb9uP8Hx6XG2Jy0lQgdWxj+mRev
         TzQAU9fr53Ku74Ix7e2qJyFGUrE76ynTkq4fceUS8yee0Xox+PW9iz7yy77nXy3aDkRi
         Cwr9XsrbHXPUuWn64J6ULauoX/JwKDrbAhxG8p5AWEdOjecJKeQ9lsIdDf4myB0mJb5B
         0Ka5Le/v+AdPSEja2e0Bm/XV+4FeTeWcFivCO3QST0Wt4liNTwIUjFhaNNpzcYjoEjc1
         rBdeHDtb1xx/X7i05SoMgDi+gL68r8maFRdaUpy/RquG3EdCa0Ak1s61ZpyPXD7m0luX
         kc/A==
X-Forwarded-Encrypted: i=1; AL+hErHegEU+3NDSA6Pdvkzy8Gl1YZADL6iogqS0yq8jhm2XpsRTOne+znFmN9d4vRTURSbYjJF5W4ZNPEX+Xquptk+w@lists.infradead.org
X-Gm-Message-State: AB4q+uH1oN5fBQqps+W9GhvyqO2Hrl6stukGO6LfFI/UQYA/uP4mCpQ8
	bp0CM8D9QT0TEW7bU05MA9B7HLXUjh3QVZ/UlTd6bhGpqqhF7k7BRPgv
X-Gm-Gg: AZFdTZf11xK7Dgy9JyuOtm+YZgg6g7LTFT3kWcS6DlY+l/JoI0++7ont4QKg21vB73c
	RfNoijN17nb0dUnz2hBHKftsH13LzVEjDVguc9acdwpNDlrU4IaR4wJOXy7ViHf6hWSjjGf1Sfj
	cvewQWrhHQ8vxYoUZFqKr2nT+c2CLi0sdGvD74s10/IMzPf5aZ/yx0jQ2dW5f+aQqLbl7NUV+VY
	JyBbjOS/zaLZPknj7uX7Pnfvc8SuxwpuQ9uoYtXGcOVBQyE8Sh8pEvcRWbvGXEgSjW7TOqrNseY
	Eha4mzAgxhZyHoedL0KOPXGEhC3kDm6vtjiD03e9TFYbT9fcT9ExyS15ZjFUw9l0wbfNchhy1VH
	fhg0+tnWcv7cRs4HB0jXSx+luA3V5kY0KUWr0NkUpqDM/AkM7J5MT6gCayKN2HZ8Mhjrhzrx6ZB
	+GsV39mnkRPXnDnmoVfIl6vTZYMMlpkx72DymydeV/BA/S6vRQfYq05jPv1ub4jLYf0DupjYrIi
	OqMpyPLH+SeKSlWNohD4qotmzI4+1ksQXq0jc5HIfafzY9vKUKzFVTShmd6U9+1+6dA9Y1gyM67
	bYoxPEaW0b7tBgVQ6f+eFPVryrCTN/d04WNqY9RwOSFL/NR6Aj6mq7v6sod8xPOCLYHY6hiSymV
	IINbXAG6/Zf7ztPCtGwnfIl//IF6+tcLJ+8fxhV3zkLa6tA==
X-Received: by 2002:a05:600c:8284:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd92d3c0e5mr13894195e9.24.1797375647263;
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 5/7] PCI: meson: add T7 support
Date: Tue, 15 Dec 2026 23:00:35 +0000
Message-ID: <20261215230037.460215-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150049_192530_B9692195 
X-CRM114-Status: GOOD (  18.61  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On T7 the memory controller drops all DMA from PCIe devices by default.
An NVMe drive enumerates, but its first command times out because the
data it writes to memory never arrives.

The secure firmware can open a window for PCIe DMA over one region
below 4 GiB. Open it over the restricted DMA pool from the device tree
at probe, and close it again on remove.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pci/controller/dwc/pci-meson.c | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index edf967078389..eb0fbc9f66ac 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -6,11 +6,14 @@
  * Author: Yue Wang <yue.wang@amlogic.com>
  */
 
+#include <linux/arm-smccc.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/of_reserved_mem.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/resource.h>
 #include <linux/types.h>
@@ -36,6 +39,10 @@
 #define PCIE_CFG_STATUS17		0x44
 #define PM_CURRENT_STATE(x)		(((x) >> 7) & 0x1)
 
+#define MESON_T7_SMC_PROTECT_MEM_BY_TYPE	0xb200e023
+#define MESON_T7_SMC_UNPROTECT_MEM		0xb200e024
+#define MESON_T7_MEM_TYPE_PCIE			0xc
+
 #define PORT_CLK_RATE			100000000UL
 #define MAX_PAYLOAD_SIZE		256
 #define MAX_READ_REQ_SIZE		256
@@ -378,6 +385,39 @@ static const struct dw_pcie_ops dw_pcie_ops = {
 	.start_link = meson_pcie_start_link,
 };
 
+static void meson_pcie_t7_close_dma_window(void *data)
+{
+	struct arm_smccc_res smc;
+
+	arm_smccc_smc(MESON_T7_SMC_UNPROTECT_MEM, (unsigned long)data,
+		      0, 0, 0, 0, 0, 0, &smc);
+}
+
+static int meson_pcie_t7_open_dma_window(struct device *dev)
+{
+	struct arm_smccc_res smc;
+	struct resource res;
+	int ret;
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
+	if (ret)
+		return dev_err_probe(dev, ret, "no DMA memory-region\n");
+
+	if (upper_32_bits(res.end))
+		return dev_err_probe(dev, -EINVAL,
+				     "DMA window %pR above 4 GiB\n", &res);
+
+	arm_smccc_smc(MESON_T7_SMC_PROTECT_MEM_BY_TYPE, MESON_T7_MEM_TYPE_PCIE,
+		      res.start, resource_size(&res), 0, 0, 0, 0, &smc);
+	if (smc.a0)
+		return dev_err_probe(dev, -EIO,
+				     "firmware refused DMA window %pR: 0x%lx\n",
+				     &res, smc.a0);
+
+	return devm_add_action_or_reset(dev, meson_pcie_t7_close_dma_window,
+					(void *)smc.a1);
+}
+
 static int meson_pcie_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -437,6 +477,12 @@ static int meson_pcie_probe(struct platform_device *pdev)
 		goto err_phy;
 	}
 
+	if (device_get_match_data(dev)) {
+		ret = meson_pcie_t7_open_dma_window(dev);
+		if (ret)
+			goto err_phy;
+	}
+
 	platform_set_drvdata(pdev, mp);
 
 	ret = dw_pcie_host_init(&pci->pp);
@@ -467,6 +513,10 @@ static const struct of_device_id meson_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,g12a-pcie",
 	},
+	{
+		.compatible = "amlogic,t7-pcie",
+		.data = (void *)true,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_pcie_of_match);
-- 
2.56.1


