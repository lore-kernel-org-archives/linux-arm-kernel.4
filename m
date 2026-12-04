Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD854606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dXcOljTO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=All+Brcf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1aILA5X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=; b=dXcOljTOMlCR+N
	Cd2e8JGb6QQLJoCX4DJRwE0Xj9D32Po6QUlBzDBrYwPkW1FZC+E1h7APEvfrQBvWR05qJ2yigFz05
	pQijp0zzmBD2z9GtLanpHCErWwwaY+fdHrhAO0BVpB1KIznI+SGhVjHpDRFvi8nZUGfLFZW2BETQu
	KTzaX1CeZcapcLpjFlnRnZc7uUQeJvV5cn2leX1CH9frpvCGnqCAAIBIIgRpx2UihmpfQTs3n0qPK
	wd3ZNuOmcaINUBAtSR3XCg8aJmAX4Pe0dkwv4fFvitG7Lnyj+w0LOuK5avcaEqcl0TpmhyV1oExhu
	63/NRj1eaxcms11xQeWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJqS-0000000GVDH-39si;
	Fri, 04 Dec 2026 03:20:32 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpn-0000000GUg3-2ck3
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 03:19:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=; b=All+BrcfeJaz+vPmC8QvIlPIRq
	jCGM2qpYZjocZRtyEMk/T0srFYOd6XYygrgQLu14lyJfpIxSUnYWF4elVNSLQuortWR4g3TxAhAEx
	WK1NuS/L6JV3arzvQtLd07LlIzZqXClXX3DxBmujTXHCA3+x/Et+HNf+0JpKXWi0h5fNLw3FhZ656
	C3k5Z/o5+U3pR3PvcGaj4DI6dr2SuUOHrmAgoApJxTfTkRP2JgNcs65njwPxYh1i+G9scheG9l4F7
	Ri7eC256RbotQ8MC28x4jqMhvJLma4507tBfZvyqT4NxwJXzfWb1RM9h6VwGIoENDUFV48IbvW+lR
	IHYTI6LA==;
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpj-0000000200Z-2TAg
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:41 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8bee140cdd7so24904b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 19:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354367; x=1796959167; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
        b=G1aILA5X93uIyDDkgHBbOcbRU1Enj1cvExKnPFtqF6HKMP0TEJBQsq11YGxBkmq5pM
         RUaDSD5a24N0wZUvc3C5OchLSbl2LXJRd+TXzijjfSwRhyfVgtZA27AzZhJT3Gbzu+V/
         PhKSa3i5AG6H8yLGLcqIgDH1PsVuDBCwHiaknfgvNM+ivSeSoTKG7Ds2JyQW9JHIQs4O
         sAziU8J9om89PczZDUsX/MHRsLeWQQc2lVm9uOS3eEhDJ2Mr9yj6DM98wjR5vihjZrVC
         RMAwHlFZOttAHFifm6paRR0d7Cs5iulSvicytV8RD05uZOWXzQiWBKcxMpY4W9ParZKY
         TB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354367; x=1796959167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
        b=KGSM18P4hBamJKM0zLLEKBywgBfPnwkjR+w6wzrCz/vLZ4UEbrXYv1hAqcqbDn2k9o
         wc3fJKWXTLoLx2GrBOaZLlyX+VC9+wNhlpyRQDruIjGJMyUULq4mZDf1dNYue8phW21q
         P+Y6WEPUBOXtYLTyXxurJWu0OcEJf+7788yeVW/lfW7tcv81mK3rjaxm7ZTdbJ90pQIA
         j5kfVCKrmQIN6Ylw1Ah6YkX7/t2IYGfWA6kDiMZLH+taAS4F6hHcBtv+6b0ESkjjHvgo
         NCdeory9akvg8VmJRvhp8KStK2yX5ubSVuLB5/dhUWKBL715+2mqTentyYiOlp8ltJyP
         l+Ig==
X-Forwarded-Encrypted: i=1; AL+hErGKTSzpCkUABYLPy1iDrNcvyWsF/tDx97Uv4k9WUnUabosj+gqV0LUcuKpJftO3FxX3975tXi0qNVMRdjc09wq4@lists.infradead.org
X-Gm-Message-State: APuU4Z8XLnJizdLbQIa2xVXQi/XW5fDziFaAzfLbKVDiCpJmRh4DRMUH
	XSB67/Eq5SWUaPFxgvGa8f9VH7t5HC3apa2/hyZz5qXu98B7Cm2ywkjR
