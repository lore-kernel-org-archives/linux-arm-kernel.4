Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60747606A336
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oypsq0JU;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UizkXn37
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=; b=Oypsq0JUBaZ1XYzTagOnZuW3Ie
	cvUzbojnOVkIABFsTdrz3tJyvC4U7zelrV3FYQWY68RryN/0AgY40vvr1ze7kMqqJa4tiXkWkNEVD
	SKFfbQJnSyxEhNdM/v58aHztBiO1P8yiNQ8DFg60WSiNteZ9x9sOjAIlLZQ1AZ9ZC0MU5Pu7JWwAo
	b1k2xaa+777xd3I5GXDVKQq6hmjMmRu1gbp7Vfuv8Vbw4dY39XHjxSmatL5Uf94ZHsGVS6lDy1yWH
	dYZ6QOEViGBlsDbGHSJlKi/RQW18HespOUKW08pipNABk0t7zdyHmx2W+/4nL0w7k/nmuu3fzrX/J
	8As1XMUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcBQ-00000007wop-0xRR;
	Mon, 21 Dec 2026 12:08:04 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcAQ-00000007wmr-1Xj7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 12:07:13 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3885193c88.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 04:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797854818; x=1798459618; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=UizkXn377Vr/giyNT/RQv+ALGD8/WVHAfXLxk/8pdnuUxL4qs50wCtO0IGD8AL6/cj
         SwToynDOYg9UCGS4Xz0JnoiHhhTLX5WZ9DyPxFmx8dkScrETwuqz6xwBjwsWFhIUpKgQ
         CFyoJVgf92QRt1PhDT3eDFcusTVqHOea4RxAw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854818; x=1798459618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=hETEhCtWRC6trpkSJYK2zM9iVeAKqgDrn3t+kpoxbNuYhKmY+UlbOph/hjiE5W47TS
         aqr0IH2fJJgla74QE+zJS3fdWspVPMQG0aHiJ5Wd7bFDoIkYkd1erOzle/1AJo6hRZp5
         hzQ8oui/mtlafKmik8tYvmsZJ0JL/1TjBKrMEcnD1DjDBbeQCYaklucOIdE7xoxuJu1z
         0PFv9dH8eN331cw1NF1D4Lc+Oua6YGLTX890P12QJL2ovy6BjnmgqG1+g4os4hUC9zKG
         Hsx1ymxf7odzLdASNXKa5nX7z6xZ7OqoXtcto58wary46LOpZKLWcBjANKk4FQNvh+IK
         Qikw==
X-Forwarded-Encrypted: i=1; AL+hErGfDuyjx+bbFTobbK2nb3whHYh7l/66LPaGBSFkIkKNtGARH65r0PFZ9K3Se4eair4jFSIvrjWo1lxgG4N0MhId@lists.infradead.org
X-Gm-Message-State: AB4q+uHEoCI3fOXFxWYChPhJwWy0T2NTIhiXLZ4VqzYfbxM/XsDJqzQV
	6zJGtWaPYtQx7AdoYaa97b1y85DgyoxMsJIjXUdbq/YtxFwp5d7sqPFbC6b2JyEp8A==
X-Gm-Gg: AZFdTZfCp2bpHl700UIgUKq1+wbEy8/4xP0DN8aD73+WKH67AaUL9bGJQKcwiQ4DbHZ
	N2J34zaxy6lnoXTSHigP5Dlfgh3cex9x5eafmmOhdR3EPMttX9ptrY11x8eh30YgKB/Xj9KGuJm
	O1tgl2tJUclM1LoUN3eXMU9bQTYyLMWfknH7NRr5Ru3ojgV4wYxnFxFZN39rTEUO2rwr6U22Hl5
	5mWJymr80RmTgfGd7rFKgSvNJogGG6mNFfa8UkgxW8IdJ/9JVZeYXSINhnGcg02Stlq1jkxoe3J
	63GzVPsQxs5liBT6lRWl7OqTGWac2n/qFxVQKvvdPc3pXqIwpYQOUSzW7Il0CIpt8usxEaCZyIE
	g48Lbnzsdz47xH9xzjZmcMkggGJg0WnYJ+oM1BaHMIjPJoY6Y/GUCreYB4zbRgkzXq4dKuxpJHG
	+a+lLheQnOPIf2gxCZZFVqjFbtqFzbwoUH/fovc7y+I2lnEGz5fmnfCUc+YMxxqoyFf6l0aMaRP
	lbibTHPPBgH1lCM6H2v5rAblMl5Y9T9q3ix2Dy2T9LkaxP2PykYBdACHMgSOp2ng7KLDDt2B4dh
	Td5PpKMrvMRRDlLZt/xwSAXur4LmS9BAzzpiXS2gAqFkwdENd336FCml9EX9uSzdtzHNxY+0J7C
	qxi/UWCsLxlVlcJPFECU=
