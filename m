Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60380606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 05:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AzpFQDIe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dhtdf+Sg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=; b=AzpFQDIexq54CA
	zdGwoNvwnyauogYDG2YZiZqQmrh1MRRHIB9qevbDe78QaLL1yZwW/OXXnYaBjYItZx6c7YI8rZl/v
	RPomeZeJUNhNDQd5jn9WkADBeocJ/TKwU3rOvoKwjF0BphE9h3N4wsxDzOCWiGJtIj/zfsHqjyeVu
	gq5eiPEjhTNBWRg54tVmSLla4SySImWPiNI+mlPPxkYZuUjnIuogpnm97xqMwSS/nDbCF3Ja1a0A6
	tKkLYFd9Lpvz7riXdjekNjKhyHqC9Mu/JYVImRykMbssncku9YyIYVrZqR1qWYgWM4WngfoQ3ZxhX
	1uwJAtm1O3AKw6eLCC2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4n-0000000CTTO-1NH6;
	Wed, 23 Dec 2026 05:39:49 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgF4b-0000000CTNW-2ws1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 05:39:40 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so693853a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 21:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004377; x=1798609177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=Dhtdf+SgV5LqXiGRgtHqS7p0lgZtZkR8OQZKHXU8e1pnSd+wEOwrVuR+2gC2pCmNUb
         nGYzPNXZ6F2G2mOQGJv/r0bXm7sTo1g/3YPzCvEI7faiiLJANh4SG2kPYGdiYuU4gEF9
         BtK+ONULPqV9UYt7B2yvFmdVeyEL0OONJ/w6zhvCo6l947Wsre8BF5BEZn1x9NDE70g2
         9dwFGgvo53b108zZtFd9wgItwPBPIeSMsQ6eesJhVP8LmCJ+M2F/P/f1iEui7p9fNsr8
         ifFz6LdksWzxOt/irX+30A8+xwAohlR4cH+s+rq6Dz7tWeHY6jIpe6fWmXLcC2AoJs46
         oqlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004377; x=1798609177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zbz6EoofHD6OQvi7T2H4k4Pty/YUAP3RyEz4DNWOnos=;
        b=MuP+4zQAqfdo64MJcibrNX9utwaQ3O/9GTkc27HjOC/FQ2e/VmIHItaKRGSV0Pv63q
         zZfT4Zd0XVddxxYDgIbDS0509Ro/JgJ4Gnupz6qrB/p2m7dOneAHHpr+iuaPH7W6jknA
         dgDY1GrF2H2NvnDZm2yFlbm5cF8JP06CBX8e1Ong+YqQU9+7+k/wiO8wsF0oGAQ6g7XV
         Gr4KjuiLNyFcsT3dddLxljd5XGb/oycR8UjQ1EsnkWkXzrD7V9T9jIjfz1JjzusnkWjj
         CTTkhJHJufjh247sB198N/8ARfewWiy6naPx5dDUU928IRV3ZVf49NHy8t4eL1Q0j8iA
         KqBg==
X-Forwarded-Encrypted: i=1; AL+hErFZYr0dpVQz2yEuIIZUqQsSLHbkQJUhM4xUh8nJutNgxEJI271cuCiv6Ol8OaMoOAZscn63N2PSdZcMdGswL8K1@lists.infradead.org
X-Gm-Message-State: AB4q+uEYkOB7J0j75hQObCkLdJS66KmKyyJbB1bwT9qcMOGsavXhOmic
	J001g4ejrRt630s0qNHN4gG0jOQ6eZxv857MGMVIotm8cKDkV/CKHTl/
X-Gm-Gg: AZFdTZdbLlG3T5qz9rJf913+U5h3Cj2uEKTvjiTgWLJff5yrIm3Bj+9DNskq5jJoYzu
	R9bJ08cL1Qm1Zt5wpWvn6uJPDEwacBsV8V8YLX5zP9gMHHwm2R0A9f4GEidUXlj+VVLaXhbG2ot
	PrAgcdK0oEphAmuMsmWOZivtwNUA/2j68U+43kaWsfbm6iQw4sQqpoMEyrXLB233HEyjHjJAqja
	9PVsNCK+hmm7v+rUPi6hcmnCirAasXks/4VqAP9wyONmG/dUC88p9BT24xfWcvoc6zaWaKz8Xfa
	l2acgonM4GPzC0piaRHSI0TTrtOXsQy3287wP2xdHFtn45A7W3mDyjE7UVyer2opCrEx44GV0kn
	umYLvJY2ZQ3+E1KzBBy0hR0SviIhR8nY6bwc3XpDWeFmarXHNz6NXylD7HKdBxi3tCEOvXhzaya
	95QkSASyNFU2Tvi54GBI0qbXo0DxOBLLeh8Dz7ARmeKpJ0c7OOjZf++MbS0k0F6PKcILEexgduI
	1prgxgqnDdmLsOHW9vg1n1Hg/cNot6wh9R1dce3oqm5/B2k/T19O0c0eV3uQcEiOpl1Qdo84xts
	Tmg6A0LFHDbP42U74tFp60a23jda1DDJ0uzw+razeU3uCxIdmuLdaM77iYNAufZOsT1TroSJ7si
	YNeydqG6xTDgPyA5eZyz6uV18eUVHJ+uc7hn8IluFjqNmQPZwJX4a5J1fM3GEJxcDPA==
X-Received: by 2002:a17:90b:2749:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3bbbb7d5318mr3176898a91.42.1798004376593;
        Tue, 22 Dec 2026 21:39:36 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a691f610sm21017520a91.0.2026.12.22.21.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:39:36 -0800 (PST)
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
Subject: [PATCH 2/3] ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe failure
Date: Wed, 23 Dec 2026 12:39:04 +0700
Message-ID: <20261223053905.184995-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223053905.184995-1-phucduc.bui@gmail.com>
References: <20261223053905.184995-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213937_773823_7EE5E65A 
X-CRM114-Status: GOOD (  12.57  )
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

With CONFIG_PM=n, probe() call i2s_runtime_resume() by hand. If that fails,
mclk is left disabled, but the devm action registered earlier still runs.
So the action calls i2s_runtime_suspend() and disables mclk although it is
not enabled.

Remove the action before returning the error.

Fixes: 2d90ecdfa326 ("ASoC: rockchip: i2s: Use managed hclk and runtime PM cleanup")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/rockchip/rockchip_i2s.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rockchip_i2s.c b/sound/soc/rockchip/rockchip_i2s.c
index d518362905ef..0791045bb790 100644
--- a/sound/soc/rockchip/rockchip_i2s.c
+++ b/sound/soc/rockchip/rockchip_i2s.c
@@ -836,8 +836,12 @@ static int rockchip_i2s_probe(struct platform_device *pdev)
 
 	if (!pm_runtime_enabled(&pdev->dev)) {
 		ret = i2s_runtime_resume(&pdev->dev);
-		if (ret)
+		if (ret) {
+			devm_remove_action(&pdev->dev,
+					   rockchip_i2s_suspend,
+					   &pdev->dev);
 			return ret;
+		}
 	}
 
 	ret = rockchip_i2s_init_dai(i2s, res, &dai);
-- 
2.43.0


