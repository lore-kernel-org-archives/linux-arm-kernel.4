Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7965606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x3Sz5lA9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5L6IwVG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hBjFFMvZ2CjDfom8Uv+IjXh0dU2Hpw8FaKPjxBSNBuw=; b=x3Sz5lA98JG1GJ
	vgY8rxbb0th1dEoJ5XvBgUeUxdLz0XR4Akyqi/ptBiBSZFKXKCvHiLrERrysgMn3elI0hK9qgjKIg
	9VH/goeRnOrbjIAva18Oof9/y97eyp+L4qNaH9U+Grl9iIVCqmVXXJ0bXPZgPK48/9B8qHXdGBSId
	bD+98WMkrsNcJifCvzsfdu31LwDV5jqQjxEJwaPGJCJv0Eqb9OS0LvoeLPpSN5TTRuiVqjI/3UL7M
	MEluxpsLGx/jxOqeDDhj2Ut76fO2wcESz2/LWMjqULJ+Nw4u6lf/aaln7NHjqtJ6/HPggv2Ya87lr
	32SloW3GUkjiLjjJVXkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRU-00000006PKg-1fX2;
	Sun, 20 Dec 2026 15:03:20 +0000
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRP-00000006PIG-2gYh
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:03:16 +0000
Received: by mail-vk1-xa34.google.com with SMTP id 71dfb90a1353d-5f1d7e6b5f9so960605e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778994; x=1798383794; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hBjFFMvZ2CjDfom8Uv+IjXh0dU2Hpw8FaKPjxBSNBuw=;
        b=I5L6IwVGWoJvNPxWesgypQqF6Y5jdgIwcY/jQpi9k8eypFbxWh622kgZHWrf3mesAf
         s7DIpBcbFe/HPWz1/bM9x4fC6NP5GjaNC79vF9ycIJphvg3EYlAO3fiqSbpv0E5aDKWx
         esCAv649Xeqlpqrn5hQGet7MeyiwbxYzWMXCkuNaEm6jWq2JbEx8l5KcJsU7jUVCz7eM
         DZn4wCe4vDEl/HSQgIT76+EfUlTX2xqX4pW8PxGZ1H3EZfskccc6ZZhvFEkvmD2uhrHy
         4eErG0wk6PyBLZRnjtrYwd6t1UgwfIwNV8Akrpq7dMz5wlnN8RUdfeFKmHEypm5MnSlH
         ldSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778994; x=1798383794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hBjFFMvZ2CjDfom8Uv+IjXh0dU2Hpw8FaKPjxBSNBuw=;
        b=JSX1tghmfXhcHtmt4xTq0qr7ssVwrCXlfrHO6R6Dd1dZ4VUxOekBPI7Q1KeCmF4h3t
         z+q3HQB8d/v7Q8UoJP1/40jKMZqZA4xPJX/vptL0G/xMcWkfbqHzj0UK+L+U+Vk2l42r
         8JUAUupLhSRimeUujHCMa7/isnJGgSh501tBpqBvyU95GRvb2gxdPekEtFG/umTuQbqC
         H++PAxJGif/igTNUktQHRmfaEMK+s62jlKUzJjkQABq9N+fe0/vVHOQ9a7Itv4ds6XVT
         LAeuoS2Xy6LjxxCwo7j5gJX2UoPrQXRALgA/v4elZs2XLK0cLof2v/L8sNIOuW8UirS6
         3nNA==
X-Forwarded-Encrypted: i=1; AL+hErGAdsqBHaY11D0zx1auMd1x/0H5ICbkHw/Z6/CZFeGy1vSr0Pwen6GFKUZpcTn93ZC25RhovxiSOltznr/IKL6V@lists.infradead.org
X-Gm-Message-State: AB4q+uEdJr2ph+0WbMvNNPFc4I7b753jR3R4uZepJjLpLUWH015pmbPt
	/EFZ96WvkGQ9+B6ZE0wZexQyrOe9yTQvzBAOwhKfubQTe0AuoS3PT5Sl
X-Gm-Gg: AZFdTZdhG8f1gTIWpLd6l+GJxPCO7Ft0Ksiw1fvMyoA7pml2nsWgj//2ODlxxNLAaP+
	g+ZY272rWF8WUUaS7OCRGQGigvLwBoY4TczuAZFyjPbk4l7v5GzLq1vPwi+8ODOVK79/X6Q7AL+
	nXEVeYyYChZzNoeN6cdZEtA3kE0N+4BvySQYJo0nncUFjJnsIzr6W6L7zLLyDRy3XeUKk2AvkCg
	yIY4XB+qKKWgWjy+s5TCnhF2NJ+covwHdQyKopyY9SdcTyvGj9H0SY/C7yN7JzRNIee9ZUo2vX2
	MKkoXkSPLjSZbjwUCjLSoEXggWfV6QPACKwdKORsMdJNvMqA0wuNCZmCBjtF+bxfMtK36tTi+xh
	rJI9uQM9OtSPHmOg6+KkUjVyLjuJ5NKeIA8kWcJ3hMhFnygJlHMB8gFwA2UUwM9ZvMc4cncoYJy
	I2qRC5bMM6oGtjItiXjhzOuzDlzzVGe5MjC+ND8k2aHN3/Xl6woXVr9tqv9UEjcWZ5uU6UvjGAz
	Xb+q9z/FMfqdFmLQzfSfjxkptzdQkZUXWExAE2A89LbxgDKLoKNMiOV6O4dRCXW52CesqeVO2hQ
	7FoWKOxX15usd9IfXBx1cVRBmBOpTK5e09gBMTboLmeHuLSO2tV2vUbOBzmf7YDvi5cwdVxUoZ8
	D89Db46cus8i063P16rcoXQPdgLIvDNBRQ8sSDpiiBkEO8z/1zwrnA3YIpaKDFr/cSVUMh4F9Hn
	nu91VlFVQWjZ1EkZr6lik2rQ==
X-Received: by 2002:a05:6122:3a07:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f1d89989damr1481087e0c.23.1797778994213;
        Sun, 20 Dec 2026 07:03:14 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:13 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 4/6] ARM: imx: cpu-imx5: return early if of_iomap() fails
Date: Sun, 20 Dec 2026 15:01:08 +0000
Message-ID: <20261220150110.17055-5-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_070315_689994_96C0ED37 
X-CRM114-Status: GOOD (  10.86  )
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

In imx5_read_srev_reg(), if of_iomap() fails and returns NULL,
WARN_ON(!iim_base) only logs a warning and execution continues into
readl(iim_base + IIM_SREV), causing a NULL pointer dereference.

Return ~0U when of_iomap() fails so callers fall through to
IMX_CHIP_REVISION_UNKNOWN without dereferencing a NULL pointer.

Fixes: ee18a7154ee0 ("ARM: imx5: retrieve iim base from device tree")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.

 arch/arm/mach-imx/cpu-imx5.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/cpu-imx5.c b/arch/arm/mach-imx/cpu-imx5.c
index a67c89bf1..00b85a78f 100644
--- a/arch/arm/mach-imx/cpu-imx5.c
+++ b/arch/arm/mach-imx/cpu-imx5.c
@@ -29,7 +29,8 @@ static u32 imx5_read_srev_reg(const char *compat)
 	np = of_find_compatible_node(NULL, NULL, compat);
 	iim_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!iim_base);
+	if (WARN_ON(!iim_base))
+		return ~0U;
 
 	srev = readl(iim_base + IIM_SREV) & 0xff;
 
-- 
2.43.0

