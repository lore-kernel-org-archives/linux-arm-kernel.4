Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8382606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 05:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a6gk+0fU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTJ/7Riq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=; b=a6gk+0fU9y5jmS
	LMcrhfBaijzx4xKN9cbU6ZA1kLt7u5cAS3yGhxwpZ4mF3EjyAKtjh0XiXdEFw+CTRKNFwQY/4V/sa
	QrAG/GPsFYeMlmESLVXklcwQaQHnzL3lr5iNk67d4iVt9pgDcIIpP9Caksx4C63uqFChZMGpTJkKN
	SDN42lNQTRjNqLSzFh41s3pHeZDeNBwHMViWwIOpv6XVeGH9QLktbQGGbBG0h5UI6jWieB19+80HP
	XuCUBNIv+eCn6cRe17dxvfAKzYr/4+R/sO57bazhqpmpiIMRFE5V0fYFdbpqdCBR0iY/77FdwNmno
	Op9QUTPIR21S3yRpQlyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4d-0000000CTOe-3idb;
	Wed, 23 Dec 2026 05:39:39 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4W-0000000CTLe-4830
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 05:39:34 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f79ad9e321so1055225ad.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 21:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004372; x=1798609172; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=VTJ/7Riqm0XpCwu3lErlsS0iSCzXXcz5QtbPKljotvSiRsUfquRs32NiIBqd2cAy5b
         nXZ3DpU75fEdL6fwIpDKJBi66h/dIG/tYCc0xBRxH0HD6DlBT2BcvCHJgTdesFM0OZsj
         cA/7oe5LJxIWDEpcu0cQYLsy3hfuBvqfXqpJ4r0l1HDEdq+23MrffgptbPAzkUxm+I+S
         veX72iTFUwIu84yz064F103rpJAJPmrhihLMpL6E7ZY3ibHiF7AO7ZJvJsecShwXqjpT
         DCqGQIIoI3brbOhxSiPXgiFRssUnONJ5C8Pmza4U6NhG93JTXoDGfcIP+nyn1YnR6Fnm
         Wicg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004372; x=1798609172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=BsfIDYtjhfXZnR3FQ7SyCmXsxjXc/kHOtaK5qxkc2cj3HWwkah+lEyYWbcDCMVsmfH
         xDk4EqiZtbmJMMuVQjlKpVM9TL+GBH2cUi1yagiuI8BbE6GFfTRh7bNl0FDoH16/c1et
         PbQpgZ5FiV0leSgy+th1FqUfpqO9d/qHA8CDXj3Tg39gmKvcMViXVM+/dKPAAiDtani2
         XRaRnxEbyFaDwsNTKlipj/5ilqs7pnnEZKY3grEOboYsRFCE3Hy+5g/++lzPKcoJT74E
         QS656cTCZsrNyEchxewqO8LVjVn5473C3krSDA/r4L4AaYtP+z4gQBckvnzamEM8oa9e
         dkvg==
X-Forwarded-Encrypted: i=1; AL+hErGcB6Qg1pvv7qqesd2NfPQ3j9uSKJWLPeZrT1ovLeZEix60wRg/Wz6HGbH9XRRdoqAvrKgY+tVA/d+vJSebz9r0@lists.infradead.org
X-Gm-Message-State: AB4q+uGyUniTVObeCoLO5rC7j+BbTzZGOvqfDgh/VzDMyUBbKiI8xyyJ
	o4nZck+AQGO1YhqfCpq3SzCtbO1Mdg8tslY55AAtifVxaoDSSeMn1Wt0
X-Gm-Gg: AZFdTZd/76CeUtTnJMmW7WDYBIUyGUbuC5OeVGLITDen3yu/BEwoTGB0sWm5gASPcYV
	PEdGn5+Eu0rZNCGYmorW++zqYdDwr2bD/6aaZNHr1q9RV+0IOyhjbcfoHTjgSPOFcBlEEL9lhhC
	ZAFgbCMPbduRocDmQo3xqe/GjoqzYFBnLEmbpOfResGAWd73iY3WRO1UJERzhDeTSgKvvQtqjUf
	6Ej7gSYrkRaKjW2ydzXGdVGWmzfEwmFdw6of/1buhRtGkrdlCN+2NiSrkXhivwejGL1N10U2DXb
	soplL21IOuBXEhoEAphb2Yzmg2vnzsipfd+Lj/KA7N9yNpkQ2puZU/GHyNdgVlvP6fLVT3EKkbn
	5oO3xqbqI3Ojtj1enrsW4lnFfBDHepT6p3tD0EvESAaUDGYhdJvBgvGx2mKDAiyt0qh+Dnpp9Yh
	3JzJXQFTFoHpwozV/YHAI84Y68ykot9yjrPDsJ9vpTIqnrSotP3Da6YbTRApMjTqe8mV2YPPfOa
	wwVXeqpQSn1OBKs2DRACP9djWiqFz1px83WqPncN/fPE6ArFs4Job2tLQyUE90f2krpiT14fMoI
	daKCcg1MDf97dUgWugQA1MhJtNd/hRZT2gj0g4oIitIR5sVrAYHye1R9ZNqExqu8RTZzPUOMLEX
	jtSrs5cJgHcvrMeYLcZjd+YcRmULFKeV2q6qeoiaWUBFqVSNcIZe3ZpT4uGjgYFE+lw==
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr4156674a91.18.1798004371844;
        Tue, 22 Dec 2026 21:39:31 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:31 -0800 (PST)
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
Subject: [PATCH 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync failure
Date: Wed, 23 Dec 2026 12:39:03 +0700
Message-ID: <20261223053905.184995-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223053905.184995-1-phucduc.bui@gmail.com>
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213933_034483_1E486A97 
X-CRM114-Status: GOOD (  12.35  )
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

If regcache_sync() fails during runtime resume, the driver disables mclk
and returns an error. However, regmap cache-only mode is not re-enabled.

Re-enable cache-only mode in the error path so subsequent register
accesses use the cache instead of accessing hardware while mclk are
disabled.

Fixes: f0447f6cbb20 ("ASoC: rockchip: i2s: restore register during runtime_suspend/resume cycle")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index 32f10b1d0d22..d518362905ef 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -111,8 +111,10 @@ static int i2s_runtime_resume(struct device *dev)
 	regcache_mark_dirty(i2s->regmap);
 
 	ret = regcache_sync(i2s->regmap);
-	if (ret)
+	if (ret) {
+		regcache_cache_only(i2s->regmap, true);
 		clk_disable_unprepare(i2s->mclk);
+	}
 
 	return ret;
 }
-- 
2.43.0


