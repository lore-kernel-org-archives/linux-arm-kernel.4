Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA06606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w1rh7atJ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LxsQf39v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n9X9xRRh4BE8haYxqfLm1gt1qjQsFuYgvylfEdkGBFk=; b=w1rh7atJ9Go+qIxbEzpcmneSTh
	SzNKGwM7yqo8fvDS2/nTQ4z+Hyvg4OMhU7lBX9kzVOv0mRD20Xg71xaEqoxnhtZVWiZ+pDmf5n4gP
	z0GmVm39xSnOeD9vdTGK23zVi20bzynR7GHZTrXBTfMUszMdXL0VYXXcv3+EJoYgxsBCq47t6Ggpk
	+JcgC5astHgQ+J9hxnjxFuixadnTEjA21goqbZz7dLPTh+rdng2LEJWPcJgpfISLgJQTGJ2UG/0tq
	490auxER3cijJZGVJ/J09nu4jUQAPeIeFuYg2bpiVebdfkalTxBNLApbCd9UUH6amjzzZBVWaHPx0
	iwsFJFEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLfP-0000000Csay-1ixK;
	Wed, 09 Dec 2026 17:41:23 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLfM-0000000CsZw-06y8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:41:21 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so8826195e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 09:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796838077; x=1797442877; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n9X9xRRh4BE8haYxqfLm1gt1qjQsFuYgvylfEdkGBFk=;
        b=LxsQf39vZvEyKoNPWoJ7YMsn9ENVUcKhQciVMQ333ebRyv7Te1+LiQevAmIMGTaCxV
         lY3YuBUS8wA0wsegWRNhLyKQ+fZAOBwXOvyaUU5aObEs3B1yc7OXyStwKa7JL+KI7YXm
         1hVXao7BcjnoFho5M1AClAEUnzT7pHNT6Jl3dwqgJyNZA9fhwBZXcLqpkERrHdQKBntx
         3D/4FiKnEApI5s4rV8I6SWXgMzz/xHJwTtccnpybzQNY3AT7CRdbL4C12mSPB1upAgVj
         9fkphMThqUXVYXqzp/5d50TMsNHa0brJp4DvgRAw41m7gZeaPGqCanx1a/Sh8N3W7rV2
         BLOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838077; x=1797442877;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n9X9xRRh4BE8haYxqfLm1gt1qjQsFuYgvylfEdkGBFk=;
        b=DxeQOuZYaSVqeu+pzR7Kyk4RfuHGakPkOEBngpyEmS8wzhMC9nuBdiWoMkPFjCG/98
         J5NABE6UZWAOhlnqq0zLGNzCqg3RM7GBVqEc8YKHhCW2dFHnK93cSKBb88u85x9hd0RM
         xA4MYkm7eq3yA2OwKSzifDCdKTF1P8sR7oOm2NpfHrbYNzodQEOGF1CofXl9iub3pL52
         fdsoi8ylPanazH/J8yabfh+/n6kqRDYPCqqIDRZBjS7PZu5o/TrX7njXVlbAGu624Tze
         FzNDvOds2qHYo7c5lGrT/iG31n9ocdqA8iVhrNEvy6gNh02KbeDIxsNlpRRGQp2KYE27
         6mIA==
X-Forwarded-Encrypted: i=1; AL+hErGCESHmmqGkjfqkiMiL249tf+sUG2/WMVZBZTMYbiFqWKjwxRVkCT0wavlNoNDcA5U7qj9ArXM7eB8bf2WlqY7w@lists.infradead.org
X-Gm-Message-State: APuU4Z9OydZWAbiTl7O9IvvUHhsl1quhEUYK4fuWw+IayGX/okjmiHP7
	THIIw1ak84R+PyduOaSBfeHZFsIr78HKNFWUT7a7uuMl8uyMzTnZ9XBHDJxboS2gehU=
