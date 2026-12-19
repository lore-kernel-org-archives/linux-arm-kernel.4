Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41E6606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 06:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fTiDz5kg;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XzageTE2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9ozxeR2iwYvqWTdCro0aEzHgzQ+0twB8B96uBvD57Ig=; b=fTiDz5kgTGb9MyZjKPBkXXKMtq
	BsuJ/UbUoQ4TfP+tnly/68gPhF4tchQUrLt04WRNAqabbaUyHEriHw8kNIfBet/rlyMlZyhNVGMPO
	EDmuTlwjPhf4//3qsRRnOKJVnADn1w2PNY4QMVp42H+rOBCrjjXigX4upnsnCx3smWQMpG+OnTS2t
	05O0pG0kohEXN/b8daZjXiWAxNgWG5fmGc0k22/saO/me6eA/UXgyYjCX54e67Rv4WXVjbZE5dp+3
	9Si3pvt+dQ2c+Kd2D5CiqqkP4KfQ6SX7pHFSLz7nx4VabksEJ8O6B7oc+Lr2GbCUj7lUmFFwHWo+G
	Z51gYykQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenpp-00000004CjS-1Xvv;
	Sat, 19 Dec 2026 06:22:25 +0000
Received: from mail-pg1-x548.google.com ([2607:f8b0:4864:20::548])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenov-00000004CQs-402f
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:37 +0000
Received: by mail-pg1-x548.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so1889675a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 22:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661286; x=1798266086; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ozxeR2iwYvqWTdCro0aEzHgzQ+0twB8B96uBvD57Ig=;
        b=XzageTE2sKBt8IaLr7SvJY9ky5L4Fkg0IdEUmDLHhKBAxX0Nv5k3ciV5rmtQNLA6l1
         6VctxaDH3rfNo4tiyWFo/+IWbzphomFom44t9loNbhhED0nL1zUMB8bKkLpSwv42RbK3
         RUKb32BvEpj80BYLHC6h6fSmK1ZlA1p1CiEjf8Cv9INQy77Ck/k3p5C4wlklum4UimdP
         O55GamYCCDLZTtRuK/iX7cHkXPQp5TJjSAdKzT/6qzcT5NmYcFxYCq0xx/NJaV6nmqzF
         9Ty84PJ/mlWyCtjNmSkOXporm+E07REg8us8gNWmnIUGBgkpObtHHnJaICzHxh/FezDo
         utVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661286; x=1798266086;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ozxeR2iwYvqWTdCro0aEzHgzQ+0twB8B96uBvD57Ig=;
        b=X1ICyVxqqk/11zhSBrMoKU6U4UlZZK6KG+u+WBp3s6u+te0cMla5tRWKHRGRoUJ12A
         C//yBnztLMUXQMD5U6h6yZFPzfXsLjL3O+PQFHx4UekevGKczFg0iWvVhXyx1WvcNV+X
         QC/Khx+nPmGXeZdIuAMNBolkcMpZ8u5Zf0gPQrflvnVt0urI/BcrYdR3DEAMu/K1sgNA
         WbcykO3mGvov8MGhPBL4lqWKOMLPzt9Q+G21suOr7TthFI7CwSxC3WBWoX4USy8M0QqA
         IzDKQNpRH7L2sqJKWIt7X+Wy9N/+lGBzKeHQPmiIhAZU7OJifTWNZcpb+eKGVi8310YY
         GK4A==
X-Forwarded-Encrypted: i=1; AL+hErEe+gryM+et2dKXEO/RWDBpPE/O1Lb+/DhjQBVVXYa/Nd85b0S1u8atISaYHPftlEbzO8maBr1Qrs0bFREYR8xF@lists.infradead.org
X-Gm-Message-State: AB4q+uGFNkIEjkIRE5+rvQcG0bPu/Oax1oEWvqdJopjIOqAPRv61sju4
	MQpUampGL91bmlCQku2Xm5wamj3xBYt7W5OfgyxdJLipjjfRJlf+g0okEdQOgqtsnGqzEYGzr/V
	MS9YpxqMfR3sgoa8f1w==
