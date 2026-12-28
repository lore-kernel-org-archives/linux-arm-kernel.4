Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36771606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AJDTdjv+;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=JrtsKtVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=; b=AJDTdjv+w5f81D
	r1I3Et3Chqh+GnCPMBMyhZwSHOgKZm9YVqRrE+oJeh4fxOdi9YodnSWkJXrQE17HbZKUFSMr+cyqn
	ZhIYp4Iup7LqUiKze/1+sFLXwOI5IXgxr2F/t6Lcgzs7U+QyUnXZT/CQcwiK3k5h4UGWmyTrpvpfR
	4TrfalFRRO5lOpNseuPjJuo9g+nLNpzfcVZCsohVNGKJhITNZl7ih7EyKFmsbNxOh1o3C9cVb+MU8
	bOW0YWwhUHDx9adDjcGUObwpfOPAXzubZ7y51V4L8JYgzN9qfocVBf+SuV28IFCNF0hh7+OuhVLQc
	AuJGPQzg+yLaq1UVgcBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MX-00000001xXK-0n9M;
	Mon, 28 Dec 2026 10:53:57 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8MO-00000001xRD-19SH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:53:50 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38acbc73b74so5178136eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 02:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455227; x=1799060027; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
        b=JrtsKtVrv8WwxpLtqCVszyNm1114E84Yzd3L3ugkJ1ib54W2IE01LwxMKJm4I6WA9v
         ZxyafnQRKJs0/XhIDwxGqw/SsF+QR4VuACuRbzdR0BnPN77ETutbiXdfrVgmfhALTbzP
         eTOG0jGV4GXUw9KRLKSLG6JpDw5J8D+RefYnk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455227; x=1799060027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
        b=GuwYy+dUnm/zUrV3KEPhlVRt7SwwlXEtmq2+qHb08lBa1DGokF+CWAg74so6wVT49w
         B9CKd50C028Kk+Nf7/GVYR1EcEKMow4KCUHMQY82sHn7iI6ymTg/V3+/Kc2/5JyebrtY
         K70aNTOy/V1SRMHxVQ59sUMJ/t7ulSXCldShbV0rm9fl7peULVatrPSN8739OaOSxH82
         dbsHmZVBOBWiWDmKwwvR5+MWCbQUUSUEYFA06j8KSjOdJuqG/xlfFMn4/Pg4sPSK067G
         YGdZ1xmQdZlQ0rQAVnzBlByWXJP3o0AMHFSMjs2WtxZW0VjCqN552NCx0DjCoLKEncDT
         yAkA==
X-Forwarded-Encrypted: i=1; AL+hErE644B+KNAPPucRIn4AbDRQpzjPrI7F88B71Wk8uqkvW+5pykVxnX+8oVqIZBKj/RSxFuwtKjaQCOnRjlxyqICE@lists.infradead.org
X-Gm-Message-State: AB4q+uEnmGhHJJt5pPGqjE63PSKAxLMLlxqeDmRE9dstm9T5rXJssI6j
	HK34g4WvTWLXf70F8sHm3X1NOdpn5CN9uoT4bXlFta5vo7mkEqc8ZcQFs0pqS+c9ZQ==
