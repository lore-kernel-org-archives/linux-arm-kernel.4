Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B743606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cAZyl2PK;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pYiIcktd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0ZGuD934SATtvuZy1/av7XLwe1VBI+fNXpk/hA5zZGc=; b=cAZyl2PKyHuz/c
	mSd+oSTTrHH6y6IX+0brentAHy+RgP3F6gyJNbH3V21lIqSu3/xfrJyfQcB/1/g/iGacXwLVl6Onj
	EbGtlQaMLAWWs5WCSERijc+7bc97jhUroCeXPWKEYqKCOmppwYK+8iI+zMGmWdLe3QpKBDwb0yS3a
	9q2dvGupjDiHYvS9N6a2BNgPnJ5tPoR0kSADFgg1mwHEhtPhr0J1hagj9/Ir6tomAMQyAnjj0jE9P
	1ZuhZAP4kCmETf6bApMZx1jcSwiR/QSI7g9JQ0+2dBpWeojBbUZLRqRUoV/vAJF+zZlWRAnFJjYAQ
	SSNg2bXzMsHH42vy+Hdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCMq-0000000H14T-1xGE;
	Thu, 17 Dec 2026 14:22:00 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCMm-0000000H12E-1Ujd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:21:59 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EEEA3C072A7;
	Thu, 17 Dec 2026 14:22:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 63E42604ED;
	Thu, 17 Dec 2026 14:21:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 70D98103C1EE0;
	Thu, 17 Dec 2026 15:21:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517308; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0ZGuD934SATtvuZy1/av7XLwe1VBI+fNXpk/hA5zZGc=;
	b=pYiIcktdzKNZdaoXz3VejSEWZpZoRBS8cceUIFAyIEdcdvxKs02fc8beA1u0xGoOIUC7IM
	J37wEJatJZ8MayplerBwyPtQvEI8jM7G40t9PDPkDtvmyQq4Gggm5CAyrngCJ7yO2r6ToU
	vqM7HvVKRzZyFCVV8qx08+HmHRgQsITX7dI80IPGueRYM75XnGyqAnkFll0m8NWrDCCJqm
	9zfY0LoIaNnf+lFaOaEQbu43usWjHTUswNmtNUA8z9jMsEavB8yic79WfEmsIiRGJSt3p2
	x+RjgXKnupQteIJqkEteViN2GaGH8L+br1lBnZV7ANgy6hJv2/cBEDXV8WE8hg==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 17 Dec 2026 15:21:20 +0100
Subject: [PATCH 01/23] drm/bridge: anx7625: fix bridge relinking
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-1-ef065e26b301@bootlin.com>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Jagan Teki <jagan@amarulasolutions.com>, Liu Ying <victor.liu@nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Manikandan Muralidharan <manikandan.m@microchip.com>, 
 Dharma Balasubiramani <dharma.b@microchip.com>, 
 Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Douglas Anderson <dianders@chromium.org>
Cc: Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_062156_742969_9E4FACF2 
X-CRM114-Status: GOOD (  24.15  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the DP AUX endpoint created, the DRM bridge is added and the DSI
device is attached to the DSI host. Under normal usage, these actions are
unwound on device remove, by devres actions.

However if the DP AUX endpoint is unbound and rebound (e.g. through sysfs
unbind/bind):

 - on unbind the bridge is not removed and the DSI device is not detached,
   so on final device removal the bridge will leak;
 - in rebind the bridge is added again, the DSI device is attached again
   and another instance of the DSI detach devm action is added

The devm_of_dp_aux_populate_bus() infrastructure has no provision to allow
user drivers to unwind when the DP AUX endpoint is removed. So fix this
issue by:

 - adding a flag to keep track of whether the DRM bridge was added
 - skipping re-registration on relink, based on the flag
 - add code to unwind:
   - explicitly when possible: error path in anx7625_link_bridge,
     device .remove after successful .probe
   - with a devm action for when it is not possible: probe errors after a
     successful async call to anx7625_link_bridge

These changes avoid leaks and duplicated devm actions, but do not make
relinking fully reliable: on reattach there is no check that the newly
attached AUX endpoint is still the same and has the same features. Given
the unbind/rebind use case is pretty theoretical, and fixing is would be
very complex, do not try fixing it all, and add a dev_err() if it happens,
to make users aware of the risk.

Cc: Douglas Anderson <dianders@chromium.org>
Fixes: 1464e48d69ab ("drm/bridge: anx7625: Prevent endless probe loop")
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

---

I stumbled upon this issue while working on the following patch converting
from the deprecated devm_drm_of_get_bridge() API, which would have made
this issue even worse. This is a minimal fix to avoid the worst
consequences. A full fix would probably involve changes in the
drm_dp_aux_bus.c framework, but it looks overkill and also risky as I have
no hardware to test on.
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 26 ++++++++++++++++++++++++--
 drivers/gpu/drm/bridge/analogix/anx7625.h |  1 +
 2 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index c3af88e14f8b..e9b33e2d7264 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -2765,12 +2765,28 @@ static const struct dev_pm_ops anx7625_pm_ops = {
 			   anx7625_runtime_pm_resume, NULL)
 };
 
