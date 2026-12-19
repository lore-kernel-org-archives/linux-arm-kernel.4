Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D46606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 01:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XLT9JtYI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEtXsJPy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1wkgKP38jU4gGeZoHMAEI/RgHUtoVl34SN/8FKYqJ2s=; b=XLT9JtYITVUn8t/eQoM5XTTMd1
	bYRGB1eGa1XDiqwfqAhHbl258g87tb1MhHzqK4mFy+CIBM3bwl9M3h6ogMyfnW03VGP93euAkJhx+
	r+Q5kO1cqHswAgZHUUrV0lHtNNGYirxjTCUdKOXZA7jz4lqaiGZNNVgn9rWRm/8S3XT4JD7xLD+F0
	yA03CeWOdmQJYcqo69VU3ebH90YNX0Fw5siLi030NRu18A3rafpIRrBdq++RicMRMB3oeez8WiqrU
	lvnhMKZe8X4ca7FNK/lIE7IFHEywcuctencZbHgJGuYzSn25Ma8HNh74efFXpkQD8SAWLRoJoUbVg
	Bus/1QXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej5V-00000003sFl-0We1;
	Sat, 19 Dec 2026 01:18:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej5A-00000003sDP-37qI;
	Sat, 19 Dec 2026 01:17:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3A0AB45009;
	Sat, 19 Dec 2026 01:17:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797643076;
	b=UfsPlTNkigUuYvtdPJon4QwPOY/RkD54jz5EyYMjP9XxXmIZeuukV1yW/hSEAxtYYWoL
	 VIN0aFazTXCDqEh6JjFHG/EAZOR5Eiyhy9dV8LJWuHZOdK91MwhjHoog/02HLJu8EoaYF
	 4GlLqIcQ6ubd/SxmtyS7sLfKqio/fzsqVfgQZwBvmBJQoLEah+52ZZa8I+GPQ/FwZ682q
	 9iuaNkufDgOUkkQa7hQ1xzeGCcuSpEf2DV9HAqCuJnDZl1AJpnEjhOWIOm84XOQZjBYdR
	 5zbdobkBKqyRHhsHUo+S75JiBFdDITC192ky3Xg3Sqzmh5XpLmpgI4v+LUoO77tOM6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797643076;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1wkgKP38jU4gGeZoHMAEI/RgHUtoVl34SN/8FKYqJ2s=;
	b=ro6ACZYCgaM3qV6/AEubfwvD5mjq2MKs+NFE8uNn+duDXgSYDUJxJlo4PD9jqGLUgtxl
	 1meOOU//ddhKPHa2lQJIriYUSwwKjewDmHd1g4sV6Sl863BGbFaZ9wW8Xg6AdARh2GwZy
	 NqAXDcBBHtCl5hsjSXrrcVl3jIeBSkaOLDCWdHOEoddyM6MrU17bqQ/TFLgOW8Sv80JiD
	 S/8ZjRybcNCP1SxtFkH6t1b/IUOhd/iyFWGxB67n8d90jsgmMeO18uMPBIevDsp//NPz8
	 cP8KtiVyKzeCaxG+qJVtu58BEAUQVeQ7wzvkQUPPMaFsK4Vj9c4himOf8M0TFjMp0kw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 196901F000DA;
	Sat, 19 Dec 2026 01:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797643076;
	bh=1wkgKP38jU4gGeZoHMAEI/RgHUtoVl34SN/8FKYqJ2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CEtXsJPy+GcW3g/H9MlNnBaGRyU30f+VDWEiYBuyiunzGC/9BiOyZg/iCZA9eEoAS
	 05ttskffgc3LcVCb/HYD6/YYY+yRhKg2UJBsD/vQkwgFC+KEL19suF9GgA41PMfU3X
	 am83euy12bHCKC95FfV33jzwUC02KnGaLu32WEBgEjYoJ72QH3wsNaDtcV06bMXdT2
	 CMH+75qcwo1bGlW5iFpD57h2MTBXDLmk1hJcZ40Q4I0PWBpDmd6c8D0c6/N+2IcvpU
	 35vqGV1RZUeITwpEgjlRUBjYENVgqLcx7MLHWbE+n3lEDCSLVQBtFpllBzV0Q+iz7a
	 ph8ynA+Fa9wUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A2E325564A;
	Sat, 19 Dec 2026 01:17:54 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Sat, 19 Dec 2026 01:17:50 +0000
Subject: [PATCH v3 1/2] PCI: meson: Power the PHY on and reset the
 controller in host .init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-pci-meson-suspend-v3-1-f4496cfb7be6@iav.lv>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
