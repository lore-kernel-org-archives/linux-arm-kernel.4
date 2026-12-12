Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81096606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 18:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hFOODNr+;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=K3H3wLjl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NePC2UCDjUAHGXUxNarLO61KlIaDKsJMlFq1q/ywUT8=; b=hFOODNr+0BM/H8
	1rFedHCIex5caO04n6KskCXkUAhaQtxSchZZcox4MS+N0Gy9eHEubaIErGyprXPw6rLceV7lKBQX/
	e56UgMqYo05tP/Rgt8+HqsHrPj+z45FkLQ2wBz7KrEIamDWM35f7LdtQRmtaYlD2nCjg36O2zMX0M
	0ng9d//qHpZwsxFIDr1tf2fRi39tIQCZ2PlN6OvxgH5XOrw0UNITLBGPgBEy42dkv/eANBZUOdrOr
	HXcVE7rJbdDLHVryhewuHR1YTxZOyEUhFaBcZ7CEXNpVcDgGanNxJ2v8dPXinmx3HNpCFYuFmGHzM
	ZHByQe/OcBqp4CSRriPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRni-00000003QAx-3KRL;
	Sat, 12 Dec 2026 18:26:31 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRnW-00000003Pl8-0fv6;
	Sat, 12 Dec 2026 18:26:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797099970;
	bh=c1HMAJw6qubAAv2t208Db+xpphtkzyB1kBjJ2ZbiJtg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=K3H3wLjlPzN6UibcNrWCeIEiMSNpLZqZoDjvnrkt4Ch46+gX10SgmDUHHe0o6Bqd0
	 +anLrrp5K0QnTD0SDNYn5RUGPW5foYT0PFD1ThH5oH8U/FXYtN8MSc52/h7OSYrMUG
	 J3gCDTqzAyCVZY+SrX/LLUJ+lcm8L4iEQ0tMcGpqS70bNgRDwvgZaegdlURX+uigdR
	 ErQ1wdepb7ShYaFaE4b8/XrspQfs6IHrqe5SzuBMLyhLZpXoPl+mNwrQkD/2KCyoln
	 qo0mbOwyDKoQowORJFtwD7sp8BxmLiIxnMGIFdBWfzCJy6Bt9+k9eMCgcoys5ektgr
	 6o+byMHDfnnRg==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D40C417E3C9E;
	Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id 2B5A248004E; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Sat, 12 Dec 2026 19:25:57 +0100