X-Gm-Gg: AZFdTZcjt8A+/GLDwRPNAJl8rDg9NXeGjQd46dcdf5x7yaIVo5Gqjv0PL3z9EFx3Z+s
	2jXoY1mg3Q5DBuHJfFPZ425NmEJp3qORTHU/h09kSKCLzm2Qsj0OD+ntBexlGpFU+p4FfY3s546
	OFI/Bjbjg9TYb/iWQdWCkvOd1gzM+pgVm/RuBmuL2e/qruNq+zn8r3pHASRrv1p4+dhw9Qc7g/g
	Do5xOdk8Fv4wVcRLRh2zLV+J0f60Gdm/fcvH9ml9XLxpCRK0tWpVh2B52+JBxMxa756cQrWk3uk
	kCi5xC8ZhHCth7EqgIHO2W2SXoOxX4LN3saMTepOHd+fyjnzolNkdvJ+IMJnwmifetCND4OBgTs
	+2KchgQg3T4QqYAMU63pdp6eYuo8e5piJbNrjHJdheb2dHfXN2gfJqRea5KUBXUQVcEML0tJL8x
	vttOTwYsoeaopgOGry8Bs3sGJ4bd21MWkfdilUcLU2DnWcn/D3IqIG8uZ0FRQ7zaSY0ZvPDj33f
	e/A04qS066yECsv/EIG0zjDvFvZ+cvlCcUOD1jz1w7i3s/bjkA55RctdI1Q4ie3q2A2+Akiosxw
	K7wh8N8siWT68nAc6+++DeY4Lv45hStQqfEcko3YLU7wLJXsHggXvh44BUZ6ljU7P8vH3S8yP6t
	g9es5AxGxchtPW3ZQVLWg
X-Received: by 2002:a17:903:388e:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f1ba0ee4e8mr10263665ad.3.1796354366252;
        Thu, 03 Dec 2026 19:19:26 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:25 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:56 +0800
Subject: [PATCH v9 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2028;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=EoR4W8V4/5mNIEtrKUNQbS1HekuiTOQnEYbc1lb5h7o=;
 b=10KX4h1/iCxB8+nFSknenrAUFDMm68RVHv5OOX7PxRSzrKEFv73DnaVcg6Rviwas5pK08dMEb
 9SdpayS4HIAAwxg+REPt1J3R5ZuCE12CiUtuUfbN86kFPoxkCfZqqGj
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031939_640264_ED300A5C 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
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

Since the reset controls obtained in the DC-PHY driver are exclusively
used by the DC-PHY, use exclusive reset control request API calls.

No functional change intended.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Jason Yang <jason98166@gmail.com>
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index d6acc3e2d448..4685a9dead6d 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1596,22 +1596,22 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	if (IS_ERR(samsung->pclk))
 		return dev_err_probe(dev, PTR_ERR(samsung->pclk), "Failed to get pclk\n");
 
-	samsung->m_phy_rst = devm_reset_control_get(dev, "m_phy");
+	samsung->m_phy_rst = devm_reset_control_get_exclusive(dev, "m_phy");
 	if (IS_ERR(samsung->m_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->m_phy_rst),
 				     "Failed to get system m_phy_rst control\n");
 
-	samsung->s_phy_rst = devm_reset_control_get(dev, "s_phy");
+	samsung->s_phy_rst = devm_reset_control_get_exclusive(dev, "s_phy");
 	if (IS_ERR(samsung->s_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->s_phy_rst),
 				     "Failed to get system s_phy_rst control\n");
 
-	samsung->apb_rst = devm_reset_control_get(dev, "apb");
+	samsung->apb_rst = devm_reset_control_get_exclusive(dev, "apb");
 	if (IS_ERR(samsung->apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->apb_rst),
 				     "Failed to get system apb_rst control\n");
 
-	samsung->grf_apb_rst = devm_reset_control_get(dev, "grf");
+	samsung->grf_apb_rst = devm_reset_control_get_exclusive(dev, "grf");
 	if (IS_ERR(samsung->grf_apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");

-- 
2.43.0


