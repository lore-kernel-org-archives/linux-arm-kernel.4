Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4624D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DIWswZgX;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qwUZ1uRM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=; b=DIWswZgXZXoKCL
	v6HCKnp4hsj00QAi7LmGX+bCxiRBLdU8uFq3D47TzF3X5hr8RlslZhi7IQ56ukkVvOTDuoNjlCXrs
	RhvXec42IMszAGGH8Lq/kImDS+IXQ5yXPq4DA6YZKtAqSyF5rYordggok3lfizR4Y4KobhnRuct23
	3VvPlH8K6yDHLg07895e6gabnHZw/h+cc3h631/28yfzbaWgOUGBW1setqhGJKXbgxM40Cl/X6dbd
	gAZDYqASo8MAKDUBr9flSO7tzbUqeZqAsTLKA0Epcf4+usMBqYapE24Uw5UYoSsgoX15WRZngrKv9
	FvWhUYMtlOc0esKZAPEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxs-00000006XWN-3cPs;
	Mon, 07 Dec 2026 16:53:24 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxj-00000006XPO-0cyb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:53:16 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso5073205a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662393; x=1797267193; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=qwUZ1uRMtaMDR5vMKgtbadFlFAwE6g8IqpNsb8YHQKXmsWWT0OUzJ/VjMwC8Us/9dF
         JODm8c+nNEPr7KQGdkJyw9PJKLs6aDE4+Vko1CYz9IgO3AyWY4Qyp+mr3XzHG/FoPNd1
         ZTe9NpC/K0E7gKVV0GGq5hMxSkvn2dTegXJHGrj9irI1Vq21or27WzaFeulsHbvn8Na4
         dBlZNoJF0GkMYcx3TCwUGDdjmmpFZkyU9rBW+hXYzQXrYQjAYtLRgCEcmnhQ5Gq2eBsS
         BLm2ZVWTz1xkZIsy3DFZKuf/YZIpHXTNLAIKqNT5sTGcY1TR3/iy2woGkVbTNEQMo8PX
         eTKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662393; x=1797267193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=KjsxQdv5FxfG6KxeaXC41t/cO+W3KgbvF9Ob9Xck4x76+gNaM6Zh9ik2rIqt5z0AzB
         Xv27fidIhrHVI1alYHi/3o2Pw4Y18BoeCHZtM8K3mE2ATvt8Tkpez39WxXGXnU43Iwv0
         prkFV1nfcbSr3GcU4I54AdMhSulNOB07tr9mhbDmlLiz/bUnXcnBSsrcv0bLx3/rfmZo
         JxjMFY541b8bpZ8cM2Ln52BrsCA3tENIie38MlT+V7T+TZEv97U+SwbQbtj0AdAjQJXJ
         DsPvxduXfC3LPKfAA2PI1WfU3jU0HEz09TvLeiUbyrAwwyyZLACKo3C0HdJnKIvJEFc9
         vogA==
X-Forwarded-Encrypted: i=1; AL+hErGLqcETwb77R43N3P7zAzVIX3pEq1Dn4nrfomXp6jovBqQ36NyD5u2bYufRE7qh/1zaMk924q11E6v2avRSCbtw@lists.infradead.org
X-Gm-Message-State: AB4q+uF3dPDYYb7nBf0RwoMd5NrEDY34LHJb3A8PDNew31elxxEnaf85
	7Q+txLHiPc7RNCqKR7rWgKC86MEyEpZVet3sjvdVmFUB3OI8JJIFqA0r4Qu1yZ4ID9A=
X-Gm-Gg: AZFdTZfpqjga6uRUcBYMqB2pEE+dzyNVQ1uTHVaiOWDpsNPNfltk4ZNYxb41tJmO592
	rqmw3EkH5LdXv5j3IbMknn8+gIU3gMTMRzDrBevFvOGWCDkFyIGdZZnyCwnu8qqpXUb2BevKfHd
	sF0bQQUSW6YLaSQbHx1+lUA6/TT+YbIz1CpIichn5OgbqfiUz8ay2GSRfV3byu20I78uK0tmXRw
	OY2LHxa0tRSeIlVYbdBFqVAe5TGoSBijMq+g3pGMLDpEZkFe8Ebh2yjQWr2tPm5NcsoQy7ri3xi
	wkuhdgkHA2Dr5aYhFJIi6sjwhQyg4cCyDy5IjgFHESv6v024Mi18VcOaQ/blVtYVebSVrzlxIyH
	MxJq/wTHnZCflCoD0c9e9Ir2S+fSP4c/5337rtLfhfJXJRhlMTxbVyijOdN439t7VJJw73GwRrd
	dO1ATOpDu7jWe/GXMcqT1cx94K2GJ9/iXwYSITPKUImpW++oGIapmLG0ffeQH/BjNDhGnx7ZtqV
	dljE/ND2fcxtnZuiKiyjxBUctY3MAJARGIN8Oa9iG7hgan0Uz+5CedKIShZ1LTNUIt855jbqJQg
	iEDiCyuDpWYUIAkncMBlr77AKsTlJO3ow/tOaBE6b7UG5g5EyoU3HJKPgJai0pKsOLsnLpyJeQU
	2UahU/bnMSzT1mwgX40g=
X-Received: by 2002:a05:6402:24a0:b0:6b7:cb04:7370 with SMTP id 4fb4d7f45d1cf-6bcc0c4d1d2mr6491316a12.12.1796662393127;
        Mon, 07 Dec 2026 08:53:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:04 +0000
Subject: [PATCH v3 4/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-4-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085315_211818_07F4FAAB 
X-CRM114-Status: GOOD (  14.74  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
bits to decide whether to notify the thermal core, so this is marked
for stable as well.

Cc: stable@vger.kernel.org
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


