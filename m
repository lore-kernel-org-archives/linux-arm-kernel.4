Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D477D606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 16:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4bOKE369
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wGBE1Tr8fniAsG7ni2kyW0aKf0GO6OzMO0WAJ4wOWVw=; b=4bOKE3690G0TjVMheU4vfSykxp
	BgA6P19hs9FGtbC/qPyEIEach1lIk0tY9JqQHycVA0kJmcT7VeV4d7e4sjMZaFY6sGIsIdzx6pv6G
	hYwDdlKb0woaFjkb1sFFM6m9KQc2fVJcja7AaPkf1/t7IdUwKbXeQuTDxR2BTF62qHBzWvWerQt+f
	UPa8T/WhszdFufSaMI44eWblUzjvhb5rp8u77wQ6u+nVHDlmO3Ig01xMoSGE5QAswzRlGY/c3K4DD
	9SsWP0MxB3Uyhd1FkNULERKh4amLwSp3WoGKR0gIeK853Q5asSbHbEVnloYBEXvK5jFVn/1DGspHi
	jjVXk+Eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPXA-00000003HsP-3dMZ;
	Sat, 12 Dec 2026 16:01:17 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPX6-00000003Hon-1tog;
	Sat, 12 Dec 2026 16:01:14 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNw1-000000005M2-2Z3f;
	Sat, 12 Dec 2026 16:01:05 +0000
Date: Sat, 12 Dec 2026 16:01:03 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Bryan O'Donoghue <bod@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Gerald Loacker <gerald.loacker@wolfvision.net>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Cc: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH v2 5/6] media: rockchip: rkcif: raise the MIPI DMA write
 priority
Message-ID: <eead2542dafa4aae8fcf7c03d11b8dcb75674346.1797085955.git.daniel@makrotopia.org>
References: <cover.1797085955.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797085955.git.daniel@makrotopia.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_080112_495178_5D33FDBD 
X-CRM114-Status: GOOD (  16.66  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MIPI control register holds the DDR urgency controls of the write
FIFO: a pressure level and a hurry level, each with its enable, and the
FIFO water line above which they apply. The driver sets only the water
line enable bit.

Program the values the vendor driver uses, pressure and hurry at level
three from a quarter-full FIFO, so that the capture raises its priority
on the memory bus as the FIFO fills. The bit layout is the same on the
RK3568, RV1126 and RK3588; the RK3576 keeps the value it has now.
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2:
- rebased onto the RK3576 support; the control value moved into the
  match data, and the RK3576 keeps writing bit 0 alone
- v1: https://lore.kernel.org/linux-media/38f62ccfaf96bca1c79755cf393f89c6177fdd15.1793702189.git.daniel@makrotopia.org/

 .../rockchip/rkcif/rkcif-capture-mipi.c       | 23 +++++++++++++------
 .../platform/rockchip/rkcif/rkcif-common.h    |  1 +
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 5fc2708cecb51..a689a45252eba 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -45,7 +45,18 @@
 #define RK3588_MIPI_CTRL0_CROP_EN     BIT(4)
 #define RK3588_MIPI_CTRL0_PARSE(type) ((type) << 1)
 
-#define RK3588_MIPI_CTRL_CAP_EN       BIT(0)
+#define RKCIF_MIPI_CTRL_PRESS_VALUE(x) ((x) << 13)
+#define RKCIF_MIPI_CTRL_PRESS_ENABLE BIT(12)
+#define RKCIF_MIPI_CTRL_HURRY_VALUE(x) ((x) << 5)
+#define RKCIF_MIPI_CTRL_HURRY_ENABLE BIT(4)
+#define RKCIF_MIPI_CTRL_WATER_LINE_25 (0x2 << 1)
+#define RKCIF_MIPI_CTRL_WATER_LINE_ENABLE BIT(0)
+#define RKCIF_MIPI_CTRL_DMA_PRIORITY                                     \
+	(RKCIF_MIPI_CTRL_PRESS_VALUE(3) | RKCIF_MIPI_CTRL_PRESS_ENABLE | \
+	 RKCIF_MIPI_CTRL_HURRY_VALUE(3) | RKCIF_MIPI_CTRL_HURRY_ENABLE | \
+	 RKCIF_MIPI_CTRL_WATER_LINE_25 | RKCIF_MIPI_CTRL_WATER_LINE_ENABLE)
+
+#define RK3576_MIPI_CTRL_CAP_EN BIT(0)
 
 #define RKCIF_MIPI_CTRL0_DT_ID(id)    ((id) << 10)
 #define RKCIF_MIPI_CTRL0_VC_ID(id)    ((id) << 8)
@@ -493,6 +504,7 @@ const struct rkcif_mipi_match_data rkcif_rk3568_vicap_mipi_match_data = {
 	.mipi_ctrl0 = rkcif_rk3568_mipi_ctrl0,
 	.errors = rk3568_mipi_errors,
 	.errors_num = ARRAY_SIZE(rk3568_mipi_errors),
+	.ctrl = RKCIF_MIPI_CTRL_DMA_PRIORITY,
 	.regs = {
 		[RKCIF_MIPI_CTRL] = 0x20,
 		[RKCIF_MIPI_INTEN] = 0xa4,
@@ -615,6 +627,7 @@ const struct rkcif_mipi_match_data rkcif_rk3576_vicap_mipi_match_data = {
 	.mipi_num = 5,
 	.mipi_ctrl0 = rkcif_rk3576_mipi_ctrl0,
 	.mipi_ctrl1 = rkcif_rk3576_mipi_ctrl1,
+	.ctrl = RK3576_MIPI_CTRL_CAP_EN,
 	.regs = {
 		[RKCIF_MIPI_CTRL] = 0x20,
 		[RKCIF_MIPI_INTEN] = 0x74,
@@ -746,6 +759,7 @@ const struct rkcif_mipi_match_data rkcif_rk3588_vicap_mipi_match_data = {
 	.mipi_ctrl0 = rkcif_rk3588_mipi_ctrl0,
 	.errors = rk3588_mipi_errors,
 	.errors_num = ARRAY_SIZE(rk3588_mipi_errors),
+	.ctrl = RKCIF_MIPI_CTRL_DMA_PRIORITY,
 	.regs = {
 		[RKCIF_MIPI_CTRL] = 0x20,
 		[RKCIF_MIPI_INTEN] = 0x74,
@@ -1068,12 +1082,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL1, ctrl1);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL0, ctrl0);
 
-	/*
-	 * TODO: This bit has a different meaning on the RK3568, but it is
-	 * set there by default anyway. While correct, this is not exactly
-	 * nice and shall be reworked during the next refactoring.
-	 */
-	rkcif_mipi_write(interface, RKCIF_MIPI_CTRL, RK3588_MIPI_CTRL_CAP_EN);
+	rkcif_mipi_write(interface, RKCIF_MIPI_CTRL, match_data->ctrl);
 
 	return 0;
 }
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index d9f1cf044be5e..be66c6b768039 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -232,6 +232,7 @@ struct rkcif_mipi_match_data {
 			  const struct rkcif_output_fmt *active_out_fmt);
 	const struct rkcif_mipi_error *errors;
 	unsigned int errors_num;
+	u32 ctrl;
 	struct {
 		unsigned int offset;
 	} blocks[RKCIF_MIPI_MAX - RKCIF_MIPI_BASE];
-- 
2.56.1

