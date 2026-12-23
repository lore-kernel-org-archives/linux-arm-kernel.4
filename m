Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C331606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uiJpE5YO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=dMn4jmVq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/Ux+qrt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jgb341UiJHgBRo0O+fvBsk7lUwgL3DgKAiSh/TePCFM=; b=uiJpE5YOLCslGF
	I+O0e7uE/Puhliywoa9Hrq1CDq/R2dVb4zSFTLPc4+iT4if9kOfuQwfSjebBBP73SpvTLXnwOWzQb
	6V2daPDiWk9PhAgI7Kl38iMGN8ubvrhVEInyzCQEUfK1+qpmuNo+d2CyGwv1wvICRDE4wSyujgrhx
	55yGEMuLqJ6Gx08tB1BNH0gfNGzjP0Mspg/U7qpRS+4HNOoHZWCqu+bVxS/hLxoDrkUcQmZwoJnVp
	hyg9mKkE4qTNlQwrBtCzd9cAqGfXPEtTnk2gAI/N59FFlGKW9oEZcsBh96hbDDMnEUDaPx59RVYRZ
	9iJUp0xw39kY1DJKspRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLph-0000000DNo2-21Ei;
	Wed, 23 Dec 2026 12:52:41 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpP-0000000DNdG-0GnO
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:52:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Jgb341UiJHgBRo0O+fvBsk7lUwgL3DgKAiSh/TePCFM=; b=dMn4jmVq0o9LlH/ze59bjkZgY6
	8Me6dYx0vS3lvUf8T3x6z1Y+lAN118NTSFvVsZM5V3gjv9XYJVFSaF90YLPyTEgZyf2YSrRtm6yNJ
	pjQi4LckpHM9IzB6aXA2N77fTkQRPnfI0G6yNtNn24+C3/yJcKxtm5B+F+89H4Bx6gSf99VSzaaQP
	VHs4rDWFO/agphqgu9L8p56Fkj/IfuLpS7uq2esMPz88Gr5WYv+Q77lt/HXpDw2Lb3j5l4+Ww5frc
	nOpp62cqQXDhffA2wUj5m84wU2WIOon+I0cVDkrILsp8m6WCR9YLklavwOiiPotVMqXfB+0MSwjMa
	OKuMk8TA==;
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLpL-00000008IMa-3AUJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:52:21 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8f23e273f34so890873b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030336; x=1798635136; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jgb341UiJHgBRo0O+fvBsk7lUwgL3DgKAiSh/TePCFM=;
        b=q/Ux+qrt9neaDYRjlbexQPCmyCnQDQAJY6S1r7vHim+BLnjQLCWXg02xmI367dvvsa
         sV/eK1lep4PHIyhqq000jZHibd0MXW9zplzCzwdwfBay58rYJ//5MdL0pdHoj0m+EPGk
         gK+fDxPSlxbudui/nkCPAC77zQuZUNO0R+oUD9nJ2rZn5LJoziZIgpWrXsjKOici9u7H
         u1NDInxYFcSOvODbAIqMCBON/LA3MlyFGeqXRDcScu+PQul8j9FEGYcjjArzxSb3p1of
         cuNVG4BBiS23VHU9ZM4yc8X/hFLfnXiIIhIyIYHjM2bzdVcL8dzr0hm0YfPU5p1HIFzO
         ScEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030336; x=1798635136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jgb341UiJHgBRo0O+fvBsk7lUwgL3DgKAiSh/TePCFM=;
        b=S5sf63IPcmav6EeLwF3rx2Cbp9mLRvYfASN7iERaW5acSPG9IUHrZL1jHkbztbjKsD
         uZA2eNrdpJg44NwZH/6zW/D+jMHMJ0pL66P65TeroG5lgECjtLEj5+gZMQTnqpA3zvUv
         VYM3VRZ9w5WmEIYwVZCZuPpYwOCPj4zqpEzVDx1DzP+6gkEQGe80OIzShQ3I85BQBgay
         ytYdxXQT6EdS/YYfTCEWLFR5xkYP9nNUEdngbhhVzxbB2DwuOZHXT8FKtSuSs/s0uYuN
         u3q60hDVyb1bc1eA7IeEvVUZB5Yj09F/r+x5eGKfAptjq51DmT5Oae/4rVOgDrJI3kfA
         slvA==
