Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64043606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eIZpGvta;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mNOT5k1Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYxga0Vc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Px927uPzL0G0bD9p/DBHwmNAaSmtnfAuqfR/vrK6L/E=; b=eIZpGvtaOYWIQ2
	MeIbFJZRyIWJZp2GNsrnHnEfeg88GWQ6BiR3xJmGRJICdF+oF41QPpX0Y3cy/po0b28MNcrB4ixDf
	6raXUqjUVCaECpBnxTK+QfFyAnQqTF6IJXPqZIOTszWH+GcI7KFdFTQbMUsW0XYM8xqSbpErRhrst
	i4PX2pgcGCtXdt6+OZCM6uoANKqSHZVjiRA2OUxKdX5MUjzdcabp0BzS9rbeHaiffIU1i1NtCs6Hi
	+j9QwzsfVnUqclqbzQKZtt6uDP+LlpaJSU3aMG7s7OgGu/Bgevd0TQYqoLlJDjQH6nW4fYFYPW3T9
	DQ+/EJ8e1+L2xelsI3ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJq6-0000000GUwe-0dRE;
	Fri, 04 Dec 2026 03:20:02 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpb-0000000GUVK-09vy
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 03:19:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=Px927uPzL0G0bD9p/DBHwmNAaSmtnfAuqfR/vrK6L/E=; b=mNOT5k1QHw6QegBJzRyxgV847l
	DX4KJJQdas2gkqX8MlgKRrTIiIlzuqPZvmEi61EUxMvqlAYep0PS0o23TygCaoYluYbHQx2l/L/li
	UmxzXIK+hYAkWpUinQRPX20jqOh2U2XAMRPbk5adWLKabVnPcF1awrkp0ApjFjDx8lpcpjTTxjISA
	XA1uSU4DmuLByU/PSfr/kD5jKfnS9AxY2LRgDxzD6P1lrOafcSru0WbgpyueSPzevkVP3VM6UiXxP
	FHdGVZtRMYgEH2bmJdmlmh4brdG8JpOBLai6VYbocmHuLrHCnSwCUoCG3NLEZ3G4/P0uBk9/b3n/f
	L5C1AD1w==;
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpV-0000000DtbC-3VlN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:29 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b557590835so92073a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354363; x=1796959163; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px927uPzL0G0bD9p/DBHwmNAaSmtnfAuqfR/vrK6L/E=;
        b=NYxga0Vcy3oiLG6V/fLGopIwVX+TuLGCN8DNHGhFyqvcHzYDLX7gN1nyjdoVqx2QD/
         tUwLQbVzlco6t3z0eyVEULK83KnJbVNCSyX44LGKv5SXtW+mWuL8vU5KeCgA1rN2SAOO
         QFshfnccprQi10zbALAw1C0afNgIXYyEYizTavbrnJE2IN6q3rZ3J2VFgOxmbe62qAM2
         5hnOT1joz5m8OUC1+73GFStbq2Bd+toawLkOZNRTHgFBs0UjyecJmtH7mHAo5EyEGjBT
         fSHXl1TsgB6jc6nskDL0QfEbNsMKqAax/R8uimobsOjXIyyQkxWP4TX6DwYJMU5IC0x1
         gFyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354363; x=1796959163;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Px927uPzL0G0bD9p/DBHwmNAaSmtnfAuqfR/vrK6L/E=;
        b=OO0mgUx5ITeAU/7eFganNL9opjRGxkD/JAHLm6+hnEt2Dm8OgONSCxerQAmWxp614Y
         ZOtWM1CvdEtib9xZ4w/x+sRHQ5O6jUGnP6d477kFKfPOjLM1bLV3ggV7U3hsW7kKgOjf
         p4ud5byKAIdvk/oM5N7i0ZVRID0HxvbFY7xgbemwni9RIzQ8Pbzq9IM9D/JE1JzRke30
         r57xnE/I1uZQFGWePY3IRAwHH3N6+hEkr3W2peAVzW/ltl5x9nZT/ZNzl/rD8Ot0ZodH
         WkN4cBX6xTvNX47rHDKloy2qLuckHYySA4GZApt+6zMBYU8tVIaleIGbZjQ/zzkQ3Dpz
         LQJw==
X-Forwarded-Encrypted: i=1; AL+hErHn4sIJgGOkqRgRf4YENLz+5s/OgSI+KSSwihM4H+UEbZQ3EB6akJk+hvQYkBO+uKNjuylYHV9ZuhQxChgKSxk1@lists.infradead.org
X-Gm-Message-State: APuU4Z+BIaPctu0WhotcCmYz08F1VygZB4lvSuo3HyLeiRcgqc9IqXAa
	RJbnDoaK90sE2QOR0rmVdFhp0bdV6ys0TlTGvC9uV2IfEKxpIZURQ30z
