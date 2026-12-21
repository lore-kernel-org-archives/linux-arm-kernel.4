Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BF4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 06:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fQ1fJlaT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkglRS+v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=; b=fQ1fJlaTxICvmJ
	j+tCs9GP0OAHjUb3fPHlc0c2mwNPxd7XN0b67tQxeEy2UoVETY/7fLkXMe0vvGYDDgumFJphj3Oik
	vtH4m61IqgfKfcmgEcqxlykhp0Au9WPAys71nh9rutC08njoiKjbAICFgbhHobePMq/KtEB8YXJOo
	vbnwR2Ie/ogTmszMOEqKX8TQCJkfI4EBQ3SbWze/cO53tR/6DTaBFQp0ibkmwkm+a4Ityzw+kxA26
	P8lhT7vqUDXGwX2noZfTnPqUHK/Co2WSEdekQfVemFkYLI6y3/uv4v95Q+v0kWvaS+2vq3aA7kj8V
	7zW8QLoU3sFDpU3nTDzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAa-00000007IUk-46Ce;
	Mon, 21 Dec 2026 06:46:52 +0000
Received: from mail-dy2-x07.google.com ([2607:f8b0:4864:36::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXAS-00000007IPX-3T4U
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 06:46:46 +0000
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-384caecc2a3so182414eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 22:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835604; x=1798440404; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
        b=vkglRS+vFCAcljzG08Wi9i52kQHsk2Blp5oxrZb4ErFWTVkOxNjHgtdupspR9CmqaY
         srd6po7VQhw6IV70IoQaZ/cScRe/gCwLF+Ejz8YmyC9Zo1A2kZdTwt0zc2CBObsw28vd
         BPvifoHJQPNW3XpjO5DI+G9QTwms6eKdTqlkcRKrn59jUBgms0w3OYEuOeVumAWhmnSa
         mS/8+TkbHmcUB2TdP0asTjGePyJOQwiqkff0wISxy9C4iCuD/mQ6RmVKGnsfYguLAHSj
         1RV2KDrK3NVW5xM5DCxfvFgkso6QPQJ8MRrs+hMV+Zp87uUMCZfF+9a+dvAidZ0J77p+
         ufrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835604; x=1798440404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
        b=VRDELKkdFmKEkTE+6pARN5CUuLMZoZTuTWajpJAbkslCUHKzNqA+9rNZMf/KcSmugw
         hu394XYN4Zvn9ApWz5LPffTWiA/Mnv8UWja2LLhEGQ6vpDJexKd9YspVfxenUXaaB0b1
         VjyNfmsOBUoulUXNCaxkw49lqO9OWWZWYNNYbqvgfwj99WzLXjUiZhGJC0G0jMKIca5M
         v+dfBE7LpQgraqXse4JCvW/gfuHC+SZh23GsMRi6LyGGmyowy+YECbULAyMaC7ZucHDt
         ESCfFOwzFfh4hUIKif785hAOCcHrHI/i3buV1KR6EPJIf72eOSEwuC962g0IScseuDZy
         fluw==
X-Forwarded-Encrypted: i=1; AL+hErHNZ3WnEi60L+HCy42V20ydk3zSIFGB94aQWDm4aiqpefEdK9MhiYNzdwCrj3MUTfdNXR8QacoZ8/nvyZJvML7b@lists.infradead.org
X-Gm-Message-State: AB4q+uH/+uo8KrFZux5GH3BDTePMArzUISeUU98b/nt5g9C5xR1doTYj
	vVeVV1h7ejDY/3JE959u8mWpHBaPskfLI9rkP3YYs/ROIl8nHofNrkLt
X-Gm-Gg: AZFdTZcye12MPlE5Wy2v8sgnTiSKjkLCjltg0SbbXcf+emiAiogz13Kc8c4/apXsQLf
	VISY9FV2LCB3yheIgJSDvVA0CJrj60gXOjwDOP5HuBGoUJ5Fk+bURgTufGjAq43QZiyJgLR9JwV
	UfLPAn0RjxNMp3SVbmqnYr8SLrkYRkac34DacCgT4W/pLg3AE6V+zs+y9I9uRRJEL2w9nsA9B+O
	MTKgmZwiY/oh9XpCMEMPd9HIEttNPIq4CN7l2+MOkbn83jiy9p9yhT10NM6KkduFGs4IJAtXXbD
	MBCatYzho0X3hBOV7ZKG52JGqw5d8v+HPeJy+HFAtyOJ0FZ/ykCvPefuIkzhMjQL20jOZu7ZVxA
	Mjwt3GH/kcUgem39GDnuQxopZGqbazVAwYYXAIeB4QjG4DJq4H1Z2eoNotPMwpjJufrf2EH8zsd
	PZ2X/HC8j4LzXr9609pomfOzS8mbWtrWBXUw9TBZ5cPuNFEDxx7zqu5JLoGDUssbCCSWaIaNTcC
	IOJDmWfMTSdGfnaOM8RsmWmRrZUlGwSWQ8MdcuLewojgUXGPoOAzGPG249lJ+MaG82DrT8BAU29
	wp5UhDHYC/TU4YI7A2tbf52SBoGRGv0/RKNdP5EvTozI7QUzFG3abuIfCcDjL1pBIvs=
X-Received: by 2002:a05:7300:e402:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a99bfcd23mr9062597eec.0.1797835604105;
        Sun, 20 Dec 2026 22:46:44 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:43 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vasily Khoruzhick <anarsoul@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] mmc: sdhci-of-dwcmshc: Report the core clock rate on Rockchip
Date: Mon, 21 Dec 2026 14:46:17 +0800
Message-ID: <20261221064624.129757-3-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064624.129757-1-li.richking@gmail.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_224644_871048_7314912D 
X-CRM114-Status: GOOD (  13.26  )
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

sdhci_set_clock() calculates mmc->actual_clock from the maximum
clock and the SDHCI divider. Rockchip DWCMSHC ignores the frequency
select bits in SDHCI_CLOCK_CONTROL and uses an external clock
provider to set the card clock.

For example, with a 200 MHz request on RK3588 the SDHCI calculation
gives 187.5 MHz (1.5 GHz / 8). The clock provider selects 198 MHz
(1188 MHz / 6), so the MMC host underreports the rate by 10.5 MHz.

Read back the core clock rate after re-enabling the card clock.
Keep actual_clock at zero when the clock is disabled.

Fixes: 08f3dff799d4 ("mmc: sdhci-of-dwcmshc: add rockchip platform support")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on a TL3588-EVM with RK3588. With the same DTB, compare
/sys/kernel/debug/mmc0/ios with the cclk_emmc rate in clk_summary.
In HS400 enhanced strobe mode the requested clock was 200 MHz and
cclk_emmc was 198 MHz on both boots. The reported actual clock
changed from 187.5 MHz to 198 MHz. Reads of the same 64 MiB eMMC
partition returned matching SHA-256 digests.

I used OpenAI Codex to help analyze the clock path, prepare this
patch and run the tests.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 66ce9d049ef0..9a649b3f5fbb 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -910,6 +910,7 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
 	 * which matches the hardware's actual behavior.
 	 */
 	sdhci_enable_clk(host, 0);
+	host->mmc->actual_clock = clk_get_rate(pltfm_host->clk);
 }
 
 static void rk35xx_sdhci_reset(struct sdhci_host *host, u8 mask)
-- 
2.43.0


