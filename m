Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF101606A326
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EPbylweU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pp4QQUD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=; b=EPbylweUh3B4bZ
	cGqU5y22cpAvBNtrayL4tGCgkqTRlwSsNOQ/nOC0hLGqyO4Ag6HMD3JQfOMX1JOenjTJhPllBFgiE
	kFwMM+HGDrYagsdQ1arjhQk2vTVEwbiQY753/a5uLEfa9wJPnH58EfkfiNYh6PjXjnKvrJRr9/b+D
	m7MN8Yks2Vcebu6Okrd/7PR/YMWoiXA4/jP5zWZpjUXvIiO5IyVvNFgKlYKTeuBjQ9VyGX8otmUuU
	9a2AHGFlXSQRFdDias6XK5DI1ExSRxshL/+3EHP8f5JglU8uEruJRRFzOTzbfuFgjdS0WiWmkRPhO
	QRIW5oS7hlXzO5mRAuRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0i-0000000ACpt-0SlM;
	Tue, 15 Dec 2026 10:43:56 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0V-0000000ACWi-2pKo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:46 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso458801f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331422; x=1797936222; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=;
        b=Pp4QQUD3qu2Q2vO5UFeVV682TShVNWqM+JfNFaDJZlC0G4t35iMSxdkqSkkxhFGuet
         kO1z9k1tfaS2GwGx4fYR5DwN0oq5/DrwrsF2Do0jiCPF0XNhqVKOJgO9+h/awIwBoz2V
         odmrm0i9SXUFdNpyBVvWXMzT1xAXxNsY3BH2me9W3TrGGPk1tizfb1wFyWq2H/MxW1TV
         Qo6ajyH9k+2OZC56O2+O53s018iQ8hbHeY6ExccWPfxm/J/0xD1igHOium/Ew7mgkFvb
         hlvailPEMgKRoNaVuM5GEX4O5Kdb/BWtsUtjhC8c/4vtinDVHNRhbKBGF9J2pV2537jj
         0SRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331422; x=1797936222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=;
        b=jOPuQXZA+cj/pEsWxZmdcifidZIujslhrJ8woy+tYE47wLsSl7KsQDRuovMORzhA3X
         Dj18tJEUod9N0N7edUKRGJ+2uoVjYG4hb9mzMuHV8un17fpuAXmjMKC0k9CCYrVLqukW
         E9bpSgdMD3On/fVn4+V5E0uTTBbjJHYM/QLYhrWYvvVwt+yxhVsHm33ZAgx2yxsIkci6
         yCKeiXDkI/vZ9Mlc3afMzglMcuK7NZXot79N7I97fL0B96skiNd9R01gQT83vGVvLf13
         Pfyf0148b9WoiXUI//OjtNfRIteJeALrulz0oF1t0+xqxBo7/SUCoKfVCK8Q9BfDDSlZ
         c9Pw==
X-Forwarded-Encrypted: i=1; AL+hErFz8EcYKz0B4bFVLk5MLAj/X5yvcUaYNclUbQ5yzQKuLeBmke0baBzXNyzkv3lo5xEW9rp113DfFaED3w81RMeO@lists.infradead.org
X-Gm-Message-State: AB4q+uHI50Ul8nI8MXlFThH7+dWHX9HT/jAOM41eGGtsqHjLcM30AyOz
	XQmF5ZRvXCQUbJRUSD/CndHhNLdp72lAVnOMhhtHmT/bDttwtBE88Vl1
