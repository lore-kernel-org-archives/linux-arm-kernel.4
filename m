Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6070606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FPxsjZO6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7b0PWhy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=; b=FPxsjZO64y12Wv
	ek/Ti0xNWOCIGxG48Ed9HjRpBS92JSIOOu85ML14S7Z85NNQjY6U2RDtCVPvbKh88aAVhEvjc7SuH
	uONAyGfZcGmbzSnQKWLuAxaj3tUiWAqmpuQgdlMDKQqSKE0mQQ2qEly+uxMWymnwIHsNKFFGtaMzE
	4yEhUwIGhigXuEVh1M48rWLn/ATZ8lFY6GqonylI5yrZm5m2BNoMAAj3ywl2dS4/QQF8HMZVCn+CD
	vtPqUxLi07OL5mVr0EFZclc16N94xp+iMFQSNqEjHhIy1Z/iq94OBHu3afcqZ3D4dpmQuVBgoI2Rh
	FQ8LZLjGMsY2mDpGqZqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLom-0000000DNAt-0PYM;
	Wed, 23 Dec 2026 12:51:44 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLoj-0000000DN8s-0ZEu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:51:42 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-15ea896ddc8so2268527c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030300; x=1798635100; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=z7b0PWhyiHGiTNKJbcEkRUkIBWTK+lfzl2Vj2rekMjKiauXoVizoxxi4ODAGs4Ariv
         F7LCBspY+leL95hlOQO106ITHAiu0fitlu5FraxtNnqaHHb2ANCc+gTiV1SsXFLmHhFS
         FydBMpzWUvL185iSIDZ7ni4R5CKC8NY/6urxavuEUk0zutpPK+OzJ/eN8+RR/og59dIY
         K23jd7LC4aPIe+FRAZ4zurWl1SN7E+7x6D7Fd6aQ8J5kYfYk/1TnKs3mJWsWgHEx2Fpc
         5Co5y0xT1Cua8JxYOi902PXc1yU89eDNT+rHGfm5wBxAaJyxYX7HNPwv7/PFjrBUCvgZ
         0+Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030300; x=1798635100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=heR3ebSdy0pKJ6C7izuobLctDu+cfomaU1AAta7jYewRfLma/8mr9b2h4IP+NGhVVq
         EY5rjC0gt3r6vHn2yFzAtV7NsPHukdAy5wvZd01mQiTJFizhlZJuFADgNxd/GwpvnBqt
         hqvJiwIdmW1ZCOa2gd6ZrHwzl9JFX/9jCfQarnG7Hn4FYJVs8UqPbdM1tsnnC5d9kOJC
         +8kzOplS/TExWBmCKBdiXuWZ32FJjgSV/rcoIMQzlMXXFewcnKA6BxE/XLqp0ysmzvNr
         MWG6/TqGdkCDxNP9F8qt85rG1mFhMWK7Pud0TxRdwnAa+Syk4wYrs8nrZoktpd308+Vu
         5Mzg==
X-Forwarded-Encrypted: i=1; AL+hErG64qhShTCuxwvb8b3yuUVfPRbiw9unfroZRYOrTei+1/MtRBIWYPGYaxWK5vWZIg+rOyzNdx5Cw6XaoYmWOm/b@lists.infradead.org
X-Gm-Message-State: AB4q+uEqQgV/KFrvo6vljqVPagAtDhnxMXLORWIxsNEc/LiVWcCENrhK
	+3CbI2LW2FEVyFYGjaAgfgNdue4P9XFZPgV9RFVkrMDfxBstbIf60r8N
X-Gm-Gg: AZFdTZfxUl56qrUoBnJB9xTL/84ObGdp9YL5rVy9CQe5D9iXiQuTTUki3JUzC3FDSss
	j5DNnGIuldW8/svidTZuB7ymYOE8RDuhRcjs/dmfHTbU73ZdjzEqR8AuLN2B3o+aU8HNHcBdwQK
	XnOCcFwuJvuAO1hOIC2uKhj0qTQWPj8jJ8cvT6aBAkc7LdAp+oba+iIQXxQdwnX4IBYj9qgV/IU
	LrN3y6vzeu6ggpo+aovsygsx5HCHI4VGYeWBL790ecfdl43L/oW5y2JmovpRH6OwKfAX9A4LxY+
	fb1h43a7VCoGN7jhoUDYME7hA6anxSuv3gUup7oZjhtM8lCALuHi8bStVNcbx5RnlrH3V9IaRrN
	aUtKNeVhL3A6/RPh8miwRi8QpLkZnqLzGtA4PCEqo8T9UiX737hjtH93vrkMxVEPJR1D66x5gI/
	rKB2LKoH9ClKk2l0CzmP4EdXHFcCb2w65N6zAJyPkU9Ju07WSNFaxDXz0hVQ+XJm/NJm6l2HQz/
	V0IHKvyxdyrUCAHcKS75+BQLfcJJEE2zQDFPHSDrbZEygEdcPy4irQxyi6JQLV6sDuRvce+ls8B
	sjCykI/k7QsTndOF5KR7T/x+K5RYTymlKBniY3xuT51Fan9GqO1LiVsvNpDNR0c5f2BajgjuSjU
	Qo4Qr9omc2Ngdy67lluVqQyHcplgf7brZOZMBA3L43NCqm31a/jBf+OAtTwNDZI5Z4/s0QHPEWX
	Zn7kVkZ+aQP4kZ2lsjiti5EYX/sQ==
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr6957206eec.6.1798030300252;
        Wed, 23 Dec 2026 04:51:40 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:39 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe failure
Date: Wed, 23 Dec 2026 19:51:04 +0700
Message-Id: <20261223125105.4862-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125105.4862-1-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_045141_177754_3EC5C7CD 
X-CRM114-Status: GOOD (  12.33  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

With CONFIG_PM=n, probe() call i2s_runtime_resume() by hand. If that fails,
mclk is left disabled, but the devm action registered earlier still runs.
So the action calls i2s_runtime_suspend() and disables mclk although it is
not enabled.

Remove the action before returning the error.

Fixes: 2d90ecdfa326 ("ASoC: rockchip: i2s: Use managed hclk and runtime PM cleanup")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index d518362905ef..0791045bb790 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -836,8 +836,12 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret = i2s_runtime_resume(&pdev->dev);
-		if (ret)
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   rockchip_i2s_suspend,
+					   &pdev->dev);
 			return ret;
+		}
 	}
 
 	ret = rockchip_i2s_init_dai(i2s, res, &dai);
-- 
2.43.0


