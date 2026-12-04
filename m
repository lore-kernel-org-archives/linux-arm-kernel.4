Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1598C606A685
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4+EmbFba;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5VkKltA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hgmnL8mkzlZYj6mWZA/tchnETE3V3TFCY3ed+26L7nQ=; b=4+EmbFbaDfW6HI
	9Ho9PB5wNhoee+hkBDXVsuMOr61L3a/3AiFKW0GRo30TbiPISXs1l3Vc7zYb6vZvJxuOMwjUOFz0y
	IfVA04GDT7ILYwERNORUB8h+omMxc7hcemepyi9Qx25RwZlEGPS5egNMJfQBWqNKlXCImNxf8EQ8/
	JjVyo24T4FEQCODzysPiPJy9Q33OG7n/g7+HnFGn6JOIdmLxo6x5N4A/fUmrnZFWkSRZAk+PqK3h9
	ks9e75m/lGZ4cKJLTJRuR2/lAxY8odC1E0qWPBATQz2yiY7xDSEEVjvTZ6fNmb4Uu/IbVvr8WIH9u
	t/YECy3CL55KCx4B2FMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQtQ-000000002uL-1sle;
	Fri, 04 Dec 2026 10:51:56 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQtE-000000002po-3CLe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:51:46 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso6274855e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381503; x=1796986303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgmnL8mkzlZYj6mWZA/tchnETE3V3TFCY3ed+26L7nQ=;
        b=c5VkKltAZQSM+J5omQfXkmTLreQ5X975Lox9UtHnTpqf+T76GSxBnl59+fQof3OvBL
         P+h4z4Lw1QIU3dFKrrHEJlUIZX/A/ju99nOV65oGT859tObBXjABbDqjnUDuijjJzblu
         PLqTz7FCEbiY4PLqQS5mrAvkKJ1aC73g3PW9iaBU1oYaza1d4mUf3fb2Uf3vyRhtMpNf
         hxhTXknB0QiPznQap5hgXfbhfsDqZxPNeB3CTTOFbINuyED5OOXfwz7BgxL+AbDJS0Ts
         MARdNbGX93A9GrHipALWb5URQzNhAe6IwDlu6F6wIfREZam+1/F1YnnLlzn5RM2GCP2g
         0AmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381503; x=1796986303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hgmnL8mkzlZYj6mWZA/tchnETE3V3TFCY3ed+26L7nQ=;
        b=av2rJGjRUoWs5m7JVEIx8waqfmKquLSMOij9CfSZJrGdBnD+E5GrvcPp9V8LovjuvA
         fdX0CjGNKTOfAkpVEdGscy2dd5fH04AoQREfSdqG5TS4xSmzpzYGZJxj/ItHYJyDQ5k5
         UEl3st9/xygMWBk0wEk7NHW31MQHnBU7hmhHoVq17MrmqWDWKsuFITlKzhEn6cIx3eqG
         QUCkT9NRG9xdPAAi0DzQP3q3VxaQNDe7Nz11N8TmnUkw16gUNyrvGl6L0Aiahk48Xpxz
         4sq2aIvTfkDGuVM0N7o3kmpMbESqOWpz55EoIGBMrbaTd5hpovU+THEcPzTX2dKrRpzh
         XFKw==
X-Forwarded-Encrypted: i=1; AL+hErFrObMmhzfFDvJSU40GhYthXPseCJmmf9vJ5qT/56aSR/Wlfm+70ThFkS+FdnJpqjOi8lly8g8xWDiaOMTnL0Sg@lists.infradead.org
X-Gm-Message-State: APuU4Z9wvr5n/Qhnz2RiRn4QAFcXHvOJ3VHBak+AjVweMvOPGfXKPS+F
	AoZMVvWT18wz3mvlLMyu2aPJIQMjhOue7a6zqyjFWX2BJVKizVj99VfJ
