Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38971606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BBzLko1A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=UAr3yH35;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwpbIF/C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=; b=BBzLko1ABYWQSP
	/oiWkr6atpdPMQmC8SdGrAdvHpHGSygqb2mvkBdA6N4jpeMjnOG0uEPdO5VJlM/aRS8h/HXsnbfIT
	gmaqvQvkd4ijwzkvkHrsHbYiMRcYXQs/Ag1E7URRWLPyFTK1NEsz1WR/Gj0yEZMW1NwCrwoQL5KtH
	/BodOSVXYu+eS5XkiLvejlh6zBlClZx2b2vqD4p82t7wmkQG9FF9MsgBnv0QvsscrUBUemVbz50a4
	Q2MjAZohQRg9ssY/jcXhfgASTaAijX1qhUfhyzvXE5vwTci1R8TygFsTx235GB/VlQAsqi5qxiJCQ
	3g25sqQ0Lzy0Gg/6nsAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLov-0000000DNFi-3SbP;
	Wed, 23 Dec 2026 12:51:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLon-0000000DNBP-2vh6
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:51:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=; b=UAr3yH35i/E9rgFJF0cPJJp4Lm
	g363kkyOwMvpqLOB0Yj1FiobwbY4rEZ2KP6biTL6Q++jzvLAmIA1dzZYuoTB0p0pXZF2xBfsdqzzv
	MNpChhcjAvDC5pO1n423mUoUMBINWQzPGAXtcJilYxn7J6hBUN+EGyUNC2nW79EXp5EweyIJzFMdO
	QsKsuWYenEGfjOES3NHf/UZcigAZZegQt5Y30Mly9t23l4MPpsgTo8WgCUVspqhsh7kfuMEiFyaE4
	yRR3aLhhmXVnLKD4OEwKx0NXDJM38aChelc5T7nidQBy5K5QY8mmDCZnxtQctnC+eEqODgInK+T9N
	Wau6f7WQ==;
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLof-0000000CEsq-1PBO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:51:44 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38acbc73b74so2023245eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030294; x=1798635094; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=DwpbIF/C1Ir4Su6I9TDu+bSLcKHhaPaQ0y+a9KHY569geq836FPn5pKqcEZ47tLMx9
         nmk4JJgljw0Om3/nUTMxRF6D2iIJRDbqIZ21eD6BhduHzAfHbMB5FHAeqgNkxKdJYYeL
         KpI0UP3aqL8N9sQAftx/18C7kMegmVY+sEr0eRJEbWadbAw3bxHdefve/Q+dXYiJtPt+
         H17yrRF4EjsMrnco1OxckWTdFLDTYbur9xvzVQ5yq281ojcNJWdb5QnW0eiRY+Gej1Dn
         D9DVHvI9EjzDkHlSCDMotPaFu55cEm118WT6bSyJwPHspMaHG7ULuoeSUPtYdHCQJmon
         BaFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030294; x=1798635094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cTZeUUQRrJEeM44cRRB4jG1mmCz8vFRQR4DtBAGGNiE=;
        b=VALpRVLJuTt5cgF9qI1Ox3DQo1TOVguQy7cDHfQBaSQudpkp4Y5V3qPURdmVonqqbG
         dnlMMzvBEWlrkOB0W4h+Kzsqd5l5j+cMT/hXcqbRhIJGRdisX0Iq35Wjsacvt8ykz8i5
         9uGGBSzPlbwtrWXAW+1OMZTWQHOAsErHxvt2FEuecyy47b8CHYBgs6M1D8uCpmzI3Ehs
         rTB79ECAUGxcqsTufH5YB5QOwsHtw6gkxokr8cgOrasitJhfBqRihJRHULjMu/nELjlS
         qEWkGOAF6cIaLxoF6ic/+XfTkPeWCX04MROflTo4DJlcE7/2BE+LMYJsOmK6dFL/PmvW
         rLwg==
X-Forwarded-Encrypted: i=1; AL+hErEIvRxYNK6swj2zZjf/5K9B7UvrEGUKTe+VXfe8awy0nJD9qiKfzZr2JJUhRI7cTjHdT1b/rqW8DNMSBUn71ccY@lists.infradead.org
X-Gm-Message-State: AB4q+uG7rq8pshSqmfycIRG3tETj5naZ5TIZZ/JaFfBAdiWL//BVmr7e
	IM4g51qofAF9tt1ij51awGmjelWAiYp8IgUVWG8K5PfMXhF0F//8lRMu
X-Gm-Gg: AZFdTZeOPK9CJRfQw3+J7Du1BSfoeDBRLG0oam166P53NykoW1dFeh4vD+8G5jrLVDc
	tYZXbOJ9umdspi9zJiMaknE1ZKypMswK8sva9R1CTmXJuyc65tjC0jnQ4tz535WIupf+kJsKUNg
	geG6OEHI3vKumXcJWoTZir8f19WpGgDjKyZWSPATCAg9Q3KHLfUPPJ0D0775rI8s3WiPZZaJG2T
	ru4yTINqomk6OdbLXgOwZlxSDT8+o9MbDlHV8JQBXKdIOszmvH7GUCZMdvsfPnqWBqpQrOyfhVK
	JrlKMcO6RFAshet/y0Slo1ReqTK5d/3+8XqU/PN2rDU9x/OEekuQuylZv1z3kMVU61tkuadm6yV
	AikI7tKrkY/SCpY4OQ4EgJOMekOQ6rDMw6Y/5N3WbzZfQGbjlJ1a8W2LHPOKVeHP7/XqwF1YK6r
	4qA29xIljdlkZNHZPNsLGM7YbAaYDT+2meyuYV3thmbb/KpPa56MpLlJmbCCVdivsHePLHWTReW
	f07E3Rb9+w/wF4/zN2R38XMxqCwGOP2hFlzYAMrKKE/5U/gqmuny9IzBSq/McaBzxkD5UiMrHc6
	32Y1aTWk9BfgSxb1nPR1T9Nrt6Lslp1ZPIGWVMnYNg5F9NnOykh4x7ynvIpMkOUpwK1TWWg890c
	Q0k5xdpmc/me0c3x64xRFoCbqUTn8HqiKdy87tsMZdjCBGhxlFJpd9FxIPHe2CbIQrhErTpNKOP
	Z+ETjc3+oePlpYi4usSKZ6fUFyHQ==
X-Received: by 2002:a05:693c:2253:20b0:38a:c691:1a37 with SMTP id 5a478bee46e88-38ad4ac9421mr6629318eec.11.1798030294115;
        Wed, 23 Dec 2026 04:51:34 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:33 -0800 (PST)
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
Subject: [PATCH v2 1/3] ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync failure
Date: Wed, 23 Dec 2026 19:51:03 +0700
Message-Id: <20261223125105.4862-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125105.4862-1-phucduc.bui@gmail.com>
References: <20261223125105.4862-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125140_740618_89042E10 
X-CRM114-Status: GOOD (  13.12  )
X-Spam-Score: -0.2 (/)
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