X-Received: by 2002:a05:701a:cc1c:20b0:1ba:5489:6067 with SMTP id a92af1059eb24-1c1c3fba7bdmr6038897c88.31.1797854817854;
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
Received: from localhost (108.126.126.34.bc.googleusercontent.com. [34.126.126.108])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c15f8c886csm26016777c88.10.2026.12.21.04.06.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
From: Padmini K M <padminikm@chromium.org>
To: linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Mark Chen <mark-yw.chen@mediatek.com>,
	Chih-Ying Chiang <chih-yin.chiang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Padmini K M <padminikm@chromium.org>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btmtksdio: fix UAF in btmtksdio_probe() error path
Date: Mon, 21 Dec 2026 12:06:49 +0000
Message-ID: <20261221120649.1263452-1-padminikm@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_040702_443693_5FFD065D 
X-CRM114-Status: GOOD (  13.73  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In btmtksdio_probe(), devm_device_init_wakeup() and
devm_gpiod_get_optional() are called after hci_register_dev() has
already succeeded and published the hci_dev (including queuing
hdev->power_on work). If either call returns an error (such as
-EPROBE_DEFER from devm_gpiod_get_optional() or -ENOMEM from
devm_device_init_wakeup()), btmtksdio_probe() returns that error
without calling hci_unregister_dev() or hci_free_dev().

The driver core then runs devres_release_all() and frees the
devm-allocated struct btmtksdio_dev while the stranded hci_dev remains
registered on hci_dev_list, causing a use-after-free when the queued
power-on worker (btmtksdio_open() / btmtksdio_setup()) or a subsequent
HCI operation dereferences hci_get_drvdata(hdev).

Calling devm_gpiod_get_optional() after hci_register_dev() also races
with btmtksdio_setup(), which reads bdev->reset asynchronously.

Initialize device wakeup and acquire the optional reset GPIO before
allocating and registering the HCI device so that no fallible operation
remains after hci_register_dev() succeeds.

Fixes: ce64b3e94919 ("Bluetooth: mt7921s: Support wake on bluetooth")
Fixes: 8fafe702253d ("Bluetooth: mt7921s: support bluetooth reset mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Padmini K M <padminikm@chromium.org>
---
 drivers/bluetooth/btmtksdio.c | 51 +++++++++++++++++++----------------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index b6e16716b169..679ccdd21c48 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -1428,6 +1428,33 @@ static int btmtksdio_probe(struct sdio_func *func,
 	INIT_WORK(&bdev->txrx_work, btmtksdio_txrx_work);
 	skb_queue_head_init(&bdev->txq);
 
+	/*
+	 * Acquire wakeup and optional reset GPIO before publishing hdev so
+	 * probe cannot fail after hci_register_dev() has succeeded.
+	 */
+	err = devm_device_init_wakeup(bdev->dev);
+	if (err) {
+		dev_err(&func->dev, "failed to initialize device wakeup\n");
+		return err;
+	}
+
+	restore_node = false;
+	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
+		restore_node = true;
+		old_node = bdev->dev->of_node;
+		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
+							     "mediatek,mt7921s-bluetooth");
+	}
+
+	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
+					      GPIOD_OUT_LOW);
+	if (restore_node) {
+		of_node_put(bdev->dev->of_node);
+		bdev->dev->of_node = old_node;
+	}
+	if (IS_ERR(bdev->reset))
+		return PTR_ERR(bdev->reset);
+
 	/* Initialize and register HCI device */
 	hdev = hci_alloc_dev();
 	if (!hdev) {
@@ -1491,29 +1518,7 @@ static int btmtksdio_probe(struct sdio_func *func,
 	 */
 	pm_runtime_put_noidle(bdev->dev);
 
-	err = devm_device_init_wakeup(bdev->dev);
-	if (err)
-		bt_dev_err(hdev, "failed to initialize device wakeup");
-
-	restore_node = false;
-	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
-		restore_node = true;
-		old_node = bdev->dev->of_node;
-		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
-							     "mediatek,mt7921s-bluetooth");
-	}
-
-	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
-					      GPIOD_OUT_LOW);
-	if (IS_ERR(bdev->reset))
-		err = PTR_ERR(bdev->reset);
-
-	if (restore_node) {
-		of_node_put(bdev->dev->of_node);
-		bdev->dev->of_node = old_node;
-	}
-
-	return err;
+	return 0;
 }
 
 static void btmtksdio_remove(struct sdio_func *func)

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.98.0.rc2.307.g244b56dba8-goog


