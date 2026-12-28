Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518A2606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ix/1ZoOA;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=jy/uyK3p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=; b=ix/1ZoOAv4T5q/
	u1ybFRjRwH0T61bwl/1Dw4Ug1tzJoScZ01zzwkTGrst7e29W2KIulZzIvCYY/nBfPOQqI+VuzlptP
	g6dyLT2cT4owQJnUR1uW4zrdaLy41ID5tCpU9/Gp76r2LLUUabKdscRMwEv16zyPWtuGWVGAP2R+V
	SPghOSNEaSOFfX/HmJLrvJdjEmT+cE1jgU4vFlZoZgpCJpRXtt7cAhwM+yGZrOclVPpzIVdBJxkm3
	T/q8t5u/9cfUqVHTGBmpTV9xrCK1fS6/i/dry9HuXl9Df3ZZgakhV9PdlwiK7+C6+tIjDmm1xyUBh
	pMgeCuJr9EIa6p31UjNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MX-00000001xXW-1B3K;
	Mon, 28 Dec 2026 10:53:57 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MS-00000001xUY-2KeE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:53:53 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38d387cb0a3so1635908eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 02:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455232; x=1799060032; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
        b=jy/uyK3pt/fsVoBkb5KBiIySRoPe9AVAQrP4Sjik2yzv33GhoKrC7eQxf2f8vQooRb
         ulGsX7FufyJvqJcvjvoYSzR84UqUp9u11Km5Kp+gA75SBvturqLZAW3gA2t6VzwpLQMf
         jqrb/I4h9S6X/1JPZFDSnOMKaPhxq016+tB3c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455232; x=1799060032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c/+8Ig55H8y5RMbWDRdVbg+7BVHuzn6pJ02NjN0uW0E=;
        b=L5DxhNKe1nBME9RGDbJy55FcAuzzdkRE9GuUFrEG8W1fXuo3pZHCTzno5tck5QnEsN
         JjY0O21LaJxVXMNwx1HNc2p1TWMxXBKs5pPTC5tLCIPSq5D93Y7kuwkQ9M2Ef2gNJX4q
         /5Vlc5lvJYCXYvFATunlQw4EC/aiJe1Xd/GHuKfIAAzEdmqz+lnZIse51gZoK8cy3UPq
         SbjWEUhna+BbgOMXTYeupZg7tndzF7rSYrpCwIgBHz8lESTmwQHAY/9YkbJMRyZw2dDq
         5C4tAG1274gUGrhk4Em5Hps2wgMTER9cmUxfOiz7OHSu/YdrtH7Y84s4d6QXqY6sfKEn
         79Xg==
X-Forwarded-Encrypted: i=1; AL+hErHcH3vS4Pu1tY/fZC2cJQ8rJ5upuIgu7ESDHCq69mv3w5OBKIe518RM+yzM9npM0A1qrf9qMv0Q0spnnf9wVfmu@lists.infradead.org
X-Gm-Message-State: AB4q+uHv0vRUdmLKidLPffS23js6/BCgcnZq2Amad+cObx3KgZQsRmV7
	cgSW1UolW2gFOljtZGwcPFi1WbnOGCCDDN8/x/pcRlDBPlr50nbjafHaFxi7OLLqPA==
