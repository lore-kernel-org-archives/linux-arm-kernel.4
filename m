Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C07D606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JNx+XKPU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSAGaDtD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3OAL0vP6WELgquyy2e9mUmHLyj+6NwikvrHFpd7ml4M=; b=JNx+XKPUYetEIE
	FQ1rQRLYpauaDeeD0qgeZjt7pBfH2WRs2UziqyQNo/YWAUscJjP2Px4U3ErBaTzJi5r+9QVKUjKoD
	/XQ2fbXNR6uW4QHO2HGsplD7M456pj7VETChOSTneuomBUEfNxpJR6xR+NtUHTXJEUazIystLrVXK
	EvdbqmBvnncQJx7FC2W0GRAbWmg4Fnv2wR5rHI4NSvAj6vk99kAiCMadkRpI4JEhVFUEHGeG5uDx5
	6TaSL6zT068QQy4aGQLfz0xP4XFzcg+7kInKrRXPIK0g8P/3H0ee91e2x3kmRNkKlG8YqEwRjHMip
	htWLSsnU+yq+jQMJbT/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4D6-00000007Lr0-1NhL;
	Mon, 14 Dec 2026 11:27:16 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4D2-00000007LmY-0hWT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:27:13 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8b271e573adso1341839b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247631; x=1797852431; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OAL0vP6WELgquyy2e9mUmHLyj+6NwikvrHFpd7ml4M=;
        b=pSAGaDtDcv+ETOqemGayiF9uz+8O3PgerlvHriCiFfkjiI5E21l9nsn46WBHzDdSGv
         dL1aQR5jROyxWc9428Yn+osKv+HnYvlHdHmoQZ7UY1cIjQXICbBtK++31MImE1CrjW98
         tljhONXzGUFQvIIcM5Hcy0L8dCJDuzc/t8XN6k2sqr0zUU9e27vYf3LAxIoHI02+W9Xr
         F0NoZaIDR4rms5IrWXdKwwXte0FMN697ZSY4nuht49l2LMjT4Ir0RyUmmqA5tSbmwAyh
         dmOzfpvnuQpfrckC5Ai10w7S/bX1wkpMlOxh4DATK3JY6npBoijEeFhK5PzHWm/Fv/vq
         praQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247631; x=1797852431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3OAL0vP6WELgquyy2e9mUmHLyj+6NwikvrHFpd7ml4M=;
        b=kihIwLOeRajy8cLEUjTQtPTonXxCerDPdOf35rh4TUjZhGEJHxr868+b7Z7Ip+x9/s
         TH3XV7Ij0bvxzNgxkuWZvop4j9BzMDoN8fWb5xXFIGKNRMA0Rsv96+Iz/LJwbMXtvOQu
         cV80usUuNM9Cu7k6szOyEXh8ouT1o3dDcn6dC4fFN+2BGN4KJo0olJRFtBRcsCjiSYd+
         GcymN8NIXaygvqAJ+q7OHPoi290tQ6I8iAaUCfJeEx01s+Syv4KOyDVqQB21sI/91aJs
         BMB/HTSfUaY1PN3JjgpsRYh5QLMYdM9BVPQQHOghugb81kEv8q8WJKyPeGsQpvhLAwJG
         mANw==
X-Forwarded-Encrypted: i=1; AL+hErHdDdaFGFxuJI54srA60avr/JmVlsKtItGN58ecLFjrSfoF+L3QP6+19XHryqn11P8GNu83r7AINvsjejc51Lq1@lists.infradead.org
X-Gm-Message-State: AB4q+uFxpTwV9/amAXxBgfy2anQ/LIOhB20mBel+KXy78ttwEZcnbshR
	lnxRdcTjEbX2qcB7IDe+zI6BKYz4aTzexPBt9E2619O8QLDoMluzob+k
X-Gm-Gg: AZFdTZen7dc/6i9HrH8GxHfaCoh6/7+Yh0741JYaUKABmXyGsIwqIE1IS/D5TQyFbeg
	8CVxDaIiXla8K83c8yYkY0zgePxKuOIb/+irlwLj4gafVMK5ryhQjxuuGjES9vI5+S8QX0IuSwM
	4qX3jGeFCXybWKFEtUneGr7FHLhLYhoATx7Mhi32dm0Nq9SdkXXOIwMRzH5FU9j3SX8kghCx4Qw
	kAP1V08Dyxj3eoIT0Icmsv0/g2hO6XF5MNgxb+QPT4rQnXTgZAWIPlfDIpgDxICtBhjFWcjmI/8
	DdVgz5PJ1QOx8rC0fjshGHApREGMLp0JTdupso9G+iP2XrPDb3H0j4zcwVTgbYebiNmBq0aa5/R
	3Hinp1LHj5k8qDxmLwL43g8mnuCUogD0f/ykOIm+heisdHdU0sNRH4HGg2rE2PeiI8jscJ7EtJI
	mnDnP4OJYGybb1ExPerUfe5ULNTmFmv9ZJAMpmvks9ucWgtBJHzjyvZLA2e4eAwhbI15ZGbH66O
	5k5Sl9RHGK6ZD/krVBAEOCqSPTWLIW05DaUSLAzhWgeW/Z3vRBGKAZE/Ja9yh8XhGVvVewBvHwl
	kZFhsr8p2cOrPNVLkiC/J5vpkAOAME93BAk0zBN1Fd5aSEB+qFaLR8YyYGBgbGMDsR45fc2hB7G
	WalEBJScysY8erw548L3Bfux/QAhs5pOA9rNmUJWgWYzi
X-Received: by 2002:a05:6a00:14d3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8e9e8098d9cmr4195126b3a.1.1797247631136;
        Mon, 14 Dec 2026 03:27:11 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:27:10 -0800 (PST)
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
Subject: [PATCH 3/3] ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
Date: Mon, 14 Dec 2026 18:26:40 +0700
Message-ID: <20261214112640.532744-4-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214112640.532744-1-phucduc.bui@gmail.com>
References: <20261214112640.532744-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032712_218990_A282C76C 
X-CRM114-Status: GOOD (  12.62  )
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

platform_get_irq_optional() can return errors other than
-EPROBE_DEFER. Propagate these errors instead of silently
continuing, while treating -ENXIO as the absence of an IRQ.

Tested-by: bui duc phuc <phucduc.bui@gmail.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_sai.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index afe779036765..0c0c77ffd45e 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1459,7 +1459,7 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 				     "Failed to initialize regmap\n");
 
 	irq = platform_get_irq_optional(pdev, 0);
-	if (irq == -EPROBE_DEFER)
+	if (irq < 0 && irq != -ENXIO)
 		return irq;
 
 	sai->mclk = devm_clk_get(&pdev->dev, "mclk");
-- 
2.43.0


