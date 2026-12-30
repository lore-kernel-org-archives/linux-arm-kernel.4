Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B815360A2634
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ACHP/srV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl1q1hKY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nTVvFbxtM/73d6YET8mR1Vu9ugeEMshNkOKrnrRXQTo=; b=ACHP/srVMW0IkN
	/ANQHsyZX99uz3uMrYkOQ+SOIwvG2512L6J6Pw6HCs9uCR68/PIq4Idp05vaHHA59JxKKCK2DF+nB
	6v7VKr6+RQX822KziK/eJsFvk8k2gzbOT4FngpeWPjH3z+E1ACuSsCKZddHZrIE744rw5cGuV5dwg
	pja3JfkfVpidutU1XZD4+IFujZnFlcjN7qNzaVEtw2MC5RDo5NRiciWgTYWLir3LZc0fqeYTTj5GZ
	8mq1UZhR46O7cyqgQvLENyTmLgW7afHHbkYFER936qV02ujWUCWw/Y7Aqoed0pDP9fTBnKiEZzO7O
	eXyzOVSv/L1C18RumvdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzQ-00000005Vur-1kUD;
	Wed, 30 Dec 2026 11:37:08 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzM-00000005Vt4-2rkk
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:06 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso68490155e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 03:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630622; x=1799235422; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTVvFbxtM/73d6YET8mR1Vu9ugeEMshNkOKrnrRXQTo=;
        b=sl1q1hKYCEAPUPdLiJHvDRMG0kOLoHUHOoZ0RMdK4xR1dk2SRTeoqYTkBmW1iObd3U
         tApvmdGhd0uP3WoeGSG6eT/xD0mXmniPOTNMO8yu2sN5px1elc5fscOzbkZ1CpE+P3f0
         NhHhTY/ZWt5N5q9W0Ua9jZ+mwhFlL0kmSTlIz8x9nDpcdz5W8M+INVTd1bWaxcBYwGaa
         +Be5YTa1AtedSTSStE2RaOeOau9LoRg2+Kg39vKzWiMwcRXgYIoUn+fjAnWWnhZvp76n
         octfzwJsF+kXxUtSVa1mozaI70XR1av7ASy8OChnveIMLxGzUlVScJCyZ1TitVc5edul
         Nlgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630622; x=1799235422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTVvFbxtM/73d6YET8mR1Vu9ugeEMshNkOKrnrRXQTo=;
        b=Cj12njlgyAL8aBSg+dbiX+rWzcrxhdPjZj3C3IV2+jlKrCzuO5+DaegTI5MTYg8BTw
         SM3gJ/rYoKGQ00nR8k/gyEChLTi2bGqWcX7ixdZjPZg1zujnYLxC8aLMFzK4T5ZJ6z4n
         houQjdug8P3/bSXWwNg2W/SiUg8Fa8rg2K6WO7l+/CvHz/JOM1yg1MevvycA3j6FqH+C
         E5NnOIwB4DvOYIncs0jvH5ty+PgWZxyHxFt4fjRuKzIZMyiJUU7XbarGmKlRVLB8cX+8
         WPbi1pGxSk9G4kbGGg8vdiY6+PQ1X+sLk9oDxJDv1kaldNoqNwaqon1LWxVVCn0k7Bas
         Op8Q==
X-Forwarded-Encrypted: i=1; AL+hErFB53PxRa5ZhJLIorQYDqtCZd8xyHEH6FcsFTsEX46IkmeDygl6jXqOaflR0GGCfTL723raHzyMAoqNNQ6FI0nw@lists.infradead.org
X-Gm-Message-State: AB4q+uG9YERvCj7YIEwlckjjPgM0zFRkaR4jzT5ztKFuaGQrig5whasW
	+jgo0UmNhORmidL3uyd5wgQSnx67ms8RH7EpiBGWkSm5U5ZBxwzGd6I7
