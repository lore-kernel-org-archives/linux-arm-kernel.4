Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BB8606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=02Y9OusC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSQ+UmEU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=; b=02Y9OusC1xvoqIQAJ0SQJomfsp
	0q3QNbnU7uBDraOCH23/SWgc76OlAd0u+gT666LQuGy0UMJ/YPn6hXQgzndWhGGeg3O9cHhnUcP4y
	zD9agql/1TpevSlAaP2/C6+SG+DdTqTnYt/ppUetuI7Ha+pfvbmz/CjNIF0sgUWDq48oghVuj+fIr
	8o9sgQwG3LxXQ00XrTyGKUew56YiW5FrzG9m4pis5KorBenO3RQaCl4LQNAbcfcSZlVLgneJ1p6iK
	8xFu754pFTtCk9YMC6ZAkqMYawiPNEA7xT84kQZx6xPz6+o8+adjJF6gVWULqZ7pNFMwwE67EVb5d
	oryTlWPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9hX-00000008MJa-1yWU;
	Mon, 14 Dec 2026 17:19:03 +0000
Received: from mail-pf1-f179.google.com ([209.85.210.179])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9hT-00000008MHI-21Z0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:19:00 +0000
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfd7870927so2009384b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 09:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268738; x=1797873538; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
        b=xSQ+UmEU1ZHlbLxLzjhW7TQVd+wPca2udrnmKY2EDli+4n/oRcrkoaOUAuEfj84HcK
         nDonBVyOBhMhZhCQVEHxkonImqf1ItBg3wGdBmOTBWAW4y1T3DXn0v9iSJv9/Dvw+TAw
         5JnqCRMdS5+MSq8tMKgi/ERmYLsrYNoHWLJmAc3THHBzeWSUGtCa8V4TDA+zcdbv6GjJ
         Zmg86OT/McMaDmjBUAHaKb9I42oEIwyX8OcDoS6CLAAOafV/fcoBDJ9g5SIYZVA3l5mE
         sNAZdVBopQfc7M3eMjxgwGFLIZp7HCwWhgCXmNw5LFHbtdCp42GXkWvZuJO08dptS+Ra
         1E1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268738; x=1797873538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
        b=u1lyIWlzEE+AeF8LUGwBzEt0y0VMzTcFLpx7n3nquJ8u7Z/aO+0GGQ8+TNAAAAzgbE
         iQ7oz/5p77V7cBqqj1MhOdEtLDKROJIKK5veQvfZflK/g6yQn54OTZYQlHV8rREC7PgX
         quI+jTuVG2R5rlyPh1g6p9GimRpgwif6AalQiWKyd9qGirQGSysltFIg1XIVZwTfOgYy
         NwB8iAMX7E/L9gOviSqH66bv3j3NZp1Oe5y4fcZqJWAkZIvyxPbAqoaVGU3ncDu9QKXL
         ZAb0aWSpOJRsfpskXlTsxf6YSs0cnTG+1E9wQJRX8j1B92gycKq62JVYSq7i8D+Mh9Hv
         BTWQ==
X-Forwarded-Encrypted: i=1; AL+hErF2nK4ecRfNsN5Oj4IGGQ4aSJXyBC44E2u9Lcg1rQDsuIZBCojnJ7nel+KqRu9iMa4vMdra8RUgzdZY8ugKqGkQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGfz+jbhUxJ4Jpjge8ZRhI5cRaueNtQpdrnF6hFFtJTjCV3tdAD
	gDt5mRzeZsqZT2FCCaN27Kc2YYH5hR0881CkLSNwu1zn0z987VRzKR/k