X-Gm-Gg: AZFdTZd7z8w7aNXlcyOzPHGG2YV5H+39MFafsC2MqsHCTe9JdnRTVQ1amv72N2IGRSX
	6qdlTnMNOc96HBud0ilEfYkFH1PKOWdWyh00bB5ATsO3meOnQ3CW5laIw2OUPIqTOxE98aRoA/U
	Fv1L3nhKB6Yun/ekksxdlw3+F1DszOADcanDpk6Jk/HJKqbDp6B2c74A0mQANQozsMuIdrrqJJY
	vEjFpC2sHm4sSNMV8bnjS7nRyydBeN0NRj5jQe/Hx955jXWnVvFm9tDaGkIBr+sj5xAA/yCp7uJ
	hyKFskMNGc+wUCPwrXNKaAugF+pasfdyuI816iuHV0OfVkw2Ypm0ejN3Wqf4wizWqdo9Gi1OiCc
	cT8iV3y+YxL2R1j810Fl8RnRQvf+woGFnRaA/yir+o3jpeb+dnSZcZ+VNrROHKb+P4nCkAJemFT
	hOypkE2gAeW8I0X4BRU1jpGQQHSMPFdnIRUmUBKu7VaZgE8+70qfSSKqHtO/v3mojqRusoxFTrk
	NS9W23+fI70HEqLp1PXDnO3lllu3dWY+FtXo41HAu3VQaZKj6gB+1S60dpyzGUplBwvjnvybYs7
	5cEIMkBWzdlj1nFyBoEC0G+IwT6783ago9OkVV3gPsRAfvSVGmpZC3asrW7ntnXDMrISRkewLPn
	kK934IUQS3IGR8Gm/6zW6w7oEDTZyFCyVrukOLOyM
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr14137506eec.1.1798455231595;
        Mon, 28 Dec 2026 02:53:51 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:50 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 18:53:19 +0800
Subject: [PATCH 2/2] PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake
 system
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-2-d3adc44b5934@chromium.org>
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
In-Reply-To: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Jianjun Wang <jianjun.wang@mediatek.com>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_025352_612222_4A148795 
X-CRM114-Status: GOOD (  12.28  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MediaTek Gen3 PCIe MSI and INTx irqchips lack wakeup support, so
enable_irq_wake() fails with -ENXIO. As a result, pcie_pme_suspend()
disables Root Port PME interrupts instead of arming them, breaking PCIe
wakeup when the controller stays powered during s2idle.

Set IRQCHIP_SKIP_SET_WAKE on both the MSI and INTx irqchips. These
irqchips have no dedicated wakeup mask registers, and all supported SoCs
route the chained pcie->irq directly to GICv3, which already sets
IRQCHIP_SKIP_SET_WAKE.

Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 6c1e124e72a4..4ad4e3b5d5c5 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -613,13 +613,26 @@ static int mtk_pcie_startup_port(struct mtk_gen3_pcie *pcie)
 				 MSI_FLAG_PCI_MSIX		| \
 				 MSI_FLAG_MULTI_PCI_MSI)
 
+static bool mtk_pcie_init_dev_msi_info(struct device *dev,
+				       struct irq_domain *domain,
+				       struct irq_domain *real_parent,
+				       struct msi_domain_info *info)
+{
+	if (!msi_lib_init_dev_msi_info(dev, domain, real_parent, info))
+		return false;
+
+	info->chip->flags |= IRQCHIP_SKIP_SET_WAKE;
+
+	return true;
+}
+
 static const struct msi_parent_ops mtk_msi_parent_ops = {
 	.required_flags		= MTK_MSI_FLAGS_REQUIRED,
 	.supported_flags	= MTK_MSI_FLAGS_SUPPORTED,
 	.bus_select_token	= DOMAIN_BUS_PCI_MSI,
 	.chip_flags		= MSI_CHIP_FLAG_SET_ACK,
 	.prefix			= "MTK3-",
-	.init_dev_msi_info	= msi_lib_init_dev_msi_info,
+	.init_dev_msi_info	= mtk_pcie_init_dev_msi_info,
 };
 
 static void mtk_compose_msi_msg(struct irq_data *data, struct msi_msg *msg)
@@ -785,6 +798,7 @@ static struct irq_chip mtk_intx_irq_chip = {
 	.irq_unmask		= mtk_intx_unmask,
 	.irq_eoi		= mtk_intx_eoi,
 	.name			= "INTx",
+	.flags			= IRQCHIP_SKIP_SET_WAKE,
 };
 
 static int mtk_pcie_intx_map(struct irq_domain *domain, unsigned int irq,

-- 
2.98.0.rc2.307.g244b56dba8-goog


