Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F0B606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cwgi/W8k;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g8hraQbl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ujBPB5Um/2WB+b5QklyEkKlqBEq+0LsRFVJTX9xm2gU=; b=cwgi/W8kabJykrpTzzrWZ/F0gn
	d1EV6xnQWajMQjty2MgpVH0QomZCiY2cNCy7D5jY9whtR5tBzOdsBFrs6oBuEOdJr+ysIgdx42AUO
	PILpW1Xd7VFMvymlOyOCoBImSAVrlmjMtsAd8yqmF5fXlXdHivtPI2GUvsS7QwKtWelh4/B8M8Rku
	q8o7g8DWnkdijSuk+zlTfVVpgXVS4oITw64G0y8HykEmpsmpQu6spgOVAoIt7bCMNvg0i6+PNunAG
	yEZ0a21T7jQD2oZOufMbopM1F8FDziUxERrTgORMDqAe1IMXRpoht3nB0a0daKC6wvFHMiEgnCCl+
	/eJWE8Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4LR-00000001Rt7-3ebG;
	Fri, 11 Dec 2026 17:23:45 +0000
Received: from mail-pl1-x648.google.com ([2607:f8b0:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4LN-00000001RqR-1Pao
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:23:42 +0000
Received: by mail-pl1-x648.google.com with SMTP id d9443c01a7336-2f17b9759d2so17193695ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009820; x=1797614620; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ujBPB5Um/2WB+b5QklyEkKlqBEq+0LsRFVJTX9xm2gU=;
        b=g8hraQblbylj09cGrd61FQvy8kkyQA6iOM1HnptttrpqUfD8NBzXi/zaDfHCAHc6br
         4ewzocnL4kW6VDPP1bvsNGQVaFR70Pu1rnmwTKuXVgjFXbe+YQAVTOlF/endoHhnx1qO
         UPn+JaT0nxh2cUuj53TlIXfT0ARhvOIl2Y+k1m9IuBSs4/DTDSmUsBhovuwfF0vIUo/U
         /JDUwhYVBiDafxB42Smw13u7JkEOrB/jHARq2MCeQpjVM4vxGU6d+09wlO7YraPIJou5
         qu7aN/0NVjqSo7/LSDNprYKMy5RBtghqAi9Vm6zIUcLLHiNQgIfBl/6ow33UccxGa25s
         dfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009820; x=1797614620;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ujBPB5Um/2WB+b5QklyEkKlqBEq+0LsRFVJTX9xm2gU=;
        b=pphwWtUX5a+ZKErxa3ihBqmC7gp1Jaa516A7DSjihysQPUAHdx+/oJPrU/MjTSKmQb
         f8Lc9/PR602V8TIY+MHBMAgEE4DC+cFrKG6OztlTrntpCqeuq6qwV4/HYeiA19wE7iyZ
         azya4/aXT7Dt8zentZ3eFSS6DWk8X9WuVF1eAy7WHO0o90E1+eT789M1Rcj7PNhartAi
         tu+MYg2pAz998r1arcaHgfLpjH9k3dA7Aw5oChM0mtv9gisGF/igtGXXaCvCpY6Tz/mM
         gGWFVxXrGFJAs6r8msjURsY+3bCcXau0XJItewb7cNWVK2bPJDSAeynU3rpyCdPmHrZo
         cBuA==
X-Forwarded-Encrypted: i=1; AL+hErFOaR+tiIwmdUhZLpo5en7vqr+WC32TSyD3FbqMkG1VD80ECcfJ36K1JbhfgjhixHj6IwEeXF+AxIYCjkEZNP8K@lists.infradead.org
X-Gm-Message-State: AB4q+uG+xLfp33lcBs+QWTG/Ug4kDpN89Z/nXRnWqdUhZa3XgMZx+U1p
	YUcaMV5GlOQQsHgU44aDaZiU8inPmalXUaHTbmiQW54ViF2+5ahT+yoRIvHT3blQ8xeo9CiHPAg
	1hd+Gij1t2/33pWt1SB20Iw==
X-Received: from plpw23.prod.google.com ([2002:a17:902:9a97:b0:2f4:6168:20d6])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e54e:b0:2f2:93e:716e with SMTP id d9443c01a7336-2f47b59781bmr37590885ad.6.1797009819935;
 Fri, 11 Dec 2026 09:23:39 -0800 (PST)
Date: Fri, 11 Dec 2026 17:23:33 +0000
In-Reply-To: <20261211172333.888319-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211172333.888319-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211172333.888319-4-ericchancf@google.com>
Subject: [PATCH v3 3/3] coresight: etm4x: Add missing dev_pm_ops to AMBA driver
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092341_375536_472C3586 
X-CRM114-Status: GOOD (  13.62  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When atclk support was added to the ETM4x driver, atclk was enabled in
etm4_probe() and managed in etm4_runtime_suspend()/etm4_runtime_resume().
While etm4_platform_driver hooks up etm4_dev_pm_ops, the AMBA
etm4x_amba_driver does not set .pm.

Although the AMBA bus already manages apb_pclk during runtime PM
transitions, atclk is not managed by the AMBA bus and is therefore left
enabled when ETM4x devices are probed via the AMBA bus.

Move etm4x_amba_driver below etm4_platform_driver and set
.pm = &etm4_dev_pm_ops.

Fixes: 40c0cdc9cbbe ("coresight: etm4x: Support atclk")
Cc: stable@vger.kernel.org
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Eric Chan <ericchancf@google.com>
---
 .../coresight/coresight-etm4x-core.c          | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-etm4x-core.c b/drivers/hwtracing/coresight/coresight-etm4x-core.c
index 726b0ec9cc2d..41efe0b99072 100644
--- a/drivers/hwtracing/coresight/coresight-etm4x-core.c
+++ b/drivers/hwtracing/coresight/coresight-etm4x-core.c
@@ -2502,16 +2502,6 @@ static const struct amba_id etm4_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, etm4_ids);
 
-static struct amba_driver etm4x_amba_driver = {
-	.drv = {
-		.name   = "coresight-etm4x",
-		.suppress_bind_attrs = true,
-	},
-	.probe		= etm4_probe_amba,
-	.remove         = etm4_remove_amba,
-	.id_table	= etm4_ids,
-};
-
 #ifdef CONFIG_PM
 static int etm4_runtime_suspend(struct device *dev)
 {
@@ -2570,6 +2560,17 @@ static struct platform_driver etm4_platform_driver = {
 	},
 };
 
+static struct amba_driver etm4x_amba_driver = {
+	.drv = {
+		.name   = "coresight-etm4x",
+		.pm	= &etm4_dev_pm_ops,
+		.suppress_bind_attrs = true,
+	},
+	.probe		= etm4_probe_amba,
+	.remove         = etm4_remove_amba,
+	.id_table	= etm4_ids,
+};
+
 static int __init etm4x_init(void)
 {
 	int ret;
-- 
2.56.1.987.g2ec0ab4260-goog