X-Gm-Gg: AZFdTZey3TB6ILo2uMHsdFSfR/DksYZTvuVIHlaV1Mn2GohzjBw5WjTKIMWhmZz0J8B
	gxypFGZcY2nSfCqgxDv4kRFMSxyuyiSiyPC4J1qGDYOKTHONZMtopyBqQ1B5RawjdfWUdRypxof
	RpucBIFSZl9FczE3us/HovIkdFFB2dhJdt3I8r85dGxg0MSDsammnBscXC9Nz0mr3qEyHQDWDsh
	CfwXcZe2vjdbGDR5IexZvurVUU8b4ZtyjS1/u5KQLzwvRZTghpDBF/eU3F5hzhznOc6UstVSWpg
	kDvewSaEUvHa8V0P0VR1+s6eoQF4968Dvg8/Y83AQgsg2eLGC6Ji00IywAfF7plaTWNrbseP6nD
	ijTBouJy6p/IHJK989PYXnVEmyegUZJbrVHrnVEBGUglVq4AguMXi3z60JBTrdkw/iQonaI7QtQ
	i+UXkjDtn/epzQ7+YaXh0ZGTCuslx0bcZAS6MNzMDzLuUgh3jua09JwbBoj2QlLEFlAMEz7svsk
	CwPOA1NAtgsl0JQWw/99lJ8wJEMNs7H2DdcB/yy7Bnrf6tk7t6k+QB2OFJZI0kpF4sIicSs9YnT
	BjKotk78DxlMVvdU3YedOljvK14U9+pwdQtMxl5Uc5g80wILStnJtaiyH4k/vJ6bClY5/dNBanY
	RnFhQwKR/FdSj4mMltKHT3QRHMz4SuEhfsKqxnEs0mba+7CwxvTk=
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr258187585e9.29.1798630622349;
        Wed, 30 Dec 2026 03:37:02 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm998510905e9.3.2026.12.30.03.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:01 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Gerald Loacker <gerald.loacker@wolfvision.net>,
	"Alex A . Mihaylov" <minimumlaw@rambler.ru>,
	Daniel Golle <daniel@makrotopia.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rkcif: Fix packed YUV422 capture on RK3568
