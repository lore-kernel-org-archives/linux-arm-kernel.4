Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8393E606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r9YBAek9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lF+xakCU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=; b=r9YBAek9/6tGeY
	5cb9Byy4hjSq+mNYMFbD2skQcQSh9/7rnghE5TtSLfcoya//noyVUTX7PK1fV6VA5eqkx/wMmJv3F
	EvWjoCWouc0meR8EZiES8+YxfV7mTz/9nZfZRyuZITTLN8XGkXLuBpynAD+rrXmNZxATlVyTE9RAX
	9PVMt6jDSl+23m45Dth6VKMSg3ildv+pYcS9385dNiv7NVKU6xOUewpqDyssA98b5Td70FzEYRZpu
	6ZnxN5iGQYwoP31eHOpvL8RzGF6BYGCIM3vNVnxuVDiVU21U8u9IwuN9N/iOcj9qUcrAGgZeawfeM
	1hb2yPIHj+/z3EnlBs3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhJ1-0000000B5Ik-165T;
	Wed, 02 Dec 2026 10:11:19 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIt-0000000B4zM-3tmG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:15 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so7002750f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206270; x=1796811070; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=lF+xakCUieBkHlxTQrbClzUdrx8mJ9FfCi82mgcZ7LoqPxF5FAqbx5eOJNQyUa+Kd9
         NcxHywxb8SGAAiUdG0JV5hiUcGWHXs2I6ZYHjDkAT54bceLY5gC1U0A178LzNWobS6tY
         ViwURNrb+DTD98cmNWuo0q9ioe9LWnL3oC7pKTprXyeYnQdOC4JywvV5fEF9B6am3/lo
         mI7qib+5UBqwjPw0YCdD7JHD261pfdp16f4TQ4tTJjwjAGI6Co46NhcLbGsjhPjFqdYy
         1RkNvi97Jf2mvpgJNVg+z5zHXg+r3ijGGNsO4EChEyL+3WjmKAj/SalD/Cpj5tCLwnjj
         nzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206270; x=1796811070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=qebXp1Zz3hZbO8hSz14HVujRmqLUW4eKVuy8WxuEYXhh2d80jJfvkYcchp/BrHyYeN
         gYr43MVVbHwYnttCNAC/9k2AIy7Wn7bBMITK+dYCPxDJEkX/wfDX3AZ4b/P7k5cKkDoi
         nrg4uMZokxWe/fw12XQKX6BcgImWqqnQ1LQ70UzLZ8oZOLFUQGU3Z7UcjHeOvlxAxBTD
         0qMIgzrSP5J/ruzi9zwZphCwSiJoaIERgHNILJZTAzLOor8xrbLmXaJS0MQFNSDbFL22
         O2vJM/QMelxHElvc1L0NkfphsG3/cHr0XbfyRJbTxcJ0vOY76nwKVAX6N620n21C/tXN
         KZmA==
X-Forwarded-Encrypted: i=1; AL+hErGd7wlPAxV/r/QPNEzcLu9uo0E94cG9SZFp4lCvs9dZ5NAWBuF6HbNS6DcsUz5zS9B4Z8iU3DBg87juU9YpcB13@lists.infradead.org
X-Gm-Message-State: APuU4Z95FBCc3yzkooIYGo//JWrIZprwWSZbVAxrTJfoY6mYX0oiQpIP
	2rwX9nbaaV+Bm0jsJPlIhjRuxMl9aRiSi3pA4Yj9G4EkVxkRtgxc2uFy
X-Gm-Gg: AZFdTZeqU+5EvtNx77r5Uon6GNyi2TN95Y4kedcjbIRq+j16mIaEF7AZ7jnuuSP8kE+
	ipGKpvby6H0kfIHvscwZWRtkw7LBLX9KhMrwODB7kbhC1/kmiLOP142AASU8TAb9dpFWG9J1+TC
	YZ0N+sgMOm7VykX685qJUfktpGml4DH6i8rUaXEU3DP99xyIZ5mUQ+JpVXCq3fOF1NI6PB4zTMU
	vDX9vEr/JoDIY1xTbDSZt0geoJ4+Z4dhBrGhxsvQnX+sWoj/gpljQFN8gTKj8Nhw4F48ACtFIJ5
	LM1i4lAkiPcbD2IODmXp8HvyEw32RMdjm4N3LaeEKQg8TcnLe36bDkONjaOd0aisRbPMO8uvNjt
	kpH7O9uiwnYTXRi1j7qYKf8cwsnVVE7D/OCuuhz/KmvTY6MzAg9hVAFGpZ3HNQyOBBCVtCbw5rc
	4EqS2C4+8kqlEffrlKp25Zy4m6/8I91CoZ1WN7cwNXueYpIDHwAh+AgrW+YmZ/uKef6AlHbNQO8
	3lPP0e3p4FGRH9NtjmBxQ5UJlC35fa7Jz0ovIfrF4lAk1iQn20mQfSwKvVi2oPUguquSyE9RTq3
	MrYHnQpWMwQdI70zxS+agNGkYQZ/Lxf8sG2ayarbdHLzgAoAO3GUungBuMdTz2qod+k=
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr901268145e9.29.1796206269841;
        Wed, 02 Dec 2026 02:11:09 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:08 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 35/35] crypto: amlogic: keep the bus clock enabled
Date: Wed,  2 Dec 2026 11:10:36 +0100
Message-ID: <20261202101036.116145-15-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021112_279903_F92D3767 
X-CRM114-Status: GOOD (  18.55  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The crypto node lists a clock (clk81 on GXL/G12A/AXG, the system clock on
A1/S4) and the binding requires it, but the driver stopped claiming and
enabling it.  Relying on the bootloader or on the clock being marked
critical is fragile, so get and enable the clock from the device tree
again.

The clock has a single entry and no clock-names, so devm_clk_get_enabled()
is called with a NULL connection id.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 ++++++++
 drivers/crypto/amlogic/amlogic-gxl.h      | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 18c1edad9475..02d831ae2e1b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,6 +9,7 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
+#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -236,6 +237,13 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
+	mc->busclk = devm_clk_get_enabled(&pdev->dev, NULL);
+	if (IS_ERR(mc->busclk)) {
+		err = PTR_ERR(mc->busclk);
+		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
+		return err;
+	}
+
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 2a298763b99b..122578fd0ab0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -12,6 +12,8 @@
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
 
+struct clk;
+
 #define MESON_DECRYPT 0
 #define MESON_ENCRYPT 1
 
@@ -105,6 +107,7 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
+ * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -113,6 +116,7 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
+	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3