X-Gm-Gg: AZFdTZe0yFu7C7hxCqUHSQPPJAf/doAgac4sxXnVCxYQaTxSTczRrO23US6upnykXNg
	TsBG8eN0BJuPSAt1RqjXIu+i+3ug77pHAkksRw497hmo+ia8CxbBAmPaNHXn8YrReU6x/eaBcIg
	4df868SHvLMsALVFr+cH0wAtX+cN4py9lVhnqe8u5kYToP0ADId6+7I7aw6ffK7GJQCfuBTdaO5
	8a+q1fWUO++Q4mNqARMnDK9jxtR0g+p5Zi0oyEYVqd83PEfx0QY34JjAUWd4BtTZbMPrKJl7d2K
	BQl6zuZ/cd8w9zGTC2mjc0/DfEOvQd5O05LnAoSSeL+Pd1ySKqLPrC6qtVCccvkjpd27wRhxjN9
	SNZWHzkyOCQKCyTCB5oWoJFwAYP+rvOUiv/ZFePEJl3sL3caJ/orOeaB8+9zBZ7iDB3Gw4lF+91
	Yr4HVzCpyvY3gdpLFiFlX0bKpZKJ3FMlYpVBoOWdIT4x7uFYX9hQoyH9G4czuMzvMTJpegWlPwZ
	i8vivdBVF1NJa9/egv86Wp77shsYM7QUVecEetny57wofHeUxuid5Y14cH6zxeThCnFVx7XeAYR
	UPq8K9m1vly7bNWcGvn7ppSxiAIMTi3nbRrHzB0612X0uBuWpQbF6xNfX/6YLw8fEaiWRt8iSNY
	hYfDr/Bd3R4DyzCSzRDds
X-Received: by 2002:a17:902:d510:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f1b9bec47amr10032105ad.0.1796354362296;
        Thu, 03 Dec 2026 19:19:22 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:21 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:55 +0800
Subject: [PATCH v9 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-dcphy-rx-v1-v9-5-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2576;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=jtUxPRys/dBRdscqaMmdtwL+bhADXEXJWj8FzO882mw=;
 b=L4AYoSXmhGE5f5uhzoMlEU3FMra14I5JF4eoH4KTc2yLsTz1YXxPtEFzgEawh3QwxfGQh9jaf
 fa6qbdMOCKwChD9pW6yezknfuMLIoqSvPI1aiB0Dehc7659NYNVsQU9
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031926_096703_182197AE 
X-CRM114-Status: GOOD (  14.13  )
X-Spam-Score: 0.1 (/)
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

The APB reset and the BIAS references have to be treated as block-level
[1]: both the transmitter and the receiver need them, and they only have
to be programmed once. They are programmed from the transmitter's
power-on path today.

A later change registers one struct phy for each of them, and a second
consumer coming up would then reset the block underneath a PHY that is
already running.

Program them from runtime resume instead, where whichever of the two
comes up first brings the block up and a second one no longer resets it.

This puts the BIAS writes ahead of the per-PHY reset assert, where the
TRM's worked example has them after [1]. That is safe: neither M_RESETN
nor S_RESETN covers the BIAS registers, and the values written are those
registers' reset defaults.

[1] RK3588 TRM: sections 22.4.1 (address map), 22.4.2 (reset values),
    22.6.1.2 (reset) and 22.6.4.1 (D-PHY transmitter start-up)

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7a009d87a665..d6acc3e2d448 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1346,7 +1346,6 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 
 	reset_control_assert(samsung->m_phy_rst);
 
-	samsung_mipi_dcphy_bias_block_enable(samsung);
 	samsung_mipi_dcphy_pll_configure(samsung);
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
@@ -1373,10 +1372,6 @@ static int samsung_mipi_dcphy_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
-	reset_control_assert(samsung->apb_rst);
-	udelay(1);
-	reset_control_deassert(samsung->apb_rst);
-
 	switch (samsung->type) {
 	case PHY_TYPE_DPHY:
 		return samsung_mipi_dphy_power_on(samsung);
@@ -1667,6 +1662,12 @@ static __maybe_unused int samsung_mipi_dcphy_runtime_resume(struct device *dev)
 		return ret;
 	}
 
+	reset_control_assert(samsung->apb_rst);
+	udelay(1);
+	reset_control_deassert(samsung->apb_rst);
+
+	samsung_mipi_dcphy_bias_block_enable(samsung);
+
 	return 0;
 }
 

-- 
2.43.0


