Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE756606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 06:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W6KA7jF2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUbTBF29
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=; b=W6KA7jF2O1h3+tfwqJhFh4kniF
	nmj2HqOErjZu8zPC2lz25lZYbEbNFmfRm6HhKEufuo8bRBWnwxNbKHmt9Zrp9iprsqcwnExGI+AdN
	0yCu17fUMrr1OtLDkbfL3w1vfGNsEUdGuFccrVUr7/SkdNHw0evQHOwd69q+N1ew5ccDzytMLt7Qk
	p8jGb0W+u1+vQ2I6dkosF2/CfWi4iQVK5UL+QOd06P8diZUH3Yxd1+iEbNl5q7zVLCKFd6iCVdUIl
	swy1kRmHaT/E36zdlHQn6a54jkgkxEMZwpIcC7FRZ710q6pcgsA5RSkQlb9/IP42D5X4j/jQ7W9bK
	yQZIsIzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYe8-00000001czX-3Hoq;
	Sun, 29 Nov 2026 06:44:24 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYe6-00000001czC-0pI5
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 06:44:23 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so6034459b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 22:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795934660; x=1796539460; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
        b=cUbTBF29B92YJ41H/TCBYRMjmnWYAbKNrPc3Jf8bjtuZRzho0t7Q7bBy9JpJ/SvYKR
         x/etenrnpDcyTdVYUqqvt/W7cL+2W9iM17V3dqFSvgBQE4v3/iFw6e9+FvXgIJD8NSFT
         fpCDHn6StwQytJ4UlnlMCWgLWnAv2UiLJY4shgaTGYlhICiedUeABSeE49bj9gdtEau6
         M8Y/ygSgadg2dU/RlN3b2nGWbBeuQcP9dYkCaRlLeMr3RK/XA02RH8eCho7oZjNgLpAJ
         mU9A+wjAczsN/RdJLBzdBYUeQ3yUUVqleMUmDc3++vZPWRXo9Ns0nC+CaVm02q2X0oV7
         UCFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795934660; x=1796539460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
        b=ejeBHYGdHt8aObslywr0QRsygBkIAndQGBgHH/wVEr3m9YSrPJHerkAd5mVPwAwL0k
         HwRUuny11uvE4nrxdW0guvAL+sr76QxTTo/7JyebEqr7F9ZORsyvlEYcziYZHSo+CFeo
         UT/HMLntLOdhpR/3c3fCDUb9jI84MuPbVm2QwnewuppJWZedP8qNNT5aEE5HzHOXH97X
         laUppj9mzHrh3e+4Dat9d18ABpHLOhg2oI8mDSwfJVVQZQYmtIYMmFrhQ2q78I0L0K60
         7dRsxcl3lgTRQ79uyyjzAezkUlVE+YXcrgQlfGtTRaRkfekpT/kF170zz8Tjq8V+Cmtx
         ScMg==
X-Forwarded-Encrypted: i=1; AL+hErHqk7pJ00MqstUgzzl+eHgO2SFucMsLoJn2XLnBPt+UPf93t4LfEKUETFlQfEhPYY3yVsu+mU66gZtF9UwUXB14@lists.infradead.org
X-Gm-Message-State: APuU4Z+qD8b2tMTuUPbAug/ZYT85zMLjWXkBEmILgnU4GjBnBjmZbaUv
	29AW4F4ysZe4iWfRLXhSUsyUDl4WfPTsnMPlBM+uNvNTlDdph4YkJOHc
X-Gm-Gg: AZFdTZdbqI7zn7nMAB2NWoZjGMX5S0taCDuu5sgwhAHPVyffkJ9aspux1yNzBw0U74x
	pCWeXN3OeB8VfYdFP54vZ4p0ik8K+oeSKyUo2RSVdTXf45oL417hszLY/Yml3Vpl3N70ZEWKPVH
	ufRVvLYw+CXrs4vZOnhsolGi+ySy1wUYSiweQSnL0QIKM5HN2eVsEZc6DMWFGUREta88XOizIzv
	1SNdXgMEllzd723waH0JKzrz1+K3KuO5K75el5/X5cOXV4tEvfxQBGF/A+XHRMqJEr604loWWqe
	EgEfW8UJXy3B4x7l8hSWVIHH0jUDSLwLObLKnu7K0NYRUTRYYrE48AvLVUuelcz+Uq3hsVBERDF
	V3EGQV/9lkHekQINYCuRnDEgpnoFI4wKqVgNz3lroQZ65ZFJWnKhjNz75joi00AgSdo+Lxli0yN
	8ttFCpU4YxKSVT6UvSYK73U5KACj4rSIW56/NF1ir2FsjI25Y7Ux84m3qbFR4F9XsVbDdkTRX6G
	J1TImXHMFRF8EWCV9F+SzU5kSFPeAIzfPRmJiCnT+kqqxPT7kRbTOefUwHojQFsr7Wl835bMt0S
	lkb+XpeeuSUYP3lD0vYGjbQXMBivTBlJyjoqZYJAWHvGja5X8/4U6b5724Ks/hG7L878
X-Received: by 2002:a05:6a20:51a7:b0:40a:5639:4a6b with SMTP id adf61e73a8af0-40a56394b39mr8377012637.30.1795934660471;
        Sat, 28 Nov 2026 22:44:20 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm6872747a12.20.2026.11.28.22.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:44:20 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/imx: drop the runtime PM reference on early error returns
Date: Sun, 29 Nov 2026 13:44:12 +0700
Message-Id: <20261129064412.2874472-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_224422_245186_85185BB7 
X-CRM114-Status: GOOD (  11.29  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imx_get_temp() returns -EAGAIN and imx_set_trip_temp() returns -EINVAL
after taking a runtime PM reference, without dropping it. The usage count
stays raised, so the device can no longer runtime suspend.

Drop the reference before returning on those paths.

Fixes: 4cf2ddf16e17 ("thermal/drivers/imx: Implement runtime PM support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/imx_thermal.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/imx_thermal.c b/drivers/thermal/imx_thermal.c
index 1a57aa9dc900..3529b4a4cce1 100644
--- a/drivers/thermal/imx_thermal.c
+++ b/drivers/thermal/imx_thermal.c
@@ -266,8 +266,10 @@ static int imx_get_temp(struct thermal_zone_device *tz, int *temp)
 
 	regmap_read(map, soc_data->temp_data, &val);
 
-	if ((val & soc_data->temp_valid_mask) == 0)
+	if ((val & soc_data->temp_valid_mask) == 0) {
+		pm_runtime_put(data->dev);
 		return -EAGAIN;
+	}
 
 	n_meas = (val & soc_data->temp_value_mask)
 		>> soc_data->temp_value_shift;
@@ -342,8 +344,10 @@ static int imx_set_trip_temp(struct thermal_zone_device *tz,
 		return ret;
 
 	/* do not allow passive to be set higher than critical */
-	if (temp < 0 || temp > trips[IMX_TRIP_CRITICAL].temperature)
+	if (temp < 0 || temp > trips[IMX_TRIP_CRITICAL].temperature) {
+		pm_runtime_put(data->dev);
 		return -EINVAL;
+	}
 
 	imx_set_alarm_temp(data, temp);
 	trips[IMX_TRIP_PASSIVE].temperature = temp;
-- 
2.25.1


