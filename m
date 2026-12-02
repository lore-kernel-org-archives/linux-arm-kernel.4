Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889D6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AdZIvY86;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=actl5Pjb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epLZk2gz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=; b=AdZIvY86bpTElH
	RB0iEopDHj5qGjpJsr+UE4NPSZGncwamwnsLpeShfA6BsSAY1MqU0CMoK6P1J3Zcg88Bk8se37Cv7
	L+swIz3hTGNXgGKTpH7hH/bJiUPs3a1fPwZN6I+fCGfZNl5JVbNhDDLoxc99VSeIUeKKQrolEMTkg
	Xsx/99F3DRX/weNKFbzN1IyzYgyX5qwq0SHhFQeJY1YQmzBHVYBZD1XWYdV2gEYElB/Trt78Cx8Gi
	c5XW3s090s4BqrWNizokooSliQf3uledLLX/tXeumcLJ3M2rZ34AWBCRUoE/xjKGqU4FQ5ScP409T
	a9SsoYuV1xQxBJJ93phA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFS-0000000B0l0-1xzj;
	Wed, 02 Dec 2026 10:07:38 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFR-0000000B0hn-18NK
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:07:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=; b=actl5Pjb/8i3G0GFOoq02oDFAF
	BYnDJpL0oWMc+LBF8pKZG5W9eOwfYN9VDnRqcqHzE811tM215ImtE/nLtpUcKHWFDD5WRI0SfSuBj
	jtKPgDgNYPNjvuWpI/sRyNY4ZzV9dtlmkdFsXhc08HqEEIBAEC2CQJv7++b/InMh8SY0fNmSYeUyu
	/9o+QELg19Z2X77Zq8wsAnMObTyFYvtTfqOikYo+tvla6utlCKR3uLGnhY7pvrme1w41SMmsCkXjF
	cM9m4d3O9Uh8CB5r1d7Kow6DU8hmSbkW1X/NHpEm4CV2G0tADeP5CNMsPLAXIfmWVR6UIYQ0LfQ/j
	v74uNMUA==;
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFM-0000000C884-3pPZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:34 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-492f0a1b685so9257931f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206050; x=1796810850; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=;
        b=epLZk2gz0HxYJBT+2rsT1MoWtT9s983ZT3PVvspQP4GxVCw+6yNWjlWmXRLVjLrLwA
         u4LMlAa1xxcShgCY9S3egoqbiZXNhv+G1Y8cxU9pjFpvjlvLNrYsZimEQYw/h35R9K46
         F4UYwOhvcGNMB+RUgr+o+k91ZVc54BhGAQm/UntsfHqj8y76vKvHUzWv5S/fdgDEWCyE
         iXV3WU9XS4sOZd5lLXtFrrMW5l4lp9eDOKWDLvQP3nDetpimpXobLnwjMhXrfsGtZ8KZ
         YMdBsnWqGoQPiFklANDO9IFi9U7GIN2Oc3j/JUU84TwWYIQd3lLwQ9HWcLKfpAapkUaj
         H8kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206050; x=1796810850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqT27+GBtpfCf7ztgs/y8u3mQaQEef1xuXCdlweX9P8=;
        b=jJyOkYjhizDXWt1XyGk0WUFeFBgEk2TdqH6SuoF+VB14RlxI19i8Z+1ERRyPpj85tc
         REX035hDXgI83vD8esKuamTUIeIsHrS7VGqxn5LYaXva9Avg/2L4lH+dnCgFvQ2F9QP5
         eqxE3bab763vzh39otxa8GNTIh4G5XIH3A0KSvKYR0ZDMIAxT0Wxo3XKqSkjWdu7bN6u
         R+/sa4K5lc+b6qDx3za5j+dZRMSg84J8X4rOsOnk9IIO0x5Y0dAk04bRg8FkUu8XtAhW
         ZqPD4UbfTFft0gMBeOsHJxELnKfD1eCG9OoGi/3xVfbsITbE2kjAa+c4m5U8++FvmN98
         lteQ==
X-Forwarded-Encrypted: i=1; AL+hErEdpTNGUhuanu8Jq2pp1l4YbbjbBFl+fFmsqKQu8ISXH4giyuKFE2V+n+3mrj/KHitQJKV31vFdq16ukjBxpGjE@lists.infradead.org
X-Gm-Message-State: APuU4Z9aRqi9WD8BCLPgF/v9ZoPRv5yRQ77KxejLPI1tXpcr/4euWSML
	12D9gruyLNmvw0oPZVX7+vTZb+u9364Q/PqAe78MiWdBl7oRUzGhvCYo
