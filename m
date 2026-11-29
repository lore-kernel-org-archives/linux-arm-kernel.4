Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A794606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ESR4WfbT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+w0CYcU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=; b=ESR4WfbTiBPUXJ
	AnGv1r0iJuX4ATKdBB3d8Ti7MDcHJmL2DVanudwKY2B5FLL7U9LeSeD2bf3IjuTMORe5xJ3R/QwwU
	79zgqsYmUNjbZEd07NoXJpr3ptmPQ8g4VzXuZhGPhp2fm3pTN33fxhPzvMCr3zudVOHwVB01xoTH2
	uXVJ4tHo6/aDJdpC0fMwSaz/Nw6QbN1Vx/k4WFcLiV+6sT11KZUrPsObsx4YQoocAIWshCcjiVsuq
	UaGJXn0FodKFMxjMuMHXXXVBuhVyWWYeCCKbHdh21CBFvnXXjRhPIndNCjn2M60OnE7hTLJTMXSRQ
	aRkE0uCg2qVqmOH3bimA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3H-00000001Rqt-1Xnq;
	Sun, 29 Nov 2026 01:50:03 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1l-00000001QZk-3Nku
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:31 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-380c28f9e35so10179884eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916909; x=1796521709; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=S+w0CYcUvpOklQTfk7U2j6do+7WHkTB8L3r3Ws1RF0ksSvbwfw2mcOGq4fCH2NxOHw
         xymDMrNwTnDEbwzbtnIormEwtAe+dWvmBWk38l4VLn15XbAqTcVGjJVI9abm94VpXtEv
         t5lH7SLQv8nxIQEZlAaFjtW342psIRyG3iW1V3XyjgA71z4NQZ0lYAaqC1UThTAszYHg
         2MBdF3/etlZjERjART4CEplzbxnCr6FZ9Pu0KpHW2CL/ln6SEQoMYf1trG2qaAXjZ3vP
         ulZMiuBVdusa93wl9hYOoDQrrLVyMj7Lkx0iBkPTpF0F9DgAUpZF0h5UwCegWCb6U78p
         4ACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916909; x=1796521709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=inMVFQnZYOMEEv1SMuAraE1TFsdsVB0eJsGepMs0TNTY1jGBQeG0dD4f2T2e9Bbv52
         eIKEx1Qndwn7+jlbB6SMPdoxc+7AGxAvlwnEwPRNzTa/G66LM+6Bj7mlgigaAczU+3gk
         ck/FszXuN9XjfC4uNx45za3/AbuuFoYOltNSHLjLqrjA+K4pnn4d/z1GCEh2qsen6tlm
         MpAVwwX4IOf1El0LHCTbhioT+iwsfE2/b8i+2ttzS33llLgag1gVeAM0GiHd37WhmKiJ
         3Bj2DSO3KmMMmVtafX7BjENGTFG9ryIAX9Lm4XtDvYaY2lGFRL0cSM0Nd0NAMZj4W5Un
         SaHw==
X-Forwarded-Encrypted: i=1; AL+hErH3hBH/8w0PBYXCJ6/1fGlk16DnypK3+5QqyVmNOUpwo9BiApUXjWP/FulBEsrsi3PfGjYo8BNPhl3ETkBdrzcy@lists.infradead.org
X-Gm-Message-State: APuU4Z9RGOfdwgbH/VzFx2Qvs2bw8o0leSROlUKc5sWXx/KIPUtxusk6
	+f+16gkynqiSLp3H8Ay4sW9G/xdnoLlIDAQ4L+ddMKPpaOZYETpsAU7N
X-Gm-Gg: AZFdTZefsPt7FeU9gC2g0D/HjVQ3IhwK7X80VPZz8NLZIph1g5dkyXNsJQYJrKKe1i3
	psgpyNrXRfnU60Wud6hC3ClRs56mQx1v7O4/UVmGF3ADydupWas1lFkYRlM6mcuOvWBrvHhYpxu
	gzthMovuiMzXHM8TVs1u/iY3EqiRk5Zbw4WRKClLplp+OnQJjrlNVg2kWYvPz6c4oC2z2RrE10q
	SUdJTD3EtJ/av/HpLvBZnA+gaYkMD9pZ2peptJ1H+pEIkPJL5XzZDYIf/z+MRCF2kSr/7DRydf5
	R/gQZKjQRRlVRveqxvYldQfSFu3RRws0NGk+fq9Zvh0AjsRqWpuj1k9ZXAvSTi+wMrY5bmlQ7Wk
	BJEnCetI5n8rbPnXdTuHX1O/KYBs6FJSLTYpJ47OglJlRmVvlyv1KYNedhH2I6t7AL1qJcrGMYA
	ju/YdAsF2p7i7MEV3FjVJ+RXMX1heoVlXqR9TL7ExfLl/ctgtGApMY7lC1wli8DeCd4RLqvCtd7
	tLzkPYAmiZJ9Xar56rkYkWwIUHMr1LqdP5ldQa1XDeRNxtliEAx4kl3s4jXHPjHElpCFBXPZgVc
	kwE8EuzuoSP73OZNvGWt8ZU5gIiT0jc1k0a5ILYHnA==
