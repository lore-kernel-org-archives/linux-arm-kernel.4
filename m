Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E6C606A682
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mYOMK56x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eb672aXY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RpfLOWvwn4Sw81+kUb+I/pmHrcilS6w6yVVATPuvlIc=; b=mYOMK56xAVmM+g
	Cd2lNO5yiT2Lto8dSExy4m/XfSUjeFVZtLmMmsmiOf38rf+dzMXVxPRL2RfV7ujXERuZihDDF50m3
	oP9WxNTQ3OyGLMqVSr1t/JzMcgO9QD/MK0jJtvFDoo1ftT8I0wYiV54go467QPf6xmAKSHkBenCuu
	/4t4YqWZGUgtQiqZLFuxy4KBZYr3MCBgpdYcm2McztKNdPv8yobL7yEcsxfjhT4nhHhDx1VgJ51id
	bP/XwDXCHiLqTOjbF3ib2KS3wCKX5RVfmewEeabSgKRA/C1pIFpMzSYd27ztv1r4DH60KLJcrQMdV
	yjBvjz3GKUGqvrUHJoBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQtG-000000002s0-3FXl;
	Fri, 04 Dec 2026 10:51:47 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQtA-000000002ot-2ndX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:51:45 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so5906135e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381499; x=1796986299; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpfLOWvwn4Sw81+kUb+I/pmHrcilS6w6yVVATPuvlIc=;
        b=Eb672aXYJ0UdNVuwiQ02Eyh9lXKt16hMdWn0FuCDhj7PhOpDrXQnsA9PZdMrH/Pp3j
         OoWaS1iWJQMSqOGI7HJWJu8RoduX8vedLMXn+dKtO2DvlszizMm6TyhzxKO4ZQHAsie+
         oOf9+CMGJeWej74FYGq8q4u3eR+c1ovGBMeZegNQ9oVYi8tel6zMnpUJFOx2CZYZSpRq
         OIiQ0VxGiVsz4ry/bATGFXNrtMSlWzDVsYlcGyP6aAYxYYgDMgd6y+skFIUVw5hIydw+
         MY8l6mUHUg6tlpR58KJkQXhUuykmFaRxrcAAZLn2M95K6ZiEoldwueXW79aFKJXdNSlb
         6uEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381499; x=1796986299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RpfLOWvwn4Sw81+kUb+I/pmHrcilS6w6yVVATPuvlIc=;
        b=IlgtFR4Lfo1za8EEBk5pUpwcJzDN4+xLnxPVcX4d3aA0eJzUcf6aSp7uqTc1fks8n5
         QyIxaorQBX6mgLbmQIM3xw+QuEImznHrs0e+bpgpdKdqxXVgBzWyJk3RSDsAh7oVLL95
         ZtkJ6utxb44ei6R3nLOmT183qsHw7T23cPPP7mbhQF3RAnwknb2FE8nsMlFOklL2NffT
         bOaI26lVDGQtzqC5karxsIHQ6SKkc4nPEgklrklTq0HDsixfjWmRwF1PsmUmF4uRyh58
         QIFF8dceruOK0NIQM4d8ne95zjEbUwA82TyO7GZCpQgFFikJGOpJ++sD3WrLZRUCpAI+
         c4Pg==
X-Forwarded-Encrypted: i=1; AL+hErF604B/FW2dqM2Oy2n+KbFp4Jgia25tzplG40BWk+Qhy58n/JW1vnk48rtAeN78FOBcGrXvpE6Lrg9kqMu0zPgf@lists.infradead.org
X-Gm-Message-State: APuU4Z+Cw9Sg7pJQpw28HHbsQKyzQDdd48b54N5yDxLn3H04+F8Yp7Nl
	En79FQ7/9QKvL4ikSW5huqCwnvbr4dLd45/xqaKj96f7txcKGZYXSOdU
