Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29353606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 22:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+NQK8f+;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=mNwF9CUX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kiBi00aqjy4lVkLAeb2tMMN9FDuWLs0pm3lqfJRj5gU=; b=X+NQK8f+xDNNGqgwoRiHvFfeeE
	EX3wPaE6/5APCJ6g+UywpAvRIRmObluwLctkOk95iA/RdJowLxocvjn0N00X9GvBbcQo134PSWRNF
	Chj8wcJpOHyJkQRMkotcdz0ZFQQvOXiZ6oc0eOwI8WHOzYpxbCHgAzx6MiF7NpiLPE3u1gPFk6oGX
	332YwGHyx6Xh6HbHIL7pc1G5Nlz4PyWfCOmdOOWCSsQO1BJkJetKFZJhvhJ29fmpS2l3MTonean4r
	dp/mL5YAgfQ3+j4ugLl6qrCC5l1iroGDN7MCEIdCF3qzFM+3qiTR2gHnp5aeRIkr9oKyKOyA6rkpJ
	n6rouGRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdx8c-0000000FGlK-40CN;
	Wed, 16 Dec 2026 22:06:21 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdx8a-0000000FGki-0wOs;
	Wed, 16 Dec 2026 22:06:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797458773;
	bh=u9riq8K9qujqXRJc+ssyVIB3Qd+PSiKXHKO7keUqNEQ=;
	h=From:Date:Subject:To:Cc:From;
	b=mNwF9CUX5MjcjD4+Z+ZlC368OBQi6uW7ZBhJ1mxCiKciA+9hcGywSUuGSNf2sC9aG
	 MFTzaeivKbw+oaDWQluw9h6K2CI5+X8GPxGcGAOLVw+m6DepjHWc9CqC1l6/OA5bd4
	 hdU0JgY75zNLZML2E6laIieRQ/ii5i9ErilDyp15zK3QqR91gDDReEWSAgXd0RGn04
	 V76mv5tXCeRn4YsUjhhtdEtagBLBsQxIszGkfL8hdMfVsGC3068iHYSklbouArfhZe
	 ry26D1od3051SUIGngWWsLKSyr9IJ3NDBk92B7o41gwrvqH3dWqNBoBYewvbG1ZEfo
	 4vB3I/WkKQYXw==
