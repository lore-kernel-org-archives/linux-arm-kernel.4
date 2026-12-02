Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D3C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y8xJsDib
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ycuo5BXpjlTCQ0qugnuImpKgI3DBTZpashkPZp+2jv8=; b=y8xJsDibWVEGk/EfA9EoNHHIJY
	bcToUZY4387k4L/PQz15vYboNM/wA8s+b1vA65ApKVUcmt9FPt7UzjP6TZ96hkfVXIQBo8aBC7cRY
	TQlcph/onholYYlP7Rxmx/qxA1rnS/CxNcvokKo0jkEDQQqyMNfd8lqfp65SZIhlrfFDBfnp0NjAa
	ohkPNcwpDGIJhGWsHvWKJZPxqN/AiY/4z1352b2YTenVh5StCuiHBp1/QfKeltdDpqZiPdMUhhOh4
	eUli8Q9fIQY+ByQKDUissgCuX5MFK4hXb2A3giMy9OdHjxsYEdOAkJzvKLah+rExOZ4BeSGUws81S
	kHNnNblQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYitu-0000000BMnn-3vUe;
	Wed, 02 Dec 2026 11:53:30 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYits-0000000BMmp-0lyV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:53:29 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9919681f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:53:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212406; x=1796817206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycuo5BXpjlTCQ0qugnuImpKgI3DBTZpashkPZp+2jv8=;
        b=Tj35/bkX5XLa/fmm+Ix19zAYpkujCXtVzChsQeqiVzZ5cSQks8n5vjyLGGas5DtHt0
         IJJLjzH5mf7FCVFxJt2vYI4gOyyc5npeGUubxgAy3Iy9i1P4rzKDuDX9TTFRthNAe+Se
         96UNcWuXBwM+Tr2xDuQjFYVUr7bzuJi5NRP9XFIEk1UNGineoFzV7Emysuq5TVZG30RF
         nWTlmL56zav+ZgB4t82XPMddYpfG7662stZY6V32y0jZ74mPf+ub72/NHni6O+qzUSSZ
         W23bzN3bOr+CdTDRpqCSmueu+q/GwDW4zRWhJ7KWtM/Ayiod8Izo41qGnkv4isc9dxOI
         74Xg==
X-Forwarded-Encrypted: i=1; AL+hErF7NDPtklbJLlVOcGQNSxBL8+Zlg+IelCOFJAdLG63TYi8jBV7aFykSGW9impIZQn3MtEUuHBZRInNfVYWH1/ZZ@lists.infradead.org
X-Gm-Message-State: APuU4Z+l9+K2kPBgDk+zVZH18H2+5asw2gyK22FwuDGGCdi7sIlGwD2A
	jthc8jdSUnwTRwPGKk226lL8xRJPzg9W6xv+exPYIc+Km5ZeTc2o5skM
X-Gm-Gg: AZFdTZcdSJV/PWLaSGQvZ7xB+pBZTbmRgPT4hJDDwnlwwWoJfHCtQnVrGTB0i0dVOiM
	aq/r8XDt7yKCx2bzJvHbB+ihHYNSco3jfpqDkIX5LwXtT6H/fe4uh5t0QwVLi2p1HmT8zm7bqgj
	I+E/A0exNRiZPwFyjiwr8WE6QSBxP2FQekYIpHuPiRa30iaqWyIjLh+XY8x5lfQNJfu3A01PHLO
	3ZLdR/dNRspO7xMTkl1yWaxLuLjS+G/00dD57ozDtTbUUENdr2ph+zCevnbd49wLLIZa7HYUQCn
	qF6GcgZSYBP/C4kn2yvV38S+WklG7c9fuT8QOazrShsIBMtdO0q6rKgh7BFKsnuvZ0U65viktRp
	R/hQha43wL4B8j9Heftc5oAI1EUvoMPMe+pQZSy//ovCob3ZF3pqTPwQbPedGjonXiThBSRqBFM
	mADy6ZsD4z1XHw4MtTkrZqkBbX2pjUy6ujbs5CXw/6HwuY975EtT4VOAYDv6bR2ZjmPCOOhWfeY
	Xsy1Z1sSabAHt9o9zGUW8oGDwcurLaw+rAVXpA15+pNLHNTy2Ur9ydcsI5lV/WAwbXcSm4vTl9S
	MBDjmA1CUaI4GJZzu3WmmixBfHCDXCzKanScjY9ylHoaqXNtSJ5Z/sEGNsJOePNlk4qn4A6BqI6
	Wa8cIeEeTzCCjxdOX9NseESsu
