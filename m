Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B23606A680
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eNKQsCmZ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lcSmx0VZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=; b=eNKQsCmZEBpbyF
	VOZCfGsuFjDXuO0Bl7tmw6XNYNnABm1/dgtoF766OO3qBwb+ODrkini1Nbb+RGKCPfcLx3eOmUX/s
	6eI194Yp2q/AhUYiziOeqmblA7yTcUiHiqeNlJMaQOk71d8smmATr5cBCSf8YpDa576o92rnkTYZJ
	7hhAlwrZaBHDgtIYReO6MToDCO5T+eGfF9Hodsvrn4x3VQe14dq5KqTlR2IgDSGwwlzQF/xkXJmdU
	QxLqyWw1u/bvfkksTpxyGM1MLUmEEitMPDs6baZ3pKf2wzm/ZXmoJp1gBSmjiIqaHlkmuRcW+CUmp
	89AuWpJKv5MndFs2ddqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAp-0000000HTVX-3pFv;
	Fri, 04 Dec 2026 10:05:51 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQAT-0000000HTKo-2Qu0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:05:35 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c525912ac21so141622866b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378728; x=1796983528; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=lcSmx0VZkraIQMhlniNLYDLetK7mDRSUvBzrBSVbiLwJbAdhZ5T2V4LOWMq+AA49Id
         eqIE3MPnHtPLCehSBqUfYmTyWtmI6i095y7Siar5IpoxDzTHV3/mQFYsePQ/g+zncbdM
         n/mUzAAyaBbhMO7OcsOBUUK8gdFHRHVLuiDSu7J6/lmWSseuW/zWE2F99dPbZjINddLL
         8IjA6jblkWHKs2VIiz5OIuv3bIDYruTFhwdN9wt71+KVoAJ1kACdEDkjCBpiVI3U5uC6
         tMpi0oREsoWiJN0MjOLaj4T4nhyPr6LqcGRc7J1LR2cUEpoZ7fbYGG7TRmvOli+8XduF
         DHyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378728; x=1796983528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=Q9YBlhtSC8ZtGD+Gpd4B1xYolPbmEMgbGBQfdbbNaE3NNAla8sW4IygqBA65noCo92
         G1YdsIE9cRMov/MNekKXXjVkUK1I2mNWSbeI5bOMFetRumiHfE4q6oagopUWuv9aWUQE
         B4QqhXK70LMZAVuRtKJuADl6vxD0tguAl3rXscpNyY+8e09F6U7yDwmLePvamNFzPSsH
         oxboJADQiXlMIwvgsIfiyGTzGlBtpbv7YkIQT51TmsfXvESGp1PFk0RKJamj489ehXOe
         DLi3BMXdnJyYvyjVtLkaL0IirEIujz4lQp0F1PEfMsxNy7j4QTZ6AqKb6GvBPyTxs6be
         rzFg==
X-Forwarded-Encrypted: i=1; AL+hErG1uyk5i1P5D5y2GYeofjDjrOOis69XxIJCbZugb9rHY4UPV1KOOIg+btgnL4ZbtdLPZ5AW5gxY++DKdHm+H/xC@lists.infradead.org
X-Gm-Message-State: APuU4Z8hW8efGuJsY5Z0emg5BvQ/NA6UGirBsIVNk4ccBSP8xCfLDXri
	/Lxw1TFqAzE24XjCV1AYYJLJwm7QcWhpLKf2eo77/v6x+NNi4cl2sc2lfjZYY+u4mTM=
X-Gm-Gg: AZFdTZeea6XX95NikVrRvmTFdsJ7Zqk1Zs9Pk/lBYsLEj6/2jzUjDPB1fjVepufm1s/
	MwD6C4Bienv1pCTFOoyD5PPqKca5SRIAEY5eY33QrJfdKXJrDXygTmR+hduXARd+8VFx1d4l4HA
	3jwI2OHUWaHJnU1mB1DEUnFGiSvxpgSF4EquQbT9LYw+b+Q3Byca5db3itlzNDsL5DgR1wJqzqy
	iBOOKUwRwOIygKxJEBItqJm30I332glS+v/HI+wwRwaJczi+qLYVVdCApX6pyM20VGItkY3K+x4
	zbtDSXb8tGbVNpNTz233RpT2D1RgoXtLCUOpXLJCSWvtWFbyMV9fCDzZVxbl5wWqPHje5skvkjE
	HJJ53KI8+2O5jPKMH4T7hIUx2zfYRwvpdfkeueIl1H1v8/fwYigjggnsFXzEuPFi63NVIKr58px
	vDB9FPz6L29bdxkY3yC6cGNgh1POKjBE7GoMzV4hYdnteZIKk9Nfnx40rLsbS3uhf2Wj7he6FjI
	iFfC5xYwcOE1OrJdRsGF5ofu6Dc8sIujQJ17Ou3Mmy2OZ9BEZxY3aPshSR9ZrfhQM8167Cv3FQi
	guYoTqfujRRLwYb3oMwfcasL4t5kALRiP0WaXGL6Rn8QyBefvUwt/EGz5APuI81DIFx8i6vJsKA
	P0h2fU9fn8PoMQbeWbg==
X-Received: by 2002:a17:907:a4cb:b0:c52:5bf1:f240 with SMTP id a640c23a62f3a-c5262544c41mr90376566b.31.1796378727949;
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:26 +0000
Subject: [PATCH v2 4/6] thermal/drivers/samsung: acpm-tmu: OR pending bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-4-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_020529_644604_08D65161 
X-CRM114-Status: GOOD (  14.03  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 08856d713d5d..56f0b6c70519 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -393,12 +393,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
 
-static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
+static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
 	unsigned long mask = sensor->group->mask;
-	bool pending_irq = false;
+	u32 pending = 0;
 	int i, ret;
 	u32 val;
 
@@ -407,16 +407,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
 		ret = regmap_field_read(priv->regmap_fields[i], &val);
 		if (ret)
-			return false;
+			return 0;
 
-		if (val) {
-			pending_irq = true;
-			break;
-		}
+		pending |= val;
 	}
 
-	if (!pending_irq)
-		return false;
+	if (!pending)
+		return 0;
 
 	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
 				sensor->group->id);
@@ -424,10 +421,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 		dev_err_ratelimited(priv->dev,
 				    "Sensor %u: failed to clear IRQ (%d)\n",
 				    sensor->group->id, ret);
-		return false;
+		return 0;
 	}
 
-	return true;
+	return pending;
 }
 
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)

-- 
2.56.1.915.g69d5ec7298-goog


