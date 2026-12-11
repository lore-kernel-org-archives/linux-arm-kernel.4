Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6284606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NNS2SRHq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R68z3OT5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lxJNVUjPZi6lEqMkPQ/mHQVCoiTa+zCrAaG+3/RT1R0=; b=NNS2SRHqhJyHy30hfzdm6cA4cG
	QFBj9+IZJVZJ79YufgWtrvv3PtSVR8ikSuzdKMUzj16qpIGByh3Z85OztaLHVClP9+ikCzzde59uY
	Ufo6nDC3SRJTWNUskTPCie8+GK4UKCRbuRaRMXYwL0IH5ZMTxve0i6Bb1RUzF5hIYyyr7JuA0SSpr
	0kHRpXgdRjBhoGKp7GrYUmX8DU8Ehb6DRiP+trAbvuRGBvZ0Y99xivTB7xyqb9OF5ZIMTBXxEB/E8
	zNTZnCrOavq8tfcBQejUwKCTJuLhOb3SzgEdoItPDaD9DVywZbD32Jl5G3NWgR8nrWO2Nwfir/IJ9
	SrGjL/9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc74U-00000001tZA-19DK;
	Fri, 11 Dec 2026 20:18:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc746-00000001tGu-3cXh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:18:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CC2745CC0;
	Fri, 11 Dec 2026 20:18:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020282;
	b=N6t28zVy/B2IUrN/lv8Lb4OJ2IIBe4/bJ+OKLV3fpiRvJJqiEXZW8Adn0fHOa5fwtyhI
	 3oxSurFlzLFZv/eojZuAkaJ7rEh5DT4DGVSCnuZ5yYXrs+LT2pHW0tYKVg/oDSYPYxY3l
	 ArjG0XNtLlO/WUcz4U9c1SV+SNSzcdeuaFb5fP4H7bWmyqlYXUushK8jk7PLtjt94L4oO
	 z572c9r/LMBVEngqjJywoAZS75qGlQkTz4pX3ZROtuyMRL9gZoPI/x4d4YCb/enPuZJyF
	 dq806WJQxgfPgACnHc0fuUVvedYQC8ame4LTaboAQ3vKBonj+EQDwGWNY4cVsBB9hAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020282;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lxJNVUjPZi6lEqMkPQ/mHQVCoiTa+zCrAaG+3/RT1R0=;
	b=meUUXQslQF/LzveND1PA/AgGgLPfPN0Ak+wdl3a+S8Ui0AyelGbrB576AtAWU9J8zMvQ
	 5s7ljc00wlFjfQrqdApdXKGDsRtIuboT1ze/2zKfZ9P6/NzRpVqVdADgsJx8WmfRS9Q4V
	 V5bU7m9Oho5Ed1ivRAWsSbWDwGu6HVR/0z2ZH+1giSo+C6quzDf5l832ECTAx5RfBN7jp
	 hG+vw/UniKehmse4Khz59l8A4ZQvIjxLnxU/JeeWGQZtichh93o2Y6kXEo0fHAXt2HFtt
	 9M3/saDRaFSJj07E3fabR/vOovbVUoIC/fG6mIfkbNLBTQT+SP0Gmahn/kVNU7RrBGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE2F91F01808;
	Fri, 11 Dec 2026 20:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020282;
	bh=lxJNVUjPZi6lEqMkPQ/mHQVCoiTa+zCrAaG+3/RT1R0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R68z3OT5s9j5AENneKOqjrV8F/L5tuq4jthomHDliw3+rpMViFxYK00WauB9jeKfV
	 +bjtyNTn6Nhq6FO353sNZXd8qt3vSqw+Hv59NSR7gDrrGhFeHbp/W8qdgaGAnyNDXP
	 7kAjk/6V0uwpMuwHx40/jrPwaSK3I8QFN1Gas48cqp5LomZdyNDumR4uEduB6n8mZ0
	 /EHe8OCmaKi2Jc0mQ+TNY4JlempDjunofqIOOQfpD9BGJOVZ/HkyTYYGlDjnmkAzuj
	 0gh4If8DlvE5bNupJAVt/Jz2wSK38EEb5XwhW2jAir5UJFaPDE2weimHB9i5rbQ7Nm
	 UuGcRIHzBhoUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 039BE52A1C;
	Fri, 11 Dec 2026 20:17:49 +0000 (UTC)
From: Sai Sree Kartheek Adivi via B4 Relay <devnull+s-adivi.ti.com@kernel.org>
Date: Sat, 12 Dec 2026 01:47:45 +0530
Subject: [PATCH v14 12/20] dmaengine: ti: k3-udma: pin owning module while
 glue clients hold a udma_dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dma-upstream-v13-v14-12-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
In-Reply-To: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sebin Francis <sebin.francis@ti.com>, 
 Sai Sree Kartheek Adivi <s-adivi@ti.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020263; l=4014;
 i=s-adivi@ti.com; s=20261124; h=from:subject:message-id;
 bh=D/3IHRp+pCqI16OrJFlIjnW2rfDRBhxJ7oYhxdJSfRs=;
 b=VFFd7/ZjwZpmKMSGNBkKDuO9tHqURrSI7bIn6BtNYUe2S7RYjCI6D9MOk32O1czgASKHmL836
 35LrZEkQ9qlDQPe/txp4RqpMRM6qemPv/RU+Dj/g/Qa5EcnMFUkab6+
X-Developer-Key: i=s-adivi@ti.com; a=ed25519;
 pk=EtOwVxmXDuYMgw3DqFtPDBpf8ZvbO89w1fJm4w5yPI8=
