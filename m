Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A565606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 20:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1LV/auEr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Br2IPRUb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yPZ0MREKxbIrS8yhhGd3rrEmDFXWZ2pgnv4nrTduD5A=; b=1LV/auErut7hZ7
	gFXuQAezijiniRrwNmh/ImxZ4ro07dHSEJWUt+cCnVVEVHsq03i6vpRwEwEOK6theaYkFWFHbmHAI
	BSdI9hoHr8VN23kbagw7rjeNQlhnO4unLuD+UTFyoCz+i3sWiyDNZyib0X/Ysxn14DXdBWhjUFwiY
	mtjr+A1haM/f8Fz4I2HkRGSD/ODynsvKCXpuvAZ6ahIvm/Sg1THfmL2MtUr/Ma40EO7fS7LW9iANH
	K2VWvG+d+eB45/1D/2vH3WOa44Fm2dS5X0QFYWm8o6j5C0XxYMN2jQ8JJB9xHI5UXoIqADxngp5fL
	v1IO+1nntornhINI/6Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf17P-00000005Jv8-1M4M;
	Sat, 19 Dec 2026 20:33:27 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16j-00000005JYA-1DtO
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 20:32:48 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so28101475e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 12:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712364; x=1798317164; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yPZ0MREKxbIrS8yhhGd3rrEmDFXWZ2pgnv4nrTduD5A=;
        b=Br2IPRUbXJn44QHmW3sTpvIMe7pFBJICr1yE6+AR3ht8n0EualHslgLxDCvUCSvAw5
         90dKku3ppv+lmCTt7oFhgaRi6x3vO7E/nB9q4EIjXHWhpCKssbPnOfvBftb2NRrHJ0Y+
         pr5FSnN0oCTDDWPD+4stP8KV96qT7DYNtnPkh5LGdsH+pREPgZ+JeiHZm38ZEPfEhU5f
         P6VYUG2gI5fF3ST3STKAL2tFPYRJUIhxOBNdkt3xRV4LsCOr1yXiCJz/rNJhW2uUhQPX
         TPxndDiIo9m1XrAwJ5XNrcKJspvzFS1otRkua08LBo8BNxesF6O+RyAwhiF7jeOWD+Fc
         Th0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712364; x=1798317164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yPZ0MREKxbIrS8yhhGd3rrEmDFXWZ2pgnv4nrTduD5A=;
        b=Utwkjfpj/n+IaPLJN1Ua7cGMgnlo+7bdYAoWvyPTbr3S/888BDPvnocxrV91IQz4or
         +/BF787QW+YuvnCBhesm75o0j/1NRuQG7UBcrCE33Iowc8nnajCSRYiUTAi5SmEIqzw3
         H0J+I/gCjiXG5byCFEfa8IVRhEaTPBMPe/ZHIorQzmTjG4eXQKvF8EoeQetzfbZyDUHf
         EX5ruOAqr4X/FElueDmvXb6MQJ3k9KWWI+Np+Pz0F6XLSEFo5N9KrmSf7kCMh5oQDb+T
         /q7mNrWAEYAmEBnvEFZvuocOv41fjtOlvR+ubBdv8OaX8F/WsUKrmhThVdyBgST7papH
         J3RA==
X-Forwarded-Encrypted: i=1; AL+hErFX9yEiYE2WfkRohNaETyel2wQH0qUEsOK1GqcRe9dZM++OBR6llsPZRSZ5p70zzdXSm9KwtqsjG7FYgrgRfXCk@lists.infradead.org
X-Gm-Message-State: AB4q+uFDYD7etkugkBeMNMw0JxNsbcU2w4RZebNYTcJlmZVHKknCUB5G
	eo5j6sGnjwrWrind+B+ByTpLSCCzodLUGEJKAnQG3EAfoJQYytHVf15d
X-Gm-Gg: AZFdTZdqgnKP6oJyOvSB3wlg9t41Fe2SeKGmSG4+ZkUN7g8xDo2qjsYXeZaX36qDk/r
	qs3HMiIFk4CgkJIgfLKTJA4XVzq736lyNfwAWQfUyli83eBHZ1DtDMgPONU8MG2Ln7leQSEd66o
	e2wN466xNpN3PCY738SENISFE7+G/MrGwne71L/p9nvfsvfWsHGI3i+/+ZOmyGAJtnHj3rOuubA
	ss4hUa0aHDQIZJPQ/LBKmccmjgwmKRGYwohCeiXMWoShiI9H3+bjU7LczGnrTx4S4dQy8kQCtLk
	9KVv500w6nniU/xC3/5XVnmyv07rlfmyzv0fl0B544NOHeBO0subUsI0WGLP2KTgJyvcTQl0NGE
	TCas4MSvM4dC6c74EbTXcsaOBlJLFzuqCU7ABP+BnZtHFBe/OuWCuWi/BJxaKCuiLMb3Tb8VOR7
	yZpfF/ePC6OBD6vSruew7zec+J5jXJZp7+wb2MdnXqYh5rakpDBsKcZTcsIVTy8ye3N7ux1gimg
	GhOyoG1DyGxgQpwoUpv86iTkfGCBZKkRTdgV9x33NWIaLG2kwJkvjVLWf6nTsABYQIhK9qG0vzy
	1TS4fSu5qD2WdVYhC9w5ck099GCsBOuJPJubZnFNJxd96fFdbZhr5XgbTmZeBv2zxGWPngqKlDw
	uQ+E8+lwHJfMacZOyLwHalkWthsoXYDKeMdlRavKewCEYPIn9D5fd3YglMxcGdMvY
X-Received: by 2002:a05:600c:a41:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bdb25402f3mr44761615e9.10.1797712363625;
        Sat, 19 Dec 2026 12:32:43 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:42 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] arm64: defconfig: Enable Allwinner A100 audio codec as module
Date: Sat, 19 Dec 2026 21:32:09 +0100
Message-ID: <20261219203215.343285-7-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_123245_579212_A9834F38 
X-CRM114-Status: GOOD (  10.22  )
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

The audio codec embedded in the Allwinner A100 and A133 SoCs is used on the
Baijie HelperBoard A133. Build its driver as a module.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21c..b21a453d6df6e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1138,6 +1138,7 @@ CONFIG_SND_SOC_STM32_SAI=m
 CONFIG_SND_SUN8I_CODEC=m
 CONFIG_SND_SUN8I_CODEC_ANALOG=m
 CONFIG_SND_SUN50I_CODEC_ANALOG=m
+CONFIG_SND_SUN50I_A100_CODEC=m
 CONFIG_SND_SUN4I_I2S=m
 CONFIG_SND_SUN4I_SPDIF=m
 CONFIG_SND_SOC_TEGRA=m
-- 
2.56.1