Received: from jupiter.universe (unknown [100.64.1.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: sre)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0B62D17E0634;
	Wed, 16 Dec 2026 23:06:13 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
	id B64B548002C; Wed, 16 Dec 2026 23:06:12 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Date: Wed, 16 Dec 2026 23:06:01 +0100
Subject: [PATCH v2] usb: dwc3: rockchip: fix gadget mode connection post
 PHY reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-dwc3-rockchip-fix-gadget-after-reset-v2-1-42d7f8899739@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WOQQ6CMBREr0K69htaChhX3sOwaH8/UEVK2ooaw
 t0teAJ385KXmVlYIG8psHO2ME+zDdaNCcQhY9irsSOwJjETuai44CWYFxbgHd6xtxO09g2dMh1
 FUG0kD55CyrWsDFcksdY5S1WTp2TuM9fmx+Gpb4Rx696M3obo/Gf/MfPN+3Ny5sBB5pL4qeSFV
 uKCbhiUdl4d0T1Ys67rF1BCOu/uAAAA
X-Change-ID: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: Alexey Charkov <alchark@flipper.net>, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 kernel@collabora.com, Sebastian Reichel <sebastian.reichel@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6242;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=u9riq8K9qujqXRJc+ssyVIB3Qd+PSiKXHKO7keUqNEQ=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsjC1TEtbZtmWnL+2IJR4PqPsCMm5qErbUGH
 lL1261qixesd4kCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrIwtUAAoJENju1/PI
 O/qatDIP/35laagE1y2CcVOVsBbltoGUAxJI59TQ7YeIlJ44LPs8Dt4v4p7eVp3KAkr/Plh6T4V
 y6GW1gkxJJnVdfQFfThrDSNgQHdZ6mginHqSAcTXb2LDzyriofgF3z+mY00Z9Ipv6JF4CIR2Kp0
 hzePm8mTO+ZAF8H6mQO9+6yhc9zJQnPHDP9QdDkmA8JDQ6dq4hi4vlbzONWy/9YL57Gk1nAGFyJ
 KxXrsKCRrO+sGC3JmLJMb8PauG4GSA1D4PdtECvuEucAfuBxwc7PBG61qEAgHP1Vjq6+bRWvoIm
 A5rug/w0HZuS9dUaX3gAexDaGBmSHKQisDm/2bKXQSzjFdt+7J2hesbk04shN13oL4xSz+9omlN
 JcR7jVy8LjMqS8V2K2r+L2ENIEA3MBbvONWDvV1UyZDs9T75j3Kf484olccjlqq7KrKuXa19Y6+
 aSKdWIQ2xo09RS5BDiXG03LknL7P7rOlqT2AFPJoUgDSpxzgFAqLiXU9AHNKt5XKpO/cZaxxglE
 E2gHyBdgW/xN/vLXK8O87muL+21GyEG5qmdNV/mcalaS/f7FqvwSdee4UnZBodR5E1AbH2mp2SK
 SDc1M31LiXo7vMQCp1Kc4bMhHOhpUJjJ9pO5Q+DQauXW1TDw/dwrDFnabMcyl5HAicbnyojM66w
 rRqBVbrpdhypSJpFAjlksHw==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_140616_585186_E8DA94AA 
X-CRM114-Status: GOOD (  22.55  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gadget mode does not come back automatically when replugging the USB-C
cable in swapped orientation due to the involved PHY reset.

The problem is that the port ends up in SS.Disabled during the reset and
does not recover from that. A falling VBUS edge generates a disconnect
event and dwc3's disconnect handler then moves it back to Rx.Detect.
Such an edge can for example be generated by forcing the software
controlled PHY VBUS signal.

But having to force VBUS on, then off and then back on again makes no
sense when we can just bring the state machine into a good state
manually. This also avoids the necessary wait times for the VBUS
changes.

Add a new helper function to the dwc3 core for this, so that the glue
code does not need to poke into dwc3 gadget internals and the
requirements are documented.

Fixes: 23223c5c41b0 ("usb: dwc3: rockchip: add USBDP PHY reset quirk")
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
In v19 of the Rockchip glue driver I've dropped the gadget mode fix to
speed up processing of the main problem fix. The gadget mode fix
contained in [v18] was completely different from this fix, as I figured
out the actual root cause in the meantime (see patch description).

[v18] https://lore.kernel.org/all/20261021-b4-rockchip-dwc3-rockchip-glue-v18-7-60000d03fca2@collabora.com/

Considering the patch is different I started at PATCHv1 again. IMHO it
is something for the 7.5 cycle (i.e. fixes branch)

I will work on the other comments on v19 post-work separately, as these
are fine for the normal (for-next branch) and independent of this fix.
But the Sashiko feedback nicely shows it would be good to have the
__must_hold annotations for some better locking analysis :)

Changes in v2:
- Link to v1: https://patch.msgid.link/20261215-dwc3-rockchip-fix-gadget-after-reset-v1-1-404e18513ba2@collabora.com
- Check DWC3_GSTS register instead of current_dr_role (Sashiko)
- Check that state is DWC3_LINK_STATE_SS_DIS (Sashiko)
- Create a dwc3 helper function for the state recovery (Sashiko)
- No special handling for disabled/failed PHY (Sashiko), as the
  SS.Disabled check limits this to links that are already stuck
- Do not fix race condition reported by Sashiko, this is a pre-existing
  issue in dwc3_gadget_run_stop(), that should be fixed separately
---
 drivers/usb/dwc3/core.h          |  3 +++
 drivers/usb/dwc3/dwc3-rockchip.c |  2 ++
 drivers/usb/dwc3/gadget.c        | 20 ++++++++++++++++++++
 drivers/usb/dwc3/glue.h          | 14 ++++++++++++++
 4 files changed, 39 insertions(+)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 75715b7e85cc..090a7879c6ee 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1715,6 +1715,7 @@ void dwc3_gadget_exit(struct dwc3 *dwc);
 int dwc3_gadget_set_test_mode(struct dwc3 *dwc, int mode);
 int dwc3_gadget_get_link_state(struct dwc3 *dwc);
 int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state);
