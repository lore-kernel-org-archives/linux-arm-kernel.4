Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046CC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=buvcy8hm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwy6M9yU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MM+VvQXM/m1GgQ1RrZIAaHljhisYMsgxvXDeMYHgcwI=; b=buvcy8hm2rL8/C
	PgoOvOQfvZzjyUt2qNLnMjn8Q9Orv3LWb0Uf+fwCjH4/JfRaohqtLvxgwCBdHU7iGlIdAWjawwQoL
	XbOmK0jaqCHTVxDEsvGCJiiXNac2RFsnHL6di61IYYfJROaWYjXBFlnGbMRHpzOP85rn4dHNWbtGa
	EOImAFyexmWTT8qcY8h99Ho5qxLDUkJieaBAtqePr10DjJgjrIVG/KT9gEpqK36VVJGZqPAPDBHJq
	UFGju9AbMTFE/mybzAwwjYfqNLR2T7T4EZlsCAYTblMO9GeSC0jwP1X08mYTADTC1BterbrN4jOHi
	snzqMSt/9q+1GeIFL7hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gt-000000025Un-3IwB;
	Mon, 28 Dec 2026 11:14:59 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8gk-000000025PY-43H8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:14:52 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f7726a6457so24084695ad.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 03:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798456490; x=1799061290; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MM+VvQXM/m1GgQ1RrZIAaHljhisYMsgxvXDeMYHgcwI=;
        b=cwy6M9yUJ+EFsAcU6doWd0Gcx1Erti/mhlVZqpIB+6gHQeNiEiUJ5wfC5sNue25dmU
         5A6aMnpW9HYwUJU4DpVa9HN5FnybECFfz0lnmiaplXYdqCcZULqxY6hdqyTpuQfvZ2DW
         JbSRSstZ4armn4hFZul4V6xe22BGxmxSL67bnKpa9mp4r4lBVdOT/yUZWbTQ2y3DmEgJ
         ITP6dmnh75Rj1LtrjsL06YJnA40hM6J4UN9NWf74+Z20HNvgae4xRJnLw+yRwCWxcuN5
         1Ku6Yp9lvY9P0XB+cA3nNT1FV61+TMt7OSRDYGWOeN7sC9NGO8wnvmsEfXDIGrVb/hbr
         //5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798456490; x=1799061290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MM+VvQXM/m1GgQ1RrZIAaHljhisYMsgxvXDeMYHgcwI=;
        b=L1xLuQZ3e0nS0bnZU4dYnoqktNxZYMzQx+Go+P2mgs4Yjm871R2wMkidyZOEYLDIOY
         b6bkJcFePF1UCGtbJlBdnClQ2hpzs9D8dJHbAeL2jpjAGyEfFHyYDTe2U/qgArcTTKrU
         7Yj+mZC5eeOY3VjrCpzbDqVAkS9kCd1J3fC1gJS1F/zS77IUZAnMkY/iUcLBNW6jlpgX
         kA3B0e/vAnwgosDYDkZ7USz3Dho1oL11gqXQWuJNF79GeCRA3vaH5cbVkLsiG5rCUW3F
         K48mHce8gPvt8i7WBCie7jh5QuzEo+ih64z4s2enKYSKRhj5DEA/JQe/0MPW7pwfii8a
         Bppw==
X-Forwarded-Encrypted: i=1; AL+hErFbTbbRiqUiIPkdw57GLAAqPLlzfZXl/eZqrzSVOc/OEJbE31WCky9KIMrL8oq6EVOzw9mGwNHe7vckdd9BI1tY@lists.infradead.org
X-Gm-Message-State: AB4q+uGI/MJa4QynurXzzP5K0A9O4jjWvE5IVQjTWBxMFAeqSQnXC7/f
	+aPwUR7f679kMSr+kkJoKfIuNn4YYFEh/DIUgVr/7aeggrIqnPINgHhi
X-Gm-Gg: AZFdTZcZXGmP1H0Uz3u0BGsC0eEW7K0P7CFF3G683yhuKIztV/dg03XQWgIZM2a2Ok+
	bcW2qA1odH9iqDHIPK9ibOPlz6192Qys1PWs0JY51i/MKQL2V5q3hmNmB3LkzJI2v90gy5Wywxl
	pLNM1adzgWVt4e/Y9corAIOlkRGsLsSa02mK1G88b2ijNmlxF0IO4ABkruAXXaNvnYKJKtamdr+
	t3GWhWV155n4iOg94KHXsMCzLbcIw10g6l4xRDoL0eS1J92VfGWYEUmlx/9mTKcz8ueLEOYm3xm
	PG0sAquRjU6sJmu4XRrDr81F4DQwdjQ7Xya/DU5TD3YVvwugkZbl/xpaE047PmpAZoc+/enAzIL
	65ZgPz7SQbCBDzFfQPjGakbNa+/xTORHZ0wWUOQrEKucyWrGE/mptJkmFKcPz6lcyI2Rntd3TDh
	DA2Zgb21I2761isX5/KanmiY1EvzcFz2XUXSfyekxNeAr5reomGMXdOA4rR/Yth4qCmtaixcLcc
	0KQtUZ7rzu15G+ZbKTbJazM/PM/mP1b4zY4fmr/hpr29eek6WWBwiFPjP/4ZjOXx+tOptmcpEpn
	LSGRKi9zLIpExz1zq4XMIPGqnnUxwBKlhSVbU5aXZIwvW7f4ZKvcLp+U96R09d/zULcwJ8QmJUd
	DDzrM9fn6XkBJs4D4mU1jztsM/DjtSkiWXnLGhMaf8UQOXphIt/d/+uSFxwiqGkXwN88ofKQZa2
	BmDzcBv/6FBkM=
X-Received: by 2002:a17:90b:33cc:b0:3b9:48d8:46d5 with SMTP id 98e67ed59e1d1-3bbbb7d3e31mr15977572a91.42.1798456489883;
        Mon, 28 Dec 2026 03:14:49 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm4472905a12.13.2026.12.28.03.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:14:49 -0800 (PST)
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
Subject: [PATCH v3 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync failure
Date: Mon, 28 Dec 2026 18:14:24 +0700
Message-ID: <20261228111426.153806-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228111426.153806-1-phucduc.bui@gmail.com>
References: <20261228111426.153806-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_031451_010994_22BF341C 
X-CRM114-Status: GOOD (  11.89  )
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

From: bui duc phuc <phucduc.bui@gmail.com>

If regcache_sync() fails during runtime resume, the driver disables mclk
and returns an error. However, regmap cache-only mode is not re-enabled.

Re-enable cache-only mode in the error path so subsequent register
accesses use the cache instead of accessing hardware while mclk are
disabled.

Fixes: f0447f6cbb20 ("ASoC: rockchip: i2s: restore register during runtime_suspend/resume cycle")
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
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