Date: Wed, 30 Dec 2026 12:37:00 +0100
Message-ID: <20261230113700.1816990-1-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
References: <20261215-rkcif-yuv422-v1-1-412b92463e8f@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033704_753579_7984E79B 
X-CRM114-Status: GOOD (  28.10  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VICAP of the RK3568 has no mode to write packed YUV422. The data goes
through the RAW8 mode, where the hardware counts horizontal positions in
bytes, but the driver programs them in pixels: only the left half of the
picture is written, and a crop window starts at half the requested offset.

Rockchip's own driver doubles the width of these formats on the SoCs that
come before the RK3588, for the same reason.

Double the width and the left side of the crop window for these formats on
the RK3568. The RK3588 has a dedicated mode and is not affected.

Tested on an RK3566 with a TC358743 HDMI to CSI-2 bridge, in UYVY at
640x480, 1280x720 and 1920x1080, and at 1280x720 with a crop window at
(160,40) and at (100,20). Without this change, the right half of the
buffer is left empty, and the first window starts at column 80.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Cc: stable@vger.kernel.org
Reported-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
Closes: https://lore.kernel.org/linux-media/26f99fad-d71c-4389-bb1d-a46a860d8072@rambler.ru/
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---

Notes:
    Hi Michael, Alex,
    
    I see the same half-empty frames as Alex on an RK3566, with another source.
    This patch goes on top of the RK3588 one, and handles
    RKCIF_MIPI_TYPE_YUV422_PACKET for the RK3568 as Alex asked. It also fixes the
    position of the crop window, which has the same problem.
    
    Michael, feel free to fold it into your v2. Alex, could you test it with your
    ADV7280-M?
    
    - Of the packed YUV422 formats, only UYVY was tested. The driver does
      not reorder the components on the RK3568.
    - RGB888 at 1280x720p60 was tested separately on the same board. The
      last nonzero column was 426 (zero-based), both with unmodified Linux
      7.4 rkcif and with the locally patched driver. The RGB888 truncation
      is a separate issue.
    - The RK3576 programs these formats as RAW8 as well. I left it as is, as I do
      not have the hardware.
    - The TC358743 also needs fixes in its driver and in dw-mipi-csi2rx, which I
      am sending separately. In rkcif, only the RK3588 patch and this one were
      applied.
    - With this bridge, the pictures are also rotated vertically, as the capture
      starts in the middle of a frame. This is a separate problem.
    
    This work was done with AI coding assistants: Claude Opus 5.6 and
    GPT-6.3-Astra.

 .../rockchip/rkcif/rkcif-capture-mipi.c       | 24 ++++++++++++++++++-
 .../platform/rockchip/rkcif/rkcif-common.h    |  2 ++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index e7ca56bc9..7d9e87559 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -431,6 +431,7 @@ rkcif_rk3568_mipi_ctrl0(struct rkcif_stream *stream,
 
 	switch (active_out_fmt->mipi.type) {
 	case RKCIF_MIPI_TYPE_RAW8:
+	case RKCIF_MIPI_TYPE_YUV422_PACKET:
 		break;
 	case RKCIF_MIPI_TYPE_RAW10:
 		ctrl0 |= RK3568_MIPI_CTRL0_WRDDR(0x1);
@@ -459,6 +460,7 @@ rkcif_rk3568_mipi_ctrl0(struct rkcif_stream *stream,
 
 const struct rkcif_mipi_match_data rkcif_rk3568_vicap_mipi_match_data = {
 	.mipi_num = 1,
+	.yuv422_packet_as_raw8 = true,
 	.mipi_ctrl0 = rkcif_rk3568_mipi_ctrl0,
 	.regs = {
 		[RKCIF_MIPI_CTRL] = 0x20,
@@ -902,6 +904,20 @@ static void rkcif_mipi_queue_buffer(struct rkcif_stream *stream,
 				buffer->buff_addr[RKCIF_PLANE_UV]);
 }
 
+/* Convert a horizontal position or size from pixels to hardware units */
+static u16 rkcif_mipi_hw_x(struct rkcif_stream *stream,
+			   const struct rkcif_output_fmt *active_out_fmt, u16 x)
+{
+	const struct rkcif_mipi_match_data *match_data =
+		stream->rkcif->match_data->mipi;
+
+	if (match_data->yuv422_packet_as_raw8 &&
+	    active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_YUV422_PACKET)
+		return x * 2;
+
+	return x;
+}
+
 static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 {
 	struct rkcif_interface *interface = stream->interface;
@@ -920,7 +936,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 		goto out;
 
 	height = stream->pix.height;
-	width = stream->pix.width;
+	width = rkcif_mipi_hw_x(stream, active_out_fmt, stream->pix.width);
 	vlw = stream->pix.plane_fmt[0].bytesperline;
 
 	match_data = stream->rkcif->match_data->mipi;
@@ -995,8 +1011,14 @@ static void rkcif_mipi_stop_streaming(struct rkcif_stream *stream)
 
 static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
 {
+	const struct rkcif_output_fmt *active_out_fmt;
 	u32 val;
 
+	active_out_fmt = rkcif_stream_find_output_fmt(stream, false,
+						      stream->pix.pixelformat);
+	if (active_out_fmt)
+		left = rkcif_mipi_hw_x(stream, active_out_fmt, left);
+
 	val = RKCIF_XY_COORD(left, top);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, val);
 }
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-common.h b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
index a5156f77f..45d71bf85 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-common.h
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-common.h
@@ -212,6 +212,8 @@ struct rkcif_interface {
 
 struct rkcif_mipi_match_data {
 	unsigned int mipi_num;
+	/* Packed YUV422 is written in RAW8 mode, with positions in bytes */
+	bool yuv422_packet_as_raw8;
 	unsigned int regs[RKCIF_MIPI_REGISTER_MAX];
 	unsigned int regs_id[RKCIF_ID_MAX][RKCIF_MIPI_ID_REGISTER_MAX];
 	u32 (*mipi_ctrl0)(struct rkcif_stream *stream,

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
prerequisite-patch-id: 581c7998698d82d1767b1c8b13e3c9c1b8dd9180
-- 
2.98.0