X-Gm-Gg: AZFdTZfUdOCl3EJOLUpj7gQHsOL7hHikED2kbmS/T6M4NRF9wY8yM4ixfTJiv4hLWDx
	5M9gThA/KFWsN7gVdaqjSvBspQiF+JeZWy2NWtC/oaR++wriaQO94uz9vBpG/1J9LGPL3SJDmcf
	yiniyTxh3mV7vRz+uVrssD4j3MVXxPAk5Gvc1NR8E6fZvvynYtxfj6HzsUYkhtHBziq60uF15vC
	YKK5py4ZdISYD1ym3ShF//ZH0Ofwg7Mtc8LHWlQtHoRDeZYbD1atxqLdl4Azb5uHj0IujrXm5wD
	hwq2uluvzdT7QP3Y1vtVhdRdlzHjjmktP4iLkSOxx7Nfd7iXNUqNfMCkndA/d5ZoAojrZ7S/G7v
	+2f6FCJ3OwICcGpUI5cgCw7bXBcM9zWSENESea76eFCaEtrTSO1sPWgYNv53xHKDWISB3sqKRQ2
	5pLFNmDIO3f0noiG/1WjxX1qsynfuMeS1JiO7EwEpn2iQCgJGBjRnBCmMbBNx6kVQVnuUsI6ZnK
	3hA/cjpPnYhnCxf5Ejz3clCuF4Ks1BnPPtl/hlgNiQE+CVo+28NNEqI37c/Dnh92Kvw0ijDcM3F
	eSvqhVZ+Y7dvJecECUMX72Z7TbYkYDqTzbKBgscx82Jcypu21MOPCunLwbXjjOQQW3rI/JX9SI8
	=
X-Received: by 2002:a05:6000:1868:b0:4dd:46df:f17d with SMTP id ffacd0b85a97d-4e558ccac15mr15416673f8f.40.1797331421499;
        Tue, 15 Dec 2026 02:43:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 10/15] accel: rocket: Do not kick the RK3568 NPU clock to 1 GHz at probe
Date: Tue, 15 Dec 2026 11:43:27 +0100
Message-Id: <20261215104332.1959585-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024343_751069_F69C5224 
X-CRM114-Status: GOOD (  19.29  )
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

The RK3568 support started the NPU by asking SCMI for 600 MHz and then
1 GHz at probe. Drop that callback and leave the rate to the device
tree (assigned-clocks), and later to devfreq with an OPP table, as on
the other SoCs.

- 1 GHz is above what the vendor runs this NPU at: its rk356x OPP
  table has the 1 GHz entry disabled, and in TF-A every rate from
  600 MHz up comes from the NPU PVTPLL ring, whose length is trimmed
  per chip from OTP. Requesting it unconditionally, at whatever
  voltage vdd_npu happens to be at, is not safe.
- It is not needed to reach the NPU: with the PC_DATA_AMOUNT fix the
  NPU runs jobs correctly at the 200 MHz assigned in the device tree,
  with the power domain doing the power-up and NoC de-idle.
- In this tree the rate set at probe does not last anyway: the core
  goes back to its boot rate at every runtime suspend.

This removes the noc_init hook from rocket_soc_data again, as RK3568
was its only user.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  9 ---------
 drivers/accel/rocket/rocket_core.h |  2 --
 drivers/accel/rocket/rocket_drv.c  | 23 -----------------------
 3 files changed, 34 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index c8cbb96e0..f542c43e0 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -93,15 +93,6 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
-	if (core->soc_data->noc_init) {
-		err = core->soc_data->noc_init(core);
-		if (err) {
-			pm_runtime_put_sync(dev);
-			rocket_core_fini(core);
-			return err;
-		}
-	}
-
 	version = rocket_pc_readl(core, VERSION);
 	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f3062ae0a..d154ac271 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,13 +18,11 @@ struct rocket_core;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
- * @noc_init: Optional callback to bring up the NPU before it is reachable.
  *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
-	int (*noc_init)(struct rocket_core *core);
 	/*
 	 * PC_DATA_AMOUNT counts the command stream in units of this many
 	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 9f567082c..250f4225e 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,32 +253,9 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
-/*
- * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
- * with a real rate change (an intermediate rate defeats the clock
- * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
- * NoC are handled by the power domain (genpd) before the NPU is accessed.
- */
-static int rk3568_noc_init(struct rocket_core *core)
-{
-	struct clk *npu_clk;
-
-	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
-	if (IS_ERR(npu_clk))
-		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
-				     "failed to get the NPU SCMI clock\n");
-
-	clk_set_rate(npu_clk, 600000000UL);
-	clk_set_rate(npu_clk, 1000000000UL);
-	clk_put(npu_clk);
-
-	return 0;
-}
-
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
-	.noc_init = rk3568_noc_init,
 	.pc_data_amount_scale = 1,
 };
 
-- 
2.39.5


