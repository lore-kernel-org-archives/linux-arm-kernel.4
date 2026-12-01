Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BBB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hkcDnrPq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mg+6NL/K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U3kOA7P+/6/w7tsQ3jWuCUIrC3raA6HoVX1ZAJdkLkw=; b=hkcDnrPqiQcWWdA8/3B5m0g03I
	FHDhrpUmYrNEIsYUrhlKQLH46UyMtktrCIeGtDjMO0gpCZt/zUBXMKgpKYdfM1W+sBqE9c+JY37T8
	MD97rWfhjzoylvLjqlknZ6d/DdL4RAQoFTl7ILt1ml0Pab5HVypu1oiNSqLwqOcnwaxi+kvmvuLva
	tkZ6uflrjqPX07eDl1tlMtBzs1uv6sEFGosIZMVyUwLEuhp6t3ttGUt+UyY6nwVbMpYXeQtTIaWH/
	9Q09qjWjSOKkG7nCiPyuW7HuIxm3Fw8qm1bVTITecqZovBMpTlzV1Prqyy9iDJh+NNRehgs6ta/ps
	wmFNH21Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTSN-00000009D03-0hK7;
	Tue, 01 Dec 2026 19:24:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTSK-00000009Cuv-3jSm;
	Tue, 01 Dec 2026 19:24:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 42FC2600DA;
	Tue,  1 Dec 2026 19:24:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153039;
	b=XHZ7cLrZTzUkrlnlxkGHGQk82iXGUrBSGlqfVOecAyUlmvmhfFmWyTqyiP09ND8HOrYV
	 CmwJku0EOw9rCwdycsw22XDYnlP2j/ta1FFodjsvcVaPZBqj3y4VX87ezb8jSEuE2/mpx
	 Z/2h8gi3SizrxCuC1k9xhvTHGPKbfbhb48wpYVITIrbjz7gyZoUV+dVDOyUBqZ3pBSs9k
	 MudrutymuT5YOj2yXNeFDu6YU09jv4pE94cLLDa2GwJJoJ9YDCBr70CG+eNhb+AwV//ru
	 YiWEUoYSCdsqfeN0/2dasOVOlRk2B31OtaW5DiSzM/EWdZamEPD28dsOSEMdilxY1Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153039;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U3kOA7P+/6/w7tsQ3jWuCUIrC3raA6HoVX1ZAJdkLkw=;
	b=3CBuWfS4/quYJbGfqxgN8xIv7reGmC7PIWWNiZrL6XTtw2knQj2HZBfL6S4EE3jmF/c5
	 m/dDC184rvV5QInPIih3TGxt68BqJuxZz5YPxKeTHKR/rOfpAsRSEYOm6oTS0gGB6rSvU
	 HWNFdO3jQMKjEWYRr8w3afo8NgZfbVj2cw6DmOivSiKoKG70NqGuXVM7cChw+bv+JiTp7
	 cUg6jbvQDmScxRRJhjGejtbuWxjZRg81t4CxC4A5sXvb9f4hIoCfqV69BdfE50dCr7q/1
	 wpD0EWKG4K89gfnqEc3iIaW3RX30Jq19BpLaW0ZIX2wK7sBG2uzCx6X9NWYyYPc+GBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78DE31F00893;
	Tue,  1 Dec 2026 19:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153039;
	bh=U3kOA7P+/6/w7tsQ3jWuCUIrC3raA6HoVX1ZAJdkLkw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mg+6NL/KlL+320E4Lqwa33+kMitXLLhvOHfkuzsAdIDshxekGorNqKAXZVz11i9mY
	 XMRCBZN5zSbfybNqcvru9+fj+UyPPOvK07YhfsAmZJdegadyyXeVG5VkkYxked64Jy
	 66JVa2ZvwVhGsX7PCRgbQC3hGf9ErcB+smfGH/IeKLjRocSw3dTYLpLfRybobqcPXO
	 +7VGHT8ciXNVulOBw3xkCpWAlG6CqApSf6Dwsk2Sb4x27GGMpFFl12ACZU0xlPopFp
	 gwdBbd3BuzJm9c+DZFq/JndVTxwMhovJFbWBjpeC1xNAKSF7I5/tjWIE9ezfVlfRUx
	 ljcwyveVIGEbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D4104EFEE;
	Tue,  1 Dec 2026 19:23:39 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:23:37 +0400
Subject: [PATCH 6/6] ASoC: tegra: tegra210_ahub: Depopulate child devices
 on remove
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-asoc-misc-v1-6-eda774714731@mbzuai.ac.ae>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153016; l=1155;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=iA4YA0pKxbh5rWl/LeH8lKaKzFYryvw/KhPJB3Y8phs=;
 b=S5rWaQZWSr4GkEC4ZS4/TP0npSlGp1mQY2oxY2C2KBTfWrpGqKwEpMLQzEsp48fOZol1PZ19i
 G5hsZcinXXMD50ThZfZR6nLtm1OIBbMAN3qbfw83ggWHlH8w2TKyZLS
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

tegra_ahub_probe() creates the AHUB child devices with
of_platform_populate(), but tegra_ahub_remove() only disables runtime
PM. The children stay registered and bound to their drivers after the
AHUB driver is unbound. They also keep using the AHUB as their parent
while its runtime PM is disabled, and a later probe of the AHUB does
not create them again.

Call of_platform_depopulate() in tegra_ahub_remove() before runtime PM
of the AHUB device is disabled, as tegra30_ahub does.

Fixes: 16e1bcc2caf4 ("ASoC: tegra: Add Tegra210 based AHUB driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/tegra/tegra210_ahub.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/tegra/tegra210_ahub.c b/sound/soc/tegra/tegra210_ahub.c
index 3deaa599f53a..c2fffdf5e0ce 100644
--- a/sound/soc/tegra/tegra210_ahub.c
+++ b/sound/soc/tegra/tegra210_ahub.c
@@ -2654,6 +2654,7 @@ static int tegra_ahub_probe(struct platform_device *pdev)
 
 static void tegra_ahub_remove(struct platform_device *pdev)
 {
+	of_platform_depopulate(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 }
 

-- 
Git-157)



