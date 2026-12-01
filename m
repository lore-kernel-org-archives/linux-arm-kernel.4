Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF092606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eelGYQOh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IViqPG6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=39FX7h65ZT4Ae0XUZrTm9+VRnGEYFqssx6HRruaaf40=; b=eelGYQOhqxWBwfEwKaI44z8S/D
	L8DdEBMusGb1L0dt+bTuXyvk5kYFsd993H/h04BZWwO9EXcx0qMLdDOLLPdFc1LsYllh/GTm9cfKA
	1/2KTIh7OvUn9zlVFQcCE0bPHM897A4n6ZcCyi8ie63B+SPCpDayaju9r2zf3Tyr5h1E0Z+NUN2zz
	Pdw+X0iPFTiDbH7qUGM/Rvs0394yW4iJuh1oHxls+IIFtcGFMz9mSkZZBjDT5W5hX4T0aZEuJ7G9x
	S562uDK5ONPD6ccTUnI6UDUeQcVbHzWwX+IlgqlkzRxIz/rJGcNPEv2L/Sk9t6pf54m2mpUqhWhUp
	UwBhPgdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTSD-00000009CiZ-1Fyc;
	Tue, 01 Dec 2026 19:23:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTSA-00000009Cf8-1wtw;
	Tue, 01 Dec 2026 19:23:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E20BF61B78;
	Tue,  1 Dec 2026 19:23:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153029;
	b=0qBgujk3AGTapz1YXB550YwZjUT7i0KzhYc8KYLt4rGo928yweMwamTF9uopW2CvtvIw
	 +vz4nhXqCoq7Xrm2il5PXdIyJwt2U/maDJTcxMOt8mGseuY3Lnvuc4eozXMhu3YKW2vus
	 +5dapIkSlCoLblMy2OCgucrwdcdanxzZu/wEhC7LTc5Lj6MNzGY1cvKr/t+tlUQyPWy0h
	 ytO+5vIWxOhW78/9YTrtmW9hPG4Amjrg4GAFLmoFSLc7N30AyKHsROFKCxsrqDvgkoatp
	 eyOoaT9xmtlkJDWHG+CGZ6drJZLLCvrE1Rck1S/4cUOvLk+W6rJCO4UnXGEtIFQcSlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153029;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=39FX7h65ZT4Ae0XUZrTm9+VRnGEYFqssx6HRruaaf40=;
	b=00E4hmve5Mm10fOVphFDUNaoZ9lMLqqKiEg9TvL09RdNOtA2btxrXnxG4y6J8iV7EqmI
	 GaYrfufyRgwGtiihpXlbRzQ5bTlYddna+ZpuVfs/FmL+deXFDpfMrl23uyNHMHhLibLP8
	 YVOnuLnK1LLkEehs0+MOc8lypU1ntT6bSYsrmW07ydzM488PrQeAUEv2THQ7CWQ6XeTN7
	 8YpoXcLbQW/PCu16EZ5U2YkDVSkDsYer+ws+Ens4oI5V2/l3DOMV5nsu1WLi9/tTwDAD6
	 Am+OPlQVxSp515QAXj2MGrckjsZt5Bj41Wt8/VqpsHlbs4CuqTMN8UaDO1rkYShLCfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45DED1F00929;
	Tue,  1 Dec 2026 19:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153029;
	bh=39FX7h65ZT4Ae0XUZrTm9+VRnGEYFqssx6HRruaaf40=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IViqPG6dvzpJRGYdh3z+dF7R5trYKWOwCQ2xkPXNg2PVaXHiizUZJucpgdhKqPH5c
	 14lebrhDINNx4edx5Ik6lacdGzSYBINk1bwMsaex6TwcuVjKtQyMpduNxKCds6zcuk
	 Jw1EgCn198OAfIJJghqCPNEXQdNGyfjHm3ReNzHCnV8mL+rrn5VocJgs7gEJOUZp/Q
	 T0o/zHpgjtxcOvI0fDVcykLLkpqKcOM2b3NIiwuPJ/kuoBH4Q4vA/6HEcGE0hKGd/f
	 IhiSLTnyJzjhJDAY8RfxecOGfCyk3nbtWGxak95Fi92mO38iWszqI/xvz2i1Oteb4D
	 R1ZtTNZD1YOXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5A224EFE6;
	Tue,  1 Dec 2026 19:23:38 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:23:35 +0400
