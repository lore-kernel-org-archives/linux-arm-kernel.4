Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250D5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 14:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GNfuxqsw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWwgX4r7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P2LB4s87Xgs9QhJSjBy7QvN3tzJcB0syD4QkvH66IRU=; b=GNfuxqsw7fGi75OdJBYGC2JW44
	mq5wOnb9axk4mCz3bs9TkU8zMorm2M6XpMNrJukhXuSR+KaByTbNfH6JpXOZTJBB/SSYV5weVMDqW
	fMKV4iO+UHWTTPnU8mqxv7p6ryO7rsJ4SDwwwdUaXeVvHtpjLQkJ9mSpMYxbbTwLfcXxn4Q8yVP2t
	XDuJYSSgBBl1naq0E575751cK5Yhxn8443xI3MaC+3ygkvUHU9qHNtvmnGsTZA4UVA6t/F2hCBCXH
	19jtIg9tgEfRDv07O/Xabhz+FD5wJULf5Ft99iTIkibQ4oxL/4vCSH5zcLlE7raMG8OyRWoJt5Uir
	Ch4G6zpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh61p-0000000GQo3-2g8P;
	Fri, 25 Dec 2026 14:12:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh61n-0000000GQnN-0iLw;
	Fri, 25 Dec 2026 14:12:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 857E343F68;
	Fri, 25 Dec 2026 14:12:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798207934;
	b=ChORKYzLPk4Cec7xORqg8MiSg+cSvks59kIzgjFUeLBezX5AM9cZHJ1pCLSAWwG9ttwx
	 BecYxar/ooD4PxzpcETYPA+LFNl3yGHau9l9fIruYTy9Hwn8MviDCg1ujimv508TTDkLs
	 UIxQvkExNQOD2FyMftOUPJD/NgoDqWfxRZueHvH+vdP5vOmB4nFH0dvNOZjBZgSnBMftD
	 r553Wsi+89ZH1Yf9a9zwgf/HCCXXU6mHSXOED+9xQv7v7WDCreF2tRbrurYQ/42Bi5cqY
	 w0PG0MCqo5d9IAdGm5017y65PyA9eMSz+V1yONW0r1yFqW9/oQdgft3fBmVzJ5reAAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207934;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P2LB4s87Xgs9QhJSjBy7QvN3tzJcB0syD4QkvH66IRU=;
	b=QnOUqFxnqOYOob5BCAXhCYqTY6abV8tf5NfF6YjstWqD0SJ1euULM7AzExT/Nu0xUwfZ
	 mLhxcsw9ZvOtqQ9BnpePdLqD6Avei7ZgElV0sTM98377osevTp+N5YSoKHlmd5unFyud9
	 fiCKBZNBdY7SaXi09xF9dh6dT+B2XEIufKKa/u0kozTvMcMdlb9ZuMu4V2TRMUCJL1jQJ
	 BNhr+SyZJKg7LSBnl28uAD4jYagB/33RbI9gucXcLaZpxnVknpwzaXGw9E+jJ9BU1T9jZ
	 z7kfeOqnLBEoRobuGGDR6SFmNT6OBwJ+FbJNBGc8ppul/AqIe0VJmIZhzCoWu1Mey0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D9B031F000DA;
	Fri, 25 Dec 2026 14:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207934;
	bh=P2LB4s87Xgs9QhJSjBy7QvN3tzJcB0syD4QkvH66IRU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IWwgX4r7iXvqMBn0Zie/nBXKyXpx+jkwpyQ7QfXE/AvWn31cRQpbD4z8K4HqCX9XN
	 ACjunJLN8Hk/3Grbputzcbo4HwZsgXzSpowR4M9MBHUnNYC35W3A99PCyc+XaTbevs
	 3zwu789nNxAON9JVYHJ9MydwQrJIu/dfg/GoYuCmwH/dJAAgQtJUy7YjHI2sb1+dgL
	 3yMtVbuDTdUc4FcfPRy+3uu6AK5OlgKn0dS+WQoVzipTK5LYI4NcT4YaD6+j9yvakf
	 giQk/Ftp+I4TxrcP30V+V+QOP+OT/Mec5vfblODXdyRsTtEySsUDcVFkAqqKbDAolO
	 OBoKyvaRzJS+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64AFF579A5;
	Fri, 25 Dec 2026 14:12:13 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Date: Sat, 26 Dec 2026 01:13:22 +1100
Subject: [PATCH v5 1/3] usb: musb: sunxi: Assert reset before deasserting
 on init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-usb-sunxi-reset-fix-v5-1-e1f66b70555d@roadbobek.com>
References: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
In-Reply-To: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, 
 Hans de Goede <hansg@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798208001; l=1559;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=5xUxniYj9t/qtCmiwvx8EeuUlfNsD71iFitOONmG7ek=;
 b=9i3sPBGJ7DqF1v8/1Ho47/GOM6nBWTN6PSNxh+0NGPcRkMXoQLTh9rdDiND1xDAssFkXMe0mS
 lKJrwZlhY2gB76VdCovI+fQy18y/kF3ka879obvt20VKeBHne5hfVNf
X-Developer-Key: i=admin@roadbobek.com; a=ed25519;
 pk=TcWSTwITMylwCZLYbw80sv2LQx1zButqiT90TFVvhas=
X-Endpoint-Received: by B4 Relay for admin@roadbobek.com/20261117 with
 auth_id=1548
X-Original-From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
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
Reply-To: admin@roadbobek.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>

When a bootloader such as U-Boot (for example with
CONFIG_USB_MUSB_HOST=y) initializes MUSB and boots Linux without
stopping USB first, the controller reset line is already deasserted at
probe time.

In that case reset_control_deassert() in sunxi_musb_init() is a no-op
and stale MUSB register state persists across boot. On Allwinner A33,
MUSB stays wedged in a_wait_bcon with DevCtl=0x99, Power=0xf0, and a
frozen Frame counter even across hot-unplug and replug.

Assert glue->rst briefly before deasserting it when
SUNXI_MUSB_FL_HAS_RESET is set so MUSB starts cleanly.

Tested on an Allwinner A33 Q8 tablet (Laser MID-786).

Fixes: 132e23775779 ("usb: musb: sunxi: Add support for musb controller in A31 SoC")
Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
 drivers/usb/musb/sunxi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/musb/sunxi.c b/drivers/usb/musb/sunxi.c
index a17b1c150626..cc13b5d4beb8 100644
--- a/drivers/usb/musb/sunxi.c
+++ b/drivers/usb/musb/sunxi.c
@@ -9,6 +9,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/extcon.h>
 #include <linux/io.h>
@@ -239,6 +240,10 @@ static int sunxi_musb_init(struct musb *musb)
 		goto error_sram_release;
 
 	if (test_bit(SUNXI_MUSB_FL_HAS_RESET, &glue->flags)) {
+		ret = reset_control_assert(glue->rst);
+		if (ret)
+			goto error_clk_disable;
+		fsleep(10);
 		ret = reset_control_deassert(glue->rst);
 		if (ret)
 			goto error_clk_disable;

-- 
2.53.0



