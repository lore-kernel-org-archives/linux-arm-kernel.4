Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2752E606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yZFtpJYG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d740rmkt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=; b=yZFtpJYGNZ1c1A83o9cNeFoCzN
	Ym9mcLdpAzKvs5Eu+ZJGgd+z+HpG2gW0/T4/J/sb2w4oKYlXKFk3syFVi4jM7N6rxNqCIACm7R3H4
	T/EtPS8oLz1BKTWhy1ZGs2wtrtXRAGcKJmCkzXj3yNM2FmYHEqk8K5nUlfBgQ6n5CzSYmB/POHuoo
	RlR+BbMr5OLIplCAjkctRlHdH4fCBjLrOpJ5NZm0jGCnGTGvumCWmq7GQWtdJBR+4nlfeg+rl9D6X
	UuQh2TIUMAGBCzwRrAvgYtBTlSpJ3Wm1L4HL/e4gqzK38F9rbJm+gMu+DSKmheHI+iVVJKmoeY0Uz
	3gn+jkVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIyE-00000000Ir6-2LFC;
	Thu, 31 Dec 2026 16:25:42 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIyB-00000000IqJ-2Eep
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:25:41 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso31041895e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 08:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734337; x=1799339137; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=d740rmktiWrlf1F32VLP3caGf7YySm73rigJXjAVx5fYrBZAIBF2Um5s/hiaqdAz+2
         XMZym+1AR4wAJDNYPwHXTHcsGBMN95P92YM3qbRqFntbQsCgB983HHynJR1JoWlkr94n
         /Rwjf02x3vlOnersU2WfmyMj2A1z7wEUX1L9Wvbcb+5H/33E0UWSFRrpRXfJqPa8B3mV
         23yTx+JrOLJ4sirdpcW9PumFrKBpgcuE/dq0YnwaPwkfYWV/LJQHfOlj8zkZ5bFeqa5p
         IQIEDkP0vfYU9bHtB14WYw372GpN3LnGKV6+GbFQ1G65mahMlGY7/0f3bfMCjFEMzdNj
         lrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734337; x=1799339137;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=uJ5Q3BXlx2umz5n4KQoMlnOAFrMq7qMpg6+CUfBxTO1TocoNgP85HTRtu3YTJF85QQ
         acDFfOc/5+tul6CVa5ZRl38gzEPC4adojpb75XjebSyXTkbSpCw+nw2CxU+gF+sZ8p15
         tPkDug97582Y9SDwZzyTBQ3PPzZBCDoJTHUz1FZawPMrGEuhkQ8z1fFMWCGrxwapK1mt
         Xb5pIn/+pxW9Rl8q7BTjsbWH3HH2nej8X2ncL3i9pCA/md1mzN2n28W+V0S2dXpaSYc5
         fxx3+PcbBdnnxmx1faAKjZxa1BTGlqylEwZURyX45KzHS5+TLmLV7aAnuDNfzyetTO9N
         MlDA==
X-Forwarded-Encrypted: i=1; AL+hErFtyA12aDYtoiyYYHTWmvs//JXCEQInRhbSXi+gYTIYZV3qJAII/aUeApDzuRMN5ILzBAxPN+AP8ASY+eYfOEMG@lists.infradead.org
X-Gm-Message-State: AB4q+uHcPlPvy3LEOZgBQd9qIVWXF/c7bwWZ9lZC1OypykMKaUH9SMp8
	u31/cNcooZ+vG5C1J3NFKCDHlBWed5L62PAWpHA8nZwleycve5J+r0Oj