X-Received: by 2002:a05:6000:4908:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4be43dbd129mr32046920f8f.36.1796212405877;
        Wed, 02 Dec 2026 03:53:25 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm81810046f8f.39.2026.12.02.03.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:53:25 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Chuan Liu <chuan.liu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: meson: t7: keep the always-on PWM clocks running
Date: Wed,  2 Dec 2026 11:53:24 +0000
Message-ID: <20261202115324.269132-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035328_237933_94121403 
X-CRM114-Status: GOOD (  11.23  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On T7 boards the always-on PWM outputs set the supply voltages: on the
Khadas VIM4 they drive both CPU clusters, the SoC core, the memory, the
GPU and the NPU.

When the PWM driver is a module, these clocks are still unclaimed when
the kernel switches off unused clocks at boot. Each PWM output then
freezes high or low and its supply jumps to its lowest or highest
voltage. About one cold boot in three hangs or corrupts memory.

Keep these clocks running at boot, as the S4 driver already does for
its PWM clocks.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Suggested-by: Chuan Liu <chuan.liu@amlogic.com>
Link: https://lore.kernel.org/all/b16d8f3a-0f12-4e0e-950a-854d28481519@amlogic.com/
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..2876d9a5499c 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -899,35 +899,35 @@ static T7_COMP_GATE(pwm_f, PWM_CLK_EF_CTRL, 24, 0);
 
 static T7_COMP_SEL(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_a, PWM_CLK_AO_AB_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_b, PWM_CLK_AO_AB_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_c, PWM_CLK_AO_CD_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_d, PWM_CLK_AO_CD_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_e, PWM_CLK_AO_EF_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_f, PWM_CLK_AO_EF_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 9, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 0, 8);
-static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, 0);
+static T7_COMP_GATE(pwm_ao_g, PWM_CLK_AO_GH_CTRL, 8, CLK_IGNORE_UNUSED);
 
 static T7_COMP_SEL(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 25, 0x3, t7_pwm_parents);
 static T7_COMP_DIV(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 16, 8);
-static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, 0);
+static T7_COMP_GATE(pwm_ao_h, PWM_CLK_AO_GH_CTRL, 24, CLK_IGNORE_UNUSED);
 
 static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 
@@ -1015,10 +1015,10 @@ static T7_SYS_PCLK(sys_ts_gpu,		SYS_CLK_EN0_REG2, 31,	0);
 static T7_SYS_PCLK(sys_ts_nna,		SYS_CLK_EN0_REG3, 0,	0);
 static T7_SYS_PCLK(sys_ts_vpu,		SYS_CLK_EN0_REG3, 1,	0);
 static T7_SYS_PCLK(sys_ts_hevc,		SYS_CLK_EN0_REG3, 2,	0);
-static T7_SYS_PCLK(sys_pwm_ao_ab,	SYS_CLK_EN0_REG3, 3,	0);
-static T7_SYS_PCLK(sys_pwm_ao_cd,	SYS_CLK_EN0_REG3, 4,	0);
-static T7_SYS_PCLK(sys_pwm_ao_ef,	SYS_CLK_EN0_REG3, 5,	0);
-static T7_SYS_PCLK(sys_pwm_ao_gh,	SYS_CLK_EN0_REG3, 6,	0);
+static T7_SYS_PCLK(sys_pwm_ao_ab,	SYS_CLK_EN0_REG3, 3,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_cd,	SYS_CLK_EN0_REG3, 4,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_ef,	SYS_CLK_EN0_REG3, 5,	CLK_IGNORE_UNUSED);
+static T7_SYS_PCLK(sys_pwm_ao_gh,	SYS_CLK_EN0_REG3, 6,	CLK_IGNORE_UNUSED);
 static T7_SYS_PCLK(sys_pwm_ab,		SYS_CLK_EN0_REG3, 7,	0);
 static T7_SYS_PCLK(sys_pwm_cd,		SYS_CLK_EN0_REG3, 8,	0);
 static T7_SYS_PCLK(sys_pwm_ef,		SYS_CLK_EN0_REG3, 9,	0);

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.56.1


