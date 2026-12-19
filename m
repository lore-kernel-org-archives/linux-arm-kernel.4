Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E230606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IELfvMkl;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SajKPQz8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hM1SYCfOMw7C+SSAKwnQZHFvg40lf0knldSyAfhi/88=; b=IELfvMkl/dSdEN
	KsCFI3LICwJC0WaZ9A+9y6RHSbv5OU6qqBA/QE2iEIHxFFwDVuvBZzx3SxOQM7Of8+d+P1On3DT1N
	/9Kvu3rQX4WP41ki3teZ4qRsBeu3w78bMNtyWCXmzxArXv7H2r1zELzGUkYLMr1lUIj9GSGn/vuMX
	DFpBQT2tnkaJHxH0XZjR6NJd8+LiETC80I/VGpZh3KXK6xMwqiPbUrDkcaulDLLpILkn4uf5F0KVw
	kK+xIir8Kwliu0nuQ0b7YzXJXuBvpEvoT51Wk26j83eyylg2gdDhvi0zqbn+xlO42mubvryw3kvdQ
	cLf+8jnrDaNO5vilsCKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqZr-00000004TOw-1zh9;
	Sat, 19 Dec 2026 09:18:07 +0000
Received: from azure-sdnproxy.icoremail.net ([13.75.44.102])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqZn-00000004TNE-1Xg4;
	Sat, 19 Dec 2026 09:18:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=hM1SYCfOMw7C+SSAKwnQZHFvg40lf0knld
	SyAfhi/88=; b=SajKPQz88gxHPW2cnPcCtUgJLo2AWIkYVv6PKjdwVk0GdQEVRV
	Wf04W8bz5KEkKkN+UYStQgtVhoHVOlTGYWw0E7EWqgL3LD1JV/KUUHIU8srnxRx5
	azBwJyLsIiL9R0f/CxemxCkzkxsrKCkWmUjIDiVs23Img3REPzwHoTNAo=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAnsr3ESyZr5WQCAA--.6525S4;
	Sat, 19 Dec 2026 17:17:57 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] usb: dwc3: meson: g12a: disable vbus on removal
Date: Sat, 19 Dec 2026 17:17:59 +0800
Message-ID: <179767187946.6360.8025759292900973377@mail.zgclab.edu.cn>
In-Reply-To: <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
References: <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: yAQGZQAnsr3ESyZr5WQCAA--.6525S4
X-Coremail-Antispam: 1UD129KBjvJXoWxZFWUuFyfWF1ftF4UGw4rKrg_yoW5CFyDp3
	y7Xr95Kw1kZF92va1DCr1UuFyrJwsxKa48KFyxGwn3Ww1akF1UXryIga45ZF95JrZ5t3Wa
	y390v3Z5Zr4DXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x
	02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GFWl42xK82IYc2Ij
	64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x
	8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE
	2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42
	xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF
	7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUkvztDUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgIGD2slsS91xAAAso
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_011803_869915_3781B99C 
X-CRM114-Status: GOOD (  15.30  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vbus regulator enabled by probe() is never disabled on removal, so
VBUS stays powered after unbind. Enable it only in host mode and disable it
in the same condition on removal, matching dwc3_meson_g12a_suspend(). This
also fixes the peripheral case, where probe() enabled the regulator even
though a device port must not drive VBUS, and avoids a second disable
because otg_mode_set() already disables it when switching to device mode.

Fixes: c99993376f72 ("usb: dwc3: Add Amlogic G12A DWC3 glue")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v4:
- Drop the inaccurate pm_runtime_disable() claim from the commit message.
  dwc3_meson_g12a_suspend() is a system-sleep callback never invoked on
  removal, and the runtime-suspend path disables only the clocks (Sashiko
  AI review).
Changes in v3:
- Enable vbus only in host mode, so the peripheral (USB_DR_MODE_PERIPHERAL)
  dr_mode case no longer enables it and the remove path's disable matches
  (Sashiko AI review).
- Ordered after the free-irq patch, which removes the race between the
  vbus disable and the OTG ID interrupt handler (Sashiko AI review).
Changes in v2:
- Guard the disable with priv->otg_phy_mode == PHY_MODE_USB_HOST, matching
  dwc3_meson_g12a_suspend(), so remove() does not disable vbus a second
  time after dwc3_meson_g12a_otg_mode_set() already did when switching to
  device mode (Sashiko AI review).
Changes in v1:
- Disable the vbus regulator unconditionally in the remove path.

 drivers/usb/dwc3/dwc3-meson-g12a.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-meson-g12a.c b/drivers/usb/dwc3/dwc3-meson-g12a.c
index b30c3478e82c..b983b4af7492 100644
--- a/drivers/usb/dwc3/dwc3-meson-g12a.c
+++ b/drivers/usb/dwc3/dwc3-meson-g12a.c
@@ -755,12 +755,6 @@ static int dwc3_meson_g12a_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_rearm;
 
-	if (priv->vbus) {
-		ret = regulator_enable(priv->vbus);
-		if (ret)
-			goto err_rearm;
-	}
-
 	/* Get dr_mode */
 	priv->otg_mode = usb_get_dr_mode(dev);
 
@@ -769,6 +763,12 @@ static int dwc3_meson_g12a_probe(struct platform_device *pdev)
 	else
 		priv->otg_phy_mode = PHY_MODE_USB_HOST;
 
+	if (priv->vbus && priv->otg_phy_mode == PHY_MODE_USB_HOST) {
+		ret = regulator_enable(priv->vbus);
+		if (ret)
+			goto err_rearm;
+	}
+
 	ret = priv->drvdata->usb_init(priv);
 	if (ret)
 		goto err_disable_regulator;
@@ -819,7 +819,7 @@ static int dwc3_meson_g12a_probe(struct platform_device *pdev)
 		phy_exit(priv->phys[i]);
 
 err_disable_regulator:
-	if (priv->vbus)
+	if (priv->vbus && priv->otg_phy_mode == PHY_MODE_USB_HOST)
 		regulator_disable(priv->vbus);
 
 err_rearm:
@@ -858,6 +858,9 @@ static void dwc3_meson_g12a_remove(struct platform_device *pdev)
 		phy_exit(priv->phys[i]);
 	}
 
+	if (priv->vbus && priv->otg_phy_mode == PHY_MODE_USB_HOST)
+		regulator_disable(priv->vbus);
+
 	pm_runtime_disable(dev);
 	pm_runtime_put_noidle(dev);
 	pm_runtime_set_suspended(dev);


