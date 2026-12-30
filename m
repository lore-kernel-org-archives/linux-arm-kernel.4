Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4AF606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MDXqsX7v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGowToMd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=; b=MDXqsX7vct02RiuwLHkNVEzhlI
	tmVESYFbh+9zh1gEnCxeSIACiAFlbWqzpYuGZOyB9d0Lkx41T6aT+vZPx35+fKpSXLASCbwo56qpH
	iLWXpcIGMggqGcZutex92PeBcMbCIJwAk/c1E6VdOMHW3u3LWj3WCLOxxu3eVP+42PALdTgigTPiR
	/x+bjopDnGzTE4iLBrSGzFFhRd1ptqgrVUuD7w01hNnZ3r9HHRMA910jVk7WqcPUP3akLxjPUpjYZ
	0z9TzAQBUrGTuFt4fvKuZcPkEfWGIvK96SdIQZoxLfpAtv0EcFzUtnefXeBtuNJaHg1/32j1Ccikd
	NX8LoGyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirDw-00000005Te1-0FRk;
	Wed, 30 Dec 2026 10:48:04 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirDJ-00000005TLr-0Rvo
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:47:31 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38d1f92f073so3865178eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627644; x=1799232444; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=;
        b=hGowToMdZM5nREjOn7+OwqMLciqUA1te+y/S2C5q6DHR5zxGNGA50M2PZV0HNnuU+i
         9wZYVHQdfeLxPxrFydv6YUIukrosawp9AfB/NCugwfZ2+QuVwQAQTD/6L1SOJlXGz1Y3
         qlJTBUh0G42rfUrfL/CNqqNyNCDf9qPWv+uxLZkH4+/mKymUSSt//Ut7QpB/OfJVbg1s
         HqefYC8plVems5/OzOjvTu1m73Iqy1fYaLaA/hWvGGUHNRXAXX0qpLnB3mkyDd7ziZAp
         E2pW8fIMIwUYraXqBdTGm2O+a+xz16BpAzbFvTZuPw8FFSAMp2sild8d+gxcCwVR1XqD
         WK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627644; x=1799232444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=;
        b=20kN5Z7mO9dcmBxS8/y3wnkViaNn8ZMnNWPhRsPB1W+62k5ON9h6ZJJFaZNdne5XFs
         hqWKDmujxmQHAm6XwFq0bKvagJFL1Wui392BhY1eJapJE1ER/sOpHCXIn6+PQUydCczF
         o6nw9zGrkWdOXsCTW55lN2l+zy53EZ3vz60G9FJgCW5e1qPq+mONKIgTJMbjnfIVPSmb
         U1k8aQ4Jn1LyHG1MNqz2xja0r/483PZqfSaGRl4/03fJXGr1k2t7FB+PAtNKqDnHrw3o
         yYSzffShkppmh2OUwXQSWptKDSjM+9TJicE2Bbz8xX+lbxKvDECnhP2boI+A55dbOMeu
         fkTg==
X-Forwarded-Encrypted: i=1; AL+hErFb0TYOUiGhQFc1t1uYsqKCRlymM4M9nZr8B9bPym/5RzYTsrzRsnNMfHESBf66yyekHt4W/lW7j1f/AW39xvFH@lists.infradead.org
X-Gm-Message-State: AB4q+uHVe63eV7uunqlbie3as4BjjJykoOtAPT/gALqWrF7w8GMgc9B5
	7JvNpUxsY7qePLSnDSsLEjblLiV96epo0bm0+ZpPCuolSskDRd1rX7Cv
