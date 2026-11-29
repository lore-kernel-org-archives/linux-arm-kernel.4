Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57AE606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=voKVNFu4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjLCDrun
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=; b=voKVNFu4VQAZqm
	6PWPrEkfVMjWAiImb7pomGH0IuTgbrA7UjRn0bQVzQF2htzZf+gE8hYC1X+H5oUa40QB54US1cIva
	0wIIhLfCBF1DoyOgTwo9eRFK5fGUvTVGhK87dnHINIBaYiXF0CEXBpCtcdhQWyi8QMU7LGTl/vww4
	MEoR6lOIreBLC9SWDjyotsrNJcf9K1GAEGIBcX0SQ6vJaCuVWP+kjvCRes5HL/sPfFu36HMSylBNU
	3hdIYs0n/nTWQQS+TJyCndtUyt1OpagLRwj9qrso1jI9oGG21iBf8MZ1OwFwQ+3J+hCr8BnZA0I9a
	Xd/FDrrI7mwAtweG1cUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU3S-00000001S0G-3PC4;
	Sun, 29 Nov 2026 01:50:14 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1r-00000001QgO-18qR
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:36 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-380c28f9e35so10179930eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916915; x=1796521715; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
        b=TjLCDrunkiS7AfZbeuqzlTS2CDXaOsalp/KVKU3nLisB7xhA1F/lh9/AsW6aXgie1G
         RR6dtnPiiO4XGqi9Jxw83ITM8LqObTjpi/o14QMLNGTli3mdM5fdsi1zv/seCq41P/Vq
         oSnnBXHZ0/H100cCzo6/w/WuOlnYyk2MiE5lO8trgD9R352q7ERmt3FURzNLq/HuiPF+
         58E6z2iwtDK9aPhR/8YPU8KOxSg88sptNlZYZTeKQdEcxIwsXZ5j5YFhyNHvg1Leyvfc
         OQ57UPT+nigRf5UcR71APWjyilZwbpQn0g+wlCVfP8oGcM1LaGr/upeUrX0q3PytV2WY
         nW8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916915; x=1796521715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
        b=AcxqnFkRKnioGizunRJ9Oe0TvvDObajs4FBhWf35xb7zNZP1v4znJgxlg3fjErcaXd
         TS2K+ZdJBCMngS/nOV6BnE7G7tL9BGN5dpKuabBFgVrGRIB7V72eeOjHoECOIw+tkVjQ
         hzEdkctV82By7tgI78VTAM+KueELhJ/M99Id1R498Btvjs540MO8hjV4sYmgkGE8VjeT
         v7FMM48cLGPs+xQLkELtmVvuCHbWdpkj03xwQUCOynTFyNsajDmvy+4ce2SFc9kR7qMt
         5mO2Kci7NJEs0YevzDKaXt73wDW4HyX70zrB+QAwcTd0iJhFsBOXqsnbMH2l2QK2oqKY
         0BjQ==
X-Forwarded-Encrypted: i=1; AL+hErGYNe8dxZUBhlNTZeeYCrz7GjTy/h3bMUNUszqvIsQ0Wka20yvtlH8QGBgIp6uaSKKiyCLYnvDwpXdNL6KNT6Hc@lists.infradead.org
X-Gm-Message-State: APuU4Z8qTHcNYGCLqUXl6MRdlZwZldnUAnFZRXkqEBJaalNPH2bk70Ma
	XF8u3uaM1RGB0zCR0GQsNGuuvir5K85AYt5ef+Pr8KPCvu7otpMTmw5I