+static void anx7625_unlink_bridge(void *data)
+{
+	struct anx7625_data *platform = data;
+
+	if (!platform->bridge_registered)
+		return;
+
+	drm_bridge_remove(&platform->bridge);
+	platform->bridge_registered = false;
+}
+
 static int anx7625_link_bridge(struct drm_dp_aux *aux)
 {
 	struct anx7625_data *platform = container_of(aux, struct anx7625_data, aux);
 	struct device *dev = aux->dev;
 	int ret;
 
+	if (platform->bridge_registered) {
+		dev_err(dev, "DP AUX endpoint relink is not reliable!\n");
+		return 0;
+	}
+
 	ret = anx7625_parse_dt_panel(dev, &platform->pdata);
 	if (ret) {
 		DRM_DEV_ERROR(dev, "fail to parse DT for panel : %d\n", ret);
@@ -2778,6 +2794,7 @@ static int anx7625_link_bridge(struct drm_dp_aux *aux)
 	}
 
 	platform->bridge.of_node = dev->of_node;
+	platform->bridge.ops = 0;
 	if (!anx7625_of_panel_on_aux_bus(dev))
 		platform->bridge.ops |= DRM_BRIDGE_OP_EDID;
 	if (!platform->pdata.panel_bridge || !anx7625_of_panel_on_aux_bus(dev))
@@ -2788,11 +2805,12 @@ static int anx7625_link_bridge(struct drm_dp_aux *aux)
 	platform->bridge.support_hdcp = true;
 
 	drm_bridge_add(&platform->bridge);
+	platform->bridge_registered = true;
 
 	if (!platform->pdata.is_dpi) {
 		ret = anx7625_attach_dsi(platform);
 		if (ret)
-			drm_bridge_remove(&platform->bridge);
+			anx7625_unlink_bridge(platform);
 	}
 
 	return ret;
@@ -2822,6 +2840,10 @@ static int anx7625_i2c_probe(struct i2c_client *client)
 	platform->dev = &client->dev;
 	i2c_set_clientdata(client, platform);
 
+	ret = devm_add_action_or_reset(dev, anx7625_unlink_bridge, platform);
+	if (ret)
+		return ret;
+
 	pdata->supplies[0].supply = "vdd10";
 	pdata->supplies[1].supply = "vdd18";
 	pdata->supplies[2].supply = "vdd33";
@@ -2975,7 +2997,7 @@ static void anx7625_i2c_remove(struct i2c_client *client)
 
 	anx7625_typec_unregister(platform);
 
-	drm_bridge_remove(&platform->bridge);
+	anx7625_unlink_bridge(platform);
 
 	if (platform->pdata.intp_irq)
 		destroy_workqueue(platform->workqueue);
diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.h b/drivers/gpu/drm/bridge/analogix/anx7625.h
index 957d234ec07c..f2f2f882e1dc 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.h
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.h
@@ -504,6 +504,7 @@ struct anx7625_data {
 	struct display_timing dt;
 	u8 display_timing_valid;
 	struct drm_bridge bridge;
+	bool bridge_registered;
 	u8 bridge_attached;
 	struct drm_connector *connector;
 	struct mipi_dsi_device *dsi;

-- 
2.56.1