X-Gm-Gg: AZFdTZcLcN0sYRb0a955EYHvb8SueWxeAOFa2nQuBn6t6jnj9Ubt1nB84ClAx4TjQlH
	A+3iKgSfw3LdNrzUcAzoSwCjLkd6PYVTD29/yJwUfIJez3wH1zD83EpObn6wo9rEDYGVKOaC5uN
	nPa+p2iT8sKccdzwko8LdKvK5deqdOImgaW65GL3t3whXFgZm4Lu+lpNf31Bh2nMKR8JZIzYnyb
	4tiKXp5GGV7EVmBR5D0kZJSbMzlTW0sRj2mT3lVz5rinuK8sbL9+HIAIQQh2BtICFLvcUI47Y7v
	uvE3mTR/5O2NuEBgc+Y15mAfcCYG0JSbLQHCXOSXiepCS5Ls1I3D80838NwvTpys4GAB91P780n
	MNKEpGMVlAelTK1WkyXvGe/TNC61J7aX3Fk/A8DylWugvbsPdeK5lg6/zEXXkSLL/8BLa27bZxy
	JTZmFgY3vLHkaNp0mXH94w/DCJ1uQSVdGwQEDGxigWKlUs5UHfsoemPrZ+PZoRzXSQuFKcacl0/
	94D4jdh64pwDOI6u52Po9wX8T6TinHyPY40Tls8OykEOZFZPLfqWV5onUuFkL7ai8IsRCV1x4Kr
	bDIttJXWCdDb/5FeOvTpS76Bg1A6WiW7kx6cyhKb3QKoQI87gHBfMO3e8eyKfhKnUZxTAvYtu9w
	7dPO3WsCLOwPEAdIN
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id 5a478bee46e88-38b278ad987mr39953984eec.5.1798627644042;
        Wed, 30 Dec 2026 02:47:24 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm56353949eec.7.2026.12.30.02.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:47:23 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Igor Paunovic <royalnet026@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] accel/rocket: Tear the device down after the devres of the last core
Date: Wed, 30 Dec 2026 16:17:17 +0530
Message-ID: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024725_179772_E44B614D 
X-CRM114-Status: GOOD (  18.69  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The resets, the clocks and the interrupt handler of a core are devres of
the core's own device and point into rdev->cores. When the last core is
removed, or the first one fails to probe, that array is freed before the
driver core releases them:

  BUG: KASAN: slab-use-after-free in devm_reset_control_bulk_release+0xbc/0xf0
   devm_reset_control_bulk_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   really_probe

Without KASAN a failed probe ended in a NULL pointer dereference below
reset_control_put_internal().

Move the teardown into a devres action of the core's device. It is added
before everything rocket_core_init() asks for, so it runs last.

On an RK3576 with KASAN, loading and unloading the module three times and
unbinding its two cores by hand three times gave 14 of these reports. With
this change there is none.

Fixes: 349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested on an RK3576, v7.4 plus Jiaxing Hu's RK3576 series. The bug
does not depend on that series.

Gyeyoung Baek's component RFC would also get rid of it. This is the small
fix for v7.4.

 drivers/accel/rocket/rocket_drv.c | 35 ++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..96c96912c977 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -172,6 +172,21 @@ static int rocket_core_hw_index(struct device *dev)
 	return -ENODEV;
 }
 
+/*
+ * Runs after the devres of a core is gone: its resets, clocks and interrupt
+ * handler point to rdev->cores.
+ */
+static void rocket_release_device(void *data)
+{
+	if (rdev->num_cores > 0)
+		return;
+
+	/* Last core removed, deinitialize DRM device. */
+	rocket_device_fini(rdev);
+	rdev = NULL;
+	devres_release_group(&drm_dev->dev, rdev_group);
+}
+
 static int rocket_probe(struct platform_device *pdev)
 {
 	int index = rocket_core_hw_index(&pdev->dev);
@@ -197,6 +212,10 @@ static int rocket_probe(struct platform_device *pdev)
 		devres_close_group(&drm_dev->dev, rdev_group);
 	}
 
+	ret = devm_add_action_or_reset(&pdev->dev, rocket_release_device, NULL);
+	if (ret)
+		return ret;
+
 	unsigned int core = rdev->num_cores;
 
 	dev_set_drvdata(&pdev->dev, rdev);
@@ -208,16 +227,9 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->num_cores++;
 
 	ret = rocket_core_init(&rdev->cores[core]);
-	if (ret) {
+	if (ret)
 		rdev->num_cores--;
 
-		if (rdev->num_cores == 0) {
-			rocket_device_fini(rdev);
-			rdev = NULL;
-			devres_release_group(&drm_dev->dev, rdev_group);
-		}
-	}
-
 	return ret;
 }
 
@@ -233,13 +245,6 @@ static void rocket_remove(struct platform_device *pdev)
 
 	rocket_core_fini(&rdev->cores[core]);
 	rdev->num_cores--;
-
-	if (rdev->num_cores == 0) {
-		/* Last core removed, deinitialize DRM device. */
-		rocket_device_fini(rdev);
-		rdev = NULL;
-		devres_release_group(&drm_dev->dev, rdev_group);
-	}
 }
 
 static const struct of_device_id dt_match[] = {
-- 
2.98.0