X-Gm-Gg: AZFdTZfMj/rqGhaHhNN9ynytqO/qd21A5zc+zKUDW9MJrTXt+MlWxu+YjNkUsjeH8Ro
	3akjGMswEW5+g6dB+LNkYfy3ASRqJgbXIdWDJC41HYT7lYiFqhMJPyI9EGF7BGvlnbbUHRajzlb
	jE8NgtBDcrMsy/58MFUN1YtgEVYWpugm+5/oq5a69K+syPGsOkM2HSxTXQiVDZU9bZzsGDoe+Ye
	rYSbw4oXFsUMVsB+F3paEMGzApc0CqGWTPclYyeJSKybOQZioXwmgm2/xLkbUkMOw+9awrmmPyQ
	CMSc33IYkFc10Zl/+f+KLGXagKXRASTxc3HwplfvEMnZf1YMBPkn8/v5XSbFaDsyuq3RSPQBKEO
	q5slHZp0SOk93tueaXkuiXDUvVmnp+brFc8PY6KV9/E1DTSl20Wcw48YOmHkRruEts7F5aPzXmy
	7+n7n8qKrVwh5H85Wg2GXpslmjNa0gnVj2nAMkmtaxXupdbo96qimBkBllmh5LWxS7zS/kPmO06
	nfTgUxrrzVvo98OqGURZ92AOYEDlL4HS4ycESpfZgYvBIhm96j2IrJ+fG/akN6xUFDp8MExl8f8
	wb/MmeilgCKAAhTjkSM3ldIDgjOazOPEkkfrbGjfmQ==
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr19731186eec.26.1795916914657;
        Sat, 28 Nov 2026 17:48:34 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:34 -0800 (PST)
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
Subject: [PATCH linux-next 20/33] dt-bindings: clock: mt6797: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:32 +0900
Message-ID: <20261129014745.3375923-21-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174835_303829_39B3E4E0 
X-CRM114-Status: UNSURE (   8.98  )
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
- CLK_TOP_NR
- CLK_APMIXED_NR
- CLK_INFRA_NR
- CLK_IMG_NR
- CLK_MM_NR
- CLK_VDEC_NR
- CLK_VENC_NR

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6797-clk.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/dt-bindings/clock/mt6797-clk.h b/include/dt-bindings/clock/mt6797-clk.h
index dc23ddb754b1..195456c132c0 100644
--- a/include/dt-bindings/clock/mt6797-clk.h
+++ b/include/dt-bindings/clock/mt6797-clk.h
@@ -102,7 +102,6 @@
 #define	CLK_TOP_MSDCPLL_D2			92
 #define	CLK_TOP_MSDCPLL_D4			93
 #define	CLK_TOP_MSDCPLL_D8			94
-#define	CLK_TOP_NR				95
 
 /* APMIXED_SYS */
 #define CLK_APMIXED_MAINPLL			1
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_VDECPLL			8
 #define CLK_APMIXED_APLL1			9
 #define CLK_APMIXED_APLL2			10
-#define CLK_APMIXED_NR				11
 
 /* INFRA_SYS */
 #define	CLK_INFRA_PMIC_TMR			1
@@ -202,14 +200,12 @@
 #define	CLK_INFRA_DRAMC_B_CONF			82
 #define	CLK_INFRA_MFG_VCG			83
 #define	CLK_INFRA_13M				84
-#define	CLK_INFRA_NR				85
 
 /* IMG_SYS */
 #define	CLK_IMG_FDVT				1
 #define	CLK_IMG_DPE				2
 #define	CLK_IMG_DIP				3
 #define	CLK_IMG_LARB6				4
-#define	CLK_IMG_NR				5
 
 /* MM_SYS */
 #define	CLK_MM_SMI_COMMON			1
@@ -254,20 +250,17 @@
 #define	CLK_MM_FAKE_ENG2			40
 #define	CLK_MM_DSI0_INTERFACE_CLOCK		41
 #define	CLK_MM_DSI1_INTERFACE_CLOCK		42
-#define	CLK_MM_NR				43
 
 /* VDEC_SYS */
 #define	CLK_VDEC_CKEN_ENG			1
 #define	CLK_VDEC_ACTIVE				2
 #define	CLK_VDEC_CKEN				3
 #define	CLK_VDEC_LARB1_CKEN			4
-#define	CLK_VDEC_NR				5
 
 /* VENC_SYS */
 #define	CLK_VENC_0				1
 #define	CLK_VENC_1				2
 #define	CLK_VENC_2				3
 #define	CLK_VENC_3				4
-#define	CLK_VENC_NR				5
 
 #endif /* _DT_BINDINGS_CLK_MT6797_H */
-- 
2.56.0