X-Gm-Gg: AZFdTZe3hM3i4TPChr4UI0WzbXDV0eaHcZDm0G+zhW/NlyMznzPQUFfzu/UI6oT+m5k
	XN2phZaFiE0GevHR40CuBf0iHYN0wKVLJzVZRbfVgP/aCiSOYmpFndfdCDRDqLGUlK2bkS8tNkU
	r+q3pZh5CZkkPw2oW+EQNwkm5noeThQxzCKX709E3fm6NIWIewRgqir0zV2t2hrGTpb6DflujvZ
	HEukqgPgJLubLtSuTGmKXoaMS6DqO41Yy/Z86HGJ6QpGn8qAZ2F3W3km7CjmZUskDfTa9n1UsYJ
	nHJRouareNDwFQsu3hBShEmI19nCB5YQMLAwFMLKp/dIkz/lnJldnko9MXk4nmpaUuQ1YFXQ6pJ
	I7DdMyKeauuJkSjGt4FfTBfGV4bjAwV2hBMSrmQOtIRwbyvokd8JmfYfxoL9QUwSshSopzqKXlC
	LIrIv9oLdlKFKZTI17g51cNdPJoXgvAV6XfMtqLPfPrdjYyuwcOcJCHz0RO4do0BoOdu1FYf5u3
	f1b92lkwgJDDxDIpShzen89wnzV0tFD9Q1EIBsq0UsCqcJyn/QEtv6Jz2S6CfahtSnbRh/38W/w
	mg9B1bL/IKQvwnBdLLS4i4oyMnu3Fg0lcjJ8uSJ3GJoWXpZ1d0dkaGwnwZrsaNwwF1AmkOTxsBP
	nNKct0eqoBicP1ziCWgmM5lbcfn601d5p
X-Received: by 2002:a05:600c:3b04:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bbeb8bc0cfmr30118055e9.8.1796381498808;
        Fri, 04 Dec 2026 02:51:38 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm47632935e9.2.2026.12.04.02.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:38 -0800 (PST)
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
Subject: [PATCH v1 RESEND 2/3] media: sun6i-csi: capture: Add enum_framesizes support
Date: Fri,  4 Dec 2026 14:21:13 +0330
Message-Id: <20261204105114.23758-3-arash.golgol@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204105114.23758-1-arash.golgol@gmail.com>
References: <20261204105114.23758-1-arash.golgol@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_025144_002169_E5C6E0C0 
X-CRM114-Status: GOOD (  12.16  )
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

Implement VIDIOC_ENUM_FRAMESIZES as a stepwise range from the minimum
and maximum sizes supported by the hardware. The step follows the
alignment enforced by try_fmt: 16 for NV12_16L16 and 2 otherwise.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
---
 .../sunxi/sun6i-csi/sun6i_csi_capture.c       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
index f55edfd0b174..3adb10b62857 100644
--- a/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
+++ b/drivers/media/platform/sunxi/sun6i-csi/sun6i_csi_capture.c
@@ -746,6 +746,30 @@ static int sun6i_csi_capture_enum_fmt(struct file *file, void *priv,
 	return 0;
 }
 
+static int sun6i_csi_capture_enum_framesizes(struct file *file, void *priv,
+					     struct v4l2_frmsizeenum *fsize)
+{
+	unsigned int step;
+
+	if (fsize->index != 0)
+		return -EINVAL;
+
+	if (!sun6i_csi_capture_format_find(fsize->pixel_format))
+		return -EINVAL;
+
+	step = 1U << sun6i_csi_capture_format_align(fsize->pixel_format);
+
+	fsize->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	fsize->stepwise.min_width  = SUN6I_CSI_CAPTURE_WIDTH_MIN;
+	fsize->stepwise.max_width  = SUN6I_CSI_CAPTURE_WIDTH_MAX;
+	fsize->stepwise.step_width = step;
+	fsize->stepwise.min_height = SUN6I_CSI_CAPTURE_HEIGHT_MIN;
+	fsize->stepwise.max_height = SUN6I_CSI_CAPTURE_HEIGHT_MAX;
+	fsize->stepwise.step_height = step;
+
+	return 0;
+}
+
 static int sun6i_csi_capture_g_fmt(struct file *file, void *priv,
 				   struct v4l2_format *format)
 {
@@ -813,6 +837,7 @@ static const struct v4l2_ioctl_ops sun6i_csi_capture_ioctl_ops = {
 	.vidioc_querycap		= sun6i_csi_capture_querycap,
 
 	.vidioc_enum_fmt_vid_cap	= sun6i_csi_capture_enum_fmt,
+	.vidioc_enum_framesizes		= sun6i_csi_capture_enum_framesizes,
 	.vidioc_g_fmt_vid_cap		= sun6i_csi_capture_g_fmt,
 	.vidioc_s_fmt_vid_cap		= sun6i_csi_capture_s_fmt,
 	.vidioc_try_fmt_vid_cap		= sun6i_csi_capture_try_fmt,
-- 
2.34.1