X-Endpoint-Received: by B4 Relay for s-adivi@ti.com/20261124 with
 auth_id=1627
X-Original-From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: s-adivi@ti.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sai Sree Kartheek Adivi <s-adivi@ti.com>

k3_udma_glue clients obtain a struct udma_dev pointer via
of_xudma_dev_get() and keep using it afterwards (e.g. through function
pointers like ud->psil_pair) well beyond the call that returned it.
This bypasses the dmaengine core's own try_module_get() protection,
leaving no guard against the k3-udma driver module being unloaded
while a glue client still holds a live reference.

Set ud->ddev.owner so the module can be identified, take a reference
on it in of_xudma_dev_get() with try_module_get(), and add
xudma_dev_put() to release it. Update k3_udma_glue_release_tx_chn()
and k3_udma_glue_release_rx_chn() to call xudma_dev_put() when
releasing their channels.

Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
---
 drivers/dma/ti/k3-udma-glue.c    |  5 +++++
 drivers/dma/ti/k3-udma-private.c | 21 ++++++++++++++++++++-
 drivers/dma/ti/k3-udma.c         |  1 +
 drivers/dma/ti/k3-udma.h         |  1 +
 4 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/ti/k3-udma-glue.c b/drivers/dma/ti/k3-udma-glue.c
index f10f61a40f914..34b282d9a727a 100644
--- a/drivers/dma/ti/k3-udma-glue.c
+++ b/drivers/dma/ti/k3-udma-glue.c
@@ -466,6 +466,9 @@ void k3_udma_glue_release_tx_chn(struct k3_udma_glue_tx_channel *tx_chn)
 		device_unregister(&tx_chn->common.chan_dev);
 		tx_chn->common.chan_dev.parent = NULL;
 	}
+
+	if (!IS_ERR_OR_NULL(tx_chn->common.udmax))
+		xudma_dev_put(tx_chn->common.udmax);
 }
 EXPORT_SYMBOL_GPL(k3_udma_glue_release_tx_chn);
 
@@ -1258,6 +1261,8 @@ void k3_udma_glue_release_rx_chn(struct k3_udma_glue_rx_channel *rx_chn)
 		device_unregister(&rx_chn->common.chan_dev);
 		rx_chn->common.chan_dev.parent = NULL;
 	}
+
+	xudma_dev_put(rx_chn->common.udmax);
 }
 EXPORT_SYMBOL_GPL(k3_udma_glue_release_rx_chn);
 
diff --git a/drivers/dma/ti/k3-udma-private.c b/drivers/dma/ti/k3-udma-private.c
index 44c097fff5ee6..2f40dc1b01a73 100644
--- a/drivers/dma/ti/k3-udma-private.c
+++ b/drivers/dma/ti/k3-udma-private.c
@@ -48,16 +48,35 @@ struct udma_dev *of_xudma_dev_get(struct device_node *np, const char *property)
 	}
 
 	ud = platform_get_drvdata(pdev);
-	put_device(&pdev->dev);
 	if (!ud) {
+		put_device(&pdev->dev);
 		pr_debug("UDMA has not been probed\n");
 		return ERR_PTR(-EPROBE_DEFER);
 	}
 
+	/*
+	 * Callers keep using ud (via function pointers stored in it, e.g.
+	 * ud->psil_pair) after this call returns, bypassing the dmaengine
+	 * core's own try_module_get() protection. Pin the owning driver's
+	 * module here so it can't be unloaded out from under a live glue
+	 * client; xudma_dev_put() releases it.
+	 */
+	if (!try_module_get(ud->ddev.owner)) {
+		put_device(&pdev->dev);
+		return ERR_PTR(-ENODEV);
+	}
+
+	put_device(&pdev->dev);
 	return ud;
 }
 EXPORT_SYMBOL(of_xudma_dev_get);
 
+void xudma_dev_put(struct udma_dev *ud)
+{
+	module_put(ud->ddev.owner);
+}
+EXPORT_SYMBOL(xudma_dev_put);
+
 struct device *xudma_get_device(struct udma_dev *ud)
 {
 	return ud->dev;
diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
index 8a8e2b5e0f473..1df869ecab2cb 100644
--- a/drivers/dma/ti/k3-udma.c
+++ b/drivers/dma/ti/k3-udma.c
@@ -2693,6 +2693,7 @@ static int udma_probe(struct platform_device *pdev)
 	}
 
 	ud->ddev.dev = dev;
+	ud->ddev.owner = THIS_MODULE;
 	ud->dev = dev;
 	ud->psil_base = ud->match_data->psil_base;
 
diff --git a/drivers/dma/ti/k3-udma.h b/drivers/dma/ti/k3-udma.h
index 67800d4a7815a..eb1c95267d1c9 100644
--- a/drivers/dma/ti/k3-udma.h
+++ b/drivers/dma/ti/k3-udma.h
@@ -653,6 +653,7 @@ int xudma_navss_psil_unpair(struct udma_dev *ud, u32 src_thread,
 			    u32 dst_thread);
 
 struct udma_dev *of_xudma_dev_get(struct device_node *np, const char *property);
+void xudma_dev_put(struct udma_dev *ud);
 struct device *xudma_get_device(struct udma_dev *ud);
 struct k3_ringacc *xudma_get_ringacc(struct udma_dev *ud);
 u32 xudma_dev_get_psil_base(struct udma_dev *ud);

-- 
2.56.1



