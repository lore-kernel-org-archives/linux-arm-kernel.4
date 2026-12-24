Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10787606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IN+7vWEd;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=zpAucAnu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=; b=IN+7vWEdqankYF
	jJdPOT4SJTYlWbsV7zmNRD8RPhyYSo3Fv+JK3NtlZiNrTD69Mv9w3nt/8zkC7/JN0vN/Z5AZdIOIe
	IAF6yEEcMFBQDeOP53yyOG9gHIFMlhOO6u5CeR1LvYwslcM/1vm/+Ng/tsaj8uqiihX5CvdcO/kVx
	NtY15ME+14Js7boqGAi2qU5ZDYBBPPrgnpPfwmf/2Xiuf9F7mFcT2GoqI+d9rcniftSSeSmaaOd58
	YbgFaqRJMCjCvb0RIYgyBKvrLYjO8cNS/VYNMnB8G0WUDJ5ua9htQ3cNg7XL5CDhsrMxYaSHqPV2P
	yQsMQWlKkCheDO4bQajw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXW-0000000FAa4-3lOw;
	Thu, 24 Dec 2026 13:07:26 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiXG-0000000FAJL-3ekg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 13:07:12 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4f151f8c807so399821f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 05:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798117629; x=1798722429; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=;
        b=zpAucAnusAxdUth4xVokPIroT8cK4u/fYzCB6ty21krBTAfJLbjpVYAcAGr9lhxIwE
         KptgExzNKohrwBoBLQgICl5tYaO5LNdpVohCaGViYpoP/fVdFCBk+58UQbmkdDjVTQUf
         dhlIeYpJEKViSkSdZwKshHSAzpMt9DAzacKI+HGY2eS0KR+FYsAvQI7MDlb24cVL7F1R
         D80JGyR4LZMaiTy9LX3E306HS4SRWEXwRHZ6RCtM7RRadJOeqt7G1sm57dGT4R1F9lXR
         bHDz7KV6y5jy3QiY/pgd4iTXtEO1L1inJUuqcxgZMrB2q4tme9a0+m8eaVZg+tsIR+DE
         1alg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117629; x=1798722429;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIAJ2nQJKZrsNib3yQ/FpWnT75yuAfaHJ9KMOs93zxI=;
        b=WYpV+qaOyi0fUVbbqsclecilSv1One76enUinNSsd2C9VdC1iXKyNeNo9NIQfi+s45
         gPDbxhl6uinZ3lrPt13qmB1gjkzauKRakq+62VyD8Lt+8vtPwJR5did1E3i/gNbAeGEh
         GjEkmDRNsjLgvdTZBZTWPBIu1HeAoN311K26GAqIxEDueIXbAA9Tp134kqweeDhota22
         XhwHsfc3tTO4nE54z56WHDOvdKJqOkqYcxs3+m3erRVA8YyG3dkzTKijrWnPwmN7rzd6
         s4JX6UKdSIenBoKkk0414Eo0Tvx8v62rJXOFKk7xbiY21FpEM5Qrq0i1vyiySLuXZlg0
         8EcA==
X-Forwarded-Encrypted: i=1; AL+hErHERQf8q9NpVx82oOYn6sJN5jELkwQ081LEtN/PpoV18NLotvB4v1mZuAVVY9JCDtvhi96jJoXfkr2zsIMrDLv6@lists.infradead.org
X-Gm-Message-State: AB4q+uFgJGGDOzUe8z3qmggPoG9pxOV+Z/aYZAj2gcG0MDbMCvWLDsqA
	AGm5IhYHC1QfPfBUsX7Br4UqnI51VHbCtSZvu2M59fzwDnMi9TuSNpdpbApjf9nJKMU=
