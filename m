Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AC4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 06:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eJ0zh8Xc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzyMV3ck
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LVZb/u0QGnYHT7FVuY6vwIcEMIyy9rV5M4t/bM5zxPg=; b=eJ0zh8Xcv56oBM
	TkmGq40AQti746i5VDlC3C2aQCSVLNGrPZnHtKt/2DJgTjYNukAt6odyILIEsuHEuxWisr8vFwYLa
	lMo908Bi2lm+DoKD0i4upMB5iYWvzDE9vmgMgOsufqlJgTJk7SouMsC6S7TShS4w2golucnv23tAk
	vIisIV1gHqkGtBnxf5Bf+ps7ncMj3iFKIU+ez48BLdFgGZUOCO5XoBTy3fHN2LHErXVA6IzvZnoew
	7ZW7/h3BcHPCgC7aupOEuWaOTYBgVJoSgyqxxltFi6qtveUSzSxS4bYtexTIzn4kx709F2sE7l15v
	Y4EdFnAqjrdm6Td3nSGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQG9-00000003S3f-3GQ9;
	Tue, 29 Dec 2026 06:00:33 +0000
Received: from mail-oo1-xc2b.google.com ([2607:f8b0:4864:20::c2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQG4-00000003S2W-0ahU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 06:00:29 +0000
Received: by mail-oo1-xc2b.google.com with SMTP id 006d021491bc7-730d908d5bdso3228614eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 22:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524027; x=1799128827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVZb/u0QGnYHT7FVuY6vwIcEMIyy9rV5M4t/bM5zxPg=;
        b=DzyMV3ckGUd1b4AbldMg+Dh9hU++81xFelFlvjM4t+N++SyzGfQPT1OHow+W/cT1L2
         2N1bI9GJSf8PSuxDmB2vLKu8GKwvBEA320A0I6WJ2BNbeAdbgbTCSwsGeStlYByC7cDt
         n7s3BiKKTGiVLNoDBT2/NNHYz4DMPkbVY+BAx6FPxq0wvea5+/QTlLB61tEI+RqW1t5t
         gYwM2PnCI1iX+tQk3IebfmInKcHmj9DPKfpuR3G65PRyQqlZ9PEk6WSIswAMKt4szUc0
         RXnD3sAGbQIgvVlfd/lPL3BCjIy42yfVEuYXGqz2Zxsic8j81JzO4M4kSeY5j18uPJJ9
         KZWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524027; x=1799128827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVZb/u0QGnYHT7FVuY6vwIcEMIyy9rV5M4t/bM5zxPg=;
        b=x1quVIKew/+ZU/JpaRTsrwMipqZxQdRSN/eziBjY0L8plPJ9THziIQkEOlfevmz+Rd
         6k5fErvaEbOMWlr6bKttM8PhVYfXt9UgiE1BsvuhHUNxoXGorXbHrlhc8/VatCGvp/Z7
         x5zsN+jmeh80P6CrPvNsCbQFJQEPUHqABFATc9bNvNhmO7mwHrl3Sbh9KL2I95A5hphN
         mTsTvtLZb7KIdrp738lZYT7LPoIlyyK6pAmMHs+u6iS7EGEQmm7X+/9T+0ZV0G9EjT4H
         HCN64cA0ZFHJs1MBlKXe53iu0ZosdnYt2gPMVEBdxd0T+3VW+ZWZ0jyvKWfy3ii+G5Yp
         jCtA==
X-Forwarded-Encrypted: i=1; AL+hErHpqfuNR1of6IUeaBMFf7lXgXbkwh6/T7goBNDqXlICgdlcwbqSU/DRO1KpanMNR1OHt3ZziGYUv7cQ0flnVBuN@lists.infradead.org
X-Gm-Message-State: AB4q+uFoI5AtDuYkqk3RAmZKzi3QjebmUfLvzFsi4G/DoQxMAQjPtOmK
	/rvBfWIBtUXCeGDh1CuMnDd1gTBDqpZkeTMhTU5bpuWOKGYimlbx9z/W
X-Gm-Gg: AZFdTZdT/Wlxbi2F7WV7Ce24Er9pfz5X30YQX9hulyKR6989gj2kQPnxe0WrHiZrznD
	WzSIlOWaQQ0uXTKL3gZLglKSYXYH9q+OVt0wjK0sFVoWFziiQERNQwDJpWqOgibrut3+U0nWhrY
	yL7+qrwFuVYKjuq84Fnyrbbd6QJSa+Mg/LkUyXZy0i+9qqqjT58YZjqhxZ+17xquKIM4hexqObZ
	JfRfB+PMgQAwbrgVjc2O1bVlPQhEqXr8xoONbrpx8e5wZusfVzLEZMylq01qbvJGVp68rfq+D3h
	ZnV5p2WlJPDVatD0lR+D/QxHfWkrjAQ+xtXEarTnRttlkEHAV0YHQoi/v87dc9iR4MvdsS3pAd1
	+OZXGYisZd5hN+yfIN8WKd7bl+zInHi3AJ4Wgbq4LNoQKo8UBh4pwxjSZV13cC/0nxHntiUJt+A
	Ik9L5v9ALhaFQ78t8VTf5gHEVteqGty7KT53aU4k0z1uycMUNkyv3KxEnIzm9QOEmPhEuv1DY5G
	r+b8tpdCAdlqVeF7q1+nkiMa7YW/KZle/FKzlt6zxlcC+nOAEXYOaPDLPJTh/60rPm1VQyjd7t3
	K/6aUUgXmqRgywaF4Wc8rpkDF9vyfqpVIsbzSJ2EsKRIqEG7c45Aat9qZUcM3vyw8aLp02o04ki
	ncskhHzV9govEejVy6p6tcveSIImrhSYaVR1A1nqQWO7H3DIBC8RB2k8Cxl282vQQlnZ2M26rMG
	BGfXQhJrTMQKhhFUwNU6kqKnkI8xpi6wuKXw==
X-Received: by 2002:a05:6820:858d:10b0:73a:6a0f:eef with SMTP id 006d021491bc7-73ac76d88cbmr11514024eaf.79.1798524026966;
        Mon, 28 Dec 2026 22:00:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:26 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 4/4] mfd: rn5t618: Set up the IRQ before the power-off and restart handlers
Date: Tue, 29 Dec 2026 05:56:24 +0000
Message-ID: <20261229060013.3907266-10-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_220028_205954_2910038F 
X-CRM114-Status: GOOD (  13.11  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rn5t618_i2c_probe() installs the power-off and restart handlers and then
calls rn5t618_irq_init(). When this fails, as it always does for an
RN5T618 or RN5T567 with an interrupt, the probe returns an error with the
handlers still installed. After the module is unloaded, the next restart
calls into freed memory.

Set up the interrupt first.

Fixes: 0c81604516af ("mfd: rn5t618: Add IRQ support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested with an RN5T618 that has an interrupt, and a second probe.
Before, the second probe triggers the "already registered" warning of
the notifier chain and prints "cannot register restart handler, -17".
With the patch it fails cleanly like the first one.

 drivers/mfd/rn5t618.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/rn5t618.c b/drivers/mfd/rn5t618.c
index d2f368b8c5bb..8785801e793d 100644
--- a/drivers/mfd/rn5t618.c
+++ b/drivers/mfd/rn5t618.c
@@ -213,6 +213,10 @@ static int rn5t618_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	ret = rn5t618_irq_init(priv);
+	if (ret)
+		return ret;
+
 	rn5t618_pm_power_off = i2c;
 	if (of_device_is_system_power_controller(i2c->dev.of_node)) {
 		if (!pm_power_off)
@@ -230,7 +234,7 @@ static int rn5t618_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
-	return rn5t618_irq_init(priv);
+	return 0;
 }
 
 static void rn5t618_i2c_remove(struct i2c_client *i2c)
-- 
2.56.1


