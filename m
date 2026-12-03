Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68378606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0E59p0y8;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UEZGi+5i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A2hHHPneY8iXmPjjs4xZU09h2Xm4dVl2EcBJQptlGgQ=; b=0E59p0y8PoYxi+0yW1XjfSDKih
	Fh4J8PL06mf49fTOPKtJm0WO57QVWGgaMjKSmjhAIGN44K9xZSOAqmrPh6BeKhjbxI8PFxzwK6vRr
	Y90xHhC1ytLc1AIi4Kvhh8O7LhX7u+5Xn41D1J82lYMcQIJ7O+a4fJPNbtRni+3FoxWti/VIPOdJT
	3c83e1M9VcFdrR4UXDMM2mZEYzfXhTQXvKKDjGvR1lXwBM2gntW8Eubv5/60jq41jCAMhV1p/cDTL
	lVfLvGYsBo8PZyg5nhqwjqoB4hNqAO/Phor37hs3hbWmCBx/P8RmDYFwcCOYfUZtiRoTR9zLv1xY8
	T84tRu1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAQD-0000000FPgw-2jsg;
	Thu, 03 Dec 2026 17:16:41 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAQ9-0000000FPfC-2RlL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:16:40 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-38355b03cb8so13776480eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318195; x=1796922995; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A2hHHPneY8iXmPjjs4xZU09h2Xm4dVl2EcBJQptlGgQ=;
        b=UEZGi+5ifMGWOefSg4gjtwXYmcqdioFkx/IQBvsQv7JeWqMhz3extTcy15pRKjhyqu
         yfKQ6IgMOKttsW8fZvSZgWltRI23QgMB+gNWSUrQ97AjDhj91xDE2BJR1e0KN3HhNeIH
         8th11pgQ6MJb3TmwE5RkOGBypbvyO1kXp5zitWrh2JKLnSNLGxGwRG9V7g5TDnwaaY5B
         2xGB5LDxSqfoQarDtH3S7/+Q6FjmkDT7b7M37uBZsCSRFrypOtzCVXjU7q6wnmueImcr
         KVXR5kkIvTyQztznFfaG6dZejnJy7zIbqY9+1V3d68J07J5Wx5VqXN5eN2YWGC0Jic5w
         947A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318195; x=1796922995;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2hHHPneY8iXmPjjs4xZU09h2Xm4dVl2EcBJQptlGgQ=;
        b=w/PhT+KtYo6E/xAv2Hs4SmX+T/rGF4uvatu57wyd7vJtv3wFzPU1uIXJxIIMFSYGuN
         xCgvMxctJTF5YM6hYj3EYsskXfIrdui7PFzMVjyZTa6CZkVu/a4zQt9AHFs2V525ZBFz
         WCqB6yKtMx9QOrDebkHQrrjfoue4XddQqINo6WWMTrrmpK5rPsg2yVIk8+YuMUlWp+ao
         Wdmidf+Z68UwNziNeKOGf/zzIpw4TiPTZBIvqqNscCnHDpYDHkYfN8g86EnMnHEWKmll
         19jIDGPxAGNvreUF2+VovLowJZHKS3nLiiLR3UIbmXKvGJ/X1DQbAdFZSCkbkS9pgFWi
         Blew==
X-Forwarded-Encrypted: i=1; AL+hErGLUdZpU7+5c06CjUe8e+4feV4LOMgITyjlu6DB7J+0nZfhWrSYb1wtVhAe+dqBIGA5zBBoINWzEz+heyGaOHt1@lists.infradead.org
X-Gm-Message-State: APuU4Z8Zaok1ibCHmoRWlnZk/jZImNBVDE4NAQC8ZFEWbXaJLGxQVaOp
	mJ6fI3N2JdXDUtuaQ46/POELTM4PFWqxzqD4eu2otrMqRn34/sQ2xvDh7kqVuXO9Jyw8KOm2afl
	w5CQCsDXhJw==
X-Received: from dykf2.prod.google.com ([2002:a05:7300:6902:b0:387:4d44:7a5b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d086:b0:387:4455:b38b
 with SMTP id 5a478bee46e88-3874455b988mr2307365eec.24.1796318194500; Thu, 03
 Dec 2026 09:16:34 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:44 -0800
In-Reply-To: <20261203171549.438355-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171549.438355-3-irogers@google.com>
Subject: [PATCH 2/5] media: rockchip: rkcif: Set .owner = THIS_MODULE in v4l2_file_operations
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Mehdi Djait <mehdi.djait@linux.intel.com>, Michael Riesch <michael.riesch@collabora.com>, 
	Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Gerald Loacker <gerald.loacker@wolfvision.net>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091637_636327_1A82E323 
X-CRM114-Status: GOOD (  12.11  )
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

Set .owner = THIS_MODULE in rkcif_stream_file_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 501802e2ad51 ("media: rockchip: rkcif: add abstraction for dma blocks")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index 3130d420ad55..329c38d284f1 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -506,6 +506,7 @@ static const struct v4l2_file_operations rkcif_stream_file_ops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 static int rkcif_stream_init_vb2_queue(struct vb2_queue *q,
-- 
2.56.1.839.g22a8290db9-goog


