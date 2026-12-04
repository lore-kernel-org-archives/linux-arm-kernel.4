Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C90C606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RnhHokff;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jj7sW+Q1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HE4aOaMM6rfgfLxamiGTUaP3vk+wjNz3+/pqgNF8zrA=; b=RnhHokffP9VWan
	Ymbw/Wvo39zmhvOF6nD+w5BmRq9WlDQ27cwl4iOgsWykzhEOqemUfzef4enaVauyIHrpRHx/TeRPI
	M6ZaRJ632Q5w2giEfGeGFbjf1VNiNsgRjOxt4WX5EPUP2mxUOTu1OZxGW55PPnHfuF21kx6KCZ8sl
	wD11NLQhH2B8oCQBBXWznTxy7dqFCRvU789ON4LTYm/LA4T8Ye5JJVSQrUqEOiwWnh2HAsvaayIOL
	VpP2cCH6c6rMFwZS/oF16z2S55euchiU0khpRUZwQIHGeICv0KvpeiWd7IvnnOUroy47Jtqj4o6pr
	u5EPoeSVg6ZCH44c4TjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQt9-000000002ox-2q4z;
	Fri, 04 Dec 2026 10:51:39 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQt6-000000002nB-0QW0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:51:37 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so725767f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381494; x=1796986294; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE4aOaMM6rfgfLxamiGTUaP3vk+wjNz3+/pqgNF8zrA=;
        b=Jj7sW+Q1MetFppMAXvzxwdAXOMimjFFUaDDUWuKlGuKjOcQHqmK3xwnQRqn3udZ7CY
         yYgyfAdITUpNNa1mxceS/NQbj1F1C9segEyTtT7KxtpuwTlE1D+crW+w4bDuFPRhwRjH
         ZedHfd5Axk0B9UX0uQoPHb8Bz8LmRDGb8/ma65Y24Kpe4vm5VeZQfcYuSJT9hwMnIZVx
         kI2ndWqA3yPk++8DiTmlZRZ8msp6HtmcLMLr5O4tAyXxBsZFVsF2pF2HHt3xMuDkhqcQ
         TaycDF6RePOSSP4jo9l15YwpjbpMVY2oRwx02ajVqwg4i0qV2ZPqiC9A/EZbmUpYu108
         cYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381494; x=1796986294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE4aOaMM6rfgfLxamiGTUaP3vk+wjNz3+/pqgNF8zrA=;
        b=WO1Mz1U97PEEOeRcA/91/jQO0rDkQVgn0qdhUZ8hlG1ZrFgrL4XAAsjR3n2QrzgFMl
         zdY+8U4BJIrzD3BSZyEvFcLgkSVZBYYtFLGhwoWhteedlqch5su8jwUiJdOTdH0fwl97
         gqUxFibVcjeIbqIHCUFXZOSJHaBYeZiFiO5WoEM84WhvXx8MR962r05Sjvr7Zxbc8Ie2
         kvSiOXxCduR+Z6zA9Gn9k98+Jwnor0xZwdgwG2UodADEkky3SM8Fj7zoFsg73o98BKJh
         c58mJWc2osdmp+zPIoNJqsjQUr6CGXlZE63SPMluxIpjxhSoOAwM3pwlgGavuKNJH4QA
         /0Vw==
X-Forwarded-Encrypted: i=1; AL+hErE+u02lGa3sTrNhEGpQ9KMd3S0RaOZDRVNVb4tzugLQRM922XpBibkJHAywEM0vHEwxMhtDahHWnlQSMzS697ZK@lists.infradead.org
X-Gm-Message-State: APuU4Z+NsHey1zaaVIsfWDc2pIJsRFcEwwl6PjS101QIJElFalDcGzbL
	26S1Mgz4qodBgykSpfYO5Atb0BtQVNRwP1IUEZtqTy4W77x34EnB9gbp
