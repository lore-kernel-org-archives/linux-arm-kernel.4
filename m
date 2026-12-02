Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1532606A699
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lmaPmlvO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQqtvNBU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v1/dh1Ccg5fLqeeJep9Vh4FZE/jELzwQOP1xB4c265U=; b=lmaPmlvOCDJJtG
	VvETb8Y8H+vDdD+7oxOVfBY3KWyrELEMk5k5h/oJuVO5ikS8x2stHsVm5BU1zq4CqoCkGT1GSopg8
	jkrhhfrd5SK4dgt5IXtW/8HzFl8xBvIlRwgHdbhoYouZhb9TxCzK4yyMmXXLWlpo3kC30E4rjGsoy
	gI425x/3gntSPxjG5R8JCBKU52GJVZc7o6WoMWskXUzQoxL7AyGzlEv3bQfKodsRqJL1AuDskQrfB
	H9Hkp21j0s1ITBUQZh+ULC0hIjmqKUnyjCOIEud8Mp6mcPoEmWr9tUzaelUX4dFyVubZ6P25pGtzI
	RQfGfkvvJzFUXKJyZEzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYg3H-0000000Ai0G-0wJY;
	Wed, 02 Dec 2026 08:50:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYg3G-0000000AhyZ-0IZx;
	Wed, 02 Dec 2026 08:50:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BFBC1626AC;
	Wed,  2 Dec 2026 08:50:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1671F00935;
	Wed,  2 Dec 2026 08:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201456;
	bh=v1/dh1Ccg5fLqeeJep9Vh4FZE/jELzwQOP1xB4c265U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HQqtvNBUwaUOXDX1VtT6uEWzUggI4px/Yixy05i2pe3CoVCtPe3q1rd6cKEGXgqYO
	 i8j4CtB3RMvIhUyfHJqgORICUqWnM8F8wGlzb0I5zDOkOP30cCrTUciWkdXnIirQ+R
	 G0pDD8n1oxE2NIDI8pVdiYYmNFkAXzhtxOmUs8awpEssOzyVL8BvsP4eRzTnpS302m
	 /HHASB9EF4tja/TFUzjp379gMWcjf2qA8znRiGC+SfYQkeePqPsAA+3Fz+1UOOZ5nn
	 SzMxk1Mx5z52TrOZ/EkPQl0elc31WFO1Ve+4gXjhWhTZYh7AJNDaC0sJbgcDFRQOeH
	 F+6VQatQu5waQ==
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
	Brian Masney <masneyb@kernel.org>
Subject: [PATCH v2 5/6] [RFT] drm/rockchip: dw_hdmi: Convert to of_dev_clk_get_from_provider()
Date: Wed,  2 Dec 2026 09:50:13 +0100
Message-ID: <ccc6bb4c5513cfe02409599163e99f629ee912b6.1796200822.git.geert+renesas@glider.be>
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

The Rockchip Designware HDMI driver uses of_clk_get_from_provider() to
obtain the clock for the HDMI PHY, so the latter shows up as
"deviceless" in the consumer column of the clk_summary file in debugfs.

Fix this by using of_dev_clk_get_from_provider() instead, letting us
pass the consumer device, too.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Brian Masney <masneyb@kernel.org>
---
Compile-tested only.

v2:
  - Add Reviewed-by,
  - Add "of_"-prefix.
---
 drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c
index b6e154c35e7c290e..82e1cc3a965fc001 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c
@@ -633,7 +633,8 @@ static int dw_hdmi_rockchip_bind(struct device *dev, struct device *master,
 
 		if (!of_parse_phandle_with_args(np, "phys", "#phy-cells", index,
 						&clkspec)) {
-			hdmi->hdmiphy_clk = of_clk_get_from_provider(&clkspec);
+			hdmi->hdmiphy_clk = of_dev_clk_get_from_provider(dev,
+									 &clkspec);
 			of_node_put(clkspec.np);
 			if (IS_ERR(hdmi->hdmiphy_clk))
 				hdmi->hdmiphy_clk = NULL;
-- 
2.43.0


