Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394BD606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 06:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k2VED2Kg;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=moiav+N4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=; b=k2VED2KglPzPv0GKwM4L8fBnjQ
	x+lr7czHvFTA9YUnU7JjZvWwXT5iETD17OEreqbZ3wz4coIjI3b/7nsKmh3evcwrIvbWGUrRnbMD6
	gtNDrgvepZOJkxxvkGun3eruXh6TVy+xyHPzuB912W2xLtKeFhKhhfd/vioNPr1/iMU4NFXRQWgtf
	QsFPIvfoQG1Tel1ow4eVpPhciFbKWsCxq0mrpm11TRnU3t3tyRstg0/8TwGMX1oX+4O3aLD2Mk7Rm
	BI6zwBzqmKtIonRRPfULVoht+5Cn1ktIFD2j899OmtIMahbHtDtYnZQRUcGT4+QfF7OWCvbXJGTwT
	iafpBCbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenqI-00000004Cux-2imj;
	Sat, 19 Dec 2026 06:22:54 +0000
Received: from mail-pj1-x1045.google.com ([2607:f8b0:4864:20::1045])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenow-00000004CR6-1m41
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:37 +0000
Received: by mail-pj1-x1045.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso2286613a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 22:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661289; x=1798266089; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=moiav+N4rp8omh/Z5T4JWGuiJN6AXbxgCj732/3lQDCwHie2gFZBqO5qlvgpAqMWuJ
         gsYU8tM7kUi7z4QI+snFYw9eDyT/rFA8lH2BzRUOz6nWOLJq6bDpyBWgcgxSXR63Dhix
         l/H3sKtzJCK6dPGzcpwdx/n0SzQf0TqWlP6LMR1MvmFOLq1YphzOMqfuXDYf6pncV1aE
         iSLk6Enfdnc2nbrSUWR2eG+ROnEUa9xUcpuGQy3KQfpcX3pk5Soh16S959HxUFqfZTds
         ccOPzroxE4IQ6l+ebeZOz/QzRoYGYRNqVs84qKfofrnzacgaB5JeS6FjpucYthGgtomH
         mdJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661289; x=1798266089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=cPAG9B3jIdf6qCrqz3QuFLbT19QQwRfx8SsM8JmPgYJp3c9KzTdQxent4idW1MmGcF
         qY+A92j+4+l15Lh2HNWLe5SiN2PkxMKjcdeD81OI0JIqJTvIP21wfQUOw/rdr8wH/f3y
         fG0M6TCx8zbFULkncjQ3lFHptJy6VSCyTsjjaY8vfhsRbxBUGVpQZVaj+STRRo3rsiLU
         r0IUgfb/ZW0GDcD779GUhoVHh2nlabqUCVGfMfS0+wMx7MfAwjsY33tSOoMPHtCUykvM
         0FbubFepRe76m+oGSqyIZU5XfrI9CWH2BHmoQLCGN7wONF/oKjVpSP/GbPgqF9ei6Ahr
         bg8w==
X-Forwarded-Encrypted: i=1; AL+hErFmPyqcdCswZ/k84y2c+JTJCO7T28EprDlqOVMzCK1H2364oACgaGl3Iwl+fuRDA55TeqHTL5W82epJXUlTbtL7@lists.infradead.org
X-Gm-Message-State: AB4q+uGZaUUa4LsTYbgxDLvDTpo8sn2Ynpm77iaDKvnXaBw6aTwaE1gI
	bQR+XXTeAeCavRH7nVQC/0kfszVXONG/RXAkfTG929al2w2SaDGTZJWlYc/vIf+4puqveFE82eM
	3ZpbaJ1gcixwUVzFZjQ==
X-Received: from pjqz5.prod.google.com ([2002:a17:90a:b105:b0:3b8:1f3f:8e02])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4d86:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b9b68ffec9mr662898a91.22.1797661288774;
 Fri, 18 Dec 2026 22:21:28 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:19 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1684; i=rdbabiera@google.com;
 h=from:subject; bh=Fe1jALnSYsj9J1GgsQr6wMpgTcXi5eigUsxMRCFtkxA=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGJifgrZLDlZVVHYt1KETcTu8Ae7i8EBjKwC/p+WS
 25581e+o5SFQYyLQVZMkYW75JL0qfC9DhxWxQtg5rAygQxh4OIUgIlM9GFkeFN3M+Vryb4+TUmT
 IKEn0p3/dQ73Pn5We+zdGtcj/yf6H2VkeO4VLHvN3cPj3SUmsaL9oVdf7N/QxLRv8kdD6aob232 esQMA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-12-rdbabiera@google.com>
Subject: [PATCH 3/7] usb: dwc3: host: Forward the xhci reset hooks to the glue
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
X-CRM114-CacheID: sfid-20261218_222131_716677_928593D6 
X-CRM114-Status: UNSURE (   9.59  )
X-CRM114-Notice: Please train this message.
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

In host mode, xhci resets the controller through USBCMD.HCRST instead
of DCTL.CSFTRST. Forward the xhci-plat reset hooks to the glue soft
reset ops, so the glue sees the same sequence in both modes.

The glue ops run under xhci->lock here. If they take dwc->lock, it
nests inside xhci->lock.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/host.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 8c38b1119198..4c8aad3c8304 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -86,9 +86,32 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
 	return 0;
 }
 
+static struct dwc3 *dwc3_xhci_plat_to_dwc(struct usb_hcd *hcd)
+{
+	return dev_get_drvdata(hcd->self.controller->parent);
+}
+
+static void dwc3_xhci_plat_reset_prepare(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_prepare(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_asserted(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_asserted(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_done(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_done(dwc3_xhci_plat_to_dwc(hcd));
+}
+
 static const struct xhci_plat_priv dwc3_xhci_plat_quirk = {
 	.resume_quirk = dwc3_xhci_resume_quirk,
 	.plat_start = dwc3_xhci_plat_start,
+	.reset_prepare = dwc3_xhci_plat_reset_prepare,
+	.reset_asserted = dwc3_xhci_plat_reset_asserted,
+	.reset_done = dwc3_xhci_plat_reset_done,
 };
 
 static void dwc3_host_fill_xhci_irq_res(struct dwc3 *dwc,
-- 
2.98.0.rc1.299.g237ac43ce3-goog