X-Gm-Gg: AZFdTZfXcyX/WE/fqx36zz3ItFKi4TPNweBzusBASw85aV3O1EFRV1Fs9HNbth2jwF2
	48HAb5UN+0Lm2bfgSZ0HubSvRZx92vfH8B5RnUbe9pnAqcwTxym0kZQRCVsVQSYT/knnrk94wcP
	t+580fCiUoDlGPe9hJl7G1lU8kx61eO6NNWxwDVBBi+A6DmJMzMti1ToVb3XpfsuZcpXXpIKVh4
	dOTF3tP12Ge1ynxeKDK3dpXCrmhhcwzC/BmH7yhDJf6nuCSR6L7I00HYNm937T+YLqQRdxwHojh
	LjpDoEEb66YIOugFbjGaYTCyjLLkak9wjy02m1pZSkr+gpP1kNeCsO/0Qe3sLbLZIOYXjvmr7CT
	ZUSWh10sYH0QSOgrQ9w3/DgiAcy7HWPZhcm8OS12ODRH+94O+K6pXeOWmSsnBYhU0/5bOLFcQKj
	fKrp3L7xLJuycQu2sfd/6sOKV67pbTW9i9j5W5KejaEF82VENVlUSsa5PcTcJVl/iZyZqwnbHDF
	Ujnrm5tXvgMjpToqCU5i/otjtOO4MSZu1Yg8zsAV8Y4kwm3qGXwNzRssxnAvHHAAEoQfM8MR9Li
	PMnX0sHzaoduo8q06gJH4McqqJ7Jbo3f7AMoyFcx+OXzBg==
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id ffacd0b85a97d-4abaac57bb5mr72729992f8f.6.1796206049837;
        Wed, 02 Dec 2026 02:07:29 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:29 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 04/35] crypto: amlogic - Add platform data
Date: Wed,  2 Dec 2026 11:06:43 +0100
Message-ID: <20261202100714.115460-5-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100733_167160_3EE2D8A9 
X-CRM114-Status: GOOD (  21.63  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

To support other Amlogic SoC's we have to
use platform data: descriptors and status registers
offsets are individual for each SoC series.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c |  2 +-
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 22 +++++++++++++++++----
 drivers/crypto/amlogic/amlogic-gxl.h        | 11 +++++++++++
 3 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index bcaed2f413d3..c458548f29b2 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -234,7 +234,7 @@ static int meson_cipher(struct skcipher_request *areq)
 
 	reinit_completion(&mc->chanlist[flow].complete);
 	mc->chanlist[flow].status = 0;
-	writel(mc->chanlist[flow].t_phy | 2, mc->base + (flow << 2));
+	writel(mc->chanlist[flow].t_phy | 2, mc->base + ((mc->pdata->descs_reg + flow) << 2));
 	wait_for_completion_interruptible_timeout(&mc->chanlist[flow].complete,
 						  msecs_to_jiffies(500));
 	if (mc->chanlist[flow].status == 0) {
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index b6933be39a37..24ef7d5a5607 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -18,6 +18,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_device.h>
 #include <linux/platform_device.h>
 
 #include "amlogic-gxl.h"
@@ -30,9 +31,10 @@ static irqreturn_t meson_irq_handler(int irq, void *data)
 
 	for (flow = 0; flow < mc->flow_cnt; flow++) {
 		if (mc->chanlist[flow].irq == irq) {
-			p = readl(mc->base + ((0x04 + flow) << 2));
+			p = readl(mc->base + ((mc->pdata->status_reg + flow) << 2));
 			if (p) {
-				writel_relaxed(0xF, mc->base + ((0x4 + flow) << 2));
+				writel_relaxed(0xF, mc->base +
+					      ((mc->pdata->status_reg + flow) << 2));
 				mc->chanlist[flow].status = 1;
 				complete(&mc->chanlist[flow].complete);
 				return IRQ_HANDLED;
@@ -254,6 +256,10 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (!mc)
 		return -ENOMEM;
 
+	mc->pdata = of_device_get_match_data(&pdev->dev);
+	if (!mc->pdata)
+		return -EINVAL;
+
 	mc->dev = &pdev->dev;
 	platform_set_drvdata(pdev, mc);
 
@@ -307,9 +313,17 @@ static void meson_crypto_remove(struct platform_device *pdev)
 	meson_free_chanlist(mc, mc->flow_cnt - 1);
 }
 
+static const struct meson_pdata meson_gxl_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x4,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
-	{ .compatible = "amlogic,gxl-crypto", },
-	{}
+	{
+		.compatible = "amlogic,gxl-crypto",
+		.data = &meson_gxl_pdata,
+	},
+	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 9f1ef87333ae..e0bc5c39bf2c 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -78,6 +78,16 @@ struct meson_flow {
 #endif
 };
 
+/*
+ * struct meson_pdata - SoC series dependent data.
+ * @reg_descs:	offset to descriptors register
+ * @reg_status:	offset to status register
+ */
+struct meson_pdata {
+	u32 descs_reg;
+	u32 status_reg;
+};
+
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
@@ -93,6 +103,7 @@ struct meson_dev {
 	void __iomem *base;
 	struct clk *busclk;
 	struct device *dev;
+	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
 	atomic_t flow;
 	int flow_cnt;
-- 
2.47.3