Subject: [PATCH v13 10/23] drm/bridge: synopsys: dw-dp: Add follow-up
 bridge support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-10-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3286;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=c1HMAJw6qubAAv2t208Db+xpphtkzyB1kBjJ2ZbiJtg=;
 b=kA0DAAoB2O7X88g7+poByyZiAGsdkcCjiJsug7frguA4aRUn+1eVwK7CLIM2Y9mZVO9nH2xar
 IkCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PIO/qaiuYP/2xr
 C69BAqNGG+zwPZFUpxjDQwNaX/J6JoMeJZOQtFC5WnuAetwMcX1EDLvOxrwUn1l+kz/WYOzeoWT
 VR9fVavpPlIlLDmP9TCUzWoBqTfD85F1biCm3L03aBW9BiC2+pAwmpEXCtERM56a32hJiae+e1R
 5QF6WiQL0Coe0aeYY08EphVfPHcCenVVeAkDyMqdsNKt4rVl5j+bTX8jSiQkNR/YfZcp7f0cxqo
 kRNK2L/oLnzxryE428z7UeRjUOIXSSCbYkZEsZrKeeF0O+814H0y3ufGdqNcpcIoX03ZEDEuHCi
 5R1TeFyZ8j+p95Ix1mpy8Su9latCQ7N8JpNbstS7vFumhCN3HVK8sd8nQkOnXBaxjvwpjX8MCjA
 KWWcGD2Hs42+n47bPWCK+o3PGcGxMD451feHET+3MfYpvoeOkTLyxNMiFwY4DObIQ/7aqn8Yrwy
 UHUoUMTEeDGuUkGzAnNaFlCMGNo1rJeJJkZ5sXscxUyka1DIbtHiJaBVtmMXtUJ/5yuhLR1IonJ
 YrHWM20Xow51F0Psqtn5+IRAuHMY3vndXo0HH2/Gh6t1/cCSirOSXn/hj/XMCYvhtW3/ErXTfIW
 9ni3F//AFTuBSRNI9kZHP4ShSv4/ZG6hfMzCILEEdxKFeGz8MzPF/wDyEe6eC5pF7poRBuAHso3
 9Ztn9
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_102618_405321_E978BA9E 
X-CRM114-Status: GOOD (  14.88  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support to use USB-C connectors with the DP altmode helper code on
devicetree based platforms. To get this working there must be a DRM
bridge chain from the DisplayPort controller to the USB-C connector.
E.g. on Rockchip RK3576:

root@rk3576 # cat /sys/kernel/debug/dri/0/encoder-0/bridges
bridge[0]: dw_dp_bridge_funcs
        refcount: 7
        type: [10] DP
        OF: /soc/dp@27e40000:rockchip,rk3576-dp
        ops: [0x47] detect edid hpd
bridge[1]: drm_aux_bridge_funcs
        refcount: 4
        type: [0] Unknown
        OF: /soc/phy@2b010000:rockchip,rk3576-usbdp-phy
        ops: [0x0]
bridge[2]: drm_aux_hpd_bridge_funcs
        refcount: 5
        type: [10] DP
        OF: /soc/i2c@2ac50000/typec-portc@22/connector:usb-c-connector
        ops: [0x4] hpd

It's fine to fatally error out when there is no follow-up bridge
as the Rockchip Designware Displayport controller is the only
user of the bridge helper and has the port marked as required
in its binding.

Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Tested-by: Igor Paunovic <royalnet026@gmail.com> # Orange Pi 5+
Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 drivers/gpu/drm/bridge/synopsys/dw-dp.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
index 136032d44100..7d4bd9ef5d09 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
@@ -327,6 +327,7 @@ struct dw_dp {
 
 	struct dw_dp_link link;
 	struct dw_dp_plat_data plat_data;
+	struct drm_bridge *next_bridge;
 	u8 pixel_mode;
 
 	DECLARE_BITMAP(sdp_reg_bank, SDP_REG_BANK_SIZE);
@@ -1894,7 +1895,21 @@ static int dw_dp_bridge_attach(struct drm_bridge *bridge,
 	enable_work(&dp->hpd_work);
 	enable_irq(dp->irq);
 
+	ret = drm_bridge_attach(encoder, dp->next_bridge, bridge,
+				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+	if (ret) {
+		dev_err(dev, "Failed to attach next bridge: %d\n", ret);
+		goto err_disable;
+	}
+
 	return 0;
+
+err_disable:
+	disable_work_sync(&dp->hpd_work);
+	drm_dp_aux_unregister(&dp->aux);
+	disable_irq(dp->irq);
+
+	return ret;
 }
 
 static void dw_dp_bridge_detach(struct drm_bridge *bridge)
@@ -2054,6 +2069,13 @@ int dw_dp_bind(struct dw_dp *dp, struct drm_encoder *encoder)
 }
 EXPORT_SYMBOL_GPL(dw_dp_bind);
 
+static void dw_dp_put_next_bridge(void *data)
+{
+	struct dw_dp *dp = data;
+
+	drm_bridge_put(dp->next_bridge);
+}
+
 static void dw_dp_phy_exit(void *data)
 {
 	struct dw_dp *dp = data;
@@ -2150,6 +2172,16 @@ struct dw_dp *dw_dp_probe(struct platform_device *pdev, const struct dw_dp_plat_
 	if (ret)
 		return ERR_PTR(ret);
 
+	dp->next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
+	if (IS_ERR(dp->next_bridge)) {
+		dev_err_probe(dev, PTR_ERR(dp->next_bridge), "failed to get follow-up bridge\n");
+		return ERR_CAST(dp->next_bridge);
+	}
+
+	ret = devm_add_action_or_reset(dev, dw_dp_put_next_bridge, dp);
+	if (ret)
+		return ERR_PTR(ret);
+
 	dw_dp_init_hw(dp);
 
 	ret = phy_init(dp->phy);

-- 
2.53.0


