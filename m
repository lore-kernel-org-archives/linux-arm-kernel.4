Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72A7606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cdJtRrbG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqZgJjZn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=; b=cdJtRrbGTTBzNqhJBHC3NHzL21
	8BSjvynH9Oa157YFZtplNfquf5MVYFpcPfBzG9OwzkfOgVQuRqohWUliJFPfOcGKwD3jGVrOaFG+c
	rll3Gkg5+mFS75C3SQ4Y/Wriq67DgzhDwods+MWocoHW7gEAK//0goD5kPzzome1CDhCZ5m4VN1ys
	CDUZKowWoZXNFfbGZ6pLWIlEb4HPdXuwyqHBo3HqAZw9BQkC/MFLMGVIQhYfkWEJO+G9YsB+vf9Cb
	qA9EO+K2pC30+JNxRHet9BFURzo8wRMu8pPG44P9b+1m/xHzO+jjWmiUIgeEQZlmKGaq/UOfcDQ1E
	mMy/0V6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBx-0000000D3x0-0i88;
	Wed, 09 Dec 2026 19:19:05 +0000
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBn-0000000D3jS-2OqG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:56 +0000
Received: by mail-lj1-x22f.google.com with SMTP id 38308e7fff4ca-3aff917a861so11436921fa.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843933; x=1797448733; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
        b=gqZgJjZnPXe9TtbPUHXulX8WeBX1BMOBN1OjEdvFQHz39I8vKLOL7Zef3jPlsQjZoN
         JPJImFMFSq/+ZB06ZG62joSFsgPPlZuj+dnhvuEUk08vEhDQhCI5ZiJYApXWZ80zda2B
         0mxSICEeZipXUGPz02fjKkGGrnLF0ctL2BdojYdKzTUVs7OcVvE2W8nLMVAsD8sgBT0u
         0+U+GM0aMmOxpTTFC/WKwzuFSV7UoHTU+OuljusUuVaLluCorz5WFITBi3m5ImQllFkX
         dIfPc6HuKTXnJvbf57DGsyFvVZZJbr7Hyr3AHU2HLeMGH0H3+dTT0+9wt4ewKLdqU4U0
         gW4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843933; x=1797448733;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=epTEJR0uALUAyct1kWYJe07ilcEHpbfYB2iSLn721GA=;
        b=O/FpdcDbHyKGxAt/sPCP7mt6OiSJJsqSYDVUcTgcpPmBRqDT76kweRL7HDasPMaiTA
         rZcmFdEwwEX7phGtnldVrq0/BmYlTP8aGSt89wkbW+i3DQHURVvLDlM+elwxALPFiOlT
         +RgfK/p9ZjCW5mksacerl4tjuEsLAyeK9ube+0DW++dR28EnADd1v2DGUcxLVkiY4GTy
         sZq3hWkupjqQRH1AlpQKzGiRiWaZuhHbjhgWU1wwcBF6SAK0HRE7b8EnIFVE5HtDQkN8
         1SNL8gt9VGYFuITflnGRDilyHSXyCD0xtxavOO0xIvGVcmwIOfHUQiku9NRjHPHw+aH+
         jX3A==
X-Forwarded-Encrypted: i=1; AL+hErF+eh3DHnsjvkmvqZ5TfsJjNDlAAaZZvPd3SlJwPG7/9GfNgJDfhpenrvQ9Q4vS93Ft8HwGTM5sK9wSFZ67itX9@lists.infradead.org
X-Gm-Message-State: AB4q+uE47fkKkLeQ2LIhSWuAxHfXp+KUYs1LJcmii1Jk5d/8GmX7582+
	Il+pVmV+E9hRxv85/qf0jCBxRtUheQ+0woWJGqSBDXt+/dAFrRMsRdls
X-Gm-Gg: AZFdTZfe/J/At+Sy9jGhLRqJ/zRUSMr/QiB0p6Rws59w4NthEdNm4fOSAdV5DDHp8/t
	5M8DCTQ0lPa9I4aXp5YvtzmppiLYHi0aYroX+sF9DOyBvwsAuOCWOaZ4NWKdxOBaPZEwpRZGgwq
	7hHMgym3b+dqI1hYK8opGthGXXwF4acJsXFy59EFxMaCg0EQvLMRWsBulnUGPaLY/ml+XCBKH6/
	aMbhal58L3yOViWfO/1g8xOIj75bHN74TJkqTlnszXlt3HzywvLlf1U/MnxOYzgitUe5vyA/1EI
	NljouCM3ujpbwKOkCcAVFEMNrflzCqlMuC8U9k+21Gw7u6M+vj37Uos6+acB+C63CQwGoKe9yb/
	n12h+kiRGoagJmUrM0rCHtEtkzBXh+I+Ex3dcL6xfBcZnECpMKynhjkL5W5/IHoN0PK9GdT7/6t
	27YH3UI0gj/d+WRd8YpJouueJHvyJ6t6Z+Re892Gs0VTAOydllZt/ZYNj9brs7h++QK9HzDQmup
	oSmpO/VL8N5iZ6sVjBePP3WoGFnAWfhSYdVenT2IUjn/Ull42hEt+5lQgylBHAjwjyI8JMUUrS0
	WRl9qqrVbUPWzlW3eGNSOE8l11EvdzrvxVX3tZw9e1uCTuQMFyHyvDKzVdrxDTaKwv1AOP3hLXU
	V
X-Received: by 2002:a05:651c:41d7:b0:3b0:2bbb:e7ee with SMTP id 38308e7fff4ca-3b0447bcdcemr8680151fa.6.1796843933224;
        Wed, 09 Dec 2026 11:18:53 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583a08bsm5666281fa.7.2026.12.09.11.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:53 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 09/10] ARM: multi_v7_defconfig: Enable Cortina Systems
 CS75xx support
Message-ID: <20261209-cs75xx-platform-v10-9-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111855_637851_4F1B43CF 
X-CRM114-Status: UNSURE (   9.48  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the Cortina Systems CS75xx platform and its UART driver with
console support, as used on the Securifi Almond+ router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01c..23f14435998c 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -45,6 +45,7 @@ CONFIG_MACH_BERLIN_BG2CD=y
 CONFIG_MACH_BERLIN_BG2Q=y
 CONFIG_ARCH_DIGICOLOR=y
 CONFIG_ARCH_EXYNOS=y
+CONFIG_ARCH_CORTINA_ACCESS=y
 CONFIG_ARCH_HIGHBANK=y
 CONFIG_ARCH_HISI=y
 CONFIG_ARCH_HI3xxx=y
@@ -396,6 +397,8 @@ CONFIG_SERIAL_FSL_LPUART=y
 CONFIG_SERIAL_FSL_LPUART_CONSOLE=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR_CONSOLE=y
+CONFIG_SERIAL_CORTINA=y
+CONFIG_SERIAL_CORTINA_CONSOLE=y
 CONFIG_SERIAL_ST_ASC=y
 CONFIG_SERIAL_ST_ASC_CONSOLE=y
 CONFIG_SERIAL_STM32=y