X-Received: from pgcga19.prod.google.com ([2002:a05:6a02:6693:b0:ce1:cd5c:2b87])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7f91:b0:3eb:a7ca:4d71 with SMTP id adf61e73a8af0-42cd04d544fmr683806637.43.1797661285852;
 Fri, 18 Dec 2026 22:21:25 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:17 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=5915; i=rdbabiera@google.com;
 h=from:subject; bh=XpTBYnpi6YdFbuqldTdYFtBwh8UIOQTt76Qwy+PrAoA=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlKIL9/YGv5ityJ/n0KVg/fKNy8llxnVOzTq9xcc2t
 v6Jj1rZUcrCIMbFICumyMJdckn6VPheBw6r4gUwc1iZQIYwcHEKwESMfRkZ5j1LmJi85PrRzXWm
 xn8axUO4w39GPwpx/Rjdxv7V5/NuN4b/CXHafQW3wgsYt/4Xlr1geZvX4GbAid2si3/5F+stO/i NDwA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-10-rdbabiera@google.com>
Subject: [PATCH 1/7] usb: xhci: Add platform hooks around the host controller reset
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_222131_737612_39D2213D 
X-CRM114-Status: GOOD (  16.26  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

Some platforms must act on their phy around USBCMD.HCRST. For example,
a workaround for DWC_usb31 2.10a and earlier stops the phy pipe_pclk
before the reset and restarts it right after.

Add optional reset_prepare, reset_asserted and reset_done hooks to
xhci_reset(), and let xhci-plat users provide them through
xhci_plat_priv. reset_done is called even if the reset times out. The
hooks may run under xhci->lock, so they must not sleep.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/host/xhci-plat.c | 32 ++++++++++++++++++++++++++++++++
 drivers/usb/host/xhci-plat.h |  3 +++
 drivers/usb/host/xhci.c      |  5 +++++
 drivers/usb/host/xhci.h      | 34 ++++++++++++++++++++++++++++++++++
 4 files changed, 74 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 36227f038d4d..c64ea227a1bf 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -63,6 +63,36 @@ static void xhci_priv_plat_start(struct usb_hcd *hcd)
 		priv->plat_start(hcd);
 }
 
