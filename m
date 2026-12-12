Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB37B606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 16:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dGBosBtW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=64yjCvlNpQhc5M2RGU7Y+ZKjUPpaj6Jn3mCLWjrLTM4=; b=dGBosBtWGSaYBEC5f8PHvXW/xr
	TOa/98Mzfmjwe0/nbQK/Pu2WD8iJXYFNrh2n5Nq/wNDLe3je9IdQ+CkI3TP98HL91SP9mIz4EVmco
	5nJjdqvOf1bvTMeZcFkPHsAlKAy4Ay0MH1mX/B+6R97usq1Zf3O9TJBsasm8ck6XdwM7xWAa2GFii
	d6aL4vMb7UIWh880yg0KT6T02eBsmr/NAXCxAOeigDkkNa+HuFpOGT3HgZEdA9p7EvX/I5Eediu04
	z+knR6iedEDOOyjlquvA9zg+2MeEWlaeISClhrhdIZnAi7VIjVIM+tV/pstFS0M4V6QzjQpXuUGFc
	+hcKL21g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPWb-00000003HUM-1Knl;
	Sat, 12 Dec 2026 16:00:41 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPWY-00000003HSj-2K56;
	Sat, 12 Dec 2026 16:00:40 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNvT-000000005L6-3BSn;
	Sat, 12 Dec 2026 16:00:31 +0000
Date: Sat, 12 Dec 2026 16:00:29 +0000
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
Subject: [PATCH v2 1/6] media: rockchip: rkcif: fix the MIPI stop path
Message-ID: <2592d999e336755972cb648231eb9b70a0f5bef9.1797085955.git.daniel@makrotopia.org>
References: <cover.1797085955.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797085955.git.daniel@makrotopia.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_080038_750035_B069CA09 
X-CRM114-Status: GOOD (  19.67  )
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

rkcif_stream_stop_streaming() disables the source stream before it
waits for the capture to stop. The capture stops at the next frame
end, which the stopped source no longer sends, so a stop usually runs
into the one second timeout and completes from process context.

The interrupt handler calls rkcif_mipi_stop_streaming() at the frame
end that completes a stop, and that function takes the subdev state
mutex, which sleeps in hard interrupt context when it is contended.
The state is not read on either path; the mutex serialises the
read-modify-write of the interrupt enable and status registers, which
the streams of a MIPI block share.

Disable the source stream after the capture has stopped, and guard the
interrupt registers with a spinlock per interface, taken with
interrupts disabled, so that the handler and the process context paths
exclude each other.

Fixes: 501802e2ad51 ("media: rockchip: rkcif: add abstraction for dma blocks")
Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Suggested-by: Mehdi Djait <mehdi.djait@linux.intel.com>
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2:
- fold in the stop order change Mehdi posted in his review of v1
- use scoped_guard(spinlock_irqsave) and name the lock irq_reg_lock
  (Michael)
- moved to the front of the series; v1 was 2/6
- v1: https://lore.kernel.org/linux-media/744eeec346f96d580a9215c657951f5a737e734e.1793702189.git.daniel@makrotopia.org/

 .../rockchip/rkcif/rkcif-capture-mipi.c       | 46 ++++++++-----------
 .../platform/rockchip/rkcif/rkcif-common.h    |  3 ++
 .../platform/rockchip/rkcif/rkcif-stream.c    |  8 ++--
 3 files changed, 26 insertions(+), 31 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e172366f258c..47714bdd9f3f9 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -895,17 +895,13 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	struct rkcif_interface *interface = stream->interface;
 	const struct rkcif_output_fmt *active_out_fmt;
 	const struct rkcif_mipi_match_data *match_data;
-	struct v4l2_subdev_state *state;
 	u32 ctrl0 = 0, ctrl1 = 0, int_temp = 0, int_mask = 0, vlw = 0;
 	u16 height, width;
