Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4404D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P9x/SSHo;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XQ3BL4+e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=; b=P9x/SSHo1FfXh6NpC4CZWBDOn4
	BxR3WEoELHbgiTJjqKNyBgaLOx7fdI55fsx5udK+b5j3k5GOylpOGlbubsAnRd3U2rF/Lhhy2fPke
	8d8QJzZkwaMC1V/gKhRImW9Z1KeToerRHUWyCnLFHEUlXEgiXUXua4rh5zjFTtldUNe/zeMkJz85I
	NcFO9bfbSg3xVwVeI7rkUeNubdr9f5a0eyVt7JOZUXVKc3gT385RwaKhN2mcCehCXzaFNRiVMrWwZ
	nyEWZaVYMBEwXumzQF/dXuR20ngPOo8Q3txoEyKWQPwSGbMiZmo68ssuR2Ks6C6iQFkspruBu9tlR
	p0eZzMVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV5j-0000000217q-3ijR;
	Fri, 18 Dec 2026 10:21:35 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV5g-0000000216w-2fF2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:21:34 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c55ee895fc8so250548566b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589291; x=1798194091; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
        b=XQ3BL4+eAFqZVfDKDGOSS46/3YXHZJVv6cx6zPCfbcBZa9spNX7n8/ozUlEjglBrq9
         QEp7Or5oU/bcSBum4sSNN6WloFX8S/FLTVVJ3oKuRJ/Dvrc2WIg8To1xkaolsVxeCuTI
         xXvVVA5b/to2p7n4abEs6N4w7RwCwbfwwchv0fmry+8pZvHUD6mppIwAkwS4gdez/T+p
         UeZLuXrnoG7Z4ufxanrSB9l9RQIYeV0DShikky6KPPGdD+SawEDV68BscbumiZ52hXNG
         IGCx1XQaEaAxw22zdUtKG4690Olba5wUwLsSIsI1+LylWUv1FNxtq3qL8KCAE9biwyfX
         zRwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589291; x=1798194091;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
        b=l+bkdEcVNXKjEDKmNgEQzE1pST1oBqKG6tCel0gKjxWrPS2He76IQAJk/CUbdBL0sR
         hWDw3R0hDP044rUIeq4WaM+O5+5hw5JWRhmxxLEaCMTuoSAUmO3jQJNX6QRD7/f39PrI
         aF1/QmrCNmTDYS+a2VBdW1UpH2it+0mIc+8li1LxHVUULPrPkKHojnyQqdmebagQIOLq
         Va+yGSz2xDy6p8f6LfFeXeb/N1Al2jlIzehEalp/aP4zdjVuBPda4RtqACfoI7WITaoN
         txSnFdkYhD+eq9OQMqqwfUxd0+dt031ZIPYf/aQZtavoSHNPblpUqeK9CJEybsv/1MpW
         3mkg==
X-Forwarded-Encrypted: i=1; AL+hErFMy9BUZ91y9zgRuj/oRF7gHGSv1NUf33mwo7Bhw1WQckOGL82O0Sv8uJ1VMd4ghSyuJNV1PLUHmQ37kxN10rCH@lists.infradead.org
X-Gm-Message-State: AB4q+uFxr1Gnuvf4zP6k4TsAtwOkS4IZ8/aSX/jmVQkWxHZE5+0mqXWk
	niONUIuPvRML0ogp+nq1YkaDyZEHxAnn0hvnA5ub6v/gRzmuWvqdHIPWGojwpnV29ZI=
X-Gm-Gg: AZFdTZck32DOlpV+maB7CSfkX5pTDzXL+82F6mltLjPOxkziE1C1PObm43RbNiFXVrh
	VpEUiiwfBt5X204rFLV+qJJCqncBXYEHHZmLFt58JoAoocPfQTwgNIeMu7vZtKWRtcp7n0SOHur
	4Dd7/qXIAJZsRvnOZM5azOLJL9Hqaxwzl3qUy0De8oBD2tuD6vLSaeB7NoCiJ24A4BbKnxWXI8Z
	Y1t/sIxb8ZhTfO4GV2FqXH3aw2YAkMCTuJHbQiyspTWWr7kQTYYJexgQMXzj8e8hO1TtBo3UtOf
	DNHuyZulJ1rZxS5rbnzsKMEycr7o1yKcfUtmzBbqOslbDlo7EK3pr9NfUswaZk4tx6LZe003dCk
	/bz7dEdQgDQmyRnMODHI/4j9QtiaZ7fE3mhHFyvIDetp6AeroKJI4GVFlR3W50hpIsNE8yK0KsO
	q8w1b5EErByHx1c3r+PIljW6FMaUuYNmYzMDAd9S+p/PTePXXbCG0VWBlreoM/4Km0lMhHiBO8P
	q8GiVdoUemoZFMiC/crnwPQVv9D1sVWolIdQK4yTSannMYQmfDpVp0WOjNjDgiX+FPX8NjyF+cA
	6VIo0fVwa+DXeT99vS+GN+bu54cTKwSPD2A6V6DotOWOYzy30aLf0Eg2BbDHDkRrLGbVSQUJBsp
	Uc/SiFa8KX4e742zj4ka+3IWmzf+MsXn7uo1nYa6i