X-Forwarded-Encrypted: i=1; AL+hErE8uWyrAgTSU6DuGrjgs1gb1MnoOIiGOUToZJX6YjokZBFqwgY67HX+pux/Ot1mEJ759aCP1O7C4eI2NVgB7RqA@lists.infradead.org
X-Gm-Message-State: AB4q+uE59zwAauY2il/5MJnP5CCXp6D/hG8PQrRmWkC96GU8lF1hWf+3
	pYG0R8pFHEdrUvzvEi/Ezu5Qf2+WZ7LW6pvGSx9yHxUOL/f3EnmT47tV
X-Gm-Gg: AZFdTZcwIRur10eG4h82Mv1Vg0Lcn7RVFbpqcuHKxELcxseF3W/fon9Wp+bXfNJuwjY
	l5fh8H2mZ3v7XM17ABGpzDo0emsWKGPCP/4yWEI087p9F7FWCNEgt4TS/YjXJQfu8PdxssVIi4L
	uv1CrIMS6fDb7U72rESMWy512xjIOKtDh+oa2uckWwXktXWKxl066cSPzVfoQazIyNZSBb2VVCG
	klpWwxeVA87l8MfB9O3wPMD9RTPQ4nYoZMsL8HsCXoA/pyOjwMnl2ch0K7vA31RN0hUFJegCzEf
	VnXebib7cNlXLSLUu5eBPfCBYuq9FCCVnHpMZ1s0NzJBV3sxA+XIaFsPHxr4N4MoWzsCIFh2MEJ
	+oec5NyWGx825VyH8ViRmRHChqNruP2UzoKQnwfVq2BAmt24BYUAV79qcrsl73ZdKDVJG/PxpBL
	EZk8+ykAHWRRORn0k0mJFtb2iO5CU9BQbj/CoVsjrHFgaY/Wh4CL/ACYz1sEPpMyuVVoXkvwBjo
	O0HESY5QEswkVZCoWrtDj447a3VV9qWcViUnyAXSZ56PJWcTadEDah3Lrbpy/qYtTh7fjTl69Us
	Pf3AuV+kDNJm7JLh1kEZs5JdM8k4BvxtuTpnsFvj3Mpxw3F6AcVbPgu06Zov2cTFi4D7NwYjSI6
	9kWCJJsnnfE06H6cRJEjay+v5JivBsk4Wj11+GuXiJwip4yYbuVKiUDbMD1Ald2zPODSwMgAZ3I
	HhXTwMP8DoYLammFgzMlGzDv75fA==
X-Received: by 2002:a17:90b:4ad0:b0:3bb:734d:912f with SMTP id 98e67ed59e1d1-3bbbb48b4b1mr4839956a91.15.1798030336385;
        Wed, 23 Dec 2026 04:52:16 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm18758346a91.17.2026.12.23.04.52.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:52:16 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] ASoC: rockchip: i2s-tdm: Restore regcache cache-only mode on sync failure
Date: Wed, 23 Dec 2026 19:52:00 +0700
Message-Id: <20261223125201.4888-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261223125201.4888-1-phucduc.bui@gmail.com>
References: <20261223125201.4888-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125219_863794_E3DD8568 
X-CRM114-Status: GOOD (  10.65  )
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

If regcache_sync() fails during runtime resume, the driver disables the
clocks and returns an error. However, regmap cache-only mode is not
re-enabled.

Re-enable cache-only mode in the error path so subsequent register
accesses use the cache instead of accessing hardware while the clocks
are disabled.

Fixes: 081068fd6414 ("ASoC: rockchip: add support for i2s-tdm controller")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s_tdm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/rockchip_i2s_tdm.c b/sound/soc/rockchip/rockchip_i2s_tdm.c
index 9f575d12d11a..270a72da804d 100644
--- a/sound/soc/rockchip/rockchip_i2s_tdm.c
+++ b/sound/soc/rockchip/rockchip_i2s_tdm.c
@@ -158,6 +158,7 @@ static int i2s_tdm_runtime_resume(struct device *dev)
 	return 0;
 
 err_regcache:
+	regcache_cache_only(i2s_tdm->regmap, true);
 	i2s_tdm_disable_unprepare_mclk(i2s_tdm);
 err_mclk:
 	clk_disable_unprepare(i2s_tdm->hclk);
-- 
2.43.0


