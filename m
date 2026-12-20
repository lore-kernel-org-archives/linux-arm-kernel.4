Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B06606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 11:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jYKpCSSD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKlU9p/t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=; b=jYKpCSSDd/7PhQPjWOtxhaz+52
	eYrDAqL20GM8xK9HW0jovoz6UlV4j403qc+ffXO+1lhm2lXcTu2zsHqw5Wl+hbkBPkHrbqt/ZGm8X
	50PmjXqslPEBmNSuHdJ/YrpODZwLM8FnnfXM/bRK0d666zXJXe5oHfOmaGHe3hNiuGtVsHhoq/gOT
	S4K1tKETyxtzgJ94aBQtDoGuyYLgh4kPhG1pNqXmfXHDseMLqpzUMP2otWdlo2EXyZ4Y7hug/CiwK
	ht4MQKydbgCAp49xhxMu/Ib/mL7+kp7rTdOYZXtO46XYUNIz+8wgKE0/a6utym5huWGUpk/UP1DlH
	dLVLA4HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEm1-000000066Uu-12KL;
	Sun, 20 Dec 2026 11:08:17 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEly-000000066UC-2wx1
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 11:08:16 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso34479a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764894; x=1798369694; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
        b=KKlU9p/tDGy3YvbOK6dPMk/vrptJqJFFZ+7iN6L5jdOObYPJpUWRANuy6HGBqoQwHz
         TitXLvHgtkrr8TaMjr4aw+VPW6UQUP6MUBdLcMUNQSuiaq/WX3V6Ryn7Ivs+2PeDSL0v
         5TNChYl74jLebtVI9Z4WuxVVmqxYiWp5x0VIM5LtP0Y7UIe8N731A+7VL/Kw/riGKwFq
         yshYTanyPBV9AKgnW3WzHXfj+NHf9md4o/MAAMFaGiLxAwmC3k7Y0RaaGRgTt39Xrsz8
         wEmnK0OzftnliNBxxMHGUBGcwTpk8I/4cj+wdklLbuqp/u3k8FTaHztJocHV2iKwP984
         a/pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764894; x=1798369694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
        b=ma5wszYkCZn25skamN3iCdHNVsReihxMMS/K1MrQCozSaM2vIEMvXLw0wQLXnuJ+Tu
         u47yB6jdiOi91QqOvArre06trt0S5nuWFEVfeSjAW4+oirY56VpwvFYsmQumqyKMUnOd
         /leVpiksU5xsp7Qg12ZZLCYSsX6tDMXtMRwzmTO/OyodaMthnW4UvBU0NMWOFJMzakOU
         jtLbVaILAO4yyAqWfm0mYVzIHyMYs9sygfy6OqfBzSDjd38g8lnknanqBz2hqHEiRT7x
         3JWTJGCCk0+qZCArsVvQa/ZEaAlkBcs19GXUBofO71wminOvTO0OZDBZKZBcY4iU5NXE
         MXWg==
X-Forwarded-Encrypted: i=1; AL+hErGgNh1D6H8XNnPK/f/m7ZD8OjFhaKO4ModI01fyDeqOZq52OYr13eiIsf1SHw62yeq7xLSwyxvfyKJwT0OGncOS@lists.infradead.org
X-Gm-Message-State: AB4q+uEkvoSTC5Cvz4eC1Kb0kk0ziJtqa42viFNbo2yVMiX/cXivG2dq
	JE6MVzW44uk7/rFk9DL1dVg0YOs+8HCcWGBqcvtw16R1Hrhrf31YKXc/
X-Gm-Gg: AZFdTZelusga76dfVFlKZ5Y537cLR3zVZ4nHn5k8IyeC7DbtjvqfROIY9yf56brwvZq
	rqmiHBvHk8Afvy4v9zPqHHFDGoKCkFsourElrYckZ4fHp/Ay+mMaPd4KgVCH9xdJPPLyhSszwvO
	sLnTv6SLrFI+zPpwe71u0ojcBsTXJDvnlW2vOfocEelwaSHrSQpin5gd1ZPOklfjLkyJAEe7rWZ
	p/4mKXACsuhulo3TY8KnKZjdsgKtOmmcqCgF5iTr1P/6rp8OXayljnLrd8m5QsJQWNdSR6/Wrh6
	/bUhO6XHf1f2PQ39LaCv0wOVi9divRirB3SaJ98dMCX1pXwjo31dm2tUo0dzfQo4BylPLNNWZ1r
	UhDPsYKkiVLPrhFITVdXXlIGCdqvBaeDuoL5BwgtDwp5Vq6ZE2m8OsiE0k3eCx9OSJFQc1zYZvQ
	Fcuq6A36Qldg6jIrvPN3iMW1f7utR9hrgBzgjmVKivpyIuCfFskEoiYzSNa7Q/nAaPrL2nLCyBS
	y1nwngZ1Qi4fnCDqeJH/0ANgv/qfxvGtvLN8xJYpy6qBcoOEuJjYAaMXNm4vvTC0JhHoei7WnuJ
	TmpGvBWhBydD9lSrkRqG4Nu2ktKmkLZaAUjd2sVg6dFqG8J4JB2TJ65jNGbvgQ==