X-Gm-Gg: AZFdTZefEwJbu3M6htJEQ7GQb6cBmSEJBSj6KR0UiRW4fCx4gAVCbt4VaSeBVWHu2FZ
	tvWOB2XkhzlSlJGx79OTIaDgZNScYCwYVHdCsqYtVl/v2XPbEJI93QfzmeP54lNSWYP0T1nCrc3
	ujAPJ/1mCCnEWf5E6MreAH5L/eR/5t3G3i3mB8tqv6nfmYlm7mxigRfwqYC98ORtK9xloQwK4sY
	9vDxYKazLYLOwG0OUpPvjuDoYTvs65u5If2p+ZwayTiFpwDNd+VMjT4Kw1+BtAmBLHp0KsYzm+n
	YP9f6rM9E7TVw8yx4ScJEfm8isGwPfo4SDj12PoL5qsF/2h84X6XwiTR/6cWBjRZOV6IIQXTXgW
	a17cTmj37/f5WtxFzZsIzdKvfv84cn8fZUQAi4kDblkxr/ETL5OgXya+9Z3Zl8MbmfcORaYNWLz
	t8DQSWnURk7lAyk29aquXvcaU9JtsJ2M1YQVLwrt/13HymrCMtyIElTRB1qLWrnXd5UIqZz69b5
	1OA+5582uEpfeSQ4qGUvuRuU3Ot/aFRk0gCO8QARZI0q6j7kyxVH30xkJD727NoQN4IkGo59ICQ
	HifLuBDaNT9ZMjnCY/dGSdCjleyNHdUYzxV7ed//5jLsanMI+jr1JBVfKXvpdZLEPDgX1P7J8ZU
	cE7eZzz25zZv8
X-Received: by 2002:a5d:59c5:0:b0:4e9:b74e:67e with SMTP id ffacd0b85a97d-4f00dbfc844mr14701637f8f.21.1798117629121;
        Thu, 24 Dec 2026 05:07:09 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:07:08 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:48 +0400
Subject: [PATCH 3/6] drm/rockchip: dw_hdmi_qp: Keep the PHY initialized
 while bound
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-3-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2470; i=alchark@flipper.net;
 h=from:subject:message-id; bh=z3IVHw4xzXMLGRE31irvIuy7PSoeD9RZ/sfRCFoAjuo=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSry5tpLb/LPRFqUDWaJFGR9Y2YMW/z2ofbQ0T3ujX
 er9E2GJHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEz1KSOGf+bvTv/Q0Z23qSVH5XvHhyDtS9rz7YuWP/rV6r1i6/7ehtOMDFcXf4q
 715nPFXs5fW3FiZhKa5VfV35caTuXdpD/zhelUhYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050711_009307_C1CC415C 
X-CRM114-Status: GOOD (  13.92  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The controller depends on the supplies of its PHY for more than driving
the link: with the PHY's 0.75V rail off, EDID reads over the controller's
DDC fail, and its register accesses lock up the system, even while the
PHY itself is powered off. That is the case on hotplug, on CEC traffic
and right after a display gets disabled, as the PHY only gets powered
while a display is enabled.

Initialize the PHY for as long as the controller is bound, which keeps
the PHY supplies enabled without powering the PHY itself. Keeping the
0.75V rail on with HDMI idle costs about 4mW, as measured on an RK3576
board with a power monitor on this rail.

Release the PHY through devres rather than in unbind, so that its
supplies outlast the controller's interrupts, whose handlers access the
controller registers.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index 8ce991a5275c..033072b20438 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -605,6 +605,13 @@ static const struct of_device_id dw_hdmi_qp_rockchip_dt_ids[] = {
 };
 MODULE_DEVICE_TABLE(of, dw_hdmi_qp_rockchip_dt_ids);
 
+static void dw_hdmi_qp_rockchip_phy_exit(void *data)
+{
+	struct rockchip_hdmi_qp *hdmi = data;
+
+	phy_exit(hdmi->phy);
+}
+
 static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 				    void *data)
 {
@@ -740,6 +747,20 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to init encoder\n");
 
+	/*
+	 * The controller relies on supplies of the PHY for more than the
+	 * link itself: without them, its DDC and register accesses fail even
+	 * while the PHY is powered off. Keep the PHY initialized until the
+	 * interrupts requested by dw_hdmi_qp_bind() are freed.
+	 */
+	ret = phy_init(hdmi->phy);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to init phy\n");
+
+	ret = devm_add_action_or_reset(dev, dw_hdmi_qp_rockchip_phy_exit, hdmi);
+	if (ret)
+		return ret;
+
 	hdmi->hdmi = dw_hdmi_qp_bind(pdev, encoder, &plat_data);
 	if (IS_ERR(hdmi->hdmi))
 		return dev_err_probe(dev, PTR_ERR(hdmi->hdmi),

-- 
2.56.1


