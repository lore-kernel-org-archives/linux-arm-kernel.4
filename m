Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8E7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xecbvIjW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0n9eqSJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=; b=xecbvIjWeS3eEA
	RMRt138sVeUm0emsG4spcvoNKqSSH98A0HjGCF67ONdlPcJHmYGr6t42LzYgVNJDE3fDZY+bFNJ9/
	zkgDIEs8dwRTvvXk6hImqOfF9aN0JIN3JMusWMQPoo3AAY7k81TG8RHAjqyrfRzUykAyFlW1JxQmU
	b24zqWBcHvk9ah66xFDEcU6adiVLoJfPo+K24hgtG79Sr7NLWbA8mK/2UdgAlIPJZSmdRHrpht0qN
	2wjX/YDSCS+9mjx+ERUJe9nHWer4JApwH0qkbmCBy0iCsuyOyYCGbZ8sJlLuwHaSbN8CET1tL2/bO
	ofu1a25W8i9G/VwhQ6ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF72-0000000BcFl-1IT5;
	Wed, 09 Dec 2026 10:41:29 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6y-0000000BcBd-1iNQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:41:26 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38747f42472so1091711eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812883; x=1797417683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=s0n9eqSJX++dUXkZx5sVHBst29UiQpSm/UYDX5VViPSAiO2XUM/Z7WBPvyLBl0cdxX
         uCTSKYc9PP7i7ws/8czhQVSdUnPfn8EY80CfhYy1CJ+Eqk35dlY3KAoWS/PXxpYxC0wZ
         gKfbfJFBwgLhXqRYz1dYsJHk6PfqehQwYV3D6HchnIia5dkhcEaoIgYVj/1vYWsyF9Ik
         ++7X54rGsuiUOP+uIhIaxKfODDtIV/kJKdqEVvsnmjHmIj91pWzYsezq8HfMKNw1IaBe
         eqM8nQDdxLGEGb044aYsC40nEizmhfGS8vE4xRlXgmz9AI4Aw/AoWmAHprbQR69qIHOV
         cjOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812883; x=1797417683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=ppQyuMcyAXqBhLSG9FW9ZNTvLh4RLBt4Xo8iYf0C7q1BmkPZtzjDP9LygbQJYpE6HE
         wj5xKltqeDyDgF6HOA8cyb3y8faiXwq1q2WqI9kHoLsk+GuHsBgBAu4Ssl5tCkjhrP73
         3krpJ1hqL+8bIiLn1mfv1QgF49JOAXezSZ4YF4o8lSornqmyyg8mP+WM0M9ByVRPknrJ
         raQ2fp5wGF+junPVCQ1Xlyc70RJvGTfbexiRWnAHd1gntGHSfRnuOZrQaaIjq4NqqKEL
         K8433WbI0l5mhjQpYRf9waL++catApWuKs70buzX8JUol+5UCckBsk/NAWblqrf52TSQ
         bS8A==
X-Forwarded-Encrypted: i=1; AL+hErEfr08sRtYBZ6WR6bYiY8tk680Hwl7BwJsB/iDsWPnhmDA7ZitaFT9GYTWgeUjnbyS4/umfmw29gKnfgI6VXvfj@lists.infradead.org
X-Gm-Message-State: APuU4Z85d+zcyIPPPpE6zgHZN08wE80v1O7Cz1Jf2veG2VDi3j3O3Ixe
	QhMBwEXHBeuhqgIDHOqLgXHJAqeX7CDOLgHGyu0+G9PlaryGfc1IjJIe/sCBYp/3
X-Gm-Gg: AZFdTZceZOBwOM9Vqo/cd82aTRR1iY7ls2Uh8vpJVQWHETzVqAHIoWleW/VaCI0ueBP
	IhInFr6l2U5GOAAwc2MyXHo0qvDZ/8v2ZC2ikzd5ggrxi+/IOoelV2LTI1ZKOAd8gNQ2+RVp3tn
	fUcIaJygT1grY4kM+pPJosHiY6qMLxKtjN1LM/vc76SeyKxMQAqJBsVC8PuDQV8e+pwKCtYgbqO
	V7xFKodVigjzCQkioqpK1ArdM/kx60NzzsvxtmPuL0PfFWmzvk28amMW6cwMluocFkavkzO6xRv
	qnuti8OLhUInUdnMkbFIyRSNEv1Rrl9Xpoxx6OAn3uoqmQA0mGfbzzaIMC1XxQQDvyUcZSAqLqV
	STnJjckX/g8mtsXjIBzPRhV1SAU2xn6yKCYtknMczIXXxkzfMyFs6CbJclQkeHc0BR5dvtdUhrG
	C4wUrfQomKhjPmzH+VmSvYC7ytpZFAHPUyYcTFfrs3Ye7z/PgdJCB3uo+ys+mKHpkRhRzWjgpby
	zoUmdZlE2GWhLgmIjaFSYmX++z24sF52/iGnWwEwO+ahIml54WVypyt3skCnSQ5Ol/XU4DQL2dW
	ZsBqKmLn5pwLZEBvVAnGtCjugnmBDW74kdrSVEoklD8H/Ey4ZfLGNs6AyHUx+iM+ixXTk4BzPH0
	GmTCwemcS0eDcpUfZqCDJKUtnxncyw0UqhT51GVuZdp4QaNA=
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr1866345c88.4.1796812883436;
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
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
Subject: [PATCH v3 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Wed,  9 Dec 2026 07:40:25 -0300
Message-ID: <20261209104025.84201-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024124_857899_01558E6A 
X-CRM114-Status: GOOD (  17.42  )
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


