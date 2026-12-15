Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B39606A321
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F+Apebj4;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UnDqB/JG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=; b=F+Apebj4Ve9MCw
	XdnNitQIHSRJD0g4M4e6zo7xnq4t87uEEJ/TISd5iUpV9P5Z+ASc7jnvqkwmlog8AA6LaIMIz3c9v
	BxpdlJoJqn+wZUWVcJs7bzXJG+wp2oDvyUHhzZRjhKygGjQVEcufWYGPRUPAfgo7+VvToVxAgM5IG
	vq/fbnIlf2PVJ7eWfvG53lYArxJ6ISCO8pdbhgawIsav4lLD/e9CmYXCa7yscRia0r3F8Uut16j7n
	Bz1GVwQuliOu+jb/WE/t5bPbq3K3YumqKoaAbx8CQbARUWir1JilNFXqnNN+Q4L9oTdPXHPLiNukN
	VCt68imMUEe0qrQUY1kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS6H-0000000AZcS-0wAn;
	Tue, 15 Dec 2026 12:57:49 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS65-0000000AZVn-0jAx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:57:38 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso734589a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339455; x=1797944255; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=UnDqB/JGE7E7NaxIhkpY+PhykadMGuz7OQCa5+2sVAoH8fA3VCeh6l6d74tzbdF1ov
         4HXUGpATwncDojKJwKH9QDa+EPIpWLWKbbl82EImS4am9S/9hwNZKNtbSOgZyLb088xT
         xojmh3b0sN9WWcuz2xoQoRwD+XV7mx0fTcBe8b8+Z9sz7NjV/DjEQRmWRzSQ+tSeme+Q
         xOpevAW4Khrqo7ivJfRKQE/H2r2MKXPs+My8vcjduNbkgTB4Az6Ft5skOpaZNAbWwSr9
         x+gO+QM1K0DxxvZrBVv9OutzKcfl4thLGohcmH/Y2GJ+UfmsknwouRTCa2CCUwjc6m/2
         5zoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339455; x=1797944255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=YtjkVWnD0w4ubAefsJd3Bhv5+1cGm86Uo0Xs+6vPaQpik234tfV+bj/zl506NFKtaR
         cAKnb1rPDA9vHxpJK/bAkWCAF6d9gf+EBQAavF6hbJcV/UxcBBokzU7EoMGrD+2uxGRt
         o8VmciidvAV0bUcDoWACBfRckhzCAt1wd9+l6gcsXvJKWaH8gLGKNpeoqu2ByM6IwXHC
         Ljz9EIzPJzljI3GenhX5uHiz2xDiRSRtgFyeQo5Q5nr0SjChl96kBbfT9guXL58PcEup
         fXpybR3oRLgpCAYrG31DrAV3QiOJoxGKAwrh5ewAeJzIMie4iJAdE/guvoN8nIks4I7Y
         bOyg==
X-Forwarded-Encrypted: i=1; AL+hErFhokRjAV5xEukDRhGt7LS463zB1CXq2q67mQhuMUqhG7MWeiY22rZQqUlWE0c48TRTO8cTKG7Kj8P2HuYLZqpO@lists.infradead.org
X-Gm-Message-State: AB4q+uE4wrF35ZtQjRRVK/3TfgC4kLLMy4c5WxCkAGb82r8NufOCc+H6
	LE2eBXrMnW1k1o6O8WzQ7FU7LrIFpcARC+SQVTLuUqwU7g+RxYvWDNnhQE/lu5MQ0cw=
X-Gm-Gg: AZFdTZe9k2LMQvLW07HlWEVY8raEifyPoS+4f02gE79pBXS8JZe2eKXoHPZFgGiTfCC
	w30Y1KlNDgTJZgXUcRx4hdF3UOeXDrPHaz4BUo+9QdKQhUyOy3yj56Jpi1bCquJ/yxjdxJgwNXp
	SnoA7RyD4KlTR+iRPzdQltGAf7K3ZsvjAzfckPEkWcWnSpaDteMnzuHVw55bhJYWHZf5Ok6+4Ih
	Pn8zIhsUkIemch+nYKHoXQBWL63LQkYjoD90AfGzU6a4Stw//CDM1RO/QoT6A1t1Xp3KcZzQYNS
	NrXwxlAvNYLfUagYFBB1032oGaW2PPoFynMfuHKvrt/dI7+Je2EMyVW8ZWrwi8uvIm+8hz7vE5P
	qTIlBwwKRTgsOxe0Oqs36xNyL8MRa8Ky315txnFrWApD4x4IA9kgX+gVD2nHWA+f3GBKUfK+ary
	ugNkOKMU8E/yjSoO7cFxi14cJ3H9uCVYDnrHd8nqYEUMdYRoSSUOQ6E4N1SJ0BYTzBz2oOPHNzC
	GdpujgW1B6MPIGItd06B1mTDAOWUlz0pbJ4y3v7Q1tltzfGv66T9nmpZvs6cHPU0lBWdc4vWmPT
	dLNPM7y9VJRvsyKpsDu1CsKprTiNUiAyZd3w0kiqxNFUFRdFI5MUYrUVwJrWSHEkbda//qBbyEm
	6Co0iBHP/01cUjc6VUP6LZGxESiFtxWNQQP6nsEFEzR1KFofBsKstXOMBRosj
X-Received: by 2002:a05:6402:ce52:10b0:6bb:1354:220f with SMTP id 4fb4d7f45d1cf-6c7fae8209cmr965433a12.36.1797339454471;
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:30 +0000
Subject: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_045737_256637_19B9EF18 
X-CRM114-Status: GOOD (  14.08  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 4490602fa182..00e43746945d 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -419,12 +419,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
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
 
@@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
@@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
2.56.1.987.g2ec0ab4260-goog


