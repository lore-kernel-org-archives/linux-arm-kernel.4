Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC746606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iCKz9aie;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvR4aKXT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=; b=iCKz9aieu1QQ1o
	qVWm0oQPtstBrfPhQ2Q/ZDBskr1PrnFL9wSdsmiH1KgKISkOcDQqc0PkcoKhpwxhnLL1keqLB1ddw
	9bCYPk2EcpjTCGVX+QndlbvsNxkXCG60Spj2xdM38D8jdiuS9es+wRIqMgdU35wkLn+xMcbYfGlMh
	OkWDdYVDclMU02c+6+gxTPkvmpwcYGGCBPGsTuzpmhmOHOnm8BfV8i07GnUYF6zdl75lziMEAHfrr
	tVEWvSZOrcqyeJmq/lp2ELmHjdHXgK4MmvuG7CntIoo69dbbCsuTUaz0fcM0/xyNAdx1chGSNBZvL
	ibs7W4pBW4BJk9IiFHUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIk-0000000ElPs-0B9E;
	Thu, 10 Dec 2026 11:27:06 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIL-0000000EkQi-1KNF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:51 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38699cf08dfso679698eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902000; x=1797506800; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=MvR4aKXTgqcymsyLXSvizAvJ60vbmuzuRqTuCtix6L2s7D1iAPUsU2GE0zobGOgZSl
         CXfH6DYtOxHtEWySMTkVhRvcJRsLnuQ8oIyCZEn6LNCCyVyWE5qMNDcfGERGiceQJo04
         OFH63dlyFSFQJ6Oun+GjCBHHNlfHsC4ypnE/jGnZPTgHhujm/f7V3bZDwrRmXP/1ezAt
         EETFw38CDWFMNwX1swbBvoZN16BKCxFemwgaPdY52Q00LdKSRXUhtypZMN3y3cjHThxl
         el+8GeDyz3OUdc+I+9kBsZbWtt7/6xTa/FONR6OBcijkrSvOtYeAtOIaxbI8kBr0+jBV
         WyWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902000; x=1797506800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=kowT6NOQOSJ5ZBcuSP6tUhh+aLJyZ/JhKYNz9hri29rz1mCDbEqfvLVbzHHEINkso7
         6vhCLPMN8UMg3mXHF9z2bGDN2Q56I2bBQlGx8NZM7g3aBFHnitbg/lXW0CueILp7KOFx
         fOlJWC4J/k0PbFrrCVEEgZMCxlR2dBkjIRzmADlWpHo5Soey2GmOqenpHQKQc1ZM1BE1
         S2D5Hi/kxXQAWvsFyNgCHvBwU9ms8P5HQ9cKhEWBoU588i3rKaI0zKB0KxaIJh7qmVf3
         G5rgr2q9urEPzRKkKnFY80X+sfeZfJONoiEJZWXK/fU2Cl9Dtw5k9x146FYA3T31BbDz
         kfew==
X-Forwarded-Encrypted: i=1; AL+hErE+442WgboUZlzJFceVUcqymANJbb87z2l9nBGtu16b2h09OxafBB33l4j2+3gAODhfQU5fJddzkUnaSEzQ5uvo@lists.infradead.org
X-Gm-Message-State: AB4q+uEkEImdRc7X2dA8gIcYHw0YboevtgghYQXbJ4Jco4yQh3pVn1+2
	SbN/dADhCihwVp1A4aDsU1IdabcvsV5fm07yT0voIX5Gqw4NIFVA8gXQ
X-Gm-Gg: AZFdTZflrQmWuhGJmyrL7hSDpNNilOOstd3Q53urlhvyL5al/euw/6hQ7oY6eX/nkHi
	2XoyCu0AeBjWAvNG++pLty75Xd2ECkcvP29L+FeilsU/bakgc3qXW3ewdZnicS5zHuB88vx1twS
	jwT+nvyoBj6Sq7NbouRNObFy7rKUyJUWzz4Z1xFKOSOK/rgYS5b6xmR3M68aZtKsAjFDSjLjjBK
	g+QeKEyglCxQ3cxR0MHuVe1OoNDRXdJAOy3RiMqA2L+RJgyIJqABh2Qyk5lhp+e0xHnMOqdHR3e
	7kypkKZgfxwC3emcSjATSJlD/x/gwvK28vcpGOzj0hUUNDOduOofNZUMJeIGk/j+bb3aLPukCQw
	pD1cyYw6l5zDOXbQGTG7VFaKdmll4eFqYZwfxbZ/sQgIGcRWStHg0MAHp/VuloUVKh5kw7mm5oE
	MhMkdlA7Sj0uVdptLSkmiDOEvmqvNyo/n2OzSHNOUAWC0rJCGQDy50n4P66Zvy0gLxkGlUg6sz1
	4UOioV6vSt8+p6STiSpGGIlRiJpla2Mc+6P0WK3j3BSEFNlFSqjBXMgHQLpO7+ERXD8j9iqu1Di
	ztMm2bfWzsV4pDCerpw/NYoAuX2zVcrih1VsA22CrS3UAqwPVGfSwECKWDHq7IWrm/JKHyGl8vm
	XIdT8e0b5u6e+G6f1EKfLSHied1RQCutgIpImvyN8eUXl2TCk3dUMVlimTX7QmU4miVhbdQ==
X-Received: by 2002:a05:7301:5510:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-389bc362599mr4911165eec.6.1796901999933;
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Thu, 10 Dec 2026 08:25:57 -0300
Message-ID: <20261210112557.36960-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032641_474024_A21D180B 
X-CRM114-Status: GOOD (  17.39  )
X-Spam-Score: -2.1 (--)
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

On the A733 the PHY0 control registers (ISCR, PHYCTL and OTGCTL) sit
behind the OTG bus gate. On the D1 and the A523 the MUSB controller
holds that gate, but a host-only USB0 port has no MUSB, so nothing
would open it.

Take the required "bus" clock as PHY0's extra clock for the A733. Init
enables it before the first PHY0 register access, and exit disables it
once phy_exit() has finished its own register writes. That doesn't
cover other code that touches PHY0 after phy_exit(), such as the detect
work, which is a separate issue. PHY1 never uses phy_ctrl and doesn't
take the clock. The other SoCs are not changed.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index c918085a9281..cc3c9732e36d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -106,6 +106,7 @@ struct sun4i_usb_phy_cfg {
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
 	bool siddq_before_reset;
+	bool needs_otg_bus_clk;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -843,6 +844,15 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 				dev_err(dev, "failed to get clock %s\n", name);
 				return PTR_ERR(phy->clk2);
 			}
+		} else if (i == 0 && data->cfg->needs_otg_bus_clk) {
+			/*
+			 * The PHY0 control registers are behind the OTG bus
+			 * gate: hold it as PHY0's extra clock, from init to exit.
+			 */
+			phy->clk2 = devm_clk_get(dev, "bus");
+			if (IS_ERR(phy->clk2))
+				return dev_err_probe(dev, PTR_ERR(phy->clk2),
+						     "failed to get clock bus\n");
 		} else {
 			snprintf(name, sizeof(name), "pmu%d_clk", i);
 			phy->clk2 = devm_clk_get_optional(dev, name);
@@ -1035,6 +1045,7 @@ static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
 	.phy0_dual_route = true,
 	.siddq_in_base = true,
 	.siddq_before_reset = true,
+	.needs_otg_bus_clk = true,
 };
 
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
-- 
2.43.0