-	int ret = -EINVAL;
-
-	state = v4l2_subdev_lock_and_get_active_state(&interface->sd);
 
 	active_out_fmt = rkcif_stream_find_output_fmt(stream, false,
 						      stream->pix.pixelformat);
 	if (!active_out_fmt)
-		goto out;
+		return -EINVAL;
 
 	height = stream->pix.height;
 	width = stream->pix.width;
@@ -923,13 +919,15 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 
-	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
-	int_temp |= int_mask;
-	rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
+	scoped_guard(spinlock_irqsave, &interface->irq_reg_lock) {
+		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
+		int_temp |= int_mask;
+		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
 
-	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
-	int_temp &= ~int_mask;
-	rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
+		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
+		int_temp &= ~int_mask;
+		rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
+	}
 
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME0_VLW_Y, vlw);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME1_VLW_Y, vlw);
@@ -948,37 +946,30 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	 */
 	rkcif_mipi_write(interface, RKCIF_MIPI_CTRL, RK3588_MIPI_CTRL_CAP_EN);
 
-	ret = 0;
-
-out:
-	v4l2_subdev_unlock_state(state);
-	return ret;
+	return 0;
 }
 
 static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 {
 	struct rkcif_interface *interface = stream->interface;
-	struct v4l2_subdev_state *state;
 	u32 int_temp = 0, int_mask = 0;
 
-	state = v4l2_subdev_lock_and_get_active_state(&interface->sd);
-
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL0, 0);
 
 	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 
-	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
-	int_temp &= ~int_mask;
-	rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
+	scoped_guard(spinlock_irqsave, &interface->irq_reg_lock) {
+		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
+		int_temp &= ~int_mask;
+		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
 
-	int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
-	int_temp &= ~int_mask;
-	rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
+		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
+		int_temp &= ~int_mask;
+		rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, int_temp);
+	}
 
 	stream->stopping = false;
-
-	v4l2_subdev_unlock_state(state);
 }
 
 static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
@@ -1041,6 +1032,7 @@ int rkcif_mipi_register(struct rkcif_device *rkcif)
 		interface->in_fmts_num = ARRAY_SIZE(mipi_in_fmts);
 		interface->set_crop = rkcif_mipi_set_crop;
 		interface->streams_num = 0;
+		spin_lock_init(&interface->irq_reg_lock);
 		ret = rkcif_interface_register(rkcif, interface);
 		if (ret)
 			continue;
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index 08a213438d346..6bc6907624e46 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -198,6 +198,9 @@ struct rkcif_interface {
 		struct rkcif_dvp dvp;
 	};
 
+	/* interrupt enable and status are shared by the streams of a block */
+	spinlock_t irq_reg_lock;
+
 	void (*set_crop)(struct rkcif_stream *stream, u16 left, u16 top);
 };
 
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index b117ba57bc752..005a45eaf4972 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -308,10 +308,6 @@ static void rkcif_stream_stop_streaming(struct vb2_queue *queue)
 	u64 mask;
 	int ret;
 
-	mask = BIT_ULL(stream->id);
-	v4l2_subdev_disable_streams(&stream->interface->sd, RKCIF_IF_PAD_SRC,
-				    mask);
-
 	stream->stopping = true;
 	ret = wait_event_timeout(stream->wq_stopped, !stream->stopping,
 				 msecs_to_jiffies(1000));
@@ -319,6 +315,10 @@ static void rkcif_stream_stop_streaming(struct vb2_queue *queue)
 	if (!ret && stream->stop_streaming)
 		stream->stop_streaming(stream);
 
+	mask = BIT_ULL(stream->id);
+	v4l2_subdev_disable_streams(&stream->interface->sd, RKCIF_IF_PAD_SRC,
+				    mask);
+
 	pm_runtime_put(rkcif->dev);
 
 	rkcif_stream_return_all_buffers(stream, VB2_BUF_STATE_ERROR);
-- 
2.56.1

