Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA89606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ybGqOgy3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRgvzIHq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u4AK+znKvwX1tLK5t3nKD399mv2DeCKlaAntx3Neumk=; b=ybGqOgy3x22shByCr8NsNAEKuC
	c+QtmUci0dZa+T+/rc7g2ex3wW+YOoultjxMtk4sMosOFQcS1crGLB/AiRS3TGlNL5WCssRW5so3A
	DhcYfnAEibCf7mSDM2NDClqARFD2wzFhPCw5Od3UN5WMZgO36yIjSj70IWmyMT10Iry7HfOciygO6
	seXf+E/gF5mYDRsO8ECXIFcDB9jBN7y/gKZDeGtd5Cc/n2c45eQw2whFIfphG7jKmRE0HvzqObjuo
	49MeuKs98AYsL7QKI0KWRNZlEffDMPuR2s0UUP6nmSJWcZPMMGVVD+0/yhxxPFZnSklvLx91DrYcA
	WOGSyn6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIzW-00000006St5-1fe2;
	Sun, 20 Dec 2026 15:38:30 +0000
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIzT-00000006SsD-3Wq1
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:38:28 +0000
Received: by mail-vk1-xa36.google.com with SMTP id 71dfb90a1353d-5f1d056da43so1217653e0c.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781107; x=1798385907; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u4AK+znKvwX1tLK5t3nKD399mv2DeCKlaAntx3Neumk=;
        b=QRgvzIHqiub0+OO8r6DWXVEPk7viam7B2Gv5c7fhJ1aLnXkisDzvmthmCJHj+VsUhT
         dusJVzYozDzqXs1VxqiW0uBG6snXMnZUqAmz2bUAxypbfA43UyfLPUM3R7OvVLYuQCFO
         InwtXQgzNxCm0n+w+UKHRjK0WKzvBCzFNFt4V+0N2+0tTHsmUItbI2K4NQQtBl6RjjnL
         NHNwaZfZkHsBjDO6og81thiv/9rop5OA/aJT8kuRGqSExJ2+rEclLoe84xNumZmO8O+x
         KLpfCHGOR8TDwqX0XqWinoQxSrgU9uN1JSm+L9oh2vIiy0eU6S+gX/kTiaSvri5d07Jk
         80QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781107; x=1798385907;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4AK+znKvwX1tLK5t3nKD399mv2DeCKlaAntx3Neumk=;
        b=tFyn1ZPEQto+zPA1en0bik3st9kjEkGln8jZOkRFapoyNdXHS2xw2JdugdBy/0EOhO
         UxcJct3NJY0/5vU3ClAoVrXBE7WAifllbotLcTLG38W/q2Ybu4+O/ZVVGhLzb1UBmj7A
         Fk/tgphT2BPSa3iJJia8tl/Ju90zz7t2z/VvCWeJa3DE2JF5VsUj1jfEMB7pcN9MC3TT
         Kij1yfrk/Rn7JLvBruZbJ7qv3zIM1T/HP3hyrbl4spoM1V1AwLotIcc5VtEi9/k6DxWL
         jkdoggCMNWSt+omA9p7c+GEkioQoBV6x3Uwc1VKtG2dKxW4ZLIdzDgziH9HOgqpWzEx7
         2KSg==
X-Forwarded-Encrypted: i=1; AL+hErF+2xtaPbk5WTYmtsObg/ByZ0+m0J1891LVdMQE7bqeF/dVs8Vwd964v/Y9M+Oj4FVV6VHE33wRoIrfL23+Da6x@lists.infradead.org
X-Gm-Message-State: AB4q+uEkJteH1q30Y97UI4ISZuozh5jAZuEC4o8eprWq5r7asrNUalAC
	INUSIQlPF/yb/DxQA5q4Fa++OZ4PXyBxZb1Am1VNMphq1PtBfZI6gqge
X-Gm-Gg: AZFdTZdHdu3tGA2qPp1dVlFF/rJ1duLafvx4znZEKYbMe9zAIWmts++H+XMKz7nTqh0
	AsnJ996JuQGI/m+NixFHhXOcLAKRpkWMeM3hE62e9OGvl6Hd2yG09cCRYec/lsGUy+RLs8OeYbW
	Sd2oiyErSLv60vu/7kmG3BLJq2KRQIJ+oYqv+Bu+s0n4mcPrnuCPt9YA67/Pvcr/4FMF4HIKXTG
	8jZJErRYJlZwlhzAHktwDaKi/s+y+tAPSXaRj/J/PQVWI0QO4qpDS6BnB49CVsJwYzW+Q4kmV8n
	NKw3R2JAFvXLZ8gFzfgNHsL0ojWy9Q60ZL41yeUKazol8NCyAD37BWZEXOQta5ulPLrvsR67QGJ
	IyhVMs65xEfjuSSMO49Jq+gVXBSmKe4WUJ6S8LKcUVTDRH3Q5N/E5+kYe5sO0sh3nVnNWCg2S9q
	gwOomAqttc2oquRZZt5ioWsPtE39gU0UfRXRQiodaIMZF2R8lCKa+6DAq230lMib0O45YIJmbFB
	er4uVuPDn/2RkJnMOIIedyywRMfMuefC4COFGWwRSbHIbQECthGPnpxMvcvCFzcsMspykPRziuR
	TcZD166lSAyv14zjek+PbPPUTZ/ObYkCMvNr41/wZp7/6rrJjMxQ8jx0EAT5rvoM1nH8zt+UbTz
	fYT3SVvkqhPiGOQsZTxbS05Re987M/067rznJhpswOeBdspPROaSEBWvyerCSQqGgegFVsHcAjq
	zMzCg7n2dhrsh5PfOchd1E9Q==
X-Received: by 2002:a05:6122:e22a:b0:5f0:464f:32dd with SMTP id 71dfb90a1353d-5f1d9f308ffmr1397085e0c.15.1797781106633;
        Sun, 20 Dec 2026 07:38:26 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9029133sm1207866e0c.9.2026.12.20.07.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:38:26 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] ARM: mediatek: check ioremap() return value before writel()
Date: Sun, 20 Dec 2026 15:38:03 +0000
Message-ID: <20261220153805.26011-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_073827_882700_B7D84FE9 
X-CRM114-Status: GOOD (  10.55  )
X-Spam-Score: 1.2 (+)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mediatek_timer_init(), if ioremap() fails and returns NULL,
writel(GPT_ENABLE, gpt_base) dereferences a NULL pointer.

Warn and skip enabling GPT6 if ioremap() fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-mediatek/mediatek.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/mach-mediatek/mediatek.c b/arch/arm/mach-mediatek/mediatek.c
index fd3a8834f..b3d22eb3b 100644
--- a/arch/arm/mach-mediatek/mediatek.c
+++ b/arch/arm/mach-mediatek/mediatek.c
@@ -26,12 +26,15 @@ static void __init mediatek_timer_init(void)
 	    of_machine_is_compatible("mediatek,mt8127")) {
 		/* turn on GPT6 which ungates arch timer clocks */
 		gpt_base = ioremap(GPT6_CON_MT65xx, 0x04);
+		if (WARN_ON(!gpt_base))
+			goto out;
 
 		/* enable clock and set to free-run */
 		writel(GPT_ENABLE, gpt_base);
 		iounmap(gpt_base);
 	}
 
+out:
 	of_clk_init(NULL);
 	timer_probe();
 };
-- 
2.43.0


