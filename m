Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC4E606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 16:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OMqx+496
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sP6yynzjkRJ241ZEnhoHhYSlmaI+Y1XmXktAqHMJ7wo=; b=OMqx+4969cD1KQtgb7n/VeyQ/E
	oa6okyh0tXYaZjGRlAIHTONFDHJMeWhUk2aCWfk7/C36OHiTOuyKWoKuR3ivES6M+2h5PQ0IyN/VV
	jGcIUVN1AG8Ff4WQpWPXCWvTnKKsEBtnqZRFF8KihPie2fVGvkyGvUHZEXnfKBQlcAvCoXRYVCycM
	vimwLng6U2jWCssX8dAvkBCaHXGHkekWF+VBkInA/prfiGOpwPU6Hmnm8mllrmKYlKWcERQJjKFi7
	qNTPSqkKmSjnAO5Fvz0s/U8nD36KVcsMNafy26yEhRX6QO9NYGf5RKvy3xa/XcRQKZvYu9ZG/q+uG
	ObTZ0PHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPWk-00000003HZO-2c4m;
	Sat, 12 Dec 2026 16:00:50 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPWh-00000003HX7-1O5T;
	Sat, 12 Dec 2026 16:00:48 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNvc-000000005LT-2JUQ;
	Sat, 12 Dec 2026 16:00:40 +0000
Date: Sat, 12 Dec 2026 16:00:37 +0000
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
Subject: [PATCH v2 2/6] media: rockchip: rkcif: write the MIPI interrupt
 enable mask
Message-ID: <4dab5e29db1e91c4cbba988e373711ba943216e9.1797085955.git.daniel@makrotopia.org>
References: <cover.1797085955.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797085955.git.daniel@makrotopia.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_080047_454380_59425AFF 
X-CRM114-Status: GOOD (  15.65  )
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

rkcif_mipi_start_streaming() ORs the frame end bits of a stream into
the interrupt enable register and keeps every other bit it holds. The
register comes out of the block reset and out of a power domain cycle
as 0x07ffffff, all 27 sources enabled, but the handler claims the
interrupt only for a frame end. On an RV1126 at 30 frames per second
the line counter interrupt alone then raises about a thousand
interrupts per second, 97 percent of them returned as unhandled. Write
FIFO overflows on top of that made the kernel disable the interrupt,
after which frames completed only from the spurious interrupt poll.

Keep the sources enabled by the streams of an interface in a mask
under the register lock, write the register from it at stream start
and stop, and claim the interrupt whenever the handler has read and
cleared a status bit.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2:
- write the enable register from the streams' mask at stream start and
  stop, instead of masking it after reset and resume (Michael); this
  no longer touches rkcif_runtime_suspend()
- moved after the stop path fix, which adds the register lock
- v1: https://lore.kernel.org/linux-media/24332831989fde000959b3d3037333f511b95ece.1793702189.git.daniel@makrotopia.org/

 .../platform/rockchip/rkcif/rkcif-capture-mipi.c   | 14 ++++++++------
 .../media/platform/rockchip/rkcif/rkcif-common.h   |  1 +
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 47714bdd9f3f9..a8123c743a705 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -920,9 +920,9 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 
 	scoped_guard(spinlock_irqsave, &interface->irq_reg_lock) {
-		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
-		int_temp |= int_mask;
-		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
+		interface->irq_en |= int_mask;
+		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN,
+				 interface->irq_en);
 
 		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
 		int_temp &= ~int_mask;
@@ -960,9 +960,9 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);
 
 	scoped_guard(spinlock_irqsave, &interface->irq_reg_lock) {
-		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTEN);
-		int_temp &= ~int_mask;
-		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN, int_temp);
+		interface->irq_en &= ~int_mask;
+		rkcif_mipi_write(interface, RKCIF_MIPI_INTEN,
+				 interface->irq_en);
 
 		int_temp = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
 		int_temp &= ~int_mask;
@@ -993,6 +993,8 @@ irqreturn_t rkcif_mipi_isr(int irq, void *ctx)
 
 		intstat = rkcif_mipi_read(interface, RKCIF_MIPI_INTSTAT);
 		rkcif_mipi_write(interface, RKCIF_MIPI_INTSTAT, intstat);
+		if (intstat)
+			ret = IRQ_HANDLED;
 
 		for (unsigned int j = 0; j < interface->streams_num; j++) {
 			struct rkcif_stream *stream = &interface->streams[j];
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index 6bc6907624e46..7f145d5a784d0 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -200,6 +200,7 @@ struct rkcif_interface {
 
 	/* interrupt enable and status are shared by the streams of a block */
 	spinlock_t irq_reg_lock;
+	u32 irq_en;
 
 	void (*set_crop)(struct rkcif_stream *stream, u16 left, u16 top);
 };
-- 
2.56.1