X-Gm-Gg: AZFdTZcdNfWqNRjd2TqJCNvWCtxl4hdiDwIi07xs+9qlBk4Ux/x6y1uwrZMA1EoycrE
	iGoroWP9y+Jo9p02W3EKaE08KZqVgyP+GwB9USj+wu5mb3gYBEwHnS/xiEW7/nLbrn83jnbPtyl
	iqS0uTjY8l85jcZiMCM3jhMjH64SXXcjZX0YkX61Du27yufEpS9FIlQqv7lcvhYRhLLSnSaM/Ya
	/hh0OtvC3kZ/4dQabsR0Bj4VOCe0D/LtvzZwOS7yBIhhpU3hmAeWgIciJcMm1z0id+u0W5HTUHT
	JsBav7+W+RPW3ePMCQ9VYC0SFvz+ynawB0y4L5gG2JppCYEy9TwNdxfJ2IlMhdowuJvsWhsE6Es
	eDqyzgjpPjq7WqNSH3TbSfmplN4X4Cb8eJQVN1+DYx9SifDtLQQBBP0WhIgM8F8Sz0MZBqB5zFB
	uXDMWVVylENIZoKZA8TnbsJT77xCUZVPsuOuZGQ+nefgMQx5wD2jCOiYGogmYQuHySYJSWuSAVX
	T+oNKQKkXCONdRU4RRvpJ5+2gZoLa5TudgM19wgF2zXkYjEToW15Ps5REj5ubYDhGicEf39X6MS
	JXWgXkJwfnBZpHC3322TD9G/f4UUI/7UitBlv7cJVVFEU4tTcxRsYwV/MRrQHdJq9xJ43RA0a84
	aM1l8G/JdN7fcrJsBcU3T8uzifK3WoLKQ1AOk2y9z
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38b27ad3efamr33441214eec.14.1798455227299;
        Mon, 28 Dec 2026 02:53:47 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:46 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 18:53:18 +0800
Subject: [PATCH 1/2] PCI: mediatek-gen3: Use raw_spin_lock_irqsave() in IRQ
 save/restore
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-1-d3adc44b5934@chromium.org>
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
X-CRM114-CacheID: sfid-20261228_025348_327878_DE918002 
X-CRM114-Status: UNSURE (   9.92  )
X-CRM114-Notice: Please train this message.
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

pcie->irq_lock is acquired in interrupt context by the MSI and INTx
irq_chip callbacks, so mtk_pcie_irq_save() and mtk_pcie_irq_restore()
can't use plain raw_spin_lock() with local IRQs enabled.

Use raw_spin_lock_irqsave() and raw_spin_unlock_irqrestore() instead.

Fixes: d537dc125f07 ("PCI: mediatek-gen3: Add system PM support")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 970efdcf1cb1..6c1e124e72a4 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -1303,9 +1303,10 @@ static void mtk_pcie_shutdown(struct platform_device *pdev)
 
 static void mtk_pcie_irq_save(struct mtk_gen3_pcie *pcie)
 {
+	unsigned long flags;
 	int i;
 
-	raw_spin_lock(&pcie->irq_lock);
+	raw_spin_lock_irqsave(&pcie->irq_lock, flags);
 
 	pcie->saved_irq_state = readl_relaxed(pcie->base + PCIE_INT_ENABLE_REG);
 
@@ -1316,14 +1317,15 @@ static void mtk_pcie_irq_save(struct mtk_gen3_pcie *pcie)
 					   PCIE_MSI_SET_ENABLE_OFFSET);
 	}
 
-	raw_spin_unlock(&pcie->irq_lock);
+	raw_spin_unlock_irqrestore(&pcie->irq_lock, flags);
 }
 
 static void mtk_pcie_irq_restore(struct mtk_gen3_pcie *pcie)
 {
+	unsigned long flags;
 	int i;
 
-	raw_spin_lock(&pcie->irq_lock);
+	raw_spin_lock_irqsave(&pcie->irq_lock, flags);
 
 	writel_relaxed(pcie->saved_irq_state, pcie->base + PCIE_INT_ENABLE_REG);
 
@@ -1334,7 +1336,7 @@ static void mtk_pcie_irq_restore(struct mtk_gen3_pcie *pcie)
 			       msi_set->base + PCIE_MSI_SET_ENABLE_OFFSET);
 	}
 
-	raw_spin_unlock(&pcie->irq_lock);
+	raw_spin_unlock_irqrestore(&pcie->irq_lock, flags);
 }
 
 static int mtk_pcie_turn_off_link(struct mtk_gen3_pcie *pcie)

-- 
2.98.0.rc2.307.g244b56dba8-goog