X-Gm-Gg: AZFdTZfDj2S8SbfEwOUx2mRSrHV+wy8xJ0hYW4Tw6rN29bJHB30/zUKmlaPPDwaGo5f
	UlOvlst+O0byfcar0ZyYJTasCa1n5zTVwzNjSrWXw5Ze46giILh7ddqwOhSUI54xfa9WUhJtG45
	oaCxY3+g7KiOFZkidl0HPqlvQGlkeePug4/PGArjHZaPdSmaU+jEBmof5JUoSOwmufS+Zqubqcl
	UDD/ZamCoKx+zdXqxnPKIzGa0/XODNJ3HWaeU60D9UDSXcAUf0U7lx4mci7TbmQz9E5zKfTzjCt
	wPhHGMxahQ8Bxmoc9F1zBsOd0nvp+uwADOluiqoJF8nEj2bIX4g5558pV83PuQ2uqEKVtfzAqOE
	ezkdYWXUiZfGQ/RPpKJeWfetYwfSn0IA2xu2kNnxcqNv40OvzVJz8tx6F4RfcjWAnecVbYT7idk
	aVQEL3G2nhGEfkDl86payr2v3iiublThyuDsYqvUAi9JkZp+KeHoePZWHrROpe4G87UmlmbZM8Y
	m9MkNqSbzqO7+IG4QA4C6ruEQvcxJtLe0k1C3//uh9PWnPeEVLJiJTPy+2GmJR/+DdQ83ktzotF
	u2c4qmE9eC2RJb2f+93bVKJQxJwHLzhvABW86Q==
X-Received: by 2002:a05:600c:c4a4:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bc0ed28519mr71805595e9.27.1796838077580;
        Wed, 09 Dec 2026 09:41:17 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm2373735e9.9.2026.12.09.09.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:41:17 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Wed, 09 Dec 2026 17:41:11 +0000
Subject: [PATCH] pmdomain: imx8mp-blk-ctrl: Fix HDMIMIX hang due to adb400
 left out of reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-imx8mp-hdmimix-adb400-reset-v1-1-48b55f32ae89@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHESaXKV0Ec1YZxEriUhAv
 LvQd4B3oWoxrQh0oehp1X4bAvUdYV7j9lW2hEAQJ2MvzrPl9so7rylbtsYxTYNzXLTqwSo+joO
 XuOiEjrAXXaz99/fnvh+qQyZLbQAAAA==
X-Change-ID: 20261209-imx8mp-hdmimix-adb400-reset-e29a6492afeb
To: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Lucas Stach <l.stach@pengutronix.de>
Cc: linux-pm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_094120_102400_D3B987DE 
X-CRM114-Status: GOOD (  20.93  )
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

The i.MX8MP HDMI BLK-CTRL controls the HDMIMIX blocks reset lines
including the ADB400 bus bridge. The BLK-CTRL bus power notifier takes
the ADB400 out of reset for each power up, but nothing asserts the reset
again. The resets also keep their state while the HDMIMIX power domain
is off.

This means that on a subsequent power up, imx_pgc_power_up() runs with
the ADB400 unexpectedly out of reset, which can hang the whole SoC.

Move the reset to the PRE_ON stage, with the required clocks also
enabled for register access, so that the GPC power on request operates
from the expected state. This is consistent with the sequence in NXP's
imx_gpc_pm_domain_enable() TF-A implementation.

Fixes frequent hangs during boot and HDMIMIX runtime power management on
FRDM-i.MX8MP.

Fixes: e3442022f543 ("soc: imx: add i.MX8MP HDMI blk-ctrl")
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 32 ++++++++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
index 212d491c75e4..7c8c855bc30f 100644
--- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
@@ -35,6 +35,8 @@
 
 struct imx8mp_blk_ctrl_domain;
 
