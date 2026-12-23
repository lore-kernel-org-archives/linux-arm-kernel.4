Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8B1606A689
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 02:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q0o6Itlq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=A/DI/RM6SEfd6w4nW/J6vCHg26XRczMI9uWhQC/NYro=; b=q0o6ItlqmizKFKD0AL1JA0Urmn
	AWmErvUXmdWD8ObR495I+PbPYWKOG4wfLCLaYzpMKQNneLE7fT/DqZufGd1mTIQBzmkxRt2vHzl8E
	Ruv1zF3EQh5qyCHp474lHFwNFCGyNIbwvxUn5f49tiHFStB+5TDXVeQPgyvyvVjXluT1cq+0dsQYy
	iMRTesWOrIYvbbZBBZoM+kDx2KTYgBpxLP2fTZSrs/14yW1MuFrZqG/MACCgMrJf/myBPQckBcgPb
	dLcm0TGesPUsMtIK3LluUhujpKuHm5uQvjOgOLeMTrXApPtpV6fJB+Y+rdoW1oStIVP3TKitm4CEn
	wN4oHZow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBjA-0000000BwXY-0zuE;
	Wed, 23 Dec 2026 02:05:16 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBj6-0000000BwX0-1xdb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 02:05:15 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 23 Dec
 2026 10:05:02 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 23 Dec 2026 10:05:02 +0800
From: Jammy Huang <jammy_huang@aspeedtech.com>
Date: Wed, 23 Dec 2026 10:05:01 +0800
Subject: [PATCH] media: aspeed: Fix capture mode when only the refresh rate
 changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261223-aspeed-video-refresh-rate-v1-1-ac67a616878a@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAEwsK2sC/x2MsQqAMAwFf0UyG9CIHfwVcSj2qVlUEhGh+O8Wx
 +O4y+QwhdNQZTLc6nrsBdq6onmL+wrWVJikkdCKCEc/gcS3JhxsWAy+scULHHoJErqE2MxU+rN
 Yff73OL3vB0vdEFFrAAAA
X-Change-ID: 20261222-aspeed-video-refresh-rate-6526263dea0c
To: Eddie James <eajames@linux.ibm.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>
CC: <linux-media@vger.kernel.org>, <openbmc@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-aspeed@lists.ozlabs.org>,
	Jammy Huang <jammy_huang@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991502; l=2355;
 i=jammy_huang@aspeedtech.com; s=20251124; h=from:subject:message-id;
 bh=ykJyJM2BSwgPn6M4+UMDiNzCTbAYuWHHj5T21lWziCg=;
 b=WT4rQ9inp+HV+lIC9afmVnqtKjvxmTvSze/lPldTe2NlCZpc/iXkz1AzfG59NkLgDyHSlg2s7
 bL4Va4baH1vBgaF6+4uioxu6e/MWEqwT9huJ1XWACf9vYagxTDJCDr6
X-Developer-Key: i=jammy_huang@aspeedtech.com; a=ed25519;
 pk=E5YwijeJZZcuDR6srvwNlXrNHvLxwipUg3Mb/xxUF9o=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_180512_539069_AB51CF60 
X-CRM114-Status: GOOD (  15.06  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_video_resolution_work() calls aspeed_video_init_regs(), which
resets VE_CTRL to its default and thereby clears VE_CTRL_DIRECT_FETCH.
The capture mode and the VE_TGS_* frame edges are only programmed again
by aspeed_video_set_resolution(), which runs when userspace calls
VIDIOC_S_DV_TIMINGS after a source change event.

If only the refresh rate changes, the frame size stays the same, no
source change event is sent and userspace has no reason to set the
timings again. The engine is then left in sync mode with stale frame
edges.

When the detected frame size matches the active one and a valid signal
is present, apply the detected timings again before restarting
streaming. The frame size is unchanged, so the format and the vb2
buffers are not affected, and size changes and signal loss are still
reported to userspace through the source change event.

Fixes: d2b4387f3bdf ("media: platform: Add Aspeed Video Engine driver")
Signed-off-by: Jammy Huang <jammy_huang@aspeedtech.com>
---
 drivers/media/platform/aspeed/aspeed-video.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/aspeed/aspeed-video.c b/drivers/media/platform/aspeed/aspeed-video.c
index 95bb3b75d2f..a6f5c0b7d7c 100644
--- a/drivers/media/platform/aspeed/aspeed-video.c
+++ b/drivers/media/platform/aspeed/aspeed-video.c
@@ -1867,9 +1867,18 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 
 		v4l2_dbg(1, debug, &video->v4l2_dev, "fire source change event\n");
 		v4l2_event_queue(&video->vdev, &ev);
-	} else if (test_bit(VIDEO_STREAMING, &video->flags)) {
+	} else {
+		/*
+		 * Frame size is unchanged, but other timings (e.g. refresh rate)
+		 * may differ and aspeed_video_init_regs() has reset the capture
+		 * mode, so apply the detected timings again.
+		 */
+		if (!video->v4l2_input_status)
+			aspeed_video_update_timings(video, &video->detected_timings);
+
 		/* No resolution change so just restart streaming */
-		aspeed_video_start_frame(video);
+		if (test_bit(VIDEO_STREAMING, &video->flags))
+			aspeed_video_start_frame(video);
 	}
 
 done:

---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-aspeed-video-refresh-rate-6526263dea0c

Best regards,
-- 
Jammy Huang <jammy_huang@aspeedtech.com>


