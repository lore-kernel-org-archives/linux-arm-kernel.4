Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E58606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JGv+SbjU;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IwP9ET71
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=99oTDeLGAhqTVXE1m30lk1oKomPMmxSsXT0iWa8Ivzs=; b=JGv+SbjUYXdr4ocApIbX5M0PgF
	oZc501T1x3TJCXqA3krGje0a4YOgiCEBN4Rnj6BifZvjxzNcli9z63dfTEpFOAxEmXdXMVVOFa105
	xOAsdIhMVjWylWK01VGPeNj1IvKqxlpJsrUWnFFVUjMMIcLMsSAHcxzD83vmN5jMaclxULQZkeisR
	8UipkdYqIspBzvYdTMiEQbTk0RMABExlmZps+zrbX4yAlmGE9SEesmYJnBQAT/M7QzY8TCVxQKJKP
	T3MgCD3z96dL95WissGxcFoGcQFXszNPkP5rgTXCtTQTsQzD77nBr7brJc9k5KkBHtjP/CEylJsxw
	sc9/86Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAQE-0000000FPhf-35IB;
	Thu, 03 Dec 2026 17:16:42 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAQC-0000000FPfO-0jux
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:16:41 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-3854627c1c8so18852248eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318197; x=1796922997; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99oTDeLGAhqTVXE1m30lk1oKomPMmxSsXT0iWa8Ivzs=;
        b=IwP9ET71nRtjNT+lkBvOTmwrwgL/ISADV0ldYIlIHQuUUSmCBM3p2P3EH+DewtlGZ/
         nTCN883RjZuJE7wMAWWTkMcfZlTwcXRkyhUx9wgznrk4/foTFkCTImw6kONB0vkJD35w
         gtIrjKbvXL+vE1L03QfdTYdKip4DafgAHVHPzK7BmS5QLdD2K0XiAcJXY2t4oecCuykG
         2WpPWXk4SUR4drCUC9E8HLiCwFNEj02PFzN0svqqoq69Z6fhrMFy4nWiW4aGUeWythUe
         PWwcyfwyvUG8hCSb+tahYlJ9jqgEJjbbuZYOfPN2RNKB8Vt5pTjwPnz+HJuHxADBRrSE
         NUug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318197; x=1796922997;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99oTDeLGAhqTVXE1m30lk1oKomPMmxSsXT0iWa8Ivzs=;
        b=F0VfmihCNIptM7IZfrEOuyor2KjGUs25Tym5ZjUm5JZveLr3+N7l8qZxjqT73UaO2c
         O+pN85ZFxGDFu8LZtIiKxzV1lIbYv1/d+EkAj3ajCoGlsO4xrFixhjXPzSzx1JYN95bw
         kSn0AtS/0SkuhI3THmJDFCT6yUF/dpNVtOhfJqBfVF0cyna7U4K3P98rsUZpfXvLV6NH
         LPXlMQ2a/NnNYFMw83IJfEuOfXfc9TewZN0dMCmri0+sLFFJbR/aUluVBL3KoffUx7a4
         Y4DIsIDGGwiFm80LSmdm1SItWzeYQkk0ICAqgkjdPmP78LDqris9zTXC9ak8SRdZKmFO
         atPg==
X-Forwarded-Encrypted: i=1; AL+hErHtobid2Xw8nNaS3BHCXpvexplAVhQvY7wagwq5660S1WPhJ4br20jvUvWGPOQPi+XNze7ltVpR2wnnrnCWv1oU@lists.infradead.org
X-Gm-Message-State: APuU4Z/enGrIv80tp+NEdkS3FJztIIK/2Ysag5peBn30/BVLDDSV2LuP
	dqA9d3A8pD+v7XafEtpy6tctqrtBH1eKXC+8a1tLqzne6nnnJHuLeGgbB0r5HUDqu4pOphHHHJx
	Q2h72GJahkQ==
X-Received: from dycib13.prod.google.com ([2002:a05:7301:d60d:b0:387:c8d:1ab6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7c08:b0:384:3123:a0cb
 with SMTP id 5a478bee46e88-3856ff5b880mr66669854eec.27.1796318196627; Thu, 03
 Dec 2026 09:16:36 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:45 -0800
In-Reply-To: <20261203171549.438355-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171549.438355-4-irogers@google.com>
Subject: [PATCH 3/5] media: rkisp1: Set .owner = THIS_MODULE in v4l2_file_operations
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	Jacob Chen <jacob2.chen@rock-chips.com>, Eddie Cai <eddie.cai.linux@gmail.com>, 
	Allon Huang <allon.huang@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>, 
	Yichong Zhong <zyc@rock-chips.com>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091640_213923_2580E6CE 
X-CRM114-Status: GOOD (  14.10  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

video_register_device() passes vdev->fops->owner to
__video_register_device(), which sets vdev->cdev->owner = owner so
chrdev_open() pins the V4L2 driver module while the device node is open.
When .owner is omitted in a const struct v4l2_file_operations,
vdev->cdev->owner is NULL and the driver module is not reference counted
on open().

Set .owner = THIS_MODULE in rkisp1_fops, rkisp1_params_fops, and
rkisp1_stats_fops, found with Clang's require_explicit_initialization
attribute.

Fixes: 56e3b29f9f6b ("media: staging: rkisp1: add streaming paths")
Fixes: bae1155cf579 ("media: staging: rkisp1: add output device for parameters")
Fixes: 9a28dbd65a88 ("media: staging: rkisp1: add capture device for statistics")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c | 1 +
 drivers/media/platform/rockchip/rkisp1/rkisp1-params.c  | 3 ++-
 drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c   | 3 ++-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
index 20d88865081c..29a1f99046f0 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
@@ -1503,6 +1503,7 @@ static const struct v4l2_file_operations rkisp1_fops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 static void rkisp1_unregister_capture(struct rkisp1_capture *cap)
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
index 042b759eba62..034470afadfd 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
@@ -2806,7 +2806,8 @@ static const struct v4l2_file_operations rkisp1_params_fops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.open = v4l2_fh_open,
-	.release = vb2_fop_release
+	.release = vb2_fop_release,
+	.owner = THIS_MODULE,
 };
 
 static int rkisp1_params_init_vb2_queue(struct vb2_queue *q,
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
index d5fdb8f82dc7..02dc144152e5 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
@@ -85,7 +85,8 @@ static const struct v4l2_file_operations rkisp1_stats_fops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.open = v4l2_fh_open,
-	.release = vb2_fop_release
+	.release = vb2_fop_release,
+	.owner = THIS_MODULE,
 };
 
 static int rkisp1_stats_vb2_queue_setup(struct vb2_queue *vq,
-- 
2.56.1.839.g22a8290db9-goog