X-Received: by 2002:a17:90b:2804:b0:3b9:ba79:fcd0 with SMTP id 98e67ed59e1d1-3b9ba7a017dmr2329503a91.15.1797764893615;
        Sun, 20 Dec 2026 03:08:13 -0800 (PST)
Received: from localhost ([47.82.67.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm6482141a91.6.2026.12.20.03.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:13 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: nicolas.dufresne@collabora.com,
	tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org
Cc: hverkuil+cisco@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] media: mediatek: vcodec: fix decoder child device leaks
Date: Sun, 20 Dec 2026 19:08:04 +0800
Message-ID: <20261220110804.47045-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_030814_791691_5442FD0E 
X-CRM114-Status: GOOD (  11.79  )
X-Spam-Score: -1.8 (-)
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
	FREEMAIL_FROM,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_vcodec_probe() populates decoder hardware child platform devices via
of_platform_populate() when dev->vdec_pdata->is_subdev_supported is set,
but neither the probe error path (err_reg_cont) nor
mtk_vcodec_dec_remove() calls of_platform_depopulate().

If a later probe step such as video_register_device() or media
controller registration fails, or when the parent decoder driver is
removed, the child platform devices remain registered with
subdev_dev->main_dev pointing to the torn-down parent state.

Call of_platform_depopulate() in err_reg_cont after destroying
decode_workqueue, and in mtk_vcodec_dec_remove() after destroying the
workqueues and unregistering the media and V4L2 devices so no queued
decode work or open file handle can access the child subdevices during
teardown.

Fixes: c05bada35f01 ("media: mtk-vcodec: Add to support multi hardware decode")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
---
Changes in v2:
  - Rebase onto mainline after commit ceb6e96122e1 ("media: mediatek:
    vcodec: destroy core workqueue on remove").
  - Keep destroy_workqueue() first in mtk_vcodec_dec_remove() (and
    before of_platform_depopulate() in err_reg_cont) as requested by
    Nicolas Dufresne, depopulating the child subdevices after V4L2
    unregistration.
  - Compile-tested with W=1 (CONFIG_VIDEO_MEDIATEK_VCODEC=m); not tested
    on MediaTek hardware.
  - Link to v1: https://lore.kernel.org/linux-media/20260921090808.336112-1-lgs201920130244@gmail.com/

 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c   | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
index 426d060d937c..9ba38ef3982f 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
@@ -520,6 +520,8 @@ static int mtk_vcodec_probe(struct platform_device *pdev)
 	if (dev->vdec_pdata->uses_stateless_api)
 		media_device_cleanup(&dev->mdev_dec);
 	destroy_workqueue(dev->decode_workqueue);
+	if (dev->vdec_pdata->is_subdev_supported)
+		of_platform_depopulate(&pdev->dev);
 err_event_workq:
 	v4l2_m2m_release(dev->m2m_dev_dec);
 err_dec_alloc:
@@ -587,7 +589,9 @@ static void mtk_vcodec_dec_remove(struct platform_device *pdev)
 
 	mtk_vcodec_dbgfs_deinit(&dev->dbgfs);
 	v4l2_device_unregister(&dev->v4l2_dev);
-	if (!dev->vdec_pdata->is_subdev_supported)
+	if (dev->vdec_pdata->is_subdev_supported)
+		of_platform_depopulate(&pdev->dev);
+	else
 		pm_runtime_disable(dev->pm.dev);
 	mtk_vcodec_fw_release(dev->fw_handler);
 }

base-commit: d89e1d186ec9271bf78e62771779e9fc03bf0fc3
-- 
2.43.0


