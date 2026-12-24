Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4EB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4GMxIwG/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkhL89nh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=; b=4GMxIwG/UjH8t6
	SJrgWUsZe8OwjQJR+nQc1CqsZ8jYbmGs1Lz/qBiecDqym1VM+EJdWoeDWMgFqbhkHsZuwV2lKqeBY
	V69LOgPKtmzcV/ETOxQegug3rpnM0u51Pidj7s7Wu6UOLFVoZ94mW72qLhteTHb8AgWbgAVkrQZ/h
	1I3aSTlTFAaRI+FydwqsJ2BVB3Nw5kvg+UMbAfNUI2juDOSvw6clrHN/vq/GG0PA3VsvCLiNXFZ8E
	S0cCfq7IPpmokjv3w0mn/9NB8TNK24wnBqPkF029/G9W4rrpyTjvvoURPvsFeBs1JFLN02+OSq6Sh
	qJj+ftxg1dkiIaBb/PDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgm-0000000EHhL-0n3W;
	Thu, 24 Dec 2026 01:32:16 +0000
Received: from mail-oo1-xc36.google.com ([2607:f8b0:4864:20::c36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfz-0000000EH6Z-3fZT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:29 +0000
Received: by mail-oo1-xc36.google.com with SMTP id 006d021491bc7-722d0f567c5so1361963eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075887; x=1798680687; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=QkhL89nhE42v2aaj2AcsuccbpQiCS3rssSiB+DQ2QlhiJy6Ezb5Me9FtRvWXoonIZC
         zArmTCdHP2q79Md7dB16UXCz4n2jGKKN6wisZBLOm+Ykm3L4kpqis/fVHT9TzagDiTM0
         Hy+dfgANXFGDszsZGJERU7czxO/g29jrtAqOAXfB/hxFB+MLXZUnZQECA3HWxDCAhZT/
         VRSTJ2WIiJwk+TVTjXvPt0JIjJZeGmXPzBqQA0VIiuQoePP/z+MWjXqm8bWAGP6AuM0O
         VeioYU2zNL645sDDCKbT9rvbpvKNzyR7tC+JeEhxyLsaWYrCNaOYsWEra/b0X/k3I0qG
         JQZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075887; x=1798680687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=TN+yBxw9rBeXb2s75m6494zybYa7yigj8IG6M3Z+JidIOVXb+wZR+rvghzLZvmIl5f
         Wy0HLwRbfxSXdgTSBwIP6rF/DraZ+vCRF20k/PER1SX7m0ahc0/QgXkZ1tUYuW2pOFjV
         zL/r9omhdQnMgDijw5vfpznPjHvejSq4QmSIfu+eTX2NTllC9HUBfnR76vP02sAK4hzK
         0S8aSsuRYde9PAo+U5f+Mx11L/XkVn2PPUe3h5OsHydNAHfsWtIDa7EwjiqzGyg+rLin
         LTLYOWiODJA7LDZdwFwFuvgC73IpLO0sfcmNq7ySpzGB1JYHKqPWF0sp43+CmWfZpnY9
         pjWA==
X-Forwarded-Encrypted: i=1; AL+hErFhmUJCQM7QnPVBTXTgWnJT5799hlERAyeVHwptSpA0x+NUiqzZtOpe8WpC6XFyulBc3Hh4dr2gLXIZCnFJbEp6@lists.infradead.org
X-Gm-Message-State: AB4q+uH78nH4Whm2t4F1Lsw1zy7ruCs0z/yiMxjMZ+V0qiz1SOTzw8x3
	pNMrt5LMlr8NY9gXM6JddO1ak8eiUXYTi9vY43iZD335jZNuIcUp0Px8
X-Gm-Gg: AZFdTZfa/3jol+Ch8ih+NJvqWh6fam2gM2CapumcnO3xkRlLaN3Hy2FsAHSvYk5WCJe
	KR19DOUBQSaGKitQ7bWvS88X3QAUnk7AcE3GqZNfUcgW4Bn54/U+/0CoDnydk/J0ASWz9r9bjnO
	szpwPu9MdOkUgChcP6mAXTfpcqzmoUdtawvLqElf6uQq9xSwhvxwnJpOuEnnDxpaDC0xPcCyxJm
	gw4O2hlRJ7nTkbHbS4SyFFRR63EpC+Z0h506X340kOqvi8rEJuACHczf7uQ75B1Pj6JCABrORgt
	XTjs9OfSTgYF4t1eN+0A/ldN24WQwy3kESGS5jGY7qr6GuLi/Dkr27GSvyygGdzLzTpnDgfqFRR
	B6cM2BVmBhvcu3pqKgfzRGyZHerQWycsA3nA/52b7xgyFAoRgv0hUA1kgpTSRDQ1JDo0WY58T4L
	JS46VPdKrcazTqd7Y3050tzfrUe02twepemG9QKZNfUVRWdlRQ8f+Fbs2qwMFMTu89QkrpzeLGu
	C4vm/5lGrcxeZOuNUx0p2sKEsqMQ6cfglPulZ0IIaXYbizEkIiQysKjCIkCJeVCESU21iBZ1knC
	ckTViaBCdRlcNlIWU7tnVakeyVdbmXu/IV6GDkm1pRcHfWpiDAhmrQzr8n04fppe+ees6O6Lxbp
	kchq8i+5UPSb1yIiam6p+rqClkNmughUoNYvo5fqKnBlFCECJtpPa6RLuCy1P91sZNZEDbJ7p4C
	qlP71KE29uJt5p
X-Received: by 2002:a05:6820:6ae4:b0:731:3ae8:93a3 with SMTP id 006d021491bc7-73ac3c21c57mr5498113eaf.18.1798075886772;
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 06/12] clocksource/drivers/pistachio: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:22 +0000
Message-ID: <20261224013057.3518964-20-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173127_933144_5607ABD4 
X-CRM114-Status: GOOD (  11.60  )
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

pistachio_clksrc_of_init() gets the "sys" and the "fast" clock. When a
later step fails, it returns without putting them.

Add the missing error path.

Fixes: 84583983c319 ("CLOCKSOURCE: Add Pistachio clocksource-only driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-pistachio.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-pistachio.c b/drivers/clocksource/timer-pistachio.c
index 57b2197a0b67..8203a1618d81 100644
--- a/drivers/clocksource/timer-pistachio.c
+++ b/drivers/clocksource/timer-pistachio.c
@@ -181,20 +181,20 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	fast_clk = of_clk_get_by_name(node, "fast");
 	if (IS_ERR(fast_clk)) {
 		pr_err("clock get failed (%lu)\n", PTR_ERR(fast_clk));
-		return PTR_ERR(fast_clk);
+		ret = PTR_ERR(fast_clk);
+		goto err_put_sys;
 	}
 
 	ret = clk_prepare_enable(sys_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		return ret;
+		goto err_put_fast;
 	}
 
 	ret = clk_prepare_enable(fast_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		clk_disable_unprepare(sys_clk);
-		return ret;
+		goto err_disable_sys;
 	}
 
 	rate = clk_get_rate(fast_clk);
@@ -211,6 +211,14 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	raw_spin_lock_init(&pcs_gpt.lock);
 	sched_clock_register(pistachio_read_sched_clock, 32, rate);
 	return clocksource_register_hz(&pcs_gpt.cs, rate);
+
+err_disable_sys:
+	clk_disable_unprepare(sys_clk);
+err_put_fast:
+	clk_put(fast_clk);
+err_put_sys:
+	clk_put(sys_clk);
+	return ret;
 }
 TIMER_OF_DECLARE(pistachio_gptimer, "img,pistachio-gptimer",
 		       pistachio_clksrc_of_init);
-- 
2.56.1


