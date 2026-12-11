Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A578606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t8kxXofk;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=qX7EsJmw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QREmowjWx/skeZQ0ROGFLN/TaDVL5uybXEVJgEeQ1pI=; b=t8kxXofkLGEzBDu8J4wYp3Ou6S
	Hh0Bh1w5vjWjGIk/cM1dFoZjn7+VNrKM6uFIuD4gpsIeWQmh5pDDiIqIqnyroRZ18iOVuoOXerWwH
	5zP56Jm/GYeBjSnbgX6bgBm/bsWAY0RryLaHUPxOwBaPvGSbRgIaIUG9KWqZ/bBBzdNvYM4hB4seF
	Z3Lwn9YLFtPImrP4hq+4uJL755R+EKMQZSglmEQd7nwmayZV/DnAiw+DPletRG39rrzDzsYo4EnyL
	8og+0mASO74R2CGGkkeReOvAtqb+GKyVxC9SK5q/x8XoOga1oxdxTvNwBXfM/HUiP4lCzRuWwk8wA
	ce32Flbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Ek-00000001Gz7-2yA8;
	Fri, 11 Dec 2026 16:12:46 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Ei-00000001GyJ-1373
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:12:45 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-492f0a1b685so596108f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797005562; x=1797610362; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QREmowjWx/skeZQ0ROGFLN/TaDVL5uybXEVJgEeQ1pI=;
        b=qX7EsJmwxI+XyCtPE8TcR6Vx+oMxctPSYWX+yaVUeQ9CLWYeH8MSXx53txPsjIPaSh
         hMX+ONTW961DK9jeyhh21ADP7NnHV+Yz+4g2t+eXAEPqVcgciL2VKHnv/Bl0e7IzU/u5
         ls8unVECj0xWXBttMJ6XwzoFE7KBfpWnfKY6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005562; x=1797610362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QREmowjWx/skeZQ0ROGFLN/TaDVL5uybXEVJgEeQ1pI=;
        b=2OMBXhK4IpaKzt/2qR//y/UajvCMqHOOizk0cE6zIDFk5s8A5VtjrMG68Z4Xrjqxer
         JGwgBRUTfVnrlXiLNYQ4SUTrtSiAMn6jLWH4tQWm6JDVJRmKfUHBLVvllF5tV35I6xlI
         T6cPbIS3x6+lHH71fIveDvmxQMsaTARBu+xhV1sYjmf+JX0pfpvelSwItXBPTtrntcKr
         J+UefoPAd5rHUkRAR1v/yDACWqvopRu6TPVO3CiJSqN883R1Yg5nysioJMKtNYvg2ht6
         15mGEP+NwiuHmBmDUahzYH22/ANDP5bMQlKyddurhPmyOsoslH07/wsT20NCgcF+YAgw
         phKQ==
X-Forwarded-Encrypted: i=1; AL+hErGptWbois230LY+D9tEwSo9O78m34JGnEjsaCKk8xGoBzCDI3SbgrW0tTU5aDwWqtY4+iC09r/g7dmYpVOUt6RS@lists.infradead.org
X-Gm-Message-State: APuU4Z+DCOb9wjRN1H6Ct7ch+IeRDZFxJmuDufAtG9WNEg1qwfOt1/xR
	m0/rF6UfscPh6caWuUESbSiYBIFpbFS2tBLKOC3qxZV3lnNCDN53rC62IzTtdjGmKrU=
