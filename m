Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A21606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hg9gZwYf;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CivJXHFs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=; b=hg9gZwYfOD+TLz
	ArTQf41Y0LgRdYkPVUvz9Fvv0lnzbocJFyorglOd/F3mZFUGi6a7KKO9fgspJoGflQYkAle3HEGMe
	96oE62jSatOHkcrRKf8wKLvfM6TU887o6pkXbwA5ycH+yjjWcZCjxVSvfu7KxVFAIgsElCjRGgg3+
	iXFbJer3+KHJnCdQgE2qizwixZb2yPLtTPuKOEGtz60Hgz3uG7q/jp6qxnJ7kwTjZ92C8HWCMVsCJ
	5Y0KFAA6lVQiOu0qe6WTW0FUU12yT13EWVBnh6WvaZka606wiIkCyUrWwaiUt0ib8JpdV41oJ14qU
	gYnX+Th6+yVVHJlKCOtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9g-0000000HCCF-0zWP;
	Sat, 26 Dec 2026 08:29:32 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9K-0000000HC3j-2h3H
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:29:11 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so1597319a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273749; x=1798878549; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
        b=CivJXHFskaeLlAfgrC9hTEZzwOea+U1OkJFq9RsOQOhk9QJsrETnYI+hGb+iYbz+e6
         bBzt36qzJQiUUonD8D3TAwFdyQ/BCDHWTNHR7ycWkLnKPeXqcsDCBtChJedvMPW29E3L
         o0p5CASokSdVhVBo6Zl7PkmeDBxEbUgCeSS69IBBqFgG+RDBUdhAXe7gZ6wp6/Oa3Ubm
         HG+QgfGJf+hL1YfjYJ3Pguu8m0idPBq5Qngzt4+y6Xbnae3LFiaPcRAZlI1sPLbEDcYK
         2TSjojlkq6SuD4Xo3L44wakYPw4GRZcnZYPSo4lcUbeZGod4dsdiXB5FIbgl0VQnnSxw
         ufQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273749; x=1798878549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
        b=x6MoiUHIA/CZpA4FTodvGetVSlNnq73pfpLQOIjtbQERuti5pll5hSzQtqSNZG+Xaz
         7EwQrSL1OgzoflDxtRoIcUgqvtld4vJ8m0y46n47KWPSz6hViC6zz/jt1vEBhErvrB7t
         5bSFLo201VGO/RHmJsrkRFK/W0yTkOAY8oGMdQetQQ3FDwVEL/lBZ2efByMEcGB2Tjcs
         oDM+yui6GzSJgTTOGEgoFurw6x0CqkuJtguLOHNwbz3bw1LC+d8b7trbQvv7jcxhbtpO
         tk390VXWNuPvfwZIKtQ0aiuvVl91k6oX9yDC6MH3jUKNIua7mqvwsDggQWuAFHGuUEZI
         B2CQ==
X-Forwarded-Encrypted: i=1; AL+hErHACkmVUOy647s4Fb7VbqPJyYFFAFYDevPUsEOj0UvOIehDQdk9jotdrbUZ+GRYSYAR8xI3RBawPc5kjfO+rafe@lists.infradead.org
X-Gm-Message-State: AB4q+uGXZ1ze6GlgXiP+GZMQ9Kilr9QtcruEd/trpIkwyGFq3BoUBVg4
	XJudeB3Ir8OFmd+KhRIyer6fB5g5wNXXF27hle5S5ZMia9KlAbLr459KuD9wPwnZowX+vVRIBDf
	7Jp7tcWI=
X-Gm-Gg: AZFdTZexP8EfUWnL6J5Rw/EMOJXTQnlh0PsWFlDqvM6rypSKjm9Oy2x0vPgFS3aYblH
	KgRqfTtIT5w9/Wk+n+3B2t/7XvOGiUbWBJH/j/JUswcPL9eBIhlHvM0luLfRnt3lmZ164t1iJXM
	ZxloBRej64kb8gIV+Yb5FnoaLJxM4nnKhbpcAuM1vvWas01zjrWHmu5bxPoozw0yqPTwfCwvCpd
	snyJWWOOkaaAoCNSVG4cvqy0XjSCWydjpGxZGRnE3srumOhvmiAGXmL9/Kj0VzXBbmpnKe/BAVF
	aZTlsYyGygNSbuL5tBIyDsgBmRqzWCTbR/lvxRc3MgoNw67HT+Fv1SVMLarW1BpOBE1VyeIKFZu
	hmB/BZcGcoV01nIg21jD0Dq7TuOSbp7b+J/6TSCHN73bMaq9+0mNv055LYP8Hq3BS+MCEWA2H1Z
	OEP1NlF4toXw0vIvDv9kCztd9mnjTMTtgRo/B7tBOBramLB8eclz8yd2Qf1DUa1wS7n1t3BzHdd
	BAjk5QO8Lt3cQje67XOXkyqoOUCxKJn5DM9UA0593QT2+l31xohfw5x0Bc8362/A3mIb3Sn9P3r
	BUI9TTVDia1bxuH5IPyN6/QYQLuRGg3CQtbuGmUA5tZla3EJBA86d6Hp907DHN4ujtO2PBPWxkp
	WzSiWGe9l22w8tQbqQVaNLY9CiPzih82f7GbmpuI=
X-Received: by 2002:a05:6402:4445:b0:6c5:fa3:fa39 with SMTP id 4fb4d7f45d1cf-6d2fff9067cmr7349486a12.35.1798273748848;
        Sat, 26 Dec 2026 00:29:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:58 +0000
Subject: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002910_732561_6E4527E4 
X-CRM114-Status: GOOD (  12.69  )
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

dev_err() gives us more consistent error messages, which include the
device. Switch to using dev_err().

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 3005364fc8f5..7c0237aae31c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -32,6 +32,7 @@ struct exynos_pm_domain_config {
  */
 struct exynos_pm_domain {
 	struct regmap *regmap;
+	struct device *dev;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
 	u32 local_pwr_cfg;
@@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pwr = power_on ? pd->local_pwr_cfg : 0;
 	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
-		pr_err("Regmap write for power domain %s %sable failed: %d\n",
-		       domain->name, power_on ? "en" : "dis", err);
+		dev_err(pd->dev,
+			"Regmap write for power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
 		return err;
 	}
 
@@ -82,8 +84,8 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	}
 
 	if (err)
-		pr_err("Power domain %s %sable failed: %d\n", domain->name,
-		       power_on ? "en" : "dis", err);
+		dev_err(pd->dev, "Power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
 
 	return err;
 }
@@ -168,6 +170,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd)
 		return -ENOMEM;
 
+	pd->dev = dev;
+
 	pd->pd.name = exynos_get_domain_name(dev, np);
 	if (!pd->pd.name)
 		return -ENOMEM;

-- 
2.98.0.rc2.307.g244b56dba8-goog


