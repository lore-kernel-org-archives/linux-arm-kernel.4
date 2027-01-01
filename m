Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C12606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 15:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tFLpPUXE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/0ipQbM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=; b=tFLpPUXEzUAif/
	pbhRnuFEoOnSF2F5jHro2pSowZT1mDTYsOyGlB8cxvQxUU/cmU8QSLxgDqpjwGvdYeJMzmU1ZVG+N
	oIEamc9Nx9ASsXAhVKvaV22gZsG1ltU8B6byLtRU7mv6727KgnWz7szxJ71Vw9riRp9h/zOHNSfOO
	o7HRCWQEe/wZ7xX9ojNGsjz9DZma5CwNmjLGGrJUtzdvtLmOUWApXMmLp+NcEpBqjsNPhnhakgPDe
	JLFE+NjQZQ98mn04WUa8PHxL3LdIri1f0gq6+sEmazF5I2/ktk3HQD4geNtSlUTwV96dvRNnHsreY
	x4u6Cjvg+o3QnlCRUdVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWg-00000001bWI-3FNQ;
	Fri, 01 Jan 2027 15:26:42 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeWe-00000001bUX-2t9d
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 15:26:42 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386bd881d39so14940097eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 07:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817200; x=1799422000; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=;
        b=Z/0ipQbMxXK926lfef0j7JaDCS5uAdSvNU4DPYHyuZlEa0X31zJnkl+86k6Qa5vNZr
         a4AeXB86xgXyUxoDMYAZi7aKESsW4Yrc0aDEejPrwgpelHtGm/cM+vJo3lwG0qg1Iqau
         uHx6uLOoWyGAaYodhobGM5sCUkO/g7NRXaU06gZYaQdB6CV1drygArZx4M0wUtAD/E6/
         v0AayV4/a6XIyjnf8+YdUd2tdnEOeHZ7zdb7UZTQvsDmZD5pRyK1x93UN/EndSuJnIFU
         1HHdx+sHi2WpcEWLC2v/U/m7ejzaU4scQDpQJ9oOx7RdS1ttCpbnyfdIFXeXU79drqDV
         ODYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817200; x=1799422000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=;
        b=DvEeM1eE4iFmDHHUh9Xt1s1YDuE95+Xi5jElzgxTwhQsptCYlDs5hOakdNzYYcK0r3
         2Ixo/mtv31ugzr5dQSXS1ZV8jyXQBgtA0oXUkV9Ha0V32uobkhvyEFrYB7jJbn9yzD3O
         NO4yZxoaSYiv4SIAInuLq9dbx8MEXPj1gwbLiR+1SThWUB3g0BkRCRHW+1UbM9bHMv9N
         isSETbvkYFnVwrogEaHCPRJM30ptBgGCLJ30RPyv7+smaWAA4eHfLEolFZ3t9rHfDTFp
         nmn28qx5QlQhiq+wYGjoq8GcuWzabWtTHHWdkyEr2w5gxHjkHmnMlw6X9G8cG6cI2Tl8
         aCvQ==
X-Forwarded-Encrypted: i=1; AL+hErHmb83mo9QVcPdnJTeJFkjvsIFsbWxAJvs1TyzUSoOYzsc+Ta2AmTCf2mC+bpGljTxi/+JPNUu1iKNkbo2QU09P@lists.infradead.org
X-Gm-Message-State: AB4q+uE0zSWbMlOj5xxLEkMABIYRW44ZT+h8wSfeioYkqdsqW+nla39k
	suf5sgr8TbqsYsKVOOeTnAD89f0s1aLIZ36LV2bnAUtMhjGVO4uyNXAp
