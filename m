Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E0C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pWZZG+Sp;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aEbHSvmd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DTM8wwJTbAUFBmBwg1eWEYsP71OB56QK0T+laMHbup4=; b=pWZZG+SpYeXsnn7L74vjtPYh9t
	b9yraYzXATynBuDfgG7EIl/4hhZBJ/OEqcTG8Gumt9uUfIjniO9EaRZzRs4sWNDN+w9aBGvPzmiER
	7Rhoj16TdjdKO7XDClaXmUCJfvHsw9kVz9z81NiJbePYBTY6aoypssUK/evO3ERI5t44Q/v9b/pXG
	PR4hM1JoIZKTBhSLMQz0HHQzFMhocM88IPM/6egh6czjToKjTJvg9Ho0vaP9HZpYC5lwPfK7SOn+/
	c8+jEer0vq69JW0XP/WRLtw1zybZJetU9O+dcfZBg9GHWA74TBdl7Qjgd2HYyQhtPqC39mgDNfkH5
	umSmKlhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUiN-00000000gg1-2fRM;
	Fri, 04 Dec 2026 14:57:08 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUi9-00000000gbS-2KGe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:56:44 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb61185057so5898675e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 06:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796396165; x=1797000965; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTM8wwJTbAUFBmBwg1eWEYsP71OB56QK0T+laMHbup4=;
        b=aEbHSvmdlEDhQ7dzlpJ3687FEILWv2QQD23nilVwh4a+DtbDUw+CWNCSds53rHSapU
         pL6zKH8TTtEo2dhsiHVOeehpsj0fBSZOHNinbsFrwv5yImcczZb5hGgpQGHBXiBg8oi+
         SqkaKtZQetJcjuHZS9Vx4VaZwvm4P/NBtd8ps=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396165; x=1797000965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTM8wwJTbAUFBmBwg1eWEYsP71OB56QK0T+laMHbup4=;
        b=zUORe82KSOmJp0QJORETzrRMyFmcAJwAIx+cEicIRex9PnWCPzmIYIOR1NCrWeAbbd
         HgGWIoCYJ7EfmpBzgwTdSpzrnb/v3JYuUV8Qf1F8WDjy/xzR2LuRNhf2qtrFEg7K3uNf
         7D5pJhlxMSazKsJfB9o/2Y+uRImk+YZ8Q4wdLi0699F7s4fruanUZ5HRQ/H9BX6FrH/Q
         crPGBYc4ILEq3gbuWk1x3uMTtZam7j7MyVEEVyFdqlPBy/DpsUbaszrOSvIiX9Ow8CjR
         ZB5ye5j3yGGm06TV2Gi8wukeiMkUAF5akd/vs2GKQQXs3kvzE7EPpzciwJAlL7DWpbCQ
         PEvw==
X-Forwarded-Encrypted: i=1; AL+hErHz5VungM1MYlXutycm2XU87k0TQiaEsj/BvdmoaNR5pEZJ9e3D9K2e2LpHfSFc/OCn8vdV7DtGAhZeI5OKOyuo@lists.infradead.org
X-Gm-Message-State: APuU4Z9Eqh8EzHYKaQ8m/MvccAXzwfqUajvPHlOHoVmi5s2JWYja74Hn
	5rCVlvCpwNHwh4rvCZHssP9osZucoh0G9adverNQJiWV0FtNfXvHkKkgNQLUszudcoU=
X-Gm-Gg: AZFdTZcoKmL7CfUbTlBZuX8gKPBqk0laj8nNWnQG9LfmGfcnl/AaW+nTtl9rTmzgPkg
	ThpjluMYjE0QFJ4q0/xL5rXZQiDk1vqrLSiEjM2nevfTqvrsQ66cNfd60V6AkNE2SZqnUsJHCSi
	MNNXqKJYw8BtV1lVSeW2cz936SC7GavQXh04crEiIgFVL4oxi75OPvsptqKlCOy8dgWdP5PzuC2
	70mPTD9ZuBS1imrV9VzAOmyru77GOo/ju/BAviOTMfkYtzpRqA8v/uBtL0cYONOhDp63Xttkcrk
	fHsvaEUo7+4sHGNAr4aBSp+6b1WlG4xdVJw0tWq7K4RUZnYkmjg8I98CMwp24ZsECKW9Wn1E6If
	VyLmcGlvbF7GFaLoSPRebL9gE3QHFk5E5ai0m4KG4kTv542t5xDG0vNvTGMMhxn49qOOVtSF1bm
	OJ6CNSO/rJFtRQ6adgzLQshAo89K82IZ2EMbGh+kvbe/rklBCHQdLaZM5mLB51coNeWMH64w+dM
	Rt9VZLjtvQ36GOyzPtrS3OShUbw9DE7/dHzNZL5chAYMB0rq0EhW0rMdM3rVNMkt4UjTF04C9lG
	aYwQ87yJNAxELn+FkFZIpVVeEOJ0j1l1RuWZS2wkLOUP90zc6LaBlOmYg41h+TJM53GYW4MJw0y
	NCkeokbY2O9S4unRRoh4/icTWc8TlkEEnuRwHfKhSL/frKIMbz3VFLk4woabRbtXjGv92FGiF+C
	2BU+wqMtlPtxXXtIwRkUwIJu0Xug==
X-Received: by 2002:a05:600c:621b:b0:4bb:a5e1:8288 with SMTP id 5b1f17b1804b1-4bbeb87c0damr44132565e9.6.1796396165044;
        Fri, 04 Dec 2026 06:56:05 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm155657755e9.4.2026.12.04.06.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:56:04 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: linux-stm32@st-md-mailman.stormreply.com,
	linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	linux-arm-kernel@lists.infradead.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Michal Simek <michal.simek@amd.com>,
	Sven Peter <sven@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [RESEND PATCH] arm64: defconfig: enable STM32 RTC driver
Date: Fri,  4 Dec 2026 15:55:50 +0100
Message-ID: <20261204145600.699013-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_065643_298720_CFB45EB2 
X-CRM114-Status: UNSURE (   9.77  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the STM32 RTC driver as module. It is used on the
STM32MP257F-EV1 board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..40b5c4990c4e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1389,6 +1389,7 @@ CONFIG_RTC_DRV_BBNSM=m
 CONFIG_RTC_DRV_IMX_SC=m
 CONFIG_RTC_DRV_MT6397=m
 CONFIG_RTC_DRV_XGENE=y
+CONFIG_RTC_DRV_STM32=m
 CONFIG_RTC_DRV_TI_K3=m
 CONFIG_RTC_DRV_RENESAS_RTCA3=m
 CONFIG_RTC_DRV_MACSMC=m
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
branch: arm64-defconfig-stm32-rtc

-- 
2.43.0