+static void xhci_priv_reset_prepare(struct usb_hcd *hcd)
+{
+	struct xhci_plat_priv *priv = hcd_to_xhci_priv(hcd);
+
+	if (priv->reset_prepare)
+		priv->reset_prepare(hcd);
+}
+
+static void xhci_priv_reset_asserted(struct usb_hcd *hcd)
+{
+	struct xhci_plat_priv *priv = hcd_to_xhci_priv(hcd);
+
+	if (priv->reset_asserted)
+		priv->reset_asserted(hcd);
+}
+
+static void xhci_priv_reset_done(struct usb_hcd *hcd)
+{
+	struct xhci_plat_priv *priv = hcd_to_xhci_priv(hcd);
+
+	if (priv->reset_done)
+		priv->reset_done(hcd);
+}
+
+static const struct xhci_reset_ops xhci_plat_reset_ops = {
+	.reset_prepare	= xhci_priv_reset_prepare,
+	.reset_asserted	= xhci_priv_reset_asserted,
+	.reset_done	= xhci_priv_reset_done,
+};
+
 static int xhci_priv_init_quirk(struct usb_hcd *hcd)
 {
 	struct xhci_plat_priv *priv = hcd_to_xhci_priv(hcd);
@@ -272,6 +302,8 @@ int xhci_plat_probe(struct platform_device *pdev, struct device *sysdev, const s
 	/* imod_interval is the interrupt moderation value in nanoseconds. */
 	xhci->imod_interval = 40000;
 
+	xhci->reset_ops = &xhci_plat_reset_ops;
+
 	/* Iterate over all parent nodes for finding quirks */
 	for (tmpdev = &pdev->dev; tmpdev; tmpdev = tmpdev->parent) {
 
diff --git a/drivers/usb/host/xhci-plat.h b/drivers/usb/host/xhci-plat.h
index 91333605c46b..5530454b9fc6 100644
--- a/drivers/usb/host/xhci-plat.h
+++ b/drivers/usb/host/xhci-plat.h
@@ -24,6 +24,9 @@ struct xhci_plat_priv {
 	int (*resume_quirk)(struct usb_hcd *);
 	int (*post_resume_quirk)(struct usb_hcd *);
 	int (*update_device)(struct usb_hcd *hcd, struct usb_device *udev);
+	void (*reset_prepare)(struct usb_hcd *hcd);
+	void (*reset_asserted)(struct usb_hcd *hcd);
+	void (*reset_done)(struct usb_hcd *hcd);
 };
 
 #define hcd_to_xhci_priv(h) ((struct xhci_plat_priv *)hcd_to_xhci(h)->priv)
diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 6a2716de0f1b..3e954b961bbd 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -198,11 +198,15 @@ int xhci_reset(struct xhci_hcd *xhci, u64 timeout_us)
 		return -EBUSY;
 	}
 
+	xhci_reset_prepare(xhci);
+
 	xhci_dbg_trace(xhci, trace_xhci_dbg_init, "// Reset the HC");
 	command = readl(&xhci->op_regs->command);
 	command |= CMD_RESET;
 	writel(command, &xhci->op_regs->command);
 
+	xhci_reset_asserted(xhci);
+
 	/* Existing Intel xHCI controllers require a delay of 1 mS,
 	 * after setting the CMD_RESET bit, and before accessing any
 	 * HC registers. This allows the HC to complete the
@@ -214,6 +218,7 @@ int xhci_reset(struct xhci_hcd *xhci, u64 timeout_us)
 		udelay(1000);
 
 	ret = xhci_handshake(&xhci->op_regs->command, CMD_RESET, 0, timeout_us);
+	xhci_reset_done(xhci);
 	if (ret)
 		return ret;
 
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index 09fb48780cd5..475d639df0b7 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1504,6 +1504,20 @@ struct xhci_hub {
 	u8			min_rev;
 };
 
+/**
+ * struct xhci_reset_ops - platform hooks around USBCMD.HCRST
+ * @reset_prepare: called before the reset is asserted
+ * @reset_asserted: called right after the reset is asserted
+ * @reset_done: called once the reset has completed or timed out
+ *
+ * All hooks are optional and must not sleep.
+ */
+struct xhci_reset_ops {
+	void (*reset_prepare)(struct usb_hcd *hcd);
+	void (*reset_asserted)(struct usb_hcd *hcd);
+	void (*reset_done)(struct usb_hcd *hcd);
+};
+
 /* There is one xhci_hcd structure per controller */
 struct xhci_hcd {
 	struct usb_hcd *main_hcd;
@@ -1679,6 +1693,8 @@ struct xhci_hcd {
 	struct dentry		*debugfs_slots;
 	struct list_head	regset_list;
 
+	const struct xhci_reset_ops *reset_ops;
+
 	void			*dbc;
 	/* platform-specific data -- must come last */
 	unsigned long		priv[] __aligned(sizeof(s64));
@@ -1792,6 +1808,24 @@ static inline bool xhci_link_chain_quirk(struct xhci_hcd *xhci, enum xhci_ring_t
 	       (type == TYPE_ISOC && (xhci->quirks & (XHCI_AMD_0x96_HOST | XHCI_NEC_HOST)));
 }
 
+static inline void xhci_reset_prepare(struct xhci_hcd *xhci)
+{
+	if (xhci->reset_ops && xhci->reset_ops->reset_prepare)
+		xhci->reset_ops->reset_prepare(xhci_to_hcd(xhci));
+}
+
+static inline void xhci_reset_asserted(struct xhci_hcd *xhci)
+{
+	if (xhci->reset_ops && xhci->reset_ops->reset_asserted)
+		xhci->reset_ops->reset_asserted(xhci_to_hcd(xhci));
+}
+
+static inline void xhci_reset_done(struct xhci_hcd *xhci)
+{
+	if (xhci->reset_ops && xhci->reset_ops->reset_done)
+		xhci->reset_ops->reset_done(xhci_to_hcd(xhci));
+}
+
 /* xHCI debugging */
 char *xhci_get_slot_state(struct xhci_hcd *xhci,
 		struct xhci_container_ctx *ctx);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