+void dwc3_gadget_recover_ss_link(struct dwc3 *dwc);
 int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned int cmd,
 		struct dwc3_gadget_ep_cmd_params *params);
 int dwc3_send_gadget_generic_command(struct dwc3 *dwc, unsigned int cmd,
@@ -1734,6 +1735,8 @@ static inline int dwc3_gadget_get_link_state(struct dwc3 *dwc)
 static inline int dwc3_gadget_set_link_state(struct dwc3 *dwc,
 		enum dwc3_link_state state)
 { return 0; }
+static inline void dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
+{ }
 
 static inline int dwc3_send_gadget_ep_cmd(struct dwc3_ep *dep, unsigned int cmd,
 		struct dwc3_gadget_ep_cmd_params *params)
diff --git a/drivers/usb/dwc3/dwc3-rockchip.c b/drivers/usb/dwc3/dwc3-rockchip.c
index 25bf2794c1fc..b0cc10d48c56 100644
--- a/drivers/usb/dwc3/dwc3-rockchip.c
+++ b/drivers/usb/dwc3/dwc3-rockchip.c
@@ -66,6 +66,8 @@ static void dwc3_rockchip_phy_post_reset(struct dwc3_rockchip *dwc_rk, int port)
 			reg = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(port));
 			reg &= ~DWC3_GUSB3PIPECTL_PHYSOFTRST;
 			dwc3_writel(dwc, DWC3_GUSB3PIPECTL(port), reg);
+
+			dwc3_gadget_recover_ss_link(dwc);
 		}
 	}
 
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 702cbc8475a8..0168fe3b8ff5 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -140,6 +140,26 @@ int dwc3_gadget_set_link_state(struct dwc3 *dwc, enum dwc3_link_state state)
 	return -ETIMEDOUT;
 }
 
+void dwc3_gadget_recover_ss_link(struct dwc3 *dwc)
+{
+	u32 reg;
+
+	lockdep_assert_held(&dwc->lock);
+
+	if (!dwc->pullups_connected)
+		return;
+
+	reg = dwc3_readl(dwc, DWC3_GSTS);
+	if (DWC3_GSTS_CURMOD(reg) != DWC3_GSTS_CURMOD_DEVICE)
+		return;
+
+	if (dwc3_gadget_get_link_state(dwc) != DWC3_LINK_STATE_SS_DIS)
+		return;
+
+	dwc3_gadget_set_link_state(dwc, DWC3_LINK_STATE_RX_DET);
+}
+EXPORT_SYMBOL_GPL(dwc3_gadget_recover_ss_link);
+
 static void dwc3_ep0_reset_state(struct dwc3 *dwc)
 {
 	unsigned int	dir;
diff --git a/drivers/usb/dwc3/glue.h b/drivers/usb/dwc3/glue.h
index 6c27cedadf66..c2809bce223a 100644
--- a/drivers/usb/dwc3/glue.h
+++ b/drivers/usb/dwc3/glue.h
@@ -151,6 +151,20 @@ int dwc3_gadget_init(struct dwc3 *dwc);
  */
 void dwc3_gadget_exit(struct dwc3 *dwc);
 
+/**
+ * dwc3_gadget_recover_ss_link - Restart SuperSpeed link detection
+ * @dwc: Pointer to DWC3 controller context
+ *
+ * Moves the link from SS.Disabled back to Rx.Detect, if the controller
+ * operates in device mode with the pull-ups connected. Otherwise this is
+ * a no-op. Glue drivers can use this to recover the link after the USB3
+ * PHY has been reset externally, which may leave the link in SS.Disabled
+ * without the controller ever leaving that state on its own.
+ *
+ * Must be called with dwc->lock held.
+ */
+void dwc3_gadget_recover_ss_link(struct dwc3 *dwc);
+
 /**
  * dwc3_enable_susphy - Control SUSPHY status for all USB ports
  * @dwc: Pointer to DWC3 controller context

---
base-commit: 6e5c10c060869eb99a041e35c669ad121e72ce54
change-id: 20261215-dwc3-rockchip-fix-gadget-after-reset-746d1ae4c7b0

Best regards,
--  
Sebastian Reichel <sebastian.reichel@collabora.com>