X-Gm-Gg: AZFdTZfk5xAd7TGz5SWgFA/x0Y5QlOOVyvZiAwH5pKO+1+N/Y/WRQ1QRJErfRgDY+ps
	iE3S31ji7v5ioGnQgMXH0zvoOpSaxYHlii0qAu8VHcFeS0mfVacN3GucoRDXgVF4iK72sZmkjOy
	D0QbhQCxDFVxYBr8iCLsmj12nzM2+nyaVVyGGHT6k0gd3XhDLEyYo47gZZg1Rc2F2BNCjbpjgg1
	jArDt5CrJ3sdBTYyPj5Lx0QwFxMpgHbClW3PLkCAjodFjJMpnkgY7vhP9qSqGMcdcq+ZNE61eBF
	Twr/peSwRCOJZcpfhJRS7E67IBRPJMqj9fXyYQGqKUhLEmzEyDXl8PN1AXf372HBG2imgGq0Q5I
	qXxT0ZPiFjUAemlajpcudMYDZwpMZlut9tCIpjZtPkhO7sRyo9h5/wXLxTXrzR/BioI+atM2+bp
	8hdIQnP6Z4kudsuA1AXSjjgMAqF/M4ZBDYIKSjyH3lBtHWOT//U3zAyLRTsJ/UpJVj1DOPrf2wb
	MRW7uP4VPgln7CVQzeJOuPmV3RCojOlOJWhyoVcbl7jHO9yhXmb5IuqMypeU8iUtKYU0jwEmPi/
	kB/5mGpI6vMWj54jcBnVs9etovmm35m5/bSKcEPlA7WxgkEgnSgaG6P+iamUjotLihvU1IGSl08
	Het0L/X2YER82XoqzYuKB2yw4FlLi2F2nWOoAew==
X-Received: by 2002:a05:7300:5b83:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38b27893c5amr48285939eec.13.1798817199710;
        Fri, 01 Jan 2027 07:26:39 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:39 -0800 (PST)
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
Subject: [PATCH v2 1/2] accel/rocket: Serialise probe and removal of the cores
Date: Fri,  1 Jan 2027 20:56:25 +0530
Message-ID: <20270101152618.8a3a8356efb90db9@lapis-mainline>
In-Reply-To: <20270101152618.1e69f08d28578c16@lapis-mainline>
References: <20270101152618.1e69f08d28578c16@lapis-mainline>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_072640_732610_6C610DA7 
X-CRM114-Status: GOOD (  18.98  )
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

rocket_probe() and rocket_remove() change rdev, num_cores and the core
slots with no lock of their own. The device lock only covers one core,
so two cores can be unbound through sysfs at the same time. Both
removals can then see num_cores reach zero and tear the DRM device down
twice, or one dereferences the rdev that the other set to NULL. A core
that is bound while the last one is removed can likewise pick up an rdev
that is being torn down.

Take a driver-wide mutex around both. The lock and its name follow Arun
Iyengar's "accel/rocket: Serialise core probe and removal", which also
reworks the core slots.

Fixes: ed98261b4168 ("accel/rocket: Add a new driver for Rockchip's NPU")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-292736@kernel.org/
Link: https://lore.kernel.org/all/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..40d2966f767b 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -9,6 +9,7 @@
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -25,6 +26,8 @@
 static struct platform_device *drm_dev;
 static struct rocket_device *rdev;
 static void *rdev_group;
+/* Serialises core probe and removal */
+static DEFINE_MUTEX(rocket_cores_lock);
 
 static void
 rocket_vm_destroy(struct kref *kref)
@@ -180,6 +183,8 @@ static int rocket_probe(struct platform_device *pdev)
 	if (index < 0)
 		return index;
 
+	guard(mutex)(&rocket_cores_lock);
+
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
@@ -226,8 +231,11 @@ static int find_core_for_dev(struct device *dev);
 static void rocket_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	int core = find_core_for_dev(dev);
+	int core;
+
+	guard(mutex)(&rocket_cores_lock);
 
+	core = find_core_for_dev(dev);
 	if (core < 0)
 		return;
 
-- 
2.98.0


