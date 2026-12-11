Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF63C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3R/j8e3Q;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZtGp6/pS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xbp49KonWWnq2lyCcMMeESY0U69maLXsqRn/b0xdcTQ=; b=3R/j8e3QCm4uMW6oFsiwGUPoGk
	LcRZZHKE0QgzIbO88ajM7snGkBY0zx0xs/AMzQgeVBinZxyz5Q+3ms580dMSJGCxgWgjTA5ccxJZZ
	2qPYiZAiFNWX0pQFE+fjYHhZIilwH7AzOcAQ+LvwaadvRg3QUe9qvNaHeAbF4Bolo9LXH/Qf5S++d
	qakOI0VYahbJko0cTkbJNj9kLg7KrKOM9LdeTLhvB9JWfa8QpLZJsgtppjTpCy7FqsM8GRhvl6gCA
	Ak0NZqFVcZF/dWbmwGO/OzfUDAb9vGKJa5qiAM0yXqv2UQeROrk61v4JdLRFf5joXj2jEOJaeVGeM
	1zr4Hriw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4LR-00000001Rsp-36cV;
	Fri, 11 Dec 2026 17:23:45 +0000
Received: from mail-pg1-x547.google.com ([2607:f8b0:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4LM-00000001RpG-0950
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:23:41 +0000
Received: by mail-pg1-x547.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so969449a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009818; x=1797614618; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xbp49KonWWnq2lyCcMMeESY0U69maLXsqRn/b0xdcTQ=;
        b=ZtGp6/pSOHzyeNDCR/HLzf3Mjm6G4gjc/GNrWjQ2uFiy4l5EtxPTtH7qOH2qH3nTE6
         /ze1vcskRQX+OKK76iSvpeMQq4WP0dKyyFYvskppWmmGJesaPSYuXIRS3weShqyl1Qec
         sZhHxjvMd7bF98m04QkVNNDfVfnS1DRzYXI36cBm/zhoQ8Yw6Cu4wpfNgoFnwphEvcKu
         a2+OG6rv9iUHrd1hU5C407TOuGFAVQqHO7mDEZda5ev41tdDaNUDP3/fWtowZiED0+Vg
         9wgImqaqxZF4eXEolNrLldZipObE72UwHO3aClhBRYoBPBligJ8JFPHyJuHDVaesWi1i
         zRLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009818; x=1797614618;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xbp49KonWWnq2lyCcMMeESY0U69maLXsqRn/b0xdcTQ=;
        b=2YE5vXT2zIDdODs5Rft61VWW6z3PY1YqOUlrPUU7gZV/hg6+PrTqWn4MgUH0BJqW1m
         WgGkOHSmLfV1HEgdym6YUwloO7KWM3MKm8OZsKuQnJuKcDY4ef8GrsP8GMzBK0vDG5kp
         9cWn8UCoKDYccyfW7F/4Hqw2Jk7cll2pHrM62BdTfc6zk2QsWMzMEP+RqaX2IzY9puvO
         fQn+qes5A6Amoc1ZHTCm3zrqU7hSiYnAlsi/yVqDWosUDodPruTFicjF+sszjiwMZftI
         UzJva4DlCjS6HTlIYV+sPzGuVVeplVw+aeX4muFfd6UKWqvdRr6I3s0cQ60Pav+G7zPK
         O/vQ==
X-Forwarded-Encrypted: i=1; AL+hErE8GaHaXaiBhonPBHX9TMjHyKu5CxWPTg0b1x3Ir1C+NUUC6EtXuHOOB2EMZNJ40AjLI6G3A4H7U7qvEdT4TsjG@lists.infradead.org
X-Gm-Message-State: APuU4Z/5bMMek+VmiEojtK8E67F5W3Om24xTdQz3CUAx5/csYzJLxJFI
	wE1b2na08Wcp7x+oJX1eh2rHTq6UiAxm1Taa53a0cFMf2g8WmneO/fJUG4VZkLICNg8M0m41Gci
	Q7JSECzNOgEF0P2Y4vK1Yng==
X-Received: from pgcle5-n1.prod.google.com ([2002:a05:6a02:8b85:10b0:cd6:23e7:ad7a])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3282:b0:3eb:b31f:3558 with SMTP id adf61e73a8af0-41f316764b9mr3414147637.32.1797009818397;
 Fri, 11 Dec 2026 09:23:38 -0800 (PST)
Date: Fri, 11 Dec 2026 17:23:32 +0000
In-Reply-To: <20261211172333.888319-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211172333.888319-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211172333.888319-3-ericchancf@google.com>
Subject: [PATCH v3 2/3] coresight: catu: Add missing dev_pm_ops to AMBA driver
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
X-CRM114-CacheID: sfid-20261211_092340_075863_AFEA3A13 
X-CRM114-Status: GOOD (  14.36  )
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

When atclk support was added to the CATU driver, atclk was enabled in
__catu_probe() and managed in catu_runtime_suspend()/catu_runtime_resume().
While catu_platform_driver hooks up catu_dev_pm_ops, the AMBA catu_driver
does not set .pm.

Although the AMBA bus already manages apb_pclk during runtime PM
transitions, atclk is not managed by the AMBA bus and is therefore left
enabled when CATU devices are probed via the AMBA bus.

Move catu_driver below catu_platform_driver and set .pm = &catu_dev_pm_ops.

Fixes: 5483624effea ("coresight: catu: Support atclk")
Cc: stable@vger.kernel.org
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Eric Chan <ericchancf@google.com>
---
 drivers/hwtracing/coresight/coresight-catu.c | 21 ++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-catu.c b/drivers/hwtracing/coresight/coresight-catu.c
index d1f9c89dfeee..f420000f3280 100644
--- a/drivers/hwtracing/coresight/coresight-catu.c
+++ b/drivers/hwtracing/coresight/coresight-catu.c
@@ -612,16 +612,6 @@ static const struct amba_id catu_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, catu_ids);
 
-static struct amba_driver catu_driver = {
-	.drv = {
-		.name			= "coresight-catu",
-		.suppress_bind_attrs	= true,
-	},
-	.probe				= catu_probe,
-	.remove				= catu_remove,
-	.id_table			= catu_ids,
-};
-
 static int catu_platform_probe(struct platform_device *pdev)
 {
 	struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -702,6 +692,17 @@ static struct platform_driver catu_platform_driver = {
 	},
 };
 
+static struct amba_driver catu_driver = {
+	.drv = {
+		.name			= "coresight-catu",
+		.pm			= &catu_dev_pm_ops,
+		.suppress_bind_attrs	= true,
+	},
+	.probe				= catu_probe,
+	.remove				= catu_remove,
+	.id_table			= catu_ids,
+};
+
 static int __init catu_init(void)
 {
 	int ret;
-- 
2.56.1.987.g2ec0ab4260-goog


