Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041B4606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 13:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ofNNQrgR;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=CPZ6WP5v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+EBTWIeYkdlza4UQXiABRH1OEQ4eob2No/z4ThUJA70=; b=ofNNQrgRTGeqbNmIFfAF/w/ByR
	fPwOotiyG/57rISm/x99qlzJzLpMglfMTNoG8gfriDCnh5mjY20n3FFIAqKM7DMo0SXaJMtLD27N2
	mbq4vdhJyYipl0fhYOT8kM82iSTbtZ3xJJv97N47KuF/D0jO89X5YMXBIiyP6d3L4IK1TqVdXUmlD
	FjSWyv7hVW/M64u+z4C13CefObOpF/Z1R6Yaw1VkKP5/yeTrtut48xu35I2tRU5xbCu25xYON57Xh
	hEhsL2qzGEdGo0ZOO/FlcqXuJniwR6aFaMM7DoBEIPBi8w/1WhM1vzwvpm/u6VdRbYcXKEXYOQZPX
	OYcSMqbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcN8M-000000036wV-0roe;
	Sat, 12 Dec 2026 13:27:30 +0000
Received: from mail3-relais-sop.national.inria.fr ([192.134.164.104])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcN8G-000000036ui-4B9N
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 13:27:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=+EBTWIeYkdlza4UQXiABRH1OEQ4eob2No/z4ThUJA70=;
  b=CPZ6WP5vzl/AyUlY7TjufYQ34mzoIOj3WOuAlKgSCW0XiV7mzJRnKn+E
   CzD8qHTyCraYhwGlfVt4SVp2uoLE0yUErq5yhZCXhGFZjLcKgBiojlmf7
   7sTuH+gp4wQh2hKk4wVTz5s2VBpkrkiruOHpwDNWnlU2JtbfR+YWJO7xm
   A=;
X-CSE-ConnectionGUID: RKmouK3oTzuTJCyxZgU2bg==
X-CSE-MsgGUID: npAotpgnS6mAYo2jBNiVKg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=Julia.Lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,96,1794870000"; 
   d="scan'208";a="165493483"
Received: from i80.paris.inria.fr (HELO i80.paris.inria.fr.) ([128.93.102.196])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 14:27:18 +0100
From: Julia Lawall <Julia.Lawall@inria.fr>
To: Daniel Mack <daniel@zonque.org>
Cc: kernel-janitors@vger.kernel.org,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: mmp-sspa: add missing clk_puts
Date: Sat, 12 Dec 2026 14:27:11 +0100
Message-Id: <20261212132711.2610198-1-Julia.Lawall@inria.fr>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_052726_511259_841BC459 
X-CRM114-Status: GOOD (  12.17  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the non-OF case, two clocks are gotten without using devm functions.
Add the corresponding clk_put error handling code, analogous to the
remove function.

Problem found using Coccinelle.

Fixes: fa375d42f0e5 ("ASoC: mmp: add sspa support")
Signed-off-by: Julia Lawall <Julia.Lawall@inria.fr>

---
 sound/soc/pxa/mmp-sspa.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/sound/soc/pxa/mmp-sspa.c b/sound/soc/pxa/mmp-sspa.c
index 8219464e4384..9c6baf496e03 100644
--- a/sound/soc/pxa/mmp-sspa.c
+++ b/sound/soc/pxa/mmp-sspa.c
@@ -520,8 +520,8 @@ static int asoc_mmp_sspa_probe(struct platform_device *pdev)
 
 		sspa->sysclk = clk_get(NULL, "mmp-sysclk");
 		if (IS_ERR(sspa->sysclk)) {
-			clk_put(sspa->audio_clk);
-			return PTR_ERR(sspa->sysclk);
+			ret = PTR_ERR(sspa->sysclk);
+			goto err_sysclk;
 		}
 	}
 	platform_set_drvdata(pdev, sspa);
@@ -542,12 +542,20 @@ static int asoc_mmp_sspa_probe(struct platform_device *pdev)
 	ret = devm_snd_soc_register_component(&pdev->dev, &mmp_sspa_component,
 					      &mmp_sspa_dai, 1);
 	if (ret)
-		return ret;
+		goto err_reg;
 
 	pm_runtime_enable(&pdev->dev);
 	clk_prepare_enable(sspa->audio_clk);
 
 	return 0;
+
+err_reg:
+	if (pdev->dev.of_node)
+		return ret;
+	clk_put(sspa->sysclk);
+err_sysclk:
+	clk_put(sspa->audio_clk);
+	return ret;
 }
 
 static void asoc_mmp_sspa_remove(struct platform_device *pdev)