X-Received: by 2002:a05:693c:884d:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-386d9ab6c21mr8890374eec.3.1795916909176;
        Sat, 28 Nov 2026 17:48:29 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:28 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 18/33] dt-bindings: clock: mt6779: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:30 +0900
Message-ID: <20261129014745.3375923-19-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174829_853381_8B5C25AB 
X-CRM114-Status: UNSURE (   9.45  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_TOP_NR_CLK
- CLK_APMIXED_NR_CLK
- CLK_CAM_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_MFGCFG_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IPE_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_GCON_NR_CLK
- CLK_VENC_GCON_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6779-clk.h | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/include/dt-bindings/clock/mt6779-clk.h b/include/dt-bindings/clock/mt6779-clk.h
index b083139afbd2..f8a4475fbc1b 100644
--- a/include/dt-bindings/clock/mt6779-clk.h
+++ b/include/dt-bindings/clock/mt6779-clk.h
@@ -160,7 +160,6 @@
 #define CLK_TOP_ADSPPLL_D6		150
 #define CLK_TOP_OSC_D10			151
 #define CLK_TOP_UNIVPLL_D3_D16		152
-#define CLK_TOP_NR_CLK			153
 
 /* APMIXED */
 #define CLK_APMIXED_ARMPLL_LL		1
@@ -187,7 +186,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	22
 #define CLK_APMIXED_MIPID0_26M		23
 #define CLK_APMIXED_MIPID1_26M		24
-#define CLK_APMIXED_NR_CLK		25
 
 /* CAMSYS */
 #define CLK_CAM_LARB10			1
@@ -203,7 +201,6 @@
 #define CLK_CAM_CAMSV3			11
 #define CLK_CAM_CCU			12
 #define CLK_CAM_FAKE_ENG		13
-#define CLK_CAM_NR_CLK			14
 
 /* INFRA */
 #define CLK_INFRA_PMIC_TMR		1
@@ -313,11 +310,9 @@
 #define CLK_INFRA_SSUSB_XHCI		105
 #define CLK_INFRA_SPI6			106
 #define CLK_INFRA_SPI7			107
-#define CLK_INFRA_NR_CLK		108
 
 /* MFGCFG */
 #define CLK_MFGCFG_BG3D			1
-#define CLK_MFGCFG_NR_CLK		2
 
 /* IMG */
 #define CLK_IMG_WPE_A			1
@@ -325,7 +320,6 @@
 #define CLK_IMG_DIP			3
 #define CLK_IMG_LARB6			4
 #define CLK_IMG_LARB5			5
-#define CLK_IMG_NR_CLK			6
 
 /* IPE */
 #define CLK_IPE_LARB7			1
@@ -335,7 +329,6 @@
 #define CLK_IPE_FE			5
 #define CLK_IPE_RSC			6
 #define CLK_IPE_DPE			7
-#define CLK_IPE_NR_CLK			8
 
 /* MM_CONFIG */
 #define CLK_MM_SMI_COMMON		1
@@ -388,19 +381,16 @@
 #define CLK_MM_DISP_POSTMASK0		48
 #define CLK_MM_DISP_HRT_BW		49
 #define CLK_MM_DISP_OVL_FBDC		50
-#define CLK_MM_NR_CLK			51
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			1
 #define CLK_VDEC_LARB1			2
-#define CLK_VDEC_GCON_NR_CLK		3
 
 /* VENC_GCON */
 #define CLK_VENC_GCON_LARB		1
 #define CLK_VENC_GCON_VENC		2
 #define CLK_VENC_GCON_JPGENC		3
 #define CLK_VENC_GCON_GALS		4
-#define CLK_VENC_GCON_NR_CLK		5
 
 /* AUD */
 #define CLK_AUD_AFE			1
@@ -431,6 +421,5 @@
 #define CLK_AUD_3RD_DAC_PREDIS		26
 #define CLK_AUD_3RD_DAC_TML		27
 #define CLK_AUD_3RD_DAC_HIRES		28
-#define CLK_AUD_NR_CLK			29
 
 #endif /* _DT_BINDINGS_CLK_MT6779_H */
-- 
2.56.0


