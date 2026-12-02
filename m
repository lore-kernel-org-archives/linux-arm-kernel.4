Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D5D606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G2djrcnc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6PauUJu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EzyHOVH5bpBLDKEhidLyWwRB6dGjvAWsPFXGpOkPP1Q=; b=G2djrcncUcgTsl
	9Oi1eG1BdRVYeojl2JvclYAbquSjnHfvT1+hgPGfaH9V4jfbk/kS5obHplaeLVSYdREr6E3b7hMSY
	/bQv1tZ+E/aMoH62RN6ZwWi1QhfvRx1rapg2IUeuGingYeH6d8R/6PqtgrLqvHjjB3ww7JL4FLKlG
	/1fZSVz2+kswaPLdttHQWB1EheSW6wmtk7ksFsG6M/Za8QQ8obr89VJkiIoW9fP8F5EMXgTKz6I8k
	F/+uL6AD2TIyYnLyYiCqjHIDtWP5fw9GAIuGt7nHj1/MtzvVb+259XMxBk6AIJdE0L92NG1320Rnl
	ql/RkBJT78Ucm8DWfouw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYg3S-0000000AiCE-41f5;
	Wed, 02 Dec 2026 08:51:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYg3R-0000000Ai9x-1wc5;
	Wed, 02 Dec 2026 08:51:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B92362672;
	Wed,  2 Dec 2026 08:51:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12FE21F00A18;
	Wed,  2 Dec 2026 08:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201468;
	bh=EzyHOVH5bpBLDKEhidLyWwRB6dGjvAWsPFXGpOkPP1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P6PauUJuvunsllbCdhSgi1D3ZLZnU60cROVgghN0yZKnrdUfY9nVIbUBWQJwoepUA
	 6MDiS6L3JR8fBtFxTh5gXxXxfpib7SsdcPGvkOVgu30OeKPD7ltZ1sycuKbe32M8ID
	 xX6qna8zIfNkjRGsFXX+o64pbBMFxpy4y3IdEWbJ9EZAv/wTD7MiHOgkTzT5AJonFo
	 3eVUXGxE3+21wQd4/j2PyTFGQ94vaqe6jS24or2OgbDyNhIJime8EF2xGNB3/svYK5
	 h1ExNxU+xvviw2cSTrAD/TcUxjkom3bSvqaase0PaUGe7q7c1AtVXLoR4QKTcYCp3U
	 HhfsAD+pj6Lcg==
From: Geert Uytterhoeven <geert@kernel.org>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Russell King <linux@armlinux.org.uk>,
	Paul Walmsley <paul@pwsan.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-clk@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	linux-pm@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH v2 6/6] [RFC] pmdomain: renesas: r8a78000: Convert to of_dev_clk_get_from_provider()
Date: Wed,  2 Dec 2026 09:50:15 +0100
Message-ID: <189a3a467ed0aaaf8671afc7fddc9a165b49af8d.1796200822.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796200822.git.geert+renesas@glider.be>
References: <cover.1796200822.git.geert+renesas@glider.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Geert Uytterhoeven <geert+renesas@glider.be>

The R-Car X5H clock domain callback uses of_clk_get_from_provider() to
obtain clocks used for power management, so the latter show up as
"deviceless" in the consumer column of the clk_summary file in debugfs.

Fix this by using of_dev_clk_get_from_provider() instead, letting us
pass the consumer device, too.

Sample clk_summary change snippet on R-Car X5H Ironhide:
    - hscif0 1 1 0 0 0 0 50000 Y deviceless      of_clk_get_from_provider
    + hscif0 1 1 0 0 0 0 50000 Y c0710000.serial of_dev_clk_get_from_provider

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
This depends on "[PATCH v7 13/14] pmdomain: renesas: r8a78000: Add SCMI
remapping support"
https://lore.kernel.org/080405b489d4fc780ad319cd09692ca33e039260.1796043912.git.geert+renesas@glider.be/

v2:
  - Add Reviewed-by, Tested-by,
  - Add "of_"-prefix,
  - Fix clk_summary change snippet,
  - Update dependency.
---
 drivers/pmdomain/renesas/r8a78000-mdlc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/renesas/r8a78000-mdlc.c b/drivers/pmdomain/renesas/r8a78000-mdlc.c
index 66192afb627d4ee0..8f65b9511d4bf044 100644
--- a/drivers/pmdomain/renesas/r8a78000-mdlc.c
+++ b/drivers/pmdomain/renesas/r8a78000-mdlc.c
@@ -232,7 +232,7 @@ static struct clk *scmi_get_clk(struct device *dev, struct device_node *np,
 	if (fw_id < 0)
 		return NULL;
 
-	clk = of_clk_get_from_provider(&scmi_spec);
+	clk = of_dev_clk_get_from_provider(dev, &scmi_spec);
 	if (IS_ERR(clk))
 		dev_err(dev, "Cannot get SCMI clock %d: %pe\n", fw_id, clk);
 	else
-- 
2.43.0


