Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA63E606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3dDgOEU5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6fU03Ee
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/x4Kxxpq0HdzIdlAJFS3N5pPteY874SFP4FLPMUExlo=; b=3dDgOEU5Ev3JrNc1XSVQhBct0r
	2rB9qLKGf/YP+XMxCQITvF4FQyvTYqQieA8A/8AEQVi5WMIyc0HvgC3VMxFYmANtvxcD8W+0QLs6I
	1ctldwk+KhEN7+B0roa3i4HeqgThqgyF1OaNqmBgKi1CZ3c9QJ5AQStqioy4304ccyFqDbUfPhcop
	apPFRdcf2pXVMfWWKJ4aWOPqW60f7HzqMXpgQjAILdCP1LpsC0TXW4nFMD5tagSxuoIsYln9ThJZy
	9RWRYDbz9ZoUVW1kxAx8o5UJUI7ythu5cL80ZdB8gQ82pGdQDFRQeSa5sgxKHGArVqWHUsF4OXxd0
	NWGWE22Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkgP-00000002P9S-3AGG;
	Sun, 29 Nov 2026 19:35:33 +0000
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkgN-00000002P8t-1MRx
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:35:32 +0000
Received: by mail-lj1-x22f.google.com with SMTP id 38308e7fff4ca-3ae0d0b9db2so90550741fa.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980929; x=1796585729; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/x4Kxxpq0HdzIdlAJFS3N5pPteY874SFP4FLPMUExlo=;
        b=G6fU03EeSu+x79AB7Td5EPpVPF2bEznrqB/S1CC/jWg63AWBe3cOBkllyQoz4X7zSC
         Ev3A7ZlSnowyJAIddISVUy/GCSvtRTD0svXqmpivdxQuVBHdTecFSih/bdjsLmnJO5H2
         INr3Add+sSV7+6JttwmPGbgrh2F/6im+Y6XNitmdT0F2EMBSWHDsl5LGZ2VxAoB6pZNp
         ++Imt/qo5jaRp08OW53FzRWSDAdvSaU5idKZvHwfT6nhDkgN/ScL5uoUivq3bojc9aEj
         77DDRbfwteem9TnVlqNQePkk709PnA/nutwF9fThBAayupyXCPVnWto2RyO43S2o4QfB
         9OsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980929; x=1796585729;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/x4Kxxpq0HdzIdlAJFS3N5pPteY874SFP4FLPMUExlo=;
        b=rKeGX+2pJ5BZrHIMMVTeXlDbZXYx3cZCAC8/vAxVUk149BwSsv79YUryIRcKOzVOqq
         pLDyWq1bmu/4WCSR8iYrP0h38d6QBHNEondVFmGfvuxi6Fae62hHPMs0xbCGROz22URz
         RQPAgrEpWpmcUfuV7fCsuljZoZvdHkU/qUs1UBqrcqokSpzFrAitz8K3cMGhayFhs/rz
         OLHBaHY2uytKRSbnZsolWleAZ+a/19TVJTxsRcX0NqUDCPOHALNnsZdY9G/AuVgoI7pm
         b3FPC6l+ITAiNPEPO0f0gSEP6dtsXoLSSxdj4Nh5Am0ouUAUFyjb6EzcoyRVV2Z7wW1Y
         39qg==
X-Forwarded-Encrypted: i=1; AL+hErFshxc2CbwQX/z9bTuNuWXq/Y9SrJYnzN/kEQmzp/Mlh8rfCXxSaSx4zmhWC1JXuLpQksirMr8/ugYmm6DM0vz7@lists.infradead.org
X-Gm-Message-State: APuU4Z8IhBAkw366VbE/952CsNp4qxqyfmww7VI/w7ScTtz0m8rdnF3E
	ySwz0XH5zKN5gkwHuFntBShRueYiOk3AjgywNNGqYGMZPiK/F2EKrDSqKOeUq7Jk
