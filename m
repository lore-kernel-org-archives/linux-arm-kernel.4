Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4733C606A692
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XHp5iHmk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8CJqEhF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=; b=XHp5iHmkA60qVddEsCEPqbMfyh
	bxYb1R1ouL4GOhE/cNMlvtWrGAiX23XKtQbGQittp5MDjrNuqqkLmhROaAueoXkU1kTenJd64YgE6
	E3l/SrbQVCWjLiNBAHQiG9FktAhI4Obr+QKq9neylPrQsopUkkDYgVyjrPgzIHvInxXvihnUs6x8C
	/C+nx6/Bzd1jQOjA8iP1msXBV5eSUedNCLEJb3Z3Wi80S3iNhyIgJbLnGvys85n0rHrgLjb7KOtj3
	QHpFtfzp2lnBzRURDVBdfZNlIjivujp+MTgW5NVG+HzEWeaK16F6mH9is8bi08avnhK1xcBusxC3O
	U9lABBYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaY6-0000000694L-1BiI;
	Mon, 07 Dec 2026 15:22:42 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaY3-00000006937-026C
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:22:40 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb606491faso20798875e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656957; x=1797261757; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
        b=u8CJqEhFTMGzJGCTfQO5GHrwkeptxxj9hFwuvuY4DWGUEbriKNatvOfr/6oFLy+uCV
         bQoU4rmusE2Vs3rXwuL+oJnbejfLwy2npzcMzyfEjiGhophvdFJbpWScEl0LM7Z8QpG6
         fpWj0OaesoqAF9I5N5OxbLVQ+LtsRESD3NQONfJ7iq57/U2fx9dLhItfMAvhqGwHU2+Q
         NHX1y9D/p69FmRZUw1DGSiAuIK0OlJM7IqeV27/bKtMFE7br9w9wVtgOl++nq0RgG4Q1
         +33PfuABJ/YSiqujH1ejmXGBMoq+B4wsFctrWYQsQ8jUPpTMwXw1MAw7lxoGYAvuCPRF
         LM/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656957; x=1797261757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
        b=HF591/MaUhy9DeAQ445B+rl5dsj8OpG5Pi7PDTK7Ir4NS73xGEAPR6ceJgp8/Dcyzf
         CigrBdcWKScukmqZq+c/Kyvj8P9NkcVuZptkkTN/CLnae8yhtPfiONhSuGJZz2/nTCq/
         AtbF9fsiEEiVS0zbvMPCGUuvT64Vr82BAa3HKaKxVVWTkK7AIKnjFnqNRrBbt0HGOygu
         1+kn9R09j26d2jzWUHaFaknHD3mKlT7Jhp/RTmtxJfhAWQdwu+rNOmJtGlaynLZVkxbn
         wd5atpq2OxWmQhFwZykLXU0kcHaNVpNKeocj71C+wyfh888pe19i/EZTTJ/Kxuvx6us4
         PK3Q==
X-Forwarded-Encrypted: i=1; AL+hErFWanal7q70SaZ5ftBiUy4k/r8NidWYJRfdgLP4+DvGzUzffOxE1wE2aEPRWZwTVB3x5qSoaT5/xCCnv1+HHFdg@lists.infradead.org
X-Gm-Message-State: APuU4Z9N0U2pKxnK5Mv1ODg4TvNm1jqnQVPyapKlRuYcMtysgkNt6j/z
	a+wVeHmcMi60XPDlq61BGUS/OaXT/6j3RR0DSTCmz8JkmxTiKt57DrlK
X-Gm-Gg: AZFdTZdf8FlM5BM1NhL8cB2exiWvyhloxYOndkl6Ji2c8cbWoLaBnzVleqIytD1ffLh
	NWBJ9eBtPrLITXGnVNGVzxMn+v7l89YQYx1FIkoLlJz4DkF5oMxYrA1LK44bqZX7qXPqGGdJXFO
	6ZiP+LEKmKmQUcZ2A4uLZDF648J7SBriuLGCh76TaeSgd4Eyz3ktADPEMm05NjlkFGWkdJtboCV
	2jte4Ln7Fq41CO8j7HvVBG9sglm1eG68swH6ORPyWYkJ3UqHZDCXhRyIAsTCNQ4aMzxHYMkG/C9
	sffHXmqxPsbSYbFh6zRDjKQES/87v7DDVlVYAoFopERPEiae972dg3u+cHG6yEq/94lgUb3iOS2
	ILeBjXQXDILi55vem8slJQgq1l4Ysjl2mwQHNIrHgS7OqKWT6LAt0e3oBz5zxB2cZNzfpOuz+CW
	o09aGktOLV8/8RrzhIlM1qnbC9Lfdo8G9sZL5M+nZcr9uukCU7MYF6AVFb6xBzJC25rwNsDZhHO
	YG8FsWGQxFIWf/uvNdakBGLf6CZ5lhzHELp/fpsNZs4R4a3g1b+SFMHtcUsarOmtXXGI3ziMlOe
	sbAA2IwCDS9M1YeSCrZcjwLYs5QmWnrwnNAvtpA1H2XkjFDw9WbZcUZ9NO2BCz79eajiVWh5weN
	WYoUJJSRLgm7qfAb1kWq6JTRS2cFKlmo=
