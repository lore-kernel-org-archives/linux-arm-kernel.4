Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3596606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3XeqwTax;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArYdb1LP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=; b=3XeqwTaxv/IjQj
	DjFMPLt1GBjHpTmstWo6/DK4BG0KjqPqQUMZVb8UA6Lf2yZ18+9kcylhPOK9dR0chKWceuOjNR3lV
	LyTuGD/08E2FgfrvB+tmf4esnZyuzDVmK1lVVWclhn/Ug6PPjYZrn5K2LQ9fr/erOHKNXvJrPM8C+
	S7yxarjGSSHT64RJTvAY2ofsuYE4gtlEpWGnlOy4ss4pW4qZeD4+mhTWbTy6ZpAubuKuArW9eoW6u
	HY7sn4uHD3N7ueTQu4WjEhycYe+Y3CtF46AUzbok60rVEI2GBrIrKQXwd4QWFEimveHOln5J7MdEk
	H8ShELHt6HBolJvlnpqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0d-0000000ACfF-3RTl;
	Tue, 15 Dec 2026 10:43:51 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0P-0000000ACQy-1qfr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:40 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso358254f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
        b=ArYdb1LPALbofNXwYm1bQOeRc7BmpVdMzizRK1y+qj2OSAXv+CO7eVKrUmMqii1Foq
         dryNEf8SXdpj6ReyrWs/OD/CI23VDwHqcf7FcNA6Jxg9BhYNvH9R+H1k3cI0UAi4u/N/
         g5Ba34HDgA9IkmCfagFXqECAkIZdoJg93XO2vhOgpJ0DAVPCr51nEK12grGV0+fsrbdJ
         l+Ns3eJsuUZwGgREFIK5GXHDCgvb5If33Z/5AM9jbwxfzKdX3eIlIDHZbsF6njtNpggZ
         OJUSlSqLPBdTHhZNMDghtng6p3XU2E1oNjoMd4txwhz0bpFLIfVkBB3AF6iC+jgOMV6L
         oa3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331416; x=1797936216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
        b=OBmU+Y85Dho3r/c5Yiz8E4hyv3OytPsDWpD7Ft4/ag6LKkK3PB9cYOx+h37B9mRGtM
         +qJr1Kfma25gTT0/av23vHkCpblA35RsPryeOPYZbDCVGIzU/TPTqnnTP3LQGqKWGOrS
         pq7bZnz0Rntbx7BRgNczl/NdOcd03p4ZNFINx8XPDgZnPuZ+W/dkRSLR0X8LPgMLMaIF
         S/PGsL7GEzQA+7jVkcBA8rUIOUKkPxZ+PqA6w8DdOa0gRtkrXfue86ZV9m2jrjcdre1z
         VRw8TaRpvIHUhEtmQ5LiZUT9S/SHRbF7mftA7/SbIIE9WuYRJCxqr+9xJMJRZ7TCLKRt
         kOOQ==
X-Forwarded-Encrypted: i=1; AL+hErGJgyfwNne/uyLbdCwlNUfA1lg2iwiIzkw0wjvn5q2qd6Aj207VbQtz925gx1t+vhzdTnZc0hQ4PG8krKhLaAkU@lists.infradead.org
X-Gm-Message-State: AB4q+uHSvrB0ZR1n48tvGFkltGlCVf10lqjE4EDosmk/X+zaB8XMyRJo
	ttbJTVw55p0DHbhwgfFV/iBCnxOZpmDcYk2dyx+IDf+GwZ49imepzOwR
X-Gm-Gg: AZFdTZfGTcRNbBdYNPtNij3O1iizdlZ9S3t1brT+4ZJCOO50e9wmaQtMpDWbq8vkotT
	tiTw80xYkh8066GCgpLOzcGfkOHgKi4ExTFPZ6KAmdZAAlRqjG5OXGTjFsJPTJitx9M6JhoMxyf
	DUs1aX8DX3n0R01ovr5DByo8+/7+kaYtqLLBq4Qrc4kSMtoiXQtX2oaWdPLz3QHquOORzT3PRv3
	JWu70xjGeZvT86frIHP8+OyMAWietm21U1xdVN50RIs9qfzUn2rjQlT2pU9fF80ksb3Rf6PRPom
	FmFXXKkIRk93y/dscLxSTZG/Al4L/VPNo/UUOQjT4UIa2A4KlYXAsyPpK1DOBcDJ9UEdM+8ldg9
	vAPnDT5bay+WHZ48DPjEwZhcapIC82zL2FoaaufhUiAC/3HZGGO0nHfydjfCkvo2Zn7SFJGhhxc
	De6iiBp73i0Gd9nX0x5x5qQnGMJQMAJo1CGVSbhNCWA9tUqxw/Vc7b8APmdDZ08M+RW/bkA/jYd
	joDSMFDz8PjccILLtMf9tupqJokjgRyanuyqYBYCjiDrxcnATzkTvpu1tLVWLAhuXTtW5Snegrk
	moZHqaJqx8KuNPwc5PDZtaxSh73niH74g6I1IqngyxXOn07Ox/w+aRaI1cQTAHfkHe+poDXVbPE
	=
X-Received: by 2002:a05:6000:248a:b0:4bf:4439:a67c with SMTP id ffacd0b85a97d-4e92363410bmr3106204f8f.15.1797331415681;
        Tue, 15 Dec 2026 02:43:35 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:35 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 03/15] accel: rocket: Add RK3568 SoC support
Date: Tue, 15 Dec 2026 11:43:20 +0100
Message-Id: <20261215104332.1959585-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024337_529265_B3D119DE 
X-CRM114-Status: GOOD (  19.12  )
X-Spam-Score: -1.9 (-)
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; start it from an noc_init callback with a real rate change
(an intermediate rate defeats the clock framework's unchanged-rate
shortcut).  Powering on and de-idling the NPU NoC are left to the power
domain (genpd), which performs them when the IOMMU supplier is resumed,
so the driver does not poke the PMU directly.

If noc_init fails, unwind through rocket_core_fini() so the core is torn
down completely rather than leaking the runtime-PM and IOMMU state.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  9 +++++++++
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  | 30 ++++++++++++++++++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..336354524 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -92,6 +92,15 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
+	if (core->soc_data->noc_init) {
+		err = core->soc_data->noc_init(core);
+		if (err) {
+			pm_runtime_put_sync(dev);
+			rocket_core_fini(core);
+			return err;
+		}
+	}
+
 	version = rocket_pc_readl(core, VERSION);
 	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index de71749db..db5f9a8a0 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_core;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @noc_init: Optional callback to bring up the NPU before it is reachable.
+ *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	int (*noc_init)(struct rocket_core *core);
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 62ca2b209..cb1e16bc9 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -10,6 +10,7 @@
 #include <linux/err.h>
 #include <linux/iommu.h>
 #include <linux/of.h>
+#include <linux/of_clk.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -252,12 +253,41 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+/*
+ * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
+ * with a real rate change (an intermediate rate defeats the clock
+ * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
+ * NoC are handled by the power domain (genpd) before the NPU is accessed.
+ */
+static int rk3568_noc_init(struct rocket_core *core)
+{
+	struct clk *npu_clk;
+
+	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
+	if (IS_ERR(npu_clk))
+		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
+				     "failed to get the NPU SCMI clock\n");
+
+	clk_set_rate(npu_clk, 600000000UL);
+	clk_set_rate(npu_clk, 1000000000UL);
+	clk_put(npu_clk);
+
+	return 0;
+}
+
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.noc_init = rk3568_noc_init,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5


