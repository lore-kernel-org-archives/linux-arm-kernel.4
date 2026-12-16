Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E17606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T627QTTv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImO9td4+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=; b=T627QTTvaHY1wS
	kkSyqzLEueM2wuQnSNWA3fNGtSWPo+pvT58bJSbn9+RceFyWwsvBx/PQCyVcTnn9GP4PpG5LBVxW1
	xVz4t6c0R9ETw/bb9v3Q0t3d97BXsF0GyBXYZk1JUraVN1fRdcUlF8wCnq0vNJoyDhrr8U9RyNUfs
	2k/uOQ6/kMTQdeAPtNW/U8itwxbTrwslzbi7GfabchQIn2pbEyj4/uqjt4k8dLECO5Stw5de3jD/A
	KenvpPk4bqi2v2u1cVdQY0wcdLBtuHsPe8HJyLWbuOa1hbUrfJjDwGZoxeYuSFNO9gvB9fnjOdXRB
	5SfmlT9YsMcCH11nXblw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdie2-0000000CjPb-3NY9;
	Wed, 16 Dec 2026 06:37:46 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdido-0000000CjEz-1R95
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:37:33 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so11367915e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 22:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403050; x=1798007850; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=ImO9td4+rAkqhOYUDxZmf+q2uUv77kHQV+Jz1cf+mhOetvgJ5WpiABcidrRViD7oxA
         wvJeWc2JlRUeGT/MFXon7tIvA/PKvv9q3eCzI8TTVYSvKWJwtNNw6ZIv6lZb14MQMKiY
         qbLmv7RZudPSVZ64F74brqdHEL1L62brhZHUo67tk4wWhSb3ZR0k+OhZKnMABJwO+fKy
         QQg2flBsxGoFRQ2SuU0DdLqpPbz+qU+N+Ad93ABy96RbdDY6eyH4o6DviLaVy51XKdYi
         Sdv15SzEish2TbB/43dr96T8vxCYFpgmiBcJrhhv47dB9zQ2CsJBjjvmYbNa/qwP/BxZ
         9nGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403050; x=1798007850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aR9/bcMbVRNc6RFgbLw4QwL8J+Y+zFl3Le2n42tiIvg=;
        b=KReYPgowciPX2DQCJllQZYyKX0Nf7xQSRYkGhy/h3hO4CUUPLoNP8awfEqgUdstXz6
         VY3OG4ZAT+wd/B7A/cGXyUuIKFUEbBQhN4gTRAGGBfzzThQsTEtzqT8pI/3euj3Jy9Ds
         IbkRKGHFtckpry0+ZQzfRt4sgxKp9mJz3YQ9BmjS5l1nF9iOgkjdm+4nAu8A0+pENn4R
         EzQ/MFTi9jYzhJ/J6DEMjP1E1yEkuv7jVuxmhINDUX40ZwoeZ2ukxLNaIq38itWlB2Sp
         FBPO/CeCdV/BxE/lrljWuNnLrNy1P0eajx1zy8m5eo+IkJTOe7W720zDbsPDaqwUMVIV
         dorQ==
X-Forwarded-Encrypted: i=1; AL+hErEAvaxifHOO9uQI98CNW8dXjRXxmOsNDzPN0rEppTpeapCH5rw13LfnDP4JG27TcLWWT1pMV8aUn85h3OOiVAPs@lists.infradead.org
X-Gm-Message-State: AB4q+uErjiFN0ikJxkIwvuWAG1S6tOM5BcHTr+qIZXs1iTTQxLoaPHGH
	NB/sJGb/9yABdvHC5k+WFRIersj7NX0oawj4WMTYOGUiDCM2TBOWFdhQ