X-Gm-Gg: AZFdTZeWYR7RxSjzK9kt6h50kKzvBvPLqBUldOnPSw6FFm+2UJt5wxj4Qk+DVWG3Pmv
	ZF9HZ517zzOlbs7oqdwLJWG1F7K54PQBbnmMZPS05tIJP+6gFbO2FqSSeEW3xd+qWF62tV1tWoH
	qmRsQ1qyxKVT/dz9oxpKIX56L4GaUOCbQNDG97DD46Esm3+wYt4E7aN+SHOxbFXi+xCHwKfKWoi
	RljIZYSPyBXfHlEafCHrXnlKqZbtwcuB80Y7cWDzpPrPSOCNcm76suV0+tbcpVQX8EcBkFyGu5X
	di6FWUBWo8n5A0GkjCzMzzZ5LnN49f8wCYjw6nXSUtnnnVcOGsNYqLGWsIrfPPEVYwqpVU/rkJ0
	Iyf31z9j4FJfx6gRlATQiKZBt/u2yPVYvQxxCF0aSJkTFSJL3u0dR0uws//iibg82jVluwJ5zcM
	c3qHrdaX4g/zyFvXrTUAizhc13vFKfBlO/pUwX7vOUI6VhJ/jcnf6fCoq9jVbq48Z4tSroMCVCb
	2UuzsZSOEKN+KPvnVB3nc5A63e4f8ynZbnj4lCO42vvzlMDjkvrs1RKzKxE3rjpYyzDFb1LTHEp
	ciPWLdeAGUy7wrnK
X-Received: by 2002:a05:6a00:8c05:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8e984bdc80bmr6566186b3a.51.1797268738388;
        Mon, 14 Dec 2026 09:18:58 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff157sm4155584b3a.1.2026.12.14.09.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:58 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: kernel-list@raspberrypi.com,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: raspberrypi: pisp_be: Avoid double teardown on probe failure
Date: Tue, 15 Dec 2026 01:18:54 +0800
Message-ID: <20261214171854.68608-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_091859_524315_40DB5107 
X-CRM114-Status: GOOD (  12.50  )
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

When pispbe_init_devices() fails, it already unregisters any created
nodes and subdev, unregisters the V4L2 device, and calls
media_device_cleanup() before returning an error.

Jumping to disable_devs_err in pispbe_probe() then calls
pispbe_destroy_devices() on the partially initialized and already cleaned
up device, locking a destroyed mdev->graph_mutex and calling
vb2_queue_release() on uninitialized queues:

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  Call Trace:
   mutex_lock
   media_device_unregister
   pispbe_destroy_devices
   pispbe_probe

  KASAN: null-ptr-deref
  Call Trace:
   __wake_up_common
   __vb2_queue_cancel
   vb2_core_queue_release
   pispbe_destroy_devices
   pispbe_probe

Skip pispbe_destroy_devices() on pispbe_init_devices() failure and jump
directly to pm_runtime_suspend_err. Also destroy node_lock and
queue_lock in pispbe_init_devices()'s err_unregister_nodes rollback loop to
match pispbe_destroy_devices().

Fixes: 12187bd5d4f8 ("media: raspberrypi: Add support for PiSP BE")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/raspberrypi/pisp_be/pisp_be.o`
  (0 warnings). Reproduced the DEBUG_LOCKS_WARN_ON and null-ptr-deref
  crash in QEMU/KASAN on pispbe-tdn_input registration failure, and
  verified 10/10 iterations return -EINVAL cleanly with this fix.
 drivers/media/platform/raspberrypi/pisp_be/pisp_be.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
index 8fb72302997..e87d55554ee 100644
--- a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
+++ b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
@@ -1578,6 +1578,8 @@ static int pispbe_init_devices(struct pispbe_dev *pispbe)
 	while (num_regist-- > 0) {
 		video_unregister_device(&pispbe->node[num_regist].vfd);
 		vb2_queue_release(&pispbe->node[num_regist].queue);
+		mutex_destroy(&pispbe->node[num_regist].node_lock);
+		mutex_destroy(&pispbe->node[num_regist].queue_lock);
 	}
 	v4l2_device_unregister_subdev(&pispbe->sd);
 	media_entity_cleanup(&pispbe->sd.entity);
@@ -1739,14 +1741,12 @@ static int pispbe_probe(struct platform_device *pdev)
 
 	ret = pispbe_init_devices(pispbe);
 	if (ret)
-		goto disable_devs_err;
+		goto pm_runtime_suspend_err;
 
 	pm_runtime_put_autosuspend(pispbe->dev);
 
 	return 0;
 
-disable_devs_err:
-	pispbe_destroy_devices(pispbe);
 pm_runtime_suspend_err:
 	pm_runtime_put(pispbe->dev);
 pm_runtime_disable_err:
-- 
2.53.0