Subject: [PATCH 4/6] ASoC: mxs-saif: Use devm helpers to register mclk
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-asoc-misc-v1-4-eda774714731@mbzuai.ac.ae>
References: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-misc-v1-0-eda774714731@mbzuai.ac.ae>
To: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Sugar Zhang <sugar.zhang@rock-chips.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Sameer Pujar <spujar@nvidia.com>, 
 Liam Girdwood <lgirdwood@gmail.com>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-tegra@vger.kernel.org, 
 Wentao Liang <vulab@iscas.ac.cn>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=2522;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=cs4qeJ3fLUjPfEm1VNMrbw1MOMyT0L+RFPyDXv2u2GM=;
 b=b78eXggQ/E483ebF+SHfjRZE/lVW7S2av/4S/H1dhbhk/5m7R3lLVoXogueoApLAk9olMg5Ow
 yolIO6zwzU2AoaqBP+sBKGl6xBpumqvsC++bHW/Bm3onVpGYhkD8GUB
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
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
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

mxs_saif_mclk_init() registers the "mxs_saif_mclk" divider and an OF
clock provider for it, and nothing unregisters them. The divider uses
saif->base + SAIF_CTRL as its register and saif->base is mapped with
devm_platform_ioremap_resource(). When probe fails later, for example
with -EPROBE_DEFER from the DMA PCM registration, or the driver is
unbound, the clock stays registered and points into a mapping that is
gone.

On the next probe clk_register_divider() returns -EEXIST, which
mxs_saif_mclk_init() treats as success, so the clock keeps the old
register address.

Register the divider with devm_clk_hw_register_divider() and the
provider with devm_of_clk_add_hw_provider(). Both are then removed
before the register mapping when the driver is unbound or probe fails.

Fixes: 7c9e6150f2e7 ("ASoC: mxs: register saif mclk to clock framework")
---
This also covers the error path fixed by Wentao Liang's patch; only one
of the two is needed:
https://lore.kernel.org/all/20261104024048.1508618-1-vulab@iscas.ac.cn/

Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/mxs/mxs-saif.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/sound/soc/mxs/mxs-saif.c b/sound/soc/mxs/mxs-saif.c
index abdead349a4d..d6aaf200c9aa 100644
--- a/sound/soc/mxs/mxs-saif.c
+++ b/sound/soc/mxs/mxs-saif.c
@@ -765,24 +765,23 @@ static irqreturn_t mxs_saif_irq(int irq, void *dev_id)
 static int mxs_saif_mclk_init(struct platform_device *pdev)
 {
 	struct mxs_saif *saif = platform_get_drvdata(pdev);
-	struct device_node *np = pdev->dev.of_node;
-	struct clk *clk;
+	struct clk_hw *hw;
 	int ret;
 
-	clk = clk_register_divider(&pdev->dev, "mxs_saif_mclk",
-				   __clk_get_name(saif->clk), 0,
-				   saif->base + SAIF_CTRL,
-				   BP_SAIF_CTRL_BITCLK_MULT_RATE, 3,
-				   0, NULL);
-	if (IS_ERR(clk)) {
-		ret = PTR_ERR(clk);
+	hw = devm_clk_hw_register_divider(&pdev->dev, "mxs_saif_mclk",
+					  __clk_get_name(saif->clk), 0,
+					  saif->base + SAIF_CTRL,
+					  BP_SAIF_CTRL_BITCLK_MULT_RATE, 3,
+					  0, NULL);
+	if (IS_ERR(hw)) {
+		ret = PTR_ERR(hw);
 		if (ret == -EEXIST)
 			return 0;
 		dev_err(&pdev->dev, "failed to register mclk: %d\n", ret);
-		return PTR_ERR(clk);
+		return PTR_ERR(hw);
 	}
 
-	ret = of_clk_add_provider(np, of_clk_src_simple_get, clk);
+	ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_simple_get, hw);
 	if (ret)
 		return ret;
 

-- 
Git-157)