X-Received: by 2002:a17:907:3c8f:b0:c56:77b4:8893 with SMTP id a640c23a62f3a-c56a35c455bmr343525366b.23.1797589290841;
        Fri, 18 Dec 2026 02:21:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm252592066b.48.2026.12.18.02.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:21:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:21:29 +0000
Subject: [PATCH v3] phy: phy-google-usb: reset USB3 PHY before init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-lga-usbphy-init-v3-1-62e0ba556116@linaro.org>
X-B4-Tracking: v=1; b=H4sIACgJJWsC/3XNwQqDMAyA4VeRntdhoit2p73H2KFqqgGp0royE
 d991csYbOT0B/JlFYE8UxDXbBWeIgceXYrilImmN64jyW1qgTkqANBy6Ix8hnrqF8mOZ2kUllW
 hyFpUIl1Nniy/DvH+SN1zmEe/HA8i7Nv/VgSZpqWSclI1aLgN7Iwfz6PvxI5F/ACY/wAwAagvt
 qp1Y6CgL2DbtjfVkHx18AAAAA==
X-Change-ID: 20261119-lga-usbphy-init-a624836eff26
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_022133_075261_EDAB6DF7 
X-CRM114-Status: GOOD (  18.74  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

google_usb3_phy_init() assumes that the PHY is in reset and that the
Type-C Assist (TCA) block is in its power-on state. Neither is the
case when the driver probes for the first time on Pixel 10, where the
boot loader has used USB before: the PHY is out of reset and
operational (lane0 phystatus is low right away, whereas it takes about
12ms for a PHY that really was in reset), and the TCA has been
switched to USB already (TCA_TCPC reads 0x1).

When the PHY is initialised in that state, the soft reset of the DWC3
controller hangs in about one out of four boots on blazer (Pixel 10
Pro, 12 of 50 boots), with DCTL.CSFTRST still set seconds later:

    dwc3-google c400000.usb: DWC3 controller soft reset failed.
    dwc3-google c400000.usb: error -ETIMEDOUT: failed to initialize core

In addition, google_usb3_phy_power_on() waits for the TCA to report
that the transition to 'no connection' has completed. The TCA starts
that transition by itself after a power-on reset (TCA_TCPC resets to a
request for it). Without a power-on reset there is no such transition,
and the wait only succeeds as long as the event is still pending from
earlier. Just asserting the PHY resets before initialising the PHY is
therefore not enough: the event was gone in 8 of 32 boots then, and
powering on the PHY failed with "PoR->NC transition timeout".

So, before initialising the PHY:
* assert its resets and drop the reference clock request, which is the
  state google_usb3_phy_exit() leaves the PHY in
* clear the TCA's events and request the transition to 'no
  connection', so that google_usb3_phy_power_on() waits for a
  transition that this initialisation has caused

The resets are kept asserted for 1ms. That is the duration that has
been tested, not a documented requirement.

With this, USB came up in 20 of 20 boots on blazer, and in 25 of 25
re-probes of the controller (unbind and bind of dwc3-google).

Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: RD Babiera <rdbabiera@google.com>
Tested-by: RD Babiera <rdbabiera@google.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- add Cc: stable@vger.kernel.org because it will likely miss v7.4
- no code changes
- Link to v2: https://lore.kernel.org/r/20261209-lga-usbphy-init-v2-1-295f8b9ca13e@linaro.org

Changes in v2:
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org
---
 drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..4d70b2f1cfe3 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -8,6 +8,7 @@
 #include <linux/bitfield.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -366,6 +367,25 @@ static int google_usb3_phy_init(struct phy *_phy)
 		return 0;
 	}
 
+	/*
+	 * The PHY might be running already, e.g. because the boot loader has
+	 * used USB. Start from the state google_usb3_phy_exit() leaves it in.
+	 */
+	ret = reset_control_bulk_assert(inst->num_rsts, inst->rsts);
+	if (ret)
+		return ret;
+	set_pmgt_ref_clk_req_n(gphy, false);
+	usleep_range(1000, 2000);
+
+	/*
+	 * Request the transition to 'no connection' the TCA does by itself
+	 * after a power-on reset, and clear the events of what happened
+	 * before: google_usb3_phy_power_on() waits for it to complete.
+	 */
+	reg = readl(gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(reg, gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
+	writel(TCA_TCPC_VALID, gphy->usb3_tca_base + TCA_TCPC_OFFSET);
+
 	reg = readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_CFG1_OFFSET);
 	reg &= ~TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL;
 	reg |= FIELD_PREP(TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL,

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-lga-usbphy-init-a624836eff26

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


