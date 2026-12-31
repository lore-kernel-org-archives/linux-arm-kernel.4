Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC40F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 03:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=34MR5XOk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhNIySuV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=; b=34MR5XOk4yiWja
	BxPKZIw4zTv8MlUhQBMwKVq1V54Z3jq9GJYppozW76ilWnUpguPOXREUcipzKwc6+p+0VXff6Yp9H
	NtOM3GKfxuR4WM6IN1kjd0ty7pDB1ev8RsoCgXZlBF76XjzatkLoKmQnx8LAILvZ6RKzuE/+aMq37
	TOO4hmctKQPrbQxt4Mr0jnvmeo+f7HlL2mb31agm/3cM2j0AD/NZGUF4bqjIWxVYtT0QQ4sOf6wf9
	uFL0tu8PerJkVzlhtljHywpyZHyPOtYZ8IZeXijICoMgjSD7HcDjFTHa6/W1EvccYv5nJewfYOFeO
	AzShKWPfKPDRK2xp/Nww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gP-00000006obc-2mAy;
	Thu, 31 Dec 2026 03:18:29 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj6gN-00000006oaP-0G36
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 03:18:28 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso2572474a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 19:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687106; x=1799291906; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
        b=AhNIySuVd0mXnuRh+SocjY0C6isPo1WsAptav7BXtDYkYxY4LpRzwgPSEZVU9NRjkw
         tL1+GhvgSiLEqJAdQTfe7jfx6a6d3PUYJN9ojHFxHHN5Cyk/oRllSsn+cKbu8aMHa7vj
         ++HcXge2ojNVm/DORIwZc2K3mXVilh93G+NmfNt5cwQouq3IkE5DOpkNQPu1AOtXc5KJ
         rdtVViypz6k2YPPpqe+WV1NlBgFQA1mEJbcI3of3yQ+NkS6FhuTceVBzXQ7qeG6kW97H
         e9Sb+PWQ9RKicRJqPOVOEcesg8F1YWBFGA7uKSjO/NMCPUCumu3gxs22RYPpmFM5Suvv
         ymUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687106; x=1799291906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ul7StU6oa1yDOvUxbfhTh11Ht3yF0nEYqQF9d5skozU=;
        b=VrCdSc2wB7SdVRpd1+05whaXTDrGC7Qr3JBkwNmR9Efp313cYfTS4krWEEnFrBZMzY
         f95Jfj1xqUZ1tuQNX3rRMyTfNG9KpfYc9W4rJpE9pMLk7nwqTBkuYQI5/aUMLRwg+5Hs
         CFJKirtJ7lYWm87geDvdKfD+4bogqzjn/a43T/Igq/RVHjDoy883lPiwFfUoY+yfyfVJ
         6rTBh77EVONJrdmB0FGL9uanlTo9E/5hrVsbiWS1b/lz18wT8LUcVVXXsVUIGtTOxXRy
         q43ASVPEIBG2odLGdSggbK22T6wsCLbc17PXt+A102jujK8tDA7hdcFjWTRaNVQOJjq+
         MfIQ==
X-Forwarded-Encrypted: i=1; AL+hErHdo2/K62na+avPJezf8gsTFIVJWBsZQUZDJzcl9w1LOJ3twBSDJJTiyG2LMeMsdbQHZYDalpUI1uOIzGKODO8r@lists.infradead.org
X-Gm-Message-State: AB4q+uHcimIitRm06GADUsVZGg/DkwkZlFRXZsL1g9GFWc1QepeBy7hE
	ELICZuRBM/nArmohWhnA+8DI0BEdd26vs98nj3oZng92BG/fq95MgvTZ
X-Gm-Gg: AZFdTZc9p9uHaAf7cy2Jn8yHe386HHgQcf3z9PSLMDCaDklHxehXNRDS9DYhJEUwYbO
	5GwIlovtRKGO8AJYFiA1HW4Pjwz3TxlyswSPvfvp+sC9OtI/2rl2xcZwwxBqkYVFklQl4QbMBeZ
	kmhEbun61KSqHvjZUjsTJpEUNL/BGdmjadM9esnYiUoEDSamnkxVv9FOwaMgkIpGpDuU2IvNEzU
	V1EU88hajbFLxNfd6pdHtzPLCxIW3lVpbev3ewUwPQ+13bLGc6hXs0ikrCGV0AMrEk3d1iLBQjq
	eLB3s98RhYiz5/iC8V2m3jZaiQ82WKPQ6ArwIko0M9mqGu+/W1dbKe9noAh9TtHnpKj06n60+R4
	W7LgCaHVgmeMte2em9MG5kWSOAy1OlrPiFKDmyOChM6Hx+J3jd5PhJrHw+MW6G5xB7eiRvImAIu
	ksJjIIxGolcaK4ZPjRzFYRAeZi0P2OBKE+sl9j7hZrsAdU5SjG/PcmMe460koXaR5j7kpQ99IJp
	IBgqdk1F1b2X4i/txVXMc+vrYYKDXUq+mNwIGsg4j1d8yVUUZ+Uua1Fzzka7JXu23eMLeydi7aA
	MQZAx0Gc/M6RB9avyZBZgvA1HT7onrsgpyJuoSldPS8YMUShTMhj0GbXMfh5Lo5Wd5xmJ24M0I4
	xWAoxFBVNc61SX6CpRztcKRAuiN0kfqY8cH5AObkbUwWFDvPiLs20if8axPgLoP9dGg==
X-Received: by 2002:a17:90b:1a8f:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3bbbb8e2a16mr21950626a91.56.1798687105870;
        Wed, 30 Dec 2026 19:18:25 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm5108586a91.16.2026.12.30.19.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:18:25 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
Date: Thu, 31 Dec 2026 10:17:04 +0700
Message-ID: <20261231031705.261930-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231031705.261930-1-phucduc.bui@gmail.com>
References: <20261231031705.261930-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_191827_116030_96088F48 
X-CRM114-Status: GOOD (  12.37  )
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

es8328_set_sysclk() currently rejects frequencies outside the predefined
MCLK ratio tables regardless of clock role. In consumer mode, BCLK and
LRCLK come from the CPU DAI, so predefined SYSCLK constraints are not
needed.

Allow arbitrary frequencies in consumer mode by clearing sysclk_constraints
and mclk_ratios, while continuing to return -EINVAL in provider mode.

Fixes: ae884ae78a23 ("ASoC: es8328: Let device auto detect ratios in slave mode")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Updated the Fixes tag 

 sound/soc/codecs/es8328.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index 554e0bd94d91..91d69750d910 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -586,7 +586,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *codec_dai,
 		es8328->mclk_ratios = ratios_12288;
 		break;
 	default:
-		return -EINVAL;
+		if (es8328->provider)
+			return -EINVAL;
+		es8328->sysclk_constraints = NULL;
+		es8328->mclk_ratios = NULL;
+		break;
 	}
 
 	es8328->mclkdiv2 = mclkdiv2;
-- 
2.43.0


