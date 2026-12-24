Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A75606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dvzkEFmf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcISEKDN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=; b=dvzkEFmf5dUdKm
	4JV/NiHjoyV/U6NT8IGmTcQDBEVl2TiNTTFvplIYQUn/Cs+VJXMHefCrEyJGGYYktQA1QZEx3SAqW
	3Y0zXx3lf3jr3b3spD61hmawD6BRESESP4cvOWuefVlDrJ82UGQPg6jDTiwCUpLnONrx/n59ZlWoL
	eAztW+PAbLjyvlNwwJAkO/GLSLRbhTw7lS5sn4//3UDqyw9DEb/B0r77sRKbYZfZiWlj67oT1/D/a
	+IXKmeCkd8wrQRQmrJOQkm7KhBXoW6N+GlsjJw9AtWzRApKdHg/2CbnbbhoPyRNnfRR+J4g3YyAxe
	zYtrjR/MmOISOBgcsd5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXhP-0000000EIOX-1L6y;
	Thu, 24 Dec 2026 01:32:55 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg6-0000000EHEp-25CK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:39 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-70bf1671c21so1503955eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075893; x=1798680693; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=LcISEKDNU5cf2Ij13Tk5g/RgNLvcuemcauB8Qxv+2OMjzXxrX1m+67gToF1Bsy9VhL
         XK4JM/jZk7G2UKqA2XHLAkZyqz7r+0PBvCjuBuhvzTUW+sn7P+etOtrisf4FeSQt9SIg
         1YPmW4xriwS71IXE+Fd765CoZyub4cj/v3ttgtlInpRMBYZtcv1dNWsbCJMQeoD3hSVE
         wGjifo6jmTWuig+/kImTa+ATesNvPbutoGzL71OtYNQFfgvQAnefcyK6XBLyUTH3YcVL
         UO7chy3phTUW7tX160VyeWGL/34+kklVOMPZxAqXqfttP9IWaC76MD1ZW3Zm7HZ39zPu
         PbWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075893; x=1798680693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=SsJITgj71edRtb7ZnjnWcz5G0loClwz7rsRfoinydinPv4luzctGMbdx1bg4+cT5F5
         S6q3sJb1pUyuOQGDiJJEI35muXrUL/yT7W2FPMURavTHxxVleOIzEjVqlajdh9ZuK9BE
         8WYzxUzmFawIvl1aQQn7b/gynmPtu45bajEJ9uIrh/35f+3uS+BKszYyGLm7/JCtZeGT
         thg7Jx/zxOtJPF80wmdANWx53yotsc9snmvQausI2RV7LarEeA4DC7aUlvS4hJs2jdCZ
         VthHybraEOVrlNG7x7XzHTpMhrbvH1ywKn7lMdeMREHsk6t+D8QIXuTFP804Yk9PaqjJ
         mxtg==
X-Forwarded-Encrypted: i=1; AL+hErEUP+KW0FRtPraYeI+eCoYRp7iuq9QjcLSsuccqA9fqkOsK/gWpt87WS4j6DH1ROhdVwMomAOPKKsv01e4yIF6j@lists.infradead.org
X-Gm-Message-State: AB4q+uEBONjRkCwG/bGvQtUD1LAXg/Pkdm1gjQhIGAIW8sqr66j+0P5/
	DY6tL0uaTYKUFSqh4pghRTBfNB9RgPN4HOprYJmojdqzJPCdjKeZ/ZzMIzdFnw==
X-Gm-Gg: AZFdTZfDT103TODMl057jcZwolDWJTw57xqMXTt2RzGbFZw8/+IW4TzXkLMsk+OX9uN
	pCNJNb30yAhDa3eS6mbIKRMRj2HU1IiHybVTgm3PuDCB1AAqf4evMhMb/WYzqJJwvyF09qukmuH
	hirp0HGx13TGJ96/swAkJxRztk5wWIzWUJ9w3c1xfnGO2WSdDExcof4fpj08VkD23RPkKZ0mQH3
	tRR+bAozTJ1Vi+uttV83aSJIM0KGJn+WN2z+aEu2byQJQuCMEpW7eu2KaFcjLO/z66kJ6SYLxur
	6gzyZ4hUZQwORRTv6p8Fmf38UfgBcNBKo57hRaAg0XunbYAuN3VgmwFHcc8cY+HuUSiJP7UfAlB
	osKZ2hf8driVCmO5pJI0TptQbdPNHgrD1lu9fNNEu5FaWdf9Cm+tYd79NGp2S6vqEzTJhg4O7O5
	7SwMk6gS7yJ8Xcy0ptNLg7W31crIlxUQ53uNbv2kSW8kvyHacmKN5j0Imit2AZKkKg6VmGyI2gU
	tAxd36DPcQic91gtXukj6OIJfw3+QkD0Bw6DU2evpGcgYdl/5A6ddzcGZvTooDUSlPAipmK+PoX
	Db4xbxnfv1Kmrjjvh7DIGf5/rs0of3irXi1CuPdIG2zNcJjKk1TFzuybIUX1foOWUb4GLQXwFzO
	C9kV5PTu6xQnC7S8fz4jhZA5Gx8hLnj5Op3eIJQ07f/S2WB60J+3Zd5++Tf1V2g9tJOZKO0ehA1
	J53xbK+a7c+rdO
X-Received: by 2002:a05:6820:1502:b0:71d:a81d:7d63 with SMTP id 006d021491bc7-73ab49890d4mr5792205eaf.0.1798075893501;
        Wed, 23 Dec 2026 17:31:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:32 -0800 (PST)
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
Subject: [PATCH 09/12] clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:25 +0000
Message-ID: <20261224013057.3518964-23-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173136_071524_4DC0A9B7 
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

ti_32k_timer_enable_clock() gets a clock and enables it for good. When
enabling fails, it returns without putting the clock.

Put it on this path.

Fixes: 46b30515f97e ("clocksource/drivers/timer-ti-32k: Add support for initializing directly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-32k.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-ti-32k.c b/drivers/clocksource/timer-ti-32k.c
index a86529a70737..115e6d27bc45 100644
--- a/drivers/clocksource/timer-ti-32k.c
+++ b/drivers/clocksource/timer-ti-32k.c
@@ -98,6 +98,7 @@ static void __init ti_32k_timer_enable_clock(struct device_node *np,
 	if (error) {
 		pr_warn("%s: could not enable %s: %i\n",
 			__func__, name, error);
+		clk_put(clock);
 		return;
 	}
 }
-- 
2.56.1


