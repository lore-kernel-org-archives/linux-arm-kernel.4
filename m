Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7E5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fstRUMgL;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bqTZXtRt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B3NN7Ea63IIh/HS1RBc/YWdowbRG+UZyEmsGGgkxUkc=; b=fstRUMgLzPaNmzd0yjP5SSfSTN
	NmMiaAEpJ1cWLf+Xy+e8IuaOBsCv6BIfT8bCc9vxjzlXRXePF57d2/PI8iVPBfLSGH1SKMCo9IZua
	L8y+qPhv8jtzm+YL/1vwtj4ukJckztZJoCJQRTk8PHnCNbbFuqy9+QiS2mxU5xRvEf90ZqJ2WD+4b
	z/F2U3P/xSFWMYTufQzsTjrB4tlfhkkBNuDhVc8EJCTEhbiyQ/BXEhkpbYc6qVDacrWR00WBJ79gV
	5AJwL4taVLsGHEBIl5SP6L8RxMdq5lgttbc3tCJBnhAJNW9rhQV+ELcTO4i0d3T5Gc5Rmey+7sbOQ
	rqQDwlCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4LR-00000001Rsf-2g9M;
	Fri, 11 Dec 2026 17:23:45 +0000
Received: from mail-pg1-x545.google.com ([2607:f8b0:4864:20::545])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4LK-00000001Rog-31zi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:23:39 +0000
Received: by mail-pg1-x545.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so1223437a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009817; x=1797614617; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3NN7Ea63IIh/HS1RBc/YWdowbRG+UZyEmsGGgkxUkc=;
        b=bqTZXtRtYQhTijFdvYHAnvwgldeycob/Uc6+imZsRD7knq0mVNr7YFXeZwZGP7DtqJ
         KrkZouyDRN/7CbhshZl1Rbj/Muls4nL38QJ8PBsdNhc5c82/BkdJbS6SsRiKLkO/liaZ
         db5MrRwlJj64+g0tneyVIOz8V21VqhJ7lbJVjOuMFOdIDSHzRSWqwDVr0oi0/+UPIIXo
         CUUgXxUHzfLsGmKx6N8AZ8bGtLFn1GWclvHPMhlofKQMpkRiX+FGAYMdpq9GwbVXENsv
         odiIEjTzC8qSo3eT1NxsWeYXh3tRbO5ClzhXJ0vKafIyBcEr6kL/g0xYmAicyKVZrEOg
         XvFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009817; x=1797614617;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B3NN7Ea63IIh/HS1RBc/YWdowbRG+UZyEmsGGgkxUkc=;
        b=D6qMwDn0tCvTL+X7Akdg+i35GZi17Q6E6EYlmj2RRujPpuYAvyhoFDCKxHNsjKdLNW
         t+PeJOiZRuJhKtfd1rdBca6LNCAcwryf2Xoh6cGk7ouQuO7FmP80KS18mZ8pIYcuEKEW
         2OtNh8Y6LCh1URujTb0nMvbU+eLu4hVd5w+qF2fSsh4khDRaJsp4an+Su3BiOj3a5RlW
         k+N+PRZ3+XzhImCiVS7uqTLEBIyhZaEDDOhXC+juVKBjb5l77XL6WEI293XNiKqvTJt4
         wxjkV/eMf65TOs3wAWLkeoajnTgto8PqfPYU49MLcR1TkzVVpc24atLlyDd93b8avs7K
         +Wwg==
X-Forwarded-Encrypted: i=1; AL+hErEXQRn+vaniHIYGy+F8PT+OfrdpXab7AY1BbAmdtkx14kKvjFagNUOyXgT/O8KH9nFgZUV4i4mw8D1gPFewSN9h@lists.infradead.org
X-Gm-Message-State: APuU4Z9yCMdZTiXmxbMjdjr91NLZKohisFiGEXfUnolokse/Ci3uFQN3
	AI4+qJCsdQc7+DNCNfOVZtX31gXSe86FzbttOTDdRZUvA7JCBOR51esBnMjJHgOWwqJKIm1DX8E
	fgsFi/KsWArqs89xFzorC+Q==
X-Received: from pglk23-n2.prod.google.com ([2002:a05:6a02:6b97:20b0:ce1:5160:b226])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3b8d:b0:3e9:2bce:4e93 with SMTP id adf61e73a8af0-41f32893471mr3561746637.38.1797009816842;
 Fri, 11 Dec 2026 09:23:36 -0800 (PST)
Date: Fri, 11 Dec 2026 17:23:31 +0000
In-Reply-To: <20261211172333.888319-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211172333.888319-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211172333.888319-2-ericchancf@google.com>
Subject: [PATCH v3 1/3] coresight: tmc: Add missing dev_pm_ops to AMBA driver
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
X-CRM114-CacheID: sfid-20261211_092338_760526_F5399314 
X-CRM114-Status: GOOD (  14.05  )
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

When atclk support was added to the TMC driver, atclk was enabled in
__tmc_probe() and managed in tmc_runtime_suspend()/tmc_runtime_resume().
While tmc_platform_driver hooks up tmc_dev_pm_ops, the AMBA tmc_driver
does not set .pm.

Although the AMBA bus already manages apb_pclk during runtime PM
transitions, atclk is not managed by the AMBA bus and is therefore left
enabled when TMC devices are probed via the AMBA bus.

Move tmc_driver below tmc_platform_driver and set .pm = &tmc_dev_pm_ops.

Fixes: 8a79026926b3 ("coresight: tmc: Support atclk")
Cc: stable@vger.kernel.org
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Eric Chan <ericchancf@google.com>
---
 .../hwtracing/coresight/coresight-tmc-core.c  | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 2e67e4a6d963..0279881d32e5 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -953,17 +953,6 @@ static const struct amba_id tmc_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, tmc_ids);
 
-static struct amba_driver tmc_driver = {
-	.drv = {
-		.name   = "coresight-tmc",
-		.suppress_bind_attrs = true,
-	},
-	.probe		= tmc_probe,
-	.shutdown	= tmc_shutdown,
-	.remove		= tmc_remove,
-	.id_table	= tmc_ids,
-};
-
 static int tmc_platform_probe(struct platform_device *pdev)
 {
 	struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -1044,6 +1033,18 @@ static struct platform_driver tmc_platform_driver = {
 	},
 };
 
+static struct amba_driver tmc_driver = {
+	.drv = {
+		.name   = "coresight-tmc",
+		.pm	= &tmc_dev_pm_ops,
+		.suppress_bind_attrs = true,
+	},
+	.probe		= tmc_probe,
+	.shutdown	= tmc_shutdown,
+	.remove		= tmc_remove,
+	.id_table	= tmc_ids,
+};
+
 static int __init tmc_init(void)
 {
 	return coresight_init_driver("tmc", &tmc_driver, &tmc_platform_driver);
-- 
2.56.1.987.g2ec0ab4260-goog