X-Gm-Gg: AZFdTZeWiM067TXEzrKgpuJlTe4MhEQQzdX8u69GfxFgBYWxPvT9n5XRuEzLj0lFYok
	1dSlDWSdd+OcduEEfHQruxZUZ0RlnmNSsY0LUOsjkxW2bBgga/G6DTNtsk/TeOEsR0mg/3TWd3Z
	VXBn5Y2U3xfcqr41LzIFm4vu6BnVJrm/6SlyDG+Y9xycQXMkWaKNWX3ikUt4pe+y4DsxSCwiUjo
	gb0gHxFeB13m9Z5M1wMoFEKHa6Y5+n4fHAX0x/wlQGQ9eFnr+6JDXmhcmvSAH1T5otoC6PqLlIy
	la1vzcKbx5+GCAa7AfysnG/DgeJW1yOkzhwwnX4yfUWzpLflOFoTfjOd6D6O67tBf4dNdTRxSFU
	brg7aNu7QndAAG4HioLs+CUX6hUnccJy/C+8olNx2OwJPpuD1Ah3VFJ97jJgxU2TTqUOOQJEb5q
	ZOEir8LH54teUcmVZjbAAvMFO6nbU06JgbUH+aZGO/uXTsXCLwMz0skET7h0EW6JaBsMvg0Cbtv
	gIQZEM/JB+OrK9dXCvrlIWNc64LUwQ9dlBjaoFx6tJwwOtiAsvltDS3RP1SIOfqB+IOiDz7FqiL
	XYVYO4cfwRLrDLiilNRhPcrjScB2urtWNDWtGxwwnw0EDd2XsIzXqdWNd3GXmAxnEUhVKb4SY22
	KHmbU931gXCFId2oN0XU=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr439517565e9.11.1798734336931;
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:200c:fdec:fc4d:f3db])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm655819285e9.4.2026.12.31.08.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH] media: meson: vdec: vp9: fix NULL dereference of prev_frame
Date: Thu, 31 Dec 2026 17:25:20 +0100
Message-ID: <20261231162520.4873-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_082539_611172_BE48E904 
X-CRM114-Status: GOOD (  17.11  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

codec_vp9_set_mpred_mv() reads vp9->prev_frame without checking that there
is one. It is NULL when the stream starts on an inter frame, as after two
seeks in a row, or when the last frame found no CAPTURE buffer. The IRQ
thread then oopses:

  codec_vp9_sync_ref: couldn't find VP9 ref -1
  Unable to handle kernel read from unreadable memory at virtual address 000000000000002c

0x2c is the offset of vp9_frame.width.

Only use the previous motion vectors if there is a previous frame. Give the
read registers the address of the current buffer otherwise, and still
program the write registers.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    Doruk Tan Ozturk reported this bug from static analysis in June, then
    dropped the patch because it skipped the write registers. It had not been
    tested, for lack of hardware:
    https://lkml.iu.edu/2606.3/06331.html
    
    Tested on 6.12.122 with local meson-vdec patches (seek fixes and the HEVC
    codec), where codec_vp9_set_mpred_mv() was the same as in mainline. The oops
    happened once in a stress run. With this patch, 3 min of seeks 50 to 300 ms
    apart in a 1080p VP9 file reached the condition 7 times: no oops, and playback
    went on each time.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    I have the hardware and can test other meson-vdec patches.

 drivers/staging/media/meson/vdec/codec_vp9.c | 28 +++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index 8e80ecf84..a1d3508a9 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -983,13 +983,21 @@ static void codec_vp9_set_mpred_mv(struct amvdec_core *core,
 				   struct codec_vp9 *vp9)
 {
 	int mpred_mv_rd_end_addr;
-	int use_prev_frame_mvs = vp9->prev_frame->width ==
-					vp9->cur_frame->width &&
-				 vp9->prev_frame->height ==
-					vp9->cur_frame->height &&
-				 !vp9->prev_frame->intra_only &&
-				 vp9->prev_frame->show &&
-				 vp9->prev_frame->type != KEY_FRAME;
+	struct vp9_frame *prev = vp9->prev_frame;
+	int use_prev_frame_mvs = prev &&
+				 prev->width == vp9->cur_frame->width &&
+				 prev->height == vp9->cur_frame->height &&
+				 !prev->intra_only &&
+				 prev->show &&
+				 prev->type != KEY_FRAME;
+
+	/*
+	 * No previous frame if the stream starts on an inter frame, or if the
+	 * last one had no buffer. Its vectors are unused then, but the hardware
+	 * still wants a valid address.
+	 */
+	if (!prev)
+		prev = vp9->cur_frame;
 
 	amvdec_write_dos(core, HEVC_MPRED_CTRL3, 0x24122412);
 	amvdec_write_dos(core, HEVC_MPRED_ABV_START_ADDR,
@@ -1005,12 +1013,12 @@ static void codec_vp9_set_mpred_mv(struct amvdec_core *core,
 			 codec_vp9_get_frame_mv_paddr(vp9, vp9->cur_frame));
 
 	amvdec_write_dos(core, HEVC_MPRED_MV_RD_START_ADDR,
-			 codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame));
+			 codec_vp9_get_frame_mv_paddr(vp9, prev));
 	amvdec_write_dos(core, HEVC_MPRED_MV_RPTR,
-			 codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame));
+			 codec_vp9_get_frame_mv_paddr(vp9, prev));
 
 	mpred_mv_rd_end_addr =
-			codec_vp9_get_frame_mv_paddr(vp9, vp9->prev_frame) +
+			codec_vp9_get_frame_mv_paddr(vp9, prev) +
 			(vp9->lcu_total * MV_MEM_UNIT);
 	amvdec_write_dos(core, HEVC_MPRED_MV_RD_END_ADDR, mpred_mv_rd_end_addr);
 }

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0


