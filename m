Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC80B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 13:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ox5pasc/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4ulXnoF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8+aGh7gi477U6eMfRsJUWrUm6mtCrbl+HdDBKaL7wjo=; b=ox5pasc/KccCMGapBhmOTOter9
	w01i6rPhF8XNL0IP1KV1hm39BByX1d4KiD50e96NS0zt2SclCXPWOiRLq+uQrhGEHKDweyHUw5KwQ
	18wru7eEFwEHfmHxxCnF/GHl6CTuhhCd4rnIhj89qUwJoNv+ynNcYYQ54hY0AbZJ6DljQN/DxT4t3
	gMeOUVXFMxX2tm8GluGZXl5equHL15S44+PC2i5OtTqhjzuErGAwxxjNXez4MJDq6QrLim+Wb4C6J
	xhb4IZqxuF7fhPl7et7k0cBkJiiW9rV2wE+Sd37zH4v4Ids6nwzm2Ddgs5u5gsiHVqvicmZIAdqQD
	3juU7FOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGyp-00000006FSF-38Lg;
	Sun, 20 Dec 2026 13:29:39 +0000
Received: from mail-ua1-x92f.google.com ([2607:f8b0:4864:20::92f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGyn-00000006FRl-2Nc9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 13:29:38 +0000
Received: by mail-ua1-x92f.google.com with SMTP id a1e0cc1a2514c-9851592ada1so624701241.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 05:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797773376; x=1798378176; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8+aGh7gi477U6eMfRsJUWrUm6mtCrbl+HdDBKaL7wjo=;
        b=z4ulXnoFzfRTafbTCf49SBxF9nAQp/jJ2pJ2/tuMK6c3x8zGTiuZNfhmuXRWBIqPZb
         xp9NEMlOIsgggMGtaFYXrMltazwCFAOUiC8aqpIZpgl+18PCx31FcruA2JlL9TWzAc8G
         BBEsgv8SQqSjRaMqVC3dh0gTBCCzSPsO5RTfv5V62LtWNJsr17djI2eCcz+6mHT/O2dC
         yEIoWsWPFuMrtPvqAVox16mXGoMBKaMbtukwNdAMdJ6Q9D8IrFJNyAmqjbuWHni3Wjql
         3Vbp7bTAu0kdC1IsXDUT1+TgGcjHUUj6ae9S9Zw2RneA3HUuI0DruhbBSEiDqPWxMT4Y
         3ioQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773376; x=1798378176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8+aGh7gi477U6eMfRsJUWrUm6mtCrbl+HdDBKaL7wjo=;
        b=DIYMsfX5dq3fE79XouZDZou8zbdLgMRAO3Mcbb1EDHEjyTfCJagnd5Ps51R5oKN6WD
         dlxDUK3aI7W4fRQ3Iu7ckQc0c/283V4iIJF3jwkw6tatSmWLFCdKpJ82NhCzXMiI1+eR
         wqb5s2asbEe6ozfYdCmptCPZNwI6EXC6mxd2ayMfRHsevCFAE4wrL6fi0RHcMY4e4DTb
         7HkYg0mAB+9t+Bf05N7+m+jpDBBY2tQrSnGvyU4y+ooQWkm/2el3UwF40FDVD7s9suNr
         AhWIqFg9WccGwAcCqNr74o20BgE+vR2cMDbcZcD5OJ1p5HACuL+J1yi+nyFp+DyQsbAE
         vyXQ==
X-Forwarded-Encrypted: i=1; AL+hErGw1+IjzFb1RPysGbE+gJH1n82i565NbhJMYZiRdQBrnnPiyvZEPSpo1Km8Ctympbm5o9WPtSYML11y8Vim4tQF@lists.infradead.org
X-Gm-Message-State: AB4q+uHTVoHN34HWl3K3aN7elQqtyePqJ9C0rTgbjniS9R9wnJUvfKM+
	vWjmMD85AjAOvKYhZANRAb1XTcPmzLDg00Z9wj6Oze0g4b2rw67nbOuy
X-Gm-Gg: AZFdTZflGVpZW/6ExdrsqHwmil5t5dokPu5MK2O60JQzZ1nI/6Q23AK+xHxoHJdLCAg
	JKSAsssjOfAIaU8lEAfy1NpO1vIEeSdq6s7pw8wLjC89Kst8akmA+9RbXxOwUmIGg15yFrCcL7b
	qRhrKRq0STXyqmnd5diWGI59Xl9EnWJ3Gydd6bHlbBmD+ZX3NXFGw5fsASy64h7fk+t1tIVMHZB
	iKXMFf4DY/yCxnCPX2ujq2aYpEI61ndxa5v9ytb2n5gqXTXLvEsSHzP2xo8Be4IfNJjkQkkQmBe
	BbNMx4SXV3EskJjRrRWu1vsdgKD+UcQJTJzimA3lO5BwHM0hS9E5n/PkZKsSjsagZ838S5jt6d0
	s7JNc1RPNIQI05wI6EtziII6c6tByoX08JwYXO1iseCDO4ztN/HZ8y28upqE2zZ+L9cghLFEulX
	y3jeifYBNIuSKzj1TcSXusSrSP6raTFmdckAdtj5ti0IR+3XOYDtnZiiXkzCotZJBu2ePC/8tWK
	JUM/WDCNi276Xedi1Bxh0xRfckLdzZFjgP9oZDlHEzzGQEzzMshfY8b3xs1irC8rRrMMvhAZCSD
	9KjbJ/yKJCGwuvfLfuGkvQUe4Z/P65MNi4B3uGxC0z95cnEHsCbf8Dt4CTVLvR0f6umRfePZbpf
	2YQMC8JzuP5vapXnTvBIhncoWkqZoVIa1Xvw4dD9B3ZtUIc9SEPB5tbdkhZOIac8aSPG9+vDqkX
	LWmRy1tmgHwzzfROFHQsbBVg==
X-Received: by 2002:a05:6102:2924:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7dd9302672cmr729242137.10.1797773376205;
        Sun, 20 Dec 2026 05:29:36 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fe0sm1096366241.11.2026.12.20.05.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:29:35 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] ARM: imx: mmdc: bail out and disable clock if of_iomap() fails
Date: Sun, 20 Dec 2026 13:29:21 +0000
Message-ID: <20261220132921.11273-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_052937_611725_336AB883 
X-CRM114-Status: GOOD (  12.60  )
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

In imx_mmdc_probe(), if of_iomap() fails and returns NULL,
WARN_ON(!mmdc_base) only logs a warning and execution continues directly
into readl_relaxed() on mmdc_base + MMDC_MDMISC, causing a NULL pointer
dereference.

Return -ENOMEM when of_iomap() fails and call clk_disable_unprepare() on
mmdc_ipg_clk to avoid leaving the clock enabled on the error path.

Fixes: 9fbbe6890c88 ("arm/imx6q: add core drivers clock, gpc, mmdc and src")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/mmdc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/mmdc.c b/arch/arm/mach-imx/mmdc.c
index f6d993b9b..4acf5e9f3 100644
--- a/arch/arm/mach-imx/mmdc.c
+++ b/arch/arm/mach-imx/mmdc.c
@@ -560,7 +560,10 @@ static int imx_mmdc_probe(struct platform_device *pdev)
 	}
 
 	mmdc_base = of_iomap(np, 0);
-	WARN_ON(!mmdc_base);
+	if (WARN_ON(!mmdc_base)) {
+		clk_disable_unprepare(mmdc_ipg_clk);
+		return -ENOMEM;
+	}
 
 	reg = mmdc_base + MMDC_MDMISC;
 	/* Get ddr type */
-- 
2.43.0


