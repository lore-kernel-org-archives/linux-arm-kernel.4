Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0A5606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e07RLSBp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYhKgYeu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GCKOmD7u2sYYYHT3rMeO/6ssJL+04kpnDFV3aieCMl0=; b=e07RLSBp+aQclz
	Y6phFYhOqTMOiDdy/IcyRz1wnlZb2zHaVsIA3xwfgRIKJWEws2kSmBrXvq2vNK8um4ERlxN9b17sI
	Kxhkrtn7S4EJqLccXftSaLHreR9R6mzgifJUd8fCAGlPkAoiF/H7d0S143JC3GqMUwcOUhmsZHQWF
	GgdabjHtZ+pCZsuRy2lxcib1vMv7Hpu6xtdA8Zd3Y6kucEtrNfrq5/QhBGwWQgoiSkiR+4+LdyPkt
	oGHU5fgqKRh1JkTcajzcqPmihkY+qHSoEHyDNsiApr8+Nq4MXL3J97NNc6Dqi8BYp2MB9Z6YVy/Qf
	79FhBe3OAwtBcB2ZZCKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKQ2-00000007FCQ-0iur;
	Tue, 01 Dec 2026 09:45:02 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKPw-00000007FA6-453I
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:45:00 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1707265a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118296; x=1796723096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCKOmD7u2sYYYHT3rMeO/6ssJL+04kpnDFV3aieCMl0=;
        b=zYhKgYeukNvqzsZBktnxjTOprT+AiobVVtvJuBBClnlknwZOevdAx2RE2qSVRr3E/l
         Vtb9E6HX4r9EgXSufsbmrpiMO7ljoBM68oxslldLuZq0WFlxQpEGPJ9cEVMOE6lI9Gpz
         HSrIWfQF1yMA7dWalTXekguJmC6ftg3yCRjZLYcVdpv2qqJTmzLO5hu12CmbJmZ8OMqm
         nienbh2U3HhGESbmPqMWMphz5cKGmWCjrTYXquuEvD1h731G2YGpaFWjKNu1LjfD7BPg
         pxbdd+B0fY9XRv6qzQBKOrgRESAFa1uDsANRpD6ImyZUfg8AYqTF4bksFLfb75GgA2tv
         IW0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118296; x=1796723096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GCKOmD7u2sYYYHT3rMeO/6ssJL+04kpnDFV3aieCMl0=;
        b=X05pmWpHUQPBEGh9hiQ17xwELz+gnripjYAfJuvAmMKChcD7jfmQeYHDvDu9ENMd62
         Y6YGt5uTVw1SFsgmERfpCJSJardClewa9JZI9ywKYoIvUCoLvMdNCGrJeFKbEqpu+s2p
         w3zUArfrWoWkI/GH9kPH3H+KeeaQpe/o/EmlNHDBZQLI8r6DL6EDDQVLSp+VTsfNIvA0
         QoMd+D1Ik86eKENEJrun7+c3ksQy36OHQfVyPAzctSJd8dHjGTGqLplJRwajNLTXOgQG
         tU3maLY/THl0rYksQWVz+L8fKPnN1Z1PTttzPBHgezoH09rDbCGjFmH0IpZuHqN/gw6K
         3zew==
X-Forwarded-Encrypted: i=1; AL+hErErIKqqvKmahxFvlJZOq1HZq/EEYLbKLQBBiZjf9ho9qbQdqXFBS64loyH6uOlbVhDxpVeokUN7B+iP2EEjGuyn@lists.infradead.org
X-Gm-Message-State: APuU4Z/xgnhDwybUGqe2f0PYUf0tlABRLmyNIjvl2fx7Ja4wcfA0Li2e
	1UZPmPEvFrZb/MVxeZcc8zIsXjCQmijHpaT/pA7wOmFzfJEmqyILU7qP
X-Gm-Gg: AZFdTZfiUu+oQaIKt9NSPWRZwYcj7KKh7cKDZY1n/pXeSX6rS7uCIt2MVa2iVDC+Bq8
	ifEK4rtTFxtB1BOsNyt1exrCjNypoGrjWqoqhCubwUpI/l6cG8ykAeshNcnQ0Wcs2D6i5M0o5Wn
	3JJ0B0t9ctiB1iC0N3flM0PvshjV+1mLyYEPd6V4ovWw9fr3EYMTRPU2qDCmlj2smBprv+AtbfY
	NmpuZWYgl0NMWH8M5dLa6crT/Lr78NlFvGB/8cW3EUoZTJJLQNm8vI3JknTvA4zpYta1qf+qMT/
	I8ZOXyRhJHrjfQT83FY4NZkGckCeto/on4ZDpwvf5AILk2ZpDBFMZJ/YMcwjuHIQw0GY96Ns05c
	qlNIlXIWszSJf/2kt9dDFm3XCsmlNNrKSyBeW6zvGrIGUEXkaMe+PDbnNtG0iICFfr2EGO/gImh
	w4pcJr/u6DT4cGEZjGgTeZngIeppFXLDzW75WwJXlNHRlUB80x8bZOwoBxk4jHkjDugeelbUxxo
	v3isCCQGkFz+IvRE//Lx3ViPM72E0vLiMCquOPtzzq1hde6VE1kMzmGC+WFKBQIcMG5Lha3tBwH
	Cy3OA7/FZNgcE11/fa8XWL0J8kfbXH0QPfWGZShHKKXMe4BWIUayHIuGA7BBEXLiAMzR6/2KMpw
	KI6xwmgM6L7KfSCHuSi4itNlOntTwa/xs98ShxzdyIO9PdetF6C1TvK76ltqzsJpH/A==
X-Received: by 2002:a17:90b:390f:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b41c9aeaa6mr38082469a91.63.1796118296016;
        Tue, 01 Dec 2026 01:44:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm41309113a91.10.2026.12.01.01.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:44:55 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/2] ASoC: stm32: spdifrx: Enable clock before setting substream
Date: Tue,  1 Dec 2026 16:43:43 +0700
Message-ID: <20261201094343.26675-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201094343.26675-1-phucduc.bui@gmail.com>
References: <20261201094343.26675-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_014459_198044_94B8D30E 
X-CRM114-Status: GOOD (  11.48  )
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

From: bui duc phuc <phucduc.bui@gmail.com>

Enable the clock before assigning the substream to avoid leaving
a stale substream pointer if clock enabling fails.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/stm/stm32_spdifrx.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index 467c3c583a00..f594634c07c4 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -747,14 +747,16 @@ static int stm32_spdifrx_startup(struct snd_pcm_substream *substream,
 	struct stm32_spdifrx_data *spdifrx = snd_soc_dai_get_drvdata(cpu_dai);
 	int ret;
 
+	ret = clk_prepare_enable(spdifrx->kclk);
+	if (ret) {
+		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
+		return ret;
+	}
+
 	scoped_guard(spinlock_irqsave, &spdifrx->irq_lock)
 		spdifrx->substream = substream;
 
-	ret = clk_prepare_enable(spdifrx->kclk);
-	if (ret)
-		dev_err(&spdifrx->pdev->dev, "Enable kclk failed: %d\n", ret);
-
-	return ret;
+	return 0;
 }
 
 static int stm32_spdifrx_hw_params(struct snd_pcm_substream *substream,
-- 
2.43.0