X-Received: by 2002:a05:600c:4505:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bbeb8e0e7dmr228915595e9.25.1796656956468;
        Mon, 07 Dec 2026 07:22:36 -0800 (PST)
Received: from fedora.homenet.telecomitalia.it (host-79-29-251-162.business.telecomitalia.it. [79.29.251.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm27287543f8f.41.2026.12.07.07.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:22:36 -0800 (PST)
From: Lorenzo Ferrari <loreferro01@gmail.com>
To: Bin Liu <b-liu@ti.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Rajan Yadav <rajanyadav0307@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Lorenzo Ferrari <loreferro01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: musb: mediatek: Release the usb_phy before unregistering it
Date: Mon,  7 Dec 2026 16:22:17 +0100
Message-ID: <20261207152217.23218-1-loreferro01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_072239_075691_206D9E02 
X-CRM114-Status: GOOD (  19.14  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_musb_probe() creates a usb_phy_generic device and takes a reference
to it with devm_usb_get_phy(). On removal, and on the probe error paths,
the device is unregistered before the reference is dropped:

1. mtk_musb_remove() unregisters the usb_phy_generic device, which
   frees its struct usb_phy.
2. devres then calls devm_usb_phy_release(), and usb_put_phy() reads
   the freed usb_phy: use-after-free, then a NULL pointer dereference.

Reproduced in QEMU with KASAN and a test module that registers and
unbinds a device laid out like mtk_musb_probe()/mtk_musb_remove():

  BUG: KASAN: slab-use-after-free in devm_usb_phy_release+0xfa/0x110
  Read of size 8 at addr ffff888009c9c038 by task sh/81
  Call Trace:
   devm_usb_phy_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   device_release_driver_internal
   unbind_store

Unregister the device with a devm action registered before
devm_usb_get_phy(). devres releases in reverse order, so the reference
is dropped first, and the usb_phy stays valid until then.

Rajan Yadav pointed out this problem while fixing the same one in the
sunxi glue.

Fixes: 0990366bab3c ("usb: musb: Add support for MediaTek musb controller")
Cc: stable@vger.kernel.org
Reported-by: Rajan Yadav <rajanyadav0307@gmail.com>
Link: https://lore.kernel.org/all/20261110-musb-sunxi-unbind-v1-0-d821584fc4a4@gmail.com/
Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Lorenzo Ferrari <loreferro01@gmail.com>
---
Found by code inspection, after the same issue in sunxi.c. Not tested
on MediaTek hardware.

With this patch, the test module above gives no KASAN report on unbind,
on rmmod, or when probe fails at the clk_bulk_prepare_enable() or
musb-hdrc registration step. devres drops the reference before the
device is unregistered, no usb_phy_generic device is left behind, and
the musb-hdrc child can be unbound and bound again. The same holds over
ten unbind/bind cycles with lockdep, DEBUG_ATOMIC_SLEEP,
DETECT_HUNG_TASK and DEBUG_OBJECTS enabled.

Compile-tested with W=1 for ARM (multi_v7_defconfig, clang) and x86_64
(COMPILE_TEST).

 drivers/usb/musb/mediatek.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/musb/mediatek.c b/drivers/usb/musb/mediatek.c
index 45eea9aaa8..a3821505dd 100644
--- a/drivers/usb/musb/mediatek.c
+++ b/drivers/usb/musb/mediatek.c
@@ -397,6 +397,11 @@ static const struct platform_device_info mtk_dev_info = {
 	.dma_mask = DMA_BIT_MASK(32),
 };
 
+static void mtk_musb_unregister_usb_phy(void *usb_phy)
+{
+	usb_phy_generic_unregister(usb_phy);
+}
+
 static int mtk_musb_probe(struct platform_device *pdev)
 {
 	struct musb_hdrc_platform_data *pdata;
@@ -461,11 +466,20 @@ static int mtk_musb_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(glue->usb_phy),
 				"fail to registering usb-phy\n");
 
+	/*
+	 * Registered before devm_usb_get_phy(), so that devres drops the
+	 * reference to the PHY before the PHY device is unregistered.
+	 */
+	ret = devm_add_action_or_reset(dev, mtk_musb_unregister_usb_phy,
+				       glue->usb_phy);
+	if (ret)
+		return ret;
+
 	glue->xceiv = devm_usb_get_phy(dev, USB_PHY_TYPE_USB2);
 	if (IS_ERR(glue->xceiv)) {
 		ret = PTR_ERR(glue->xceiv);
 		dev_err(dev, "fail to getting usb-phy %d\n", ret);
-		goto err_unregister_usb_phy;
+		return ret;
 	}
 
 	platform_set_drvdata(pdev, glue);
@@ -499,18 +513,14 @@ static int mtk_musb_probe(struct platform_device *pdev)
 err_enable_clk:
 	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
-err_unregister_usb_phy:
-	usb_phy_generic_unregister(glue->usb_phy);
 	return ret;
 }
 
 static void mtk_musb_remove(struct platform_device *pdev)
 {
 	struct mtk_glue *glue = platform_get_drvdata(pdev);
-	struct platform_device *usb_phy = glue->usb_phy;
 
 	platform_device_unregister(glue->musb_pdev);
-	usb_phy_generic_unregister(usb_phy);
 }
 
 #ifdef CONFIG_OF

base-commit: 4405c18c95d2d0f99f6c581ef0ee8591a1aa6ccd
-- 
2.56.1


