Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B59D606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h+V4bF7t;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=jeWBW9GI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8TQxvWgUdr7tcoSgzkPaPgzGmFDNIZ/3u4VSQRLj2Fk=; b=h+V4bF7t6nv7hWxJgUMPMB0WQ8
	G7A9mcOYHa1y/ffmORp4VaR3J7hFb6fdcX7xcFDJaemX8HVbruyOkt5twYbyj8M55JRULwIjT8kfA
	9KsBfmOxY0DUFXVRJHz/uQdO3yg/ykQiCsc9ocSjQkoPBoVEFE45Jyc3UCRwfwmtqiSE+zS1XORB3
	sXnqZ8eRviSk23nHSL7pKodykzjMawtnLhjLqXxTi3jS4GfQSU6djaAh/Walka7c1Y8elGxpNq3gK
	QEV2O8jzU0UIbY3LvXMVK6ewaux4DM5vxp+wKbUnfQuvXnZ4R+LVyIp0NtkQoUcTHSi8sQZGQZvF+
	uBBa+Wmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUxG-0000000B6EG-3RSk;
	Tue, 15 Dec 2026 16:00:42 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwb-0000000B5om-2ipK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:00:26 +0000
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076708b;
	Tue, 15 Dec 2026 23:59:56 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] firmware: imx: scu: validate hdr->size in imx_scu_rx_callback()
Date: Tue, 15 Dec 2026 23:59:56 +0800
Message-ID: <20261215155956.95861-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6e922e03a1kunm52e3f9ff1f28f5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZThpMVklDH0NMSkIdSBgYQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCTU
	hKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=jeWBW9GI1dzm2wQKDayTc9NLNuL/ZnOiS8Src/u1rqrvbxAiFzHEu9QDC7nFWI3ZiYFSvVYTt1s7hIkBZLLZyVifxML/CM3GIh0QfHnpFxIKJL7BH6LiOO46jQUFsi5EFyFzTAlsu+hIip42wYjdW5IEWvMWCo8Lpu+K2W+ZUk4=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=8TQxvWgUdr7tcoSgzkPaPgzGmFDNIZ/3u4VSQRLj2Fk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080005_102197_73E1A2AF 
X-CRM114-Status: GOOD (  10.75  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While imx_scu_ipc_write() validates that outbound hdr.size does not
exceed IMX_SC_RPC_MAX_MSG (8 words), imx_scu_rx_callback() trusts the
8-bit hdr->size returned by the SCU firmware in fast_ipc mode and copies
hdr->size 32-bit words into sc_ipc->msg[] without bounds checking. A
malformed SCU response with hdr->size > IMX_SC_RPC_MAX_MSG triggers a
slab or stack out-of-bounds write of up to 255 words.

Similarly, in non-fast_ipc mode, rx_size > 4 only emits a warning and
continues processing.

Reject invalid fast_ipc rx_size values (0 or > IMX_SC_RPC_MAX_MSG) and
abort early on oversized non-fast_ipc rx_size values.

Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/firmware/imx/imx-scu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-scu.c
index b9cc6da4d..4bd64983e 100644
--- a/drivers/firmware/imx/imx-scu.c
+++ b/drivers/firmware/imx/imx-scu.c
@@ -138,6 +138,11 @@ static void imx_scu_rx_callback(struct mbox_client *c, void *msg)
 	if (sc_ipc->fast_ipc) {
 		hdr = msg;
 		sc_ipc->rx_size = hdr->size;
+		if (!sc_ipc->rx_size || sc_ipc->rx_size > IMX_SC_RPC_MAX_MSG) {
+			dev_warn(sc_ipc->dev, "Invalid rx size %u\n",
+				 sc_ipc->rx_size);
+			return;
+		}
 		sc_ipc->msg[0] = *data++;
 
 		for (i = 1; i < sc_ipc->rx_size; i++)
@@ -152,9 +157,12 @@ static void imx_scu_rx_callback(struct mbox_client *c, void *msg)
 		hdr = msg;
 		sc_ipc->rx_size = hdr->size;
 		dev_dbg(sc_ipc->dev, "msg rx size %u\n", sc_ipc->rx_size);
-		if (sc_ipc->rx_size > 4)
+		if (sc_ipc->rx_size > 4) {
 			dev_warn(sc_ipc->dev, "RPC does not support receiving over 4 words: %u\n",
 				 sc_ipc->rx_size);
+			sc_ipc->rx_size = 0;
+			return;
+		}
 	}
 
 	sc_ipc->msg[sc_chan->idx] = *data;
-- 
2.34.1