X-Gm-Gg: AZFdTZfEHXD1hkrgJtoGghKJqo7m4hgb//5/uww1q0ksE3744dtgIxbJHN3pNr6lg5r
	PNH5kG+Vnpc17RxXJQUk1kmOjtlLg61nnutCXG8H32xDC0pXda/2QToy3OLnPmlxlkCsjOc9JWp
	IDDvzThRXElmdWL0uza6A6wPgGKclFYcD/DZrIC4v0V7zcMLD4z6T5NoFuBFIn936iWEbKKARit
	5iDqOqfgBqZoWTvKJojTMYUzw6y8CeHPtRqt5Z90zzKd/TbsKc8JGYlxJZ2JWzLGAYgFHSwNoRD
	EXu4X97AOtcxan19DzfGhU/PL3YUNgdC5vIypnxEleDIIGiQCIy4NZAU9oLkXQj5kaEpTSF1V7S
	vV3FtQio0BcswcBqQu7b7UyGS0Ov5imgvx4N0reXnUhicL5GkQXqiLclFHjeC39Fl2ocQXuhfzJ
	fmEKieRh5Piy5PGwsVyR7Num364WY8qGoRZvquB2zmVpaPg9dzsiJvItjovWOXS930Oqmo1VAFz
	u09UAhqZf7s6sP9kZBOz8GZCUfYkp+ESaEVj0cPrcN1QRXLzzc93DhRxaf1lloYGZzn4FQKbftP
	W7akR3NLyBh4GxjfYYR2P/ZBekIGtdPmvy4jemZc/YdOSVklkEec1M8kYA4lb1RgCxAlDXeTj+c
	FpppzdDxml5O3MTM5BV9NYYz6sTsAkJPpCPIOCXVJ24nLKrZJbecqK1BxvXijCel6uGQwPQpQFy
	a4zzTYsZXIhzU61avcnHcl
X-Received: by 2002:a05:600c:8b8c:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc27b8ad0amr64364765e9.25.1797005562164;
        Fri, 11 Dec 2026 08:12:42 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-50-146.pool8288.interbusiness.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm6568922f8f.33.2026.12.11.08.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:12:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>
Cc: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Philippe Cornu <philippe.cornu@foss.st.com>,
	Rob Herring <robh@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 0/2] Make the LTDC RGB output work on STM32MP235 and STM32MP255
Date: Fri, 11 Dec 2026 17:12:32 +0100
Message-ID: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_081244_314652_D0487011 
X-CRM114-Status: GOOD (  10.31  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On STM32MP235 and STM32MP255 the LTDC pixel clock is selected by the
SYSCFG DISPLAYCLKCR mux. The series [1] registers this mux, which is
the "ref" clock of the LTDC, but nothing selects its source, so only
the LVDS output works.

This series applies on top of [1] and makes the RGB output work too.

- Patch 1 uses the LTDC kernel clock as "lcd" clock in place of a
  fixed clock, which is dropped as asked by Gabriel.
- Patch 2 lets the LTDC driver select the pixel clock source according
  to the encoder it feeds, as asked by Yannick on the previous RFC [2].

Tested on the Engicam MicroGEA-STM32MP257D-RMM board on top of mainline
d06ce6f1eb5e plus [1], with both the LVDS (26 boots) and the RGB (21
boots) panels. Without this series the RGB panel never works.

[1] https://lore.kernel.org/all/20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com/
[2] https://lore.kernel.org/all/20261028135915.2665857-5-dario.binacchi@amarulasolutions.com/


Dario Binacchi (2):
  arm64: dts: st: use the LTDC kernel clock on stm32mp235 and stm32mp255
  drm/stm: ltdc: select the pixel clock source

 arch/arm64/boot/dts/st/stm32mp231.dtsi |  6 ------
 arch/arm64/boot/dts/st/stm32mp235.dtsi |  2 +-
 arch/arm64/boot/dts/st/stm32mp251.dtsi |  6 ------
 arch/arm64/boot/dts/st/stm32mp255.dtsi |  2 +-
 drivers/gpu/drm/stm/ltdc.c             | 21 +++++++++++++++++++++
 drivers/gpu/drm/stm/ltdc.h             |  1 +
 6 files changed, 24 insertions(+), 14 deletions(-)

---
base-commit: 05d2d5c9c01b9912e9be79be0ba644104f3f4543
branch: stm32mp25-ltdc-rgb

-- 
2.43.0