X-Gm-Gg: AZFdTZcxv1wS5BJ4VYoyhivPVhYhrKek8c3zEy4jHiUNS5qCC0IHLox1TLLyGLm0aQo
	VeCUuB5bGTsFRzZVr5E5AstLnMbs1+UAd/ii/ZzaBm8pp8csor26KgAj+4lJIvOyChl8YVqUjDF
	KjnoCjpDmsLNH7ivZQrM64k0ANI4V1J54+qXFeTpB+hJeiHa7+mEMrwDR6xrkK0Jzg3PHc+0YPe
	Zn8dYMm9w0KHdrh89FhEe+g2G9h8D/sH3fp72/KJFU+VNzjfBcjDM1lvQ6BrichBnMkuhT8cYbo
	wDX6Jq5b1gztgARSIT83IY/JFIFC+LJGIO0Ms0RphMgI4UP4tTVxQTacVAEAda02RcqlHu1RPiA
	NFqu2QvURgk9A0U1aKggwtRMplsY4y/NY+vjvs8dXlqncXRl40utggpK2miscHTNkQg7AIyEBrw
	S2JiGiiQgcTyqHSY944Bff+i99mreWFwGJc8aEdqyp/KJD6tCOM9sACexBbedbqdlxj4EfX3IgV
	OSkEToJA+Hj30f9boR60jaiZ4bdLYFyQ0yv0diQzcZDAharBbbCeWS8dajh1Q5dWH85quD7bJHn
	RLH38jBpnUc0mFYhOldvWY9BAX62uyM=
X-Received: by 2002:a05:6512:23a9:b0:5c1:57bf:e7f7 with SMTP id 2adb3069b0e04-5c1bc716f8bmr10000591e87.1.1795980929081;
        Sun, 29 Nov 2026 11:35:29 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.35.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:35:28 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
Subject: [PATCH] nvmem: imx-ocotp: Propagate clock setup errors from probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034049.2.7027133837868788777.pattern-ext-112.17@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113531_378749_7B6869B8 
X-CRM114-Status: GOOD (  13.22  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imx_ocotp_probe() ignores the return value of clk_prepare_enable().
On i.MX6SL, preparing the OCOTP clock can propagate a PLL2 lock timeout
if PLL2 is selected and the shared clock chain is unprepared. The clock
provider can still publish the OCOTP gate if registration of the critical
MMDC IPG gate fails to prepare that chain.

Probe then accesses the OCOTP registers without acquiring the clock,
attempts an unmatched clk_disable_unprepare(), and can report success
if NVMEM registration succeeds.

Return the original clock error before clearing the OCOTP status or
registering NVMEM. On success, release the clock after clearing the
status, before registering NVMEM.

Verified the probe and devres paths
by source inspection, ran git diff --check and checkpatch.pl, and built
imx-ocotp.o with Clang 19 using the ARM imx_v6_v7_defconfig.
Runtime and hardware reproduction were not performed.

Fixes: c33c585f1b3a ("nvmem: imx-ocotp: reset error status on probe")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/nvmem/imx-ocotp.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/nvmem/imx-ocotp.c b/drivers/nvmem/imx-ocotp.c
index 55e07fd919a21..ecc085bb39e31 100644
--- a/drivers/nvmem/imx-ocotp.c
+++ b/drivers/nvmem/imx-ocotp.c
@@ -598,6 +598,7 @@ static int imx_ocotp_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct ocotp_priv *priv;
 	struct nvmem_device *nvmem;
+	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
@@ -622,7 +623,10 @@ static int imx_ocotp_probe(struct platform_device *pdev)
 
 	priv->config = &imx_ocotp_nvmem_config;
 
-	clk_prepare_enable(priv->clk);
+	ret = clk_prepare_enable(priv->clk);
+	if (ret)
+		return ret;
+
 	imx_ocotp_clr_err_if_set(priv);
 	clk_disable_unprepare(priv->clk);
 
-- 
2.34.1