In-Reply-To: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
To: Yue Wang <yue.wang@Amlogic.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Andrew Murray <amurray@thegoodpenguin.co.uk>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Lucas Tanure <tanure@linux.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3928; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=zUrDboY1Ytg1Wue512If1CD6C4qAJSt8JS6rhAUQ+Hw=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmqtx1W3GLco3XabTbf673C6z9zdAtIZCxaf8aY/+bkF
 YvONhx51FHKwiDGxSArpsgy4ZDGrYwlV//6e5g/gJnDygQyhIGLUwAm8iKakeHqpZK+2MNLzhvv
 1/n/VzqwwW/ZuzM7/soyW6tEaszz27qLkWHdl/r6c/O4Vs+deGCC4eH+/QfeCWxNe7Fq0oVwL6f
 /nRN4AQ==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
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
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

Move the PHY power on and the PHY and controller reset from probe into
the host .init callback, and add a .deinit that asserts PERST# and
powers the PHY off, and a .stop_link that disables the LTSSM.
dw_pcie_host_init() calls .deinit on a later probe error and
dw_pcie_host_deinit() calls it at remove, so probe and remove do not
power the PHY off themselves.

This prepares for system suspend, where dw_pcie_suspend_noirq() and
dw_pcie_resume_noirq() run the same callbacks.

It also changes the order in probe: the clocks are enabled before the
PHY is powered on and the controller is reset.  Resume runs .init with
the clocks still on, so both take the same order.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/pci/controller/dwc/pci-meson.c | 55 ++++++++++++++++++++++------------
 1 file changed, 36 insertions(+), 19 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index fcfdd032d925..ddd9d703c279 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -297,6 +297,16 @@ static int meson_pcie_start_link(struct dw_pcie *pci)
 	return 0;
 }
 
+static void meson_pcie_stop_link(struct dw_pcie *pci)
+{
+	struct meson_pcie *mp = to_meson_pcie(pci);
+	u32 val;
+
+	val = meson_cfg_readl(mp, PCIE_CFG0);
+	val &= ~APP_LTSSM_ENABLE;
+	meson_cfg_writel(mp, val, PCIE_CFG0);
+}
+
 static int meson_pcie_rd_own_conf(struct pci_bus *bus, u32 devfn,
 				  int where, int size, u32 *val)
 {
@@ -342,6 +352,20 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
 {
 	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
 	struct meson_pcie *mp = to_meson_pcie(pci);
+	int ret;
+
+	ret = meson_pcie_power_on(mp);
+	if (ret) {
+		dev_err(pci->dev, "phy power on failed, %d\n", ret);
+		return ret;
+	}
+
+	ret = meson_pcie_reset(mp);
+	if (ret) {
+		dev_err(pci->dev, "reset failed, %d\n", ret);
+		meson_pcie_power_off(mp);
+		return ret;
+	}
 
 	pp->bridge->ops = &meson_pci_ops;
 
@@ -350,13 +374,23 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
 	return 0;
 }
 
+static void meson_pcie_host_deinit(struct dw_pcie_rp *pp)
+{
+	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
+
+	gpiod_set_value_cansleep(mp->reset_gpio, 1);
+	meson_pcie_power_off(mp);
+}
+
 static const struct dw_pcie_host_ops meson_pcie_host_ops = {
 	.init = meson_pcie_host_init,
+	.deinit = meson_pcie_host_deinit,
 };
 
 static const struct dw_pcie_ops dw_pcie_ops = {
 	.link_up = meson_pcie_link_up,
 	.start_link = meson_pcie_start_link,
+	.stop_link = meson_pcie_stop_link,
 };
 
 static int meson_pcie_probe(struct platform_device *pdev)
@@ -400,22 +434,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	ret = meson_pcie_power_on(mp);
-	if (ret) {
-		dev_err(dev, "phy power on failed, %d\n", ret);
-		return ret;
-	}
-
-	ret = meson_pcie_reset(mp);
-	if (ret) {
-		dev_err(dev, "reset failed, %d\n", ret);
-		goto err_phy;
-	}
-
 	ret = meson_pcie_probe_clocks(mp);
 	if (ret) {
 		dev_err(dev, "init clock resources failed, %d\n", ret);
-		goto err_phy;
+		return ret;
 	}
 
 	platform_set_drvdata(pdev, mp);
@@ -423,14 +445,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
 	ret = dw_pcie_host_init(&pci->pp);
 	if (ret < 0) {
 		dev_err(dev, "Add PCIe port failed, %d\n", ret);
-		goto err_phy;
+		return ret;
 	}
 
 	return 0;
-
-err_phy:
-	meson_pcie_power_off(mp);
-	return ret;
 }
 
 static void meson_pcie_remove(struct platform_device *pdev)
@@ -438,7 +456,6 @@ static void meson_pcie_remove(struct platform_device *pdev)
 	struct meson_pcie *mp = platform_get_drvdata(pdev);
 
 	dw_pcie_host_deinit(&mp->pci.pp);
-	meson_pcie_power_off(mp);
 }
 
 static const struct of_device_id meson_pcie_of_match[] = {

-- 
2.53.0



