Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A532D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 02:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BckMuajH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0BZLagur
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=; b=BckMuajHv6KfngJiTOuZfS6xVX
	skENs5u6mfgIyl6qbDYx47sKwoNWbRKHaM8/vTJmBNSXHMd06abnnxdP5vPh27hOFxzsoVJynhm+t
	G8ywF/jdd1xmdaaUYypQzTYrsj941cFT6P9lis+hsVTame9Kn/4iNV3MHYRfhii4EUMuSy1EyHRMq
	ft+j5s1jl11O+bvGfl1UG0a2+J2WSKi3HXNHnU8gwSQ+qeVn5FHrwZJgIwwvAItHieIk8Vy2K9JXV
	g8FsQ0d4p1bBvWmDFhOFwR7Zjx66Hzec52nOfc30rPqVUPaYMS97f4dd/bxfoFHoJL4E3m9TW0x5S
	aeaFbV9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xekQO-00000003xwi-3Y6G;
	Sat, 19 Dec 2026 02:43:56 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xekQI-00000003xvR-28sN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 02:43:52 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1622795b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 18:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648229; x=1798253029; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
        b=0BZLagurwGk80zH8qLFwB4A/uqgyLzTWPziH+o7/4wy6snHL+ks4n0RbX1Y5EQ8p5F
         bpHJChV6lNyZRsddd3ofm6s3NVhrUhCczlzQ3wwI3pg543+g28qiGhlAV2OwRY0Pu7l6
         NMyjjHoQchfX/Y6r1jrqTJxuf7J8I6wnAmqqdVvVu3mBa6OACoz7FShfdWqeOf+GYVPq
         xj8uMuNTfmpveeP2BIj+6GLuZYvUIPS2wm1/XgGznZYSyrMsKZ5CuPXDYHh0EUkc7yrt
         13Hv/2rAixzWqO1g6REzfIkghXXbTAoRRRGNfqORNDkIaJgucuNzWtv0YtfZO3i5aN8s
         JlGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648229; x=1798253029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
        b=KB7ilFhpckruMSANsRXD7pJ14Il6l7hlC/qLabd0LZcPqt+7VqEC1v4/pMkw9cPoYP
         VdR/OKI1IoESZhRsrU7XQs+grY5Bd1k5TWeaEbK/Rcd7h82e1IK0iAHRYD7d6JtMJTkH
         gn+2ztn+MIjZQCUm8uIPQ5yaZ0luRpZlAF4Jn2BN+n8xT73n8LITYMUeQV5BXrmcR1Vr
         WVJWdCPOMDJrlTBhY/ABuZf74Nht/E1XVj2Xe3iw+u6XSOFW47bUGWuNItcAe9X1/Wzx
         9XEOt1ITVdb7e9VKm8s3FlmUeR+1jje8bw7rvVxtWjzvQUzH+nqQfbwy63YXNSk41txj
         bL/w==
X-Forwarded-Encrypted: i=1; AL+hErHe+4Y3o5j5LN8UEDUcLI69ZlxVqDO/WsTj3SuWTMFUQ0+c4TVsYVSgcZgtzCaBq7SFkwsWs92YuBq//NBU2k37@lists.infradead.org
X-Gm-Message-State: AB4q+uFnc2b+JmYudLnO+pP4VgBZdrHrQzbJJvYDCa/g+0cRuDSS7kAM
	tReTHyPZnCkXDNK/M4B7oW28TCH7ZhNZ4/LpqjxualEkFWPASx0WRPoH
X-Gm-Gg: AZFdTZeITqw+p2oQWnflM6kcKpvcJ8QClBsKAzaI8LkWDACasqD+tosWxcZJU+6xe9i
	8pvEq+arysE9BsX1PntiYAak1AwpInP5SblLqeRsGgFS6c+7ztc8V1MHcU3bBGIkOyQdYygglfl
	t7+ji03CL+at+QfYE5dU4M9HcHsY8DQy5cZJeUHAF3pgywvE87v7v2qY/jiRZNrRYdli2puF6Dv
	LBNY9i5TMZTpVTyZUtRmAC1QT5topbMNg9TcCYQ02SyNE11QcG7CamwlYOo3ulzMRg1bwK4lajA
	RY1WaaxBK5q0utCXwUkqbE+9+s1GhSKkkUypYTTT5+4BYwDVmR2q8tSUijoTBLLIAFevChPZnMJ
	b064oejuW9/1alZEGtkcjbxMlRSLk/MSshbq5zqIca0aQbiQJsEa6agwbNcL7BAUl1aTeQW+0Dh
	6hxjjDjXbK609M05z81Rj6nsoVmgtFoDY9L7ynjHupKStiL2j9C1Mpz1XXTGCX1gC9PAvN2+hm5
	K2QWeGUicEudFkJSze6rUXzfxdkhQaIhFc30G/8xprX9vexdfBuL8I1ieVZhBsar6vvRm9n081/
	59drCyxuC7ZgcqNCm4mHStrk7KUKSSPRn+z4myPV/bfXQS/KVvXAyIybr0BkxZIseztpUK62Srv
	D+yUWqwRt6MD/MXUeobtGpR7PWvFS1jKw1Gs=
X-Received: by 2002:a17:90b:440b:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b9b38902ddmr441485a91.2.1797648228690;
        Fri, 18 Dec 2026 18:43:48 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm3667419a91.3.2026.12.18.18.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:48 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] media: bcm2835-unicam: Fix refcount underflow in unicam_async_complete()
Date: Sat, 19 Dec 2026 10:43:39 +0800
Message-ID: <20261219024340.2243100-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_184350_543866_BAB9915D 
X-CRM114-Status: GOOD (  12.67  )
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

unicam_probe() acquires the baseline reference on struct unicam_device,
which is released on probe failure or in unicam_remove(). Each call to
unicam_register_node() acquires its own reference via unicam_get() and
assigns unicam_node_release() as vdev->release. If registration fails
before video_register_device() succeeds, unicam_register_node() drops
that reference on its err_unicam_put path; once video_register_device()
succeeds and node->registered is true, unicam_unregister_nodes() calls
vb2_video_unregister_device(), which invokes unicam_node_release() and
calls unicam_put(node->dev).

Because unicam_async_complete() does not take a reference of its own,
calling unicam_put(unicam) at its unregister label drops the baseline
reference held by unicam_probe() while the async notifier and platform
device are still active, leading to slab-use-after-free accesses in
async unbind and unicam_remove():

  BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
  Read of size 8
  Call Trace:
   __v4l2_async_register_subdev
   v4l2_async_nf_try_complete

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split the dummy_buf_cpu_addr DMA double-free fix into patch 2/2 and drop
  the redundant change summary, per Dave Stevenson's review.
- Clarify why unicam_unregister_nodes() does not need an additional
  unicam_put() when node->registered is true: vb2_video_unregister_device()
  invokes vdev->release (unicam_node_release()), which calls
  unicam_put(node->dev). Verified in QEMU/KASAN when UNICAM_METADATA_NODE
  fails after UNICAM_IMAGE_NODE registers: unicam_node_release() runs for
  unicam-image during unwind and unicam_release() runs once per removal
  (10/10 iterations) with no refcount leak and no UAF.
- v1: https://lore.kernel.org/linux-media/20261214171834.68328-1-0xbeac@gmail.com/
 drivers/media/platform/broadcom/bcm2835-unicam.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index e7c708c..6cb284b 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2510,7 +2510,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
 
 unregister:
 	unicam_unregister_nodes(unicam);
-	unicam_put(unicam);
 
 	return ret;
 }
-- 
2.53.0