X-Gm-Gg: AZFdTZe3ea0wrVEoqieB0FVnVNURs8+s0zFK7AmoZC0qHvUHE9S+hcCBMe4aHTOofiy
	B9PZY35W89QBPBMdTPPSEKzfZUsSPiLEMIGtdvpNSoq3BHvSCo+WswXpe3j6cJ0CS2Wzib0S64N
	fccgmaT8zvnyCmwMfLlNJB2XmHxrc2UJKybBntSxYRqpraHENpIjGXKrOzl91rcPqB92ufad4ai
	cq8AgCQIj60h0PScZN3nMu8DZsBfkyUhYrluq2fFkrQgK4X0qQBWczhoX4yO5t9KSr3XqbVNARH
	LuyA9N5U5V7KpsDPPfAYwXj17Uz4kyByl0fV0nUqihZgZXHyRmFfmQemV4lTn3VmaW1UTwcaUXf
	+jqNh5UM0T015KS9M4BFf/Fa8MNPuRJLElNzTh2Tu7IZDWuMU/9ADjg4X1SadzLDlCsCXHu2kng
	EqEvMCSKHE2b6Fl7e5v1QNkQyKMCgqOgymwoIhaUW1aCVtAbljT9oaNtIPHX6hd62RUElkxqlGT
	Yber2DVgQhIeYfpMh8V9AFA4hxBixNs9toWT1qvkqciff6ibQ5dtz8C1KzZoRknpie4iTnjujZi
	IaklTtObcE+XMgI07+PIfDFvDkFEn//x4sCMxc5XpW1ztFvpGKSCBeqlel9GutCJRuzwvtbtfJd
	mj3p+m7ZBIBs+SdPs0hMzi+yiuvOqbzN5HQQyjwUlLX52hsuwRfySltOUxmhgABavDCfjIApu6T
	vqvg==
X-Received: by 2002:a05:600c:1390:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bd936b9888mr21907985e9.28.1797403050438;
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm135870945e9.8.2026.12.15.22.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:37:30 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq scaling
Date: Wed, 16 Dec 2026 07:37:12 +0100
Message-ID: <20261216063717.1771359-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216063717.1771359-1-ansuelsmth@gmail.com>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223732_400221_3B3508E5 
X-CRM114-Status: GOOD (  19.02  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
 include/linux/soc/airoha/airoha_offload.h |  3 ++
 2 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 4d3195eb00f7..107b2ed61273 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -12,6 +12,8 @@
 #include <linux/of_platform.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/regmap.h>
+#include <linux/pm_opp.h>
+#include <linux/clk.h>
 
 #include "airoha_eth.h"
 
@@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
 }
 EXPORT_SYMBOL_GPL(airoha_npu_put);
 
+static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	*freq = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
+				     u32 flags)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	return clk_set_rate(npu->clk, *freq);
+}
+
+static int airoha_npu_devfreq_get_dev_status(struct device *dev,
+					     struct devfreq_dev_status *stat)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+
+	stat->busy_time = 0;
+	stat->total_time = 0;
+	stat->current_frequency = clk_get_rate(npu->clk);
+
+	return 0;
+}
+
+static struct devfreq_dev_profile airoha_npu_devfreq_profile = {
+	.target = airoha_npu_devfreq_target,
+	.get_dev_status = airoha_npu_devfreq_get_dev_status,
+	.get_cur_freq = airoha_npu_devfreq_get_cur_freq
+};
+
+static int airoha_npu_devfreq_probe(struct device *dev)
+{
+	struct airoha_npu *npu = dev_get_drvdata(dev);
+	struct devfreq *devfreq;
+	int ret;
+
+	npu->clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(npu->clk))
+		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
+
+	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
+	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
+					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
+
+	return PTR_ERR_OR_ZERO(devfreq);
+}
+
 static const struct airoha_npu_soc_data en7581_npu_soc_data = {
 	.fw_rv32 = {
 		.name = NPU_EN7581_FIRMWARE_RV32,
@@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, npu);
 
-	return 0;
+	return airoha_npu_devfreq_probe(dev);
 }
 
 static struct platform_driver airoha_npu_driver = {
diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
index 7589fccfeef6..ac776dc31487 100644
--- a/include/linux/soc/airoha/airoha_offload.h
+++ b/include/linux/soc/airoha/airoha_offload.h
@@ -6,6 +6,7 @@
 #ifndef AIROHA_OFFLOAD_H
 #define AIROHA_OFFLOAD_H
 
+#include <linux/devfreq.h>
 #include <linux/skbuff.h>
 #include <linux/spinlock.h>
 #include <linux/workqueue.h>
@@ -167,6 +168,8 @@ struct airoha_npu {
 #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NPU))
 	struct device *dev;
 	struct regmap *regmap;
+	struct clk *clk;
+	struct devfreq_passive_data gov_data;
 
 	struct airoha_npu_core {
 		struct airoha_npu *npu;
-- 
2.55.0