X-Gm-Gg: AZFdTZfd5dFD2o0RWiqWTt+rQry2mQtc5T9MOrMUsBsTSM0M2LPRtlTLAXldpJ30UbZ
	8AuSeEHBjzD2HTdLwS6dO0f7O76on/sg6hVq/Qe2uSaTyu8oY11CrsEiwU3TDAxlCOk/vfFZJeB
	+Ju/1+2Os0W2mfgVgcuAB7DO4IgDPy+fRz+7peavIYxUFjzBkAghY8yVm7pS4G0jKNNiQWOQ5mR
	IKBve8lqNmS+PUGcgfVD7QzcePArZdimjrGYjp0XP+aFLRe4ecBA9yK0rmv5Qivmj9Lib8oRTMX
	3aj2R1KD/U1rYIammHaD/6snRPwAD3ZnL9zEr863tMOQMGs4vXyGiSHk5qyD/NTUbwWZpqNp5QE
	DKpZKs62181e1K1BZVafA5wCtZiraaqipT/BeFAOQyyKw3nZhcjtAlX2ltLQt+joMWTVmgI9P3G
	0BhpSCtUblwSMESOTlo/hc2eTJrt7abbxevBHSATKIirk6WaR7LgMBIpcPGbnyWwn7ayCK9P8NG
	G91hihb+vRmGJ1xxH5uSINo+doXmF8FDAjHOYJSgCM5D1tkFxKZkKJl88QIAja1asHaqtBI3j+E
	FRXIg+sN/JM1cE5Wn0rjMWoOKRBMAc6MC9MNe9pm6xHPRqNR0OknN5O1gc5fq2bfrUYh0Ysvn3R
	iNc4FTS/CUHw=
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr31463265e9.8.1796381502900;
        Fri, 04 Dec 2026 02:51:42 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4902321f8f.44.2026.12.04.02.51.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:42 -0800 (PST)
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
Subject: [PATCH v1 RESEND 3/3] media: sun6i-csi: bridge: Remove duplicate mbus format entries
Date: Fri,  4 Dec 2026 14:21:14 +0330
Message-Id: <20261204105114.23758-4-arash.golgol@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204105114.23758-1-arash.golgol@gmail.com>
References: <20261204105114.23758-1-arash.golgol@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_025144_820213_0D1DD3D6 
X-CRM114-Status: UNSURE (   9.51  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver reports MEDIA_BUS_FMT_UYVY8_2X8 and
MEDIA_BUS_FMT_UYVY8_1X16 twice when enumerating supported media bus
codes.

Remove the duplicated entries from sun6i_csi_bridge_formats[].

Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
Reviewed-by: Paul Kocialkowski <paulk@sys-base.io>
---
 .../platform/sunxi/sun6i-csi/sun6i_csi_bridge.c      | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c
index f9ee94fc1293..0331b55f489a 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_bridge.c
@@ -93,12 +93,6 @@ static const struct sun6i_csi_bridge_format sun6i_csi_bridge_formats[] = {
 		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_YVYU,
 		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_YUYV,
 	},
-	{
-		.mbus_code		= MEDIA_BUS_FMT_UYVY8_2X8,
-		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
-		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_UYVY,
-		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_VYUY,
-	},
 	{
 		.mbus_code		= MEDIA_BUS_FMT_VYUY8_2X8,
 		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
@@ -123,12 +117,6 @@ static const struct sun6i_csi_bridge_format sun6i_csi_bridge_formats[] = {
 		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_YVYU,
 		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_YUYV,
 	},
-	{
-		.mbus_code		= MEDIA_BUS_FMT_UYVY8_1X16,
-		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
-		.input_yuv_seq		= SUN6I_CSI_INPUT_YUV_SEQ_UYVY,
-		.input_yuv_seq_invert	= SUN6I_CSI_INPUT_YUV_SEQ_VYUY,
-	},
 	{
 		.mbus_code		= MEDIA_BUS_FMT_VYUY8_1X16,
 		.input_format		= SUN6I_CSI_INPUT_FMT_YUV422,
-- 
2.34.1


