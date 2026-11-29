Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414A7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 07:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PrDIzmwH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSGCeBpQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fnLOBr4qzMBQWeyb+UdSem2kjA7ty3e08QSO6rv6dZU=; b=PrDIzmwH9h3ACh0lHuWX+F347c
	f0n+6TIOkXejMbZQazYZ6kXJQS0FEk6kOHQ7DfpN04XPkOriFQlPpYcWLYi28sfHlSNJYjSeE2NSN
	Jwur83jAbGjQegxAMaw4GxofPnByJ2o2aDpGgFgcsi2KfF2XX7uqv8IQhT8HL5XCWH/WBS1ZVRlyP
	MVGVoQAAJC2hZvPUu5O1KSrcMAjVlkRzatvd7iUc+lPAxGRXtZ1mE/cDMDxAh+mA6kraxdfTEt/4b
	ZK0MfcXbimQXPiRKePSECTm5M1uUu29IVb8daMNdFUgZkcpUyXl2HSjDl3fNRKMr2Cg8fC0jtObCj
	L4tKFVQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZN5-00000001ezT-1D1L;
	Sun, 29 Nov 2026 07:30:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZN4-00000001ezC-02C2;
	Sun, 29 Nov 2026 07:30:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABC304397E;
	Sun, 29 Nov 2026 07:30:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937449;
	b=gKgpGBy3AUsS542GKl0CZJ5ugMXYk4TvcCvOQn2D1LL6nz+FL/hX41oHUsXadXUAG3vz
	 loqKAHiFK6XJTxwrMCCk1JRc4pdq7rfgpaDN7t4dorBPH2ES3WXG8y93USYLWl6MMAu/h
	 oW2q45UusF5tsJ1PHG2dcQjOFrMpWzAMx0KlAUxi1OCDeZtUQjuWVHhJm8HTLgrtDdSyt
	 SW6DuyKDCWBEijSKGpJt62onEyIOMVP0Yz1H193YXIYcfTL5vKYv7Q1q0rZAzCniKFVti
	 kqiKVMJw3KLK7nR67t/gXhelbCxLB8wog+KlzSrvN4JaiLYQAjlfSryx6oOj17m+EdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937449;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fnLOBr4qzMBQWeyb+UdSem2kjA7ty3e08QSO6rv6dZU=;
	b=bjTCkzVNJpOv/lE3sxmmEsoPtMIBPTOUZh5oFHATDEC+ZuYi2bwc0AzpGBwxY5L2Q+BQ
	 kpDwzcHFbfyhvYnWDbm89TN3icJE6e0fMhEH2rKPgHTwvsK8Caokyyul8BMQvhOPgxHnv
	 VBryc60DEpnOby4eD0Z7bZVgjZYuyrLylIaUepQvLQ4l6bvplGrz7SHDIw3ynwJvEWD/Z
	 KeLU85Hj27McoZGQkN7kS6pf6rYc8uiMm9gKYkSH8M4oa2CAZJ6NBTwWMX/4UjDFz+u7v
	 1PrclYnbXOFuQS1cnd27SYCVZMt/3qJxAuK7OkbCbWivYNK+9qMpVPcL4zys0PB81aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85D921F00924;
	Sun, 29 Nov 2026 07:30:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937449;
	bh=fnLOBr4qzMBQWeyb+UdSem2kjA7ty3e08QSO6rv6dZU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NSGCeBpQcrRdGfg/6d6ltx7klK6daw57nm3deq00PRJ5SSvpa2Kc7X3ZeKO5TYYhf
	 aqrhnoguHo+/OKNrxMeNJ64AyG9sDvrUB7NPaS90g+KzouC3zf/3ylmXbvi8YTUJCI
	 6Ozt2ltiW9wYCtCuVR5PYmPtknfg3rO7PYwWOVweP0gAx9+kHXzmNORJroPFPi1eAH
	 W0rEo20P84F2jpuERJJDolZxgQY1Ku9rvFfrh5zW8bUIahg+FRZsEkzRiu/8yXSdjQ
	 ljKM+RPAQKl4TN7nLxOBHak8qjWyY3bidjFjd752e7P/0SJ3bIr6qZapnoW5dRhxhe
	 ty+04/0Q251ug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13A2A4E390;
	Sun, 29 Nov 2026 07:30:46 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:30:44 +0400
Subject: [PATCH] usb: dwc3: meson-g12a: disable the OTG ID interrupt at
 unbind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-d88-v1-1-8cdfa0ca7bf8@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWvSS1LlVcSCGowF0kEkjXdXL
 L/kPycCYyBkqLIIAU9iWpcElWfgp3YZUVCfDFpqq5QuBetN9M6JVhlbDEZKlA5SvQUc6Pqe6uY
 3H92Mfn/ncN8PsTpyFGsAAAA=
X-Change-ID: 20261129-s2p-d88-a1367f300e08
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Felipe Balbi <felipe.balbi@linux.intel.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937445; l=2009;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=dZQTfd0ENmE8zZuYo6NS8naSA85CDEX7IkTIpQamUZI=;
 b=iVjNK0Fc9wSyJSSyqo+HwybXquACvCP3hjYWI73e1x+L3FXXgqh2AYWhC3aLS2RARMI+oodZ9
 v5pI8xA5by5DDPk4ykitx+Mjlczh7J0ecPeEz09a3iHykqQtIcJn/Ii
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The OTG ID interrupt is requested with devm and is only freed after
dwc3_meson_g12a_remove() returns, but remove() already powers off and
exits the PHYs and disables the glue clocks. An ID pin change in that
window runs dwc3_meson_g12a_irq_thread(), which switches the PHY mode
on PHYs that were exited and writes the glue registers with the clocks
off.

Keep the interrupt number and disable the interrupt at the start of
remove().

Fixes: f90db10779ad ("usb: dwc3: meson-g12a: Add support for IRQ based OTG switching")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/usb/dwc3/dwc3-meson-g12a.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-meson-g12a.c b/drivers/usb/dwc3/dwc3-meson-g12a.c
index ca07e813fd64..e05923cb94d9 100644
--- a/drivers/usb/dwc3/dwc3-meson-g12a.c
+++ b/drivers/usb/dwc3/dwc3-meson-g12a.c
@@ -255,6 +255,7 @@ struct dwc3_meson_g12a {
 	struct phy		*phys[PHY_COUNT];
 	enum usb_dr_mode	otg_mode;
 	enum phy_mode		otg_phy_mode;
+	int			otg_irq;
 	unsigned int		usb2_ports;
 	unsigned int		usb3_ports;
 	struct regulator	*vbus;
@@ -596,6 +597,7 @@ static int dwc3_meson_g12a_otg_init(struct platform_device *pdev,
 						IRQF_ONESHOT, pdev->name, priv);
 		if (ret)
 			return ret;
+		priv->otg_irq = irq;
 	}
 
 	/* Setup OTG mode corresponding to the ID pin */
@@ -835,6 +837,9 @@ static void dwc3_meson_g12a_remove(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	int i;
 
+	if (priv->otg_irq)
+		disable_irq(priv->otg_irq);
+
 	usb_role_switch_unregister(priv->role_switch);
 
 	put_device(priv->switch_desc.udc);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d88-a1367f300e08

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