+#define BUS_MAX_CLKS 2
+
 struct imx8mp_blk_ctrl {
 	struct device *dev;
 	struct notifier_block power_nb;
@@ -44,6 +46,8 @@ struct imx8mp_blk_ctrl {
 	struct genpd_onecell_data onecell_data;
 	void (*power_off) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	void (*power_on) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
+	struct clk_bulk_data bus_clks[BUS_MAX_CLKS];
+	int num_bus_clks;
 };
 
 struct imx8mp_blk_ctrl_domain_data {
@@ -78,7 +82,9 @@ struct imx8mp_blk_ctrl_data {
 	void (*power_off) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	void (*power_on) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	const struct imx8mp_blk_ctrl_domain_data *domains;
+	const char * const *bus_clk_names;
 	int num_domains;
+	int num_bus_clks;
 };
 
 static inline struct imx8mp_blk_ctrl_domain *
@@ -420,16 +426,24 @@ static int imx8mp_hdmi_power_notifier(struct notifier_block *nb,
 	struct imx8mp_blk_ctrl *bc = container_of(nb, struct imx8mp_blk_ctrl,
 						 power_nb);
 
+	if (action == GENPD_NOTIFY_PRE_ON) {
+		/* Ensure resets are asserted before GPC power up. */
+		if (clk_bulk_prepare_enable(bc->num_bus_clks, bc->bus_clks))
+			return NOTIFY_BAD;
+		regmap_write(bc->regmap, HDMI_RTX_RESET_CTL0, 0x0);
+		clk_bulk_disable_unprepare(bc->num_bus_clks, bc->bus_clks);
+		return NOTIFY_OK;
+	}
+
 	if (action != GENPD_NOTIFY_ON)
 		return NOTIFY_OK;
 
 	/*
 	 * Contrary to other blk-ctrls the reset and clock don't clear when the
-	 * power domain is powered down. To ensure the proper reset pulsing,
-	 * first clear them all to asserted state, then enable the bus clocks
-	 * and then release the ADB reset.
+	 * power domain is powered down. To ensure proper reset pulsing,
+	 * the resets were asserted on PRE_ON, next we clear the clocks to gated
+	 * state, then enable the bus clocks and then release the ADB reset.
 	 */
-	regmap_write(bc->regmap, HDMI_RTX_RESET_CTL0, 0x0);
 	regmap_write(bc->regmap, HDMI_RTX_CLK_CTL0, 0x0);
 	regmap_write(bc->regmap, HDMI_RTX_CLK_CTL1, 0x0);
 	regmap_set_bits(bc->regmap, HDMI_RTX_CLK_CTL0,
@@ -514,6 +528,8 @@ static const struct imx8mp_blk_ctrl_data imx8mp_hdmi_blk_ctl_dev_data = {
 	.power_on = imx8mp_hdmi_blk_ctrl_power_on,
 	.power_off = imx8mp_hdmi_blk_ctrl_power_off,
 	.power_notifier_fn = imx8mp_hdmi_power_notifier,
+	.bus_clk_names = (const char *[]){ "apb", "axi" },
+	.num_bus_clks = 2,
 	.domains = imx8mp_hdmi_domain_data,
 	.num_domains = ARRAY_SIZE(imx8mp_hdmi_domain_data),
 };
@@ -652,6 +668,14 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 	if (!bc->onecell_data.domains)
 		return -ENOMEM;
 
+	bc->num_bus_clks = bc_data->num_bus_clks;
+	for (i = 0; i < bc->num_bus_clks; i++)
+		bc->bus_clks[i].id = bc_data->bus_clk_names[i];
+
+	ret = devm_clk_bulk_get(dev, bc->num_bus_clks, bc->bus_clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get bus clocks\n");
+
 	bc->bus_power_dev = dev_pm_domain_attach_by_name(dev, "bus");
 	if (IS_ERR(bc->bus_power_dev))
 		return dev_err_probe(dev, PTR_ERR(bc->bus_power_dev),

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-imx8mp-hdmimix-adb400-reset-e29a6492afeb

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>


