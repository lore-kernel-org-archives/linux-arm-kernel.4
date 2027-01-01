Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3243F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 15:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iUKdRflf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZcbHVu/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=; b=iUKdRflfAHN2zC
	T+5fc4ECj4pmv3LqcfqNuk83IjUCOIRtlJPX4F/aywHw3bx4SVvkOC0YAbEynsbyrmdm0nSBn0EwP
	3skIA+yxf7FJmUYa3F1J5wFUj2MhHrTKUQPmumOGhLPKF1rH/moeFQtBvUSxkvSkZRq3+TjnBNhB9
	r0dUogj6GN2Qz/JOgdMR0RpT5AkfOc8oRBNeR8cxmGw+15NBOY3xwKjNkEknj+AuTRy0TLFmuw84u
	JTmYuQr+sdN6MB/tKCmcb56pBmwPeZJdOvZtejBIAzsPi1F+6vtAdUjR/Q0gEYcbRG8yrHrqhf1T+
	wN1cNHL7pBREYYUFhQeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWm-00000001baX-0dZT;
	Fri, 01 Jan 2027 15:26:48 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWk-00000001bYk-12uq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 15:26:47 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38aa699ce1cso15152066eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 07:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817205; x=1799422005; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=;
        b=JZcbHVu/dlPxwyHlSGRnb3KQh6/DpYIbTngKotUdqOUxK0M5wpi5eQo8Ub1of36lGj
         AoBu5+xqCT3bQQOmhamUqGMug5Eeiph1VYDqVk7UJZsr/HwDL3czLhM0Cxj4w/2kvXnQ
         /Y0n1WKfKKJuGTgFARfecG70NuMJEUSleu9V0XsrVcF3FinLBkp/euiJ/kOP4e7m0YRd
         4owh0eMT0+a0TMq6J+3le6DDb+JGRwy4NV1WQVFmppP345OeGtwRpOuE+fvMJN7j9mgw
         kQksjg9HwPRe7+LmoV7PepRgltFKF6s6zf6us+OjwrWCDOB288KmHrPQ8UiUP8Am9fhO
         3g/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817205; x=1799422005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XGiYjsRP+LNlCzCwFlBus1YturzqHS/ri92ul6bZ9HU=;
        b=ywEhDK5T3MtnZ/2beh5c2LJXabfoNFtq7ww5FugaWdcwHgekhT1+icBKxhU5hIjVp/
         vKN5xwl3cYNewRzWpEjegpo5dA022frz5LlxK/VZwkygTsU3d7g71UMrLXEElE0lOj6r
         7nvob7wyBufp1rM2aUu4ycBq/AiN2WShhFKgvqn+RG1pmts6+rKSvr8NZl/CzO12nYlu
         7hrdmxWLv+zkDZ8gHcnBu1Vd/PWCZ7DrPKgUncprGif92DopsCnhY4EEk2bb01qPaZyq
         S5dyGb2HHGTwKlFkzoBvZzR9+6kKJ2z1Vh4TdfGFCU0p53Ca89SfmQpTC86Zt6YrSd8p
         9buA==
X-Forwarded-Encrypted: i=1; AL+hErF9uWge3MU3AMwQbHF8pqzRPn9+noiZ8WPDgOEgEt5UkQy99K63nhLIZDyykJuz+sDg+7b5iNUpv/kxTKeKA7sD@lists.infradead.org
X-Gm-Message-State: AB4q+uEJo0s3qE2X6o8V0GiVlpTYkPunakP0qlGYuPkV8IVnhNA9T4KY
	keRi/OlHxzrKBehE1y4/6nM5XcXEhxtAssvepK8pfvOxPpJ+H2PP/Ld9
X-Gm-Gg: AZFdTZd+GsJL+c87NXBK7NGjTh89OX6ip21MVWSWZpllrE98OWYbftYE26P3zi0t3Kw
	MIJ92S22Eyx8Uldfwzrwy9Jx7lJsbBUHKPpl1WQKiGo9pbTRe724TTt0ONpuhSOwM39SdHBChbL
	qEvM/Af8FCKzauvHEsp982I40dJ0ZQ11RFiQ6WllCUrNsOnjBFXnWHClbH2ra1PshUGTC1TUvTJ
	oCHlKOmn3IxFAcBf4YgisR926Sy1L6RcYbJEL+a54dhRqxorU1Qd10lLPXUQrZtHldPsss8b+f3
	pE8DGevpZZ8EYlk0FDZYbnkDyCYxYGsCasVK7MHLG9Exg/psG8CRHByNMUoFYgJr5IsH14WwZPL
	FjcUuCDf5utCyKUCjq+wS5+H2Zpgz8w4cNzkeylxA0mQr7sxiw77aW70bAPdR1QvLKemubHZrQL
	aLhIJpNzUjsueAI9D/wEP30OycgKzGltD7eO6FalWNVooouB85ZrRiv2PKxwr+7h3BUGEzvYinp
	eB1bQ4vWMUeCQNnfkJfNiJC+JV/+npDkyuLQJY+5goXdkuxulBA6YEFTADSHfff9zkLqlHu+t3g
	vAdNiaPvpZQNXKVhINypb3sSqWmjoaTuj6UYEEXE0OttJaT/3gPRL77notu4njobm9IFZqimq8I
	xqdB3UZIQYpFC2T2I
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr46345479eec.10.1798817205249;
        Fri, 01 Jan 2027 07:26:45 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:44 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Gyeyoung Baek <gye976@gmail.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] accel/rocket: Release the devres of a core before its slot goes away
Date: Fri,  1 Jan 2027 20:56:26 +0530
Message-ID: <20270101152618.a7f8f0c4ee84b9d2@lapis-mainline>
In-Reply-To: <20270101152618.1e69f08d28578c16@lapis-mainline>
References: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_072646_290770_5BBF8B0B 
X-CRM114-Status: GOOD (  16.22  )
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
the core's own device and point into rdev->cores, which is devres of the
DRM device. When the last core is removed, or the only one fails to
probe, that array is freed before the driver core releases them:

  BUG: KASAN: slab-use-after-free in devm_reset_control_bulk_release+0xbc/0xf0
   devm_reset_control_bulk_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   really_probe

Open a devres group per core in rocket_probe() and release it in the
probe error path and in rocket_remove(), while the array is still there.
An early error return leaves the group open; the driver core releases it
together with everything else when probe fails.

Fixes: 349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 40d2966f767b..816248b62628 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -185,6 +185,14 @@ static int rocket_probe(struct platform_device *pdev)
 
 	guard(mutex)(&rocket_cores_lock);
 
+	/*
+	 * The resets, clocks and interrupt of a core are devres of its own
+	 * device and point into rdev->cores: group them, to release them while
+	 * that array is still there.
+	 */
+	if (!devres_open_group(&pdev->dev, pdev, GFP_KERNEL))
+		return -ENOMEM;
+
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
@@ -213,8 +221,10 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->num_cores++;
 
 	ret = rocket_core_init(&rdev->cores[core]);
+	devres_close_group(&pdev->dev, pdev);
 	if (ret) {
 		rdev->num_cores--;
+		devres_release_group(&pdev->dev, pdev);
 
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
@@ -241,6 +251,7 @@ static void rocket_remove(struct platform_device *pdev)
 
 	rocket_core_fini(&rdev->cores[core]);
 	rdev->num_cores--;
+	devres_release_group(dev, pdev);
 
 	if (rdev->num_cores == 0) {
 		/* Last core removed, deinitialize DRM device. */
-- 
2.98.0


