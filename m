Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5401B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 17:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TnemJqtR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUhN4K6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=; b=TnemJqtRa2xCpT
	L7TtKosCEWGszu4+fOi/zR/4NSxwc64IYEaEGFcHAFFLSKaUqKXVSwnt0Ur2KeshEcuwohYMI6AmC
	mOSMSrw1aqbl8x8XFLNE1RpKit0FTDlsO0bJH6G5VkMr9TkISYFuoA5gufAIPCWNZqF6sY//Tbqgp
	x1OqLTOjxGN8/PlgrXELqs9bFEkOXTHBObBRYZRU9wzIturMrA3cBFdPDmIe/wlwZN3l0ZbEZOYsL
	Z8sIvpg2558mPvNEL22OUVZrof9AjK4FjmYD3Irk5qJGMO5ALjfwPDlFjyWxMwmCm2fnAl8iaRist
	SylaGYyEfJvXB/K/QWEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmm6-0000000FZVL-1AlZ;
	Thu, 24 Dec 2026 17:38:46 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmly-0000000FZRN-1Z8M
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 17:38:40 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38af265f23cso6030339eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 09:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133917; x=1798738717; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=WUhN4K6d0Df7skehL6BfClvW0zWBs6E+v5DobkLon+izT6F57CLWHe+hqwiHHTMosa
         u0PkUQg3Tek63pBxDwn7OFe9aKid0D+7bu7tIAf09d7IIn2gjzFqG5DdzrJTCn9SnLt5
         PPTSmhxELaifG16X9v/ip6CeIejhsqCex45xxWGDjoUC3LsKEcDBtUMnYsKxxEHKPUn6
         g9CKx2dOGXZ514dFppo9gLKUY2C7NtvkIx/xpGdjJtjvEeInAZFQ0AK3wTaZUgGuegkS
         NOX1oIioXYvjJPPn71H8kuvWQO+7QCwFpPQVrNRahALmxHaPa0lQAnLuUJZ1YUkg4J5H
         9wJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133917; x=1798738717;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edr3OErzV/YEC1K22n1nG+pD1QRnf/V6Db4sPjZ+0lI=;
        b=GtXvWySFvWIMYi7XEBudw0rXl5c/fGLcUdQNAVGg2AS3cchTSkQv1ymhrICJJF7SOo
         aPyGhVBr8C1HkcKsBUDPmWNX4mKGU5lpklZD3ROEwg7L5H1DO2uuOpl/jpv1IJO3xyJv
         T3jQwZmfA9+DzMkmpcfAdOq35zy3k18PB4iKV+Qxf6mvZmGbsze9NfhCjrQsGodCK3VN
         Y60mrgvemLQ0k3ZHR/2oEIoTmoAP8dN51Gxd4ay39DfEQ/F7hx0LZ8VFUC6jrX/FyfM6
         dgfvIqB0ByV3a0ZkRjc9P+ygwEbHYnf+Ii/2HfMxdWspbuHdnDhftRMc/N7pE23rrxYR
         W8Cw==
X-Forwarded-Encrypted: i=1; AL+hErHXYOQQ1/R/3LLje86lcI2epH11VUA5wSgZHy9jOv+pGNe1Dc/kixAraOxKbShg/ja92ip+NXlEFRVPPoqZ2IVi@lists.infradead.org
X-Gm-Message-State: AB4q+uHKu/PbaUvkNnbyIphmiXp5RdYMYGvS7br6wpivDbrpoy8jI3XK
	ejGgOqvheL5OykKwx9rrF7MLesYmnRZadBdEhw+cqoL0N96NCss/EcWt
X-Gm-Gg: AZFdTZfQKaku0MgmQr0bgxVxkZF2LOZ4BkTCTnkk6t2nTobA3crV3X25PVCZ+havYNm
	yvGD2E+Ps+GD6DntOEUvVM3z9MMVfymswNWxm/iCzHuTyz2vOP+JMdeOCUaZJYwMvRRkRcnOZgz
	fMjd+r3HNl+Oj3kFF6iM66EfUT1hSYeGQ3S46jxe5EPMCoWMPAxCYVz0IlCi0XhTNqKnhNqOW3r
	Q1V5P88rcOtAOYg/v+KKnNhqOVraeq+7fwqdPbI8BbOmuH5Defi8ItGjZXQkyGfvNVmv1bsO0I/
	wkYzu5vV6zx5A+zl/YVU03Sc9reRGNy8bKUIFGidbzIH1vbCjI1oB3g3D3JedErJLoRBWfUsk45
	bE5sejaJeXooFdWQQS3ONS9TgH672GsnJsKTktarFlP9CaDyK/74/cgI9vJ7dynaOogum1ZFGRn
	l2+MaeBmOt2uzG8mw8NnGUbbiWq3yPu/l2/n+XFyUR6FoiCZc17OMkCGPK41izbcYcqrzpAw5pG
	LfBcBaT3XrRn0MlVElHqrD8RGDioScdKX9+wyyUXl+IsjV0PiWrZQK/k/b0lOIt+jacmk/VUN15
	nyea6+dNQKGP116MHS0DYnUUG8NgVnOV/zJ1n1XuSvO0ZcQJ6mb8IsZ2sfbc
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr8578052c88.19.1798133917366;
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:37 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:59 -0300
Subject: [PATCH 4/4] arm64: dts: qcom: sdm630: Add the MMSS SMMU's
 interconnect path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-4-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=978;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=PZ9oOWrMfpUH3pd2tHmqB081QmNluUJy4DU5MLio1eU=;
 b=QVnypLfxzMokcWuFU1AP2cO0GtEuXb430aNp8RJJ91DUPePfG9VaBRDWj6OvNg47xvGQoXdc4
 jGK+YoqvqqRCNBM/tgwonuS5IZvTvQauRtUNIh33r76XMAFWQlkK8gz
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_093838_437517_CCDBD1D4 
X-CRM114-Status: UNSURE (   9.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MMSS SMMU sits behind the multimedia NoC and needs its bus clock:
the vendor kernel lists MMSSNOC_AXI_CLK among that SMMU's clocks. With
no vote on that NoC a Motorola Moto X4 hangs in system resume when the
SMMU's clocks are enabled again.

Add the path from the CPU to the SMMU's registers.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..1f628bf5151b 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2289,6 +2289,10 @@ mmss_smmu: iommu@cd00000 {
 				 <&mmcc BIMC_SMMU_AXI_CLK>;
 			clock-names = "iface-mm", "iface-smmu",
 				      "bus-smmu";
+
+			interconnects = <&gnoc MASTER_APSS_PROC
+					 &mnoc SLAVE_SMMU_CFG>;
+
 			#global-interrupts = <2>;
 			#iommu-cells = <1>;
 

-- 
2.56.1