X-Gm-Gg: AZFdTZeF4QUsoSJq/UspUwbv8KkKXKqLHGMJeorSfSe+NWD8otveUf3GUH6ZBMCsjkL
	rS5bUCbO+zKUWXgslJi493oH36Iu4CNRqBxXcfuxyZEr0NrcZyXW/h+GzgAF+pbdczATddfufoo
	4DKTBJwNqdmv8q8iUNNv37LZoOzJIggX57OLNeU7sNeC5TFDhGmEfnbZAGhoTtk+XszttMgMPq9
	B1GqvTe3ycHzbA7SsEBixZG8Dj7mEaqaQN3SiZ6eoB7D1UrrI5F4E5z2rhGzK0Yso3GSIHFyDqi
	EnMBpc2Pow0HttieZWIaf8Fm/b8gs+IbuVHbyp64wkGU1HRW2ztsCIrBBWr78J1kdXJyMOul++b
	3X/iKjuzysMzBZgSY2JrxPeKbfzvxYLHnZ/lhM91MTxfOKuoZT4M/+UU437hN/HL1MBwl7Empu+
	i1veONAQ4LYZW7jRVOr9FdbFny0GAuBUERJkr8de41rMwCrHCrCQm+ndehzDHYqrVn4ZYyp4PiN
	FMSm7p4YB4irWVECVP88KojpOEbqxMwu8H6aPIWndHwD2WR0ZOkJ5EIhNsxn9IcWP6tL4n9d5XO
	cSsNwlXhEVIchDlUKvmNMoeWm3yOuTWoJ1jJPogJ51TT6irYxp6incfFy4lKzd6JdUi59FcoWgH
	T2yP6k9b+Jr98trWQct97ONuSbwmmVQ5g
X-Received: by 2002:a5d:6f13:0:b0:4be:385b:afde with SMTP id ffacd0b85a97d-4d1ebe8a7bfmr2864880f8f.46.1796381494161;
        Fri, 04 Dec 2026 02:51:34 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm4886344f8f.37.2026.12.04.02.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:33 -0800 (PST)
From: Arash Golgol <arash.golgol@gmail.com>
To: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: yong.deng@magewell.com,
	paulk@sys-base.io,
	mchehab@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Arash Golgol <arash.golgol@gmail.com>
Subject: [PATCH v1 RESEND 1/3] media: sun6i-csi: capture: Align size to 16 for NV12_16L16
Date: Fri,  4 Dec 2026 14:21:12 +0330
Message-Id: <20261204105114.23758-2-arash.golgol@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204105114.23758-1-arash.golgol@gmail.com>
References: <20261204105114.23758-1-arash.golgol@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_025136_162694_744959A7 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NV12_16L16 format is made of 16x16 tiles, so both the width and
the height must be a multiple of 16. The format preparation always
aligned dimensions to 2 pixels, whatever the pixel format, which
allowed sizes covering partial tiles.

Select the alignment from the pixel format, and do so after the
pixel format fallback so that the final format is the one used.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
---
 .../sunxi/sun6i-csi/sun6i_csi_capture.c       | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
index d90abba21309..f55edfd0b174 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
@@ -41,6 +41,12 @@ void sun6i_csi_capture_format(struct sun6i_csi_device *csi_dev,
 		*field = csi_dev->capture.format.fmt.pix.field;
 }
 
+static unsigned int sun6i_csi_capture_format_align(u32 pixelformat)
+{
+	/* Returns log2 of the required alignment. */
+	return pixelformat == V4L2_PIX_FMT_NV12_16L16 ? 4 : 1;
+}
+
 /* Format */
 
 static const struct sun6i_csi_capture_format sun6i_csi_capture_formats[] = {
@@ -665,17 +671,19 @@ static void sun6i_csi_capture_format_prepare(struct v4l2_format *format)
 {
 	struct v4l2_pix_format *pix_format = &format->fmt.pix;
 	const struct v4l2_format_info *info;
-	unsigned int width, height;
-
-	v4l_bound_align_image(&pix_format->width, SUN6I_CSI_CAPTURE_WIDTH_MIN,
-			      SUN6I_CSI_CAPTURE_WIDTH_MAX, 1,
-			      &pix_format->height, SUN6I_CSI_CAPTURE_HEIGHT_MIN,
-			      SUN6I_CSI_CAPTURE_HEIGHT_MAX, 1, 0);
+	unsigned int width, height, align;
 
 	if (!sun6i_csi_capture_format_find(pix_format->pixelformat))
 		pix_format->pixelformat =
 			sun6i_csi_capture_formats[0].pixelformat;
 
+	align = sun6i_csi_capture_format_align(pix_format->pixelformat);
+
+	v4l_bound_align_image(&pix_format->width, SUN6I_CSI_CAPTURE_WIDTH_MIN,
+			      SUN6I_CSI_CAPTURE_WIDTH_MAX, align,
+			      &pix_format->height, SUN6I_CSI_CAPTURE_HEIGHT_MIN,
+			      SUN6I_CSI_CAPTURE_HEIGHT_MAX, align, 0);
+
 	width = pix_format->width;
 	height = pix_format->height;
 
-- 
2.34.1


