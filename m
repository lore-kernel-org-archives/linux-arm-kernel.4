Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7287F606A326
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 14:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZHGsMXZi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iiVWyW5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=op0saHtB19+3sgEC6weHO9Q43JK6rouUNr0WcAfWZwA=; b=ZHGsMXZiOJxiJUF2O4fpb4cE44
	kJLvBa7UDzq8e2uK6VBHnuxcZOteAoYgNL6KQHBRXl4HnWmyGH2Sz7/XcRfhY+ccGtMdQYDyiAZ4Y
	LPFtNFfSTuGHhpCuXZM+6hLR1/NiCDOMFbBHiYy+l0Wos4LgnNbSOw+cwYurXuVszkdozuv58h/Va
	mXp74jFizVgF40E/osAjuebpid45hu7OvIi0/WU9nArAjOdlxvZLeQoh1oCUgdEpXiALsw5+pwXWw
	sx/jcDg8lLjX4wIZE7VfQJKL4gGAyXIpZzQi9Qu1+NwVe/5fq1RUVYcpp8yOo5t/FK6zRmwoW+KIe
	ymmTtEcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh61q-0000000GQob-0PeI;
	Fri, 25 Dec 2026 14:12:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh61o-0000000GQnS-06cB;
	Fri, 25 Dec 2026 14:12:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 429C6601D5;
	Fri, 25 Dec 2026 14:12:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798207935;
	b=R69PhBxt++Q5Jsr6skTi/yNI49juFLErNV/4RU7plWZS1XdzjZaStm5tncAf7taz8UGW
	 oGsJG9tyN0mgLOS7N9Qc2KjoZiM6JnulmV93Sq51t/ZHOL2qbl4U2+eRljr10Rur9sMR0
	 r+5DQGNcdbo2KlpwTDVZ7RybwI5rPMku/VXkAY+rRVoeOttih+wdld5aBJ41+3k64/xME
	 niwPfoefji3H1Cgg5/v7tvZaCjdO92s8ZQ1Lwv4o2rprM/32NRnoiLEtOFbyUEo2Fzl7r
	 EB4GmUknd0YTw8SbychzzC51d7uZtg6S+9DUCxXcl1QpqGm8vMwQX7VmkjXmbXJaNsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207935;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=op0saHtB19+3sgEC6weHO9Q43JK6rouUNr0WcAfWZwA=;
	b=cWPFXiEfbuK/DOqWYsbvQOlyxbqGLNr60lHo3kQXwF6bNBVaAMS/teer659L4OODvgaK
	 D71mlbA20Ft77pgWH8V0MczI/cLsvycFTEJ5lcQkJj1UHWS8NC6yiIqjV0OUSIpTsmIRI
	 /rBbFjkAU/Qac+sfYGzN0fAyyDnfp+VEYVD10jihT+s5Gk/7ETkAlSMo+OUwboUZtvcGV
	 BXunlTO+iUiyWlVSFNgvpRHsTw2d4W4QDqaG7PeiyuO/yBk88jzXAiJKWhczvUfvoAXwF
	 AGukiOHR0c52lDDUkvKktv664a20EeJxhAOG1NSUbMeQOJ+rSOiSVlUEAT6oMwXtQiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 671D61F000DD;
	Fri, 25 Dec 2026 14:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207934;
	bh=op0saHtB19+3sgEC6weHO9Q43JK6rouUNr0WcAfWZwA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iiVWyW5+t8I81xRo2K9JES16W/UidmyyVQCXq1sgKUtnQ1lVzs2JgqI+ivvzimK2A
	 RLfNyrHDhW8kVxDVM+kN7FN+aO5c1UQdzPLpzUz9LV0kWrLHE4kAts27bNXgj3x0mD
	 DofyLaUd5+18lLIff2dnYZcJMXFfhErjq5+lKEEeMNs+Te5f9na6JOltphfMY+0Hnj
	 B7w/+xOnU4zJzCzsoLlRtBHv1H/5jObKSLx6efHnJ8XwWu4oZ3f/5/dFxNDP7jsBuh
	 kwLvOXy5VmGk9yqLHieTVdRHfHd/hszJ0OZJVmJ5rWeYbOjM3YHKxZI9jWGFcMh8dc
	 FAnzGGl2UwbrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB45C579B5;
	Fri, 25 Dec 2026 14:12:13 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Date: Sat, 26 Dec 2026 01:13:24 +1100
Subject: [PATCH v5 3/3] phy: sun4i-usb: Fix phy2->clk2 reference imbalance
 in sun4i_usb_phy_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-usb-sunxi-reset-fix-v5-3-e1f66b70555d@roadbobek.com>
References: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
In-Reply-To: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, 
 Hans de Goede <hansg@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Bobek Brzeczyszczykiewicz <admin@roadbobek.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798208001; l=1226;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=GLxa3Fjus1j6ZfHOPQlZuxkiaGTAMM5sFRXCFjcZrKs=;
 b=Tzz9Xa2WgPSTam518EH2Nv4hvEC/6TdLC5VkiZYSXzmFHzQuXpxuZArJHgQBm7ZNH8gabLBWi
 LCsMArYfj1mB6h4FAEEnZlUYZSSuAf2mwa0TUj0HJTkXAiRe9pTid3L
X-Developer-Key: i=admin@roadbobek.com; a=ed25519;
 pk=TcWSTwITMylwCZLYbw80sv2LQx1zButqiT90TFVvhas=
X-Endpoint-Received: by B4 Relay for admin@roadbobek.com/20261117 with
 auth_id=1548
X-Original-From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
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
Reply-To: admin@roadbobek.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

In sun4i_usb_phy_init(), the needs_phy2_siddq path enables phy2->clk2
to access the REG_HCI_PHY_CTL PMU register for PHY2, but then disables
phy->clk2 instead of phy2->clk2.

This leaks a prepare/enable reference on phy2->clk2 while prematurely
disabling phy->clk2, causing a clock disable/unprepare underflow when
sun4i_usb_phy_exit() later runs.

Disable and unprepare phy2->clk2 instead of phy->clk2.

Fixes: b45c6d80325b ("phy: sun4i-usb: Introduce port2 SIDDQ quirk")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index 0e9593b8de59..be84c799237b 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -318,7 +318,7 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 			writel(val, phy2->pmu + REG_HCI_PHY_CTL);
 		}
 
-		clk_disable_unprepare(phy->clk2);
+		clk_disable_unprepare(phy2->clk2);
 	}
 
 	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {

-- 
2.53.0



