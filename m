Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25154606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BT+2pz4y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+LwpeNP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=; b=BT+2pz4yfiiobF
	gHn05qzwRgpD+cFawRiRii2ChwwqhASeGy7QEeWhQ3nlGSS1RHNVElOjwi+lBGHegPdm/l2q7Q0vm
	Icn+XVDG7lWLxoIzYgm+1akX3UMuRL8iNIftGCE9JL1JMbgVzP6inR6r8Ij/HWLa16eizMss/pbo5
	W3uds2H9JJRJWq4Ip98iZ6k/hCZ+SeQqwT4FFDMdY2uVL+JLai+dFNH/fOLK3UcljHLGymqEqilV1
	1JMAOd9XLRgGXbPVogjdZxSZtdXPiPVBXl1qjkw0wJzwIRWWxRiZjB04ZrL0sD7447XSTFhYXKrGy
	0yQlFaMhTyPQqWqhXpow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdngR-0000000Dd0E-0XkJ;
	Wed, 16 Dec 2026 12:00:35 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdngK-0000000Dcur-1Ktl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:00:30 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1869757a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 04:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422427; x=1798027227; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=i+LwpeNPq/scc4spMSGkYcb+EPiGhXBqAAoyH1zjbfOTj4vZOKxIvHwIuXfTwu52la
         eSDuuYQT5IZ21hcW2U9uEnLSq5RlkDfXZpVBjz5ph0P50Naebq94Bz669uHIjGPjK2wd
         AoazK1Rv1SddVj4KULeWqRPUQRJMzw9PEIjQhb2LOwHH3vhFX+ISOgpGc+fgw1uSWVDK
         mZNYX6NKpBotQEbQPXGNMrUo25r9K9F5+UmiQEeJGikI9DtRn+jor8z/O0U/O89aG+cz
         uj5EO5f/vLeWoZ6AQyE6P/VelKZ/A+WqgP9gV9M/+qTbUYtZPIbOkttTmFmQ7nwgsEWO
         DIag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422427; x=1798027227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=753lcM9KXtBibu7DmPikTsrBEOwzvynimI3uys6YHq4=;
        b=JUEOwNiUMtcFlKTEZNAFMGYPgFx2LWZ7i04F98YtJz3YCyU5h+7LJA4SCJ4c9ff+up
         gAhc/oRhEGKbQfNCTfiz2KRiPmQMeBYERi3GViUCNUbT+tSNHd4huYnRkAxVUGQcRugo
         1FArRvXB/CzrVn7t+RMHmlIFmYdhP2AeSsca2/l5yokGPJ8bGgL0XaIiLBLApDjejdKR
         2+RWGxyzFttQ3WfpMLUwGRqbszXV2ftIRg0H5UMLhr/cfV2zFcovRZL07Sl1VlG50XsW
         rShRWQHgRjL21LZqhxvEyI2g9AL4HMvDr+JnlmUz9ND3KQ+jzLSFnevG+q5ZVi+PxG1R
         Qywg==
X-Forwarded-Encrypted: i=1; AL+hErHpZawFr+jHivg5KVMXoa0l6AeqdrqDA7fnSriEwvT4nlkim2UY6T+LVzB1QzvM+Dh0/z1yxJT3vFls9ZPZrmrG@lists.infradead.org
X-Gm-Message-State: AB4q+uELzUCTXtK16pkGe4GojEzxEf76UxSg8q00K1c+6Rpj5ER+ENy5
	ZpnjXNoK72ZQUQEzME4kEsWk+GAWEzFclwZ8tAbgftWD+c+SbhPDGZCC
X-Gm-Gg: AZFdTZfaYa1kty/SIZAQmfFhfGpuTpEIyAm4I54wgA4YYwbA/hlP3HmewwKztsKEKtP
	XXqifH9ykEAjJmNTOa0NlklixOKlyDhh76Pxhr98GRDLSP5270N36/6isBUwUnchLv+p1/nCmGW
	uyLTc5Wv7Z1ys+pOxh36y04aDh1PqKt1p8QhcMFuW3WNihFT5q/MpFLUVsPoh6+pdYJ6EK054JE
	LEfwbst0G3dNPvkwlapBCCtDsmCXWADpVwzSEzv8ZkQ51jhR+OV+t/+hLqSdi1wJeFwVFZRM71u
	3GLryhtH7FCPRkpKvcd3IzV7uCq5ULg5Qsu0eocGq9zBOOnw36xp5HIDvFjjX1WuJ3NnqlqwBu6
	WbaR6xlh/O8gD+rfC2JpMKqxTx2isU0xBo+gN20oQTPe+T3wvg+GbaugjdwrQ4sHpZDb83wy7tT
	dG6LlgLlYoJqhFvIcGuVA/sJz5vkQFjG24tTiyPwO0kp9tpys5fl7bsxYGPJu/kYzrsibVByxp6
	fA8iRVwR77oXzz5KLQw6GN+jGf/q0vS3qNcQ2Zf2oNzVO/P9RDuwSHrrGlvrr3mbC54B90kS42t
	356PlilZimrXMoMnNZH1qpwik5LZ1C9YdyE9EwkZg0zvzDIIVe4HWnfFO6MTdVs3+1VUGxLTLHW
	O09hFS1l+dCAG5bImY17zY6/UOcWiYlHByBE4oZT8sSARKX/t7xEWAJxKo4tVpVprbPtr54Q6Vn
	MSkAjmhyrtrwUQK2irotK6/b9kn7s=
X-Received: by 2002:a17:90b:4a43:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b94d17a6f2mr1176060a91.27.1797422427291;
        Wed, 16 Dec 2026 04:00:27 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:cc19:40b8:6400:d405])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm3549270a91.10.2026.12.16.04.00.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 04:00:26 -0800 (PST)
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
Subject: [PATCH v3 2/2] ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors
Date: Wed, 16 Dec 2026 18:59:50 +0700
Message-Id: <20261216115950.999-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261216115950.999-1-phucduc.bui@gmail.com>
References: <20261216115950.999-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_040028_357622_0D25F743 
X-CRM114-Status: GOOD (  12.79  )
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

Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 3fcb8cfa51e8..d0e6a1da370b 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1467,7 +1467,7 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 				     "Failed to initialize regmap\n");
 
 	irq = platform_get_irq_optional(pdev, 0);
-	if (irq == -EPROBE_DEFER)
+	if (irq < 0 && irq != -ENXIO)
 		return irq;
 
 	sai->mclk = devm_clk_get(&pdev->dev, "mclk");
-- 
2.43.0


