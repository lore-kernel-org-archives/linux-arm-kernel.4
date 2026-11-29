Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFDA606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 01:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h+65fJTT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLxQRkMV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CZWtmOcCphh/kfp5JF7aCO1J4sI4WqOXHRjpcgMnWCQ=; b=h+65fJTTfUmH8q
	m5PihjIyO57/bxKLnWZzrNkEfR4X79TP9FlF9bHxy8Qpk6GcYphneiwJsBTrfaLoNMvhmHW4+f3QS
	8GnYiVZH7YBLlIdmEIgejCgp8oV3NrEzFOpJARZRfJ4fSnnbCPrRITtJoAPTLpvZAcnG1BeTihpQM
	pMkUSiuhpYOd68iccXXaSWQsURiXw4h4x7R30LnVA6BOqnZ2c5W8y5ZVDOC1OYJNXLNJYhqQ7Scmc
	GADjwrQjvIdF6oCXL76iCcDeE9VjCbK87YOTjmgjI3uBbBQQxEWTZ+fyFIIkLWWcHncrCHgsNnGuY
	NvZhML25hHL8MlfWdTgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU4A-00000001STO-1t9G;
	Sun, 29 Nov 2026 01:50:58 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1d-00000001QPI-3365
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:24 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1a2761c69fbso14466904c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 17:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916901; x=1796521701; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZWtmOcCphh/kfp5JF7aCO1J4sI4WqOXHRjpcgMnWCQ=;
        b=bLxQRkMVGvWnSo1S0qifoTujY5idbXs2/vXnTbHHzQYvo1ZeN5G03A5yx+d5kXE3TB
         h7KcLHLbNehhIhO/U4bG6QIp65WYp/VepV058GZZVdra3ywobPvYxXYtjk/dJUOOBSvs
         ij+fakqEsIA7XaGLGn9ytuiiBi2F4EZNe5h+geyhMYX0W7bGfNjjsvZcr5CZPqLyitk3
         sMce6xgBQFIsFvqDnnU1Q7HPSBT+W3HKEVF6DJXgqSampcPAkvNvbJP7GbjCYDP1yU1N
         SfVTre3ymPzrGQtfHu6rhWojX94FkG0nclIL2NgedjaL023xQMdPry8UYNrZJkKDxvQf
         bmVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916901; x=1796521701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZWtmOcCphh/kfp5JF7aCO1J4sI4WqOXHRjpcgMnWCQ=;
        b=bbL+kajsVfY31Grxj6vStZ22bseUlUFrBrrQTfAEPxbrIQd8qFg+l89CU6ju7SQ/DY
         9LcRn1EE1x5zPDoDV6Tdu73Vc5iqBHsBbpmW+SoB2s9r4ZbYsoOVSPharxdFGMYUgbWF
         /u3/sAlj9zkYWHM/+ZQvXSRLaI27kGw0txX7QF+FmrjXY6fAKDoT2Xv/ht9rUyfj2PII
         /hjZRj8fypXCeLCH78nWN7mFWFIVDflxtLXNVOU2Uwr2aDja1M9SjfQuqYi/TaUIscRm
         OPB9KnapCmeWxgW0IryrQZjgAGnyEIJYq/5BytOIlHhKHGMP/vxgSi8H0WwnP6UAi8Zs
         6AAg==
X-Forwarded-Encrypted: i=1; AL+hErH1C3N9/dCM0hfePxZpfx2BxQPf4NCHxJQEmYqyQ7mMLTGGIy7hHfLzutBzWQeJZ2AAyZIRhXSJ5b3ZHWjpwLyb@lists.infradead.org
X-Gm-Message-State: APuU4Z+u1ua+fk74YNTjBfqgTrsYtrAOGCR3mZtgSfUUdy4ppsJfuyYN
	1J4AHiX8RtiDMIe57xAXItRok3VVjNN0OqniclH7/v1RjGwql3gLRFeQ
X-Gm-Gg: AZFdTZc/GMIrMeQmu/cLT7XgQ6TCUe4bJp+9GYItvwM15G/OZJ6EtOBIQpS66ml6rlK
	ixUNy75dOsw+yiNNQ/u9rduN/VODY6+Nzd5ir6Oute7qpHpevrauBsFOVe42nktUSqEgORaw8TQ
	z6v4D+gScFMJbhu5ms4Kv/IFJ7SJUnT6kEgx+A0BdHkbAUneA3xCA5hY/cHNMhTGEQXp+hvzCiW
	LXObOY+d94zuiM66+lB5K2fj4GbEOOaFi5zvPQAk3JWpC0aDGXhZelPfPp6LSzfi7lE/ISbXn2g
	okjOosqMk2bcaTXL+MMOut/GCogvaCU0OTO/R8MoPTwE3/vQ8eWPqlngUA7P20D/pDcIU2Dh58m
	W0nl8gUvocsUs3FEgdwgxxADPoLhTmJAbyb+WleMqP276aNmOO9woNtw/Ky874oynbTxyRdjoPI
	9nUGLpyztNRpAoPz9+3esiw7XF9ZCuLBkkk6pEJVhHYudVJvI2uM3wuakqfuph7KIp0L0xjss1p
	qTToVdziw3LImiCENFvH6uq8kgfYEWdg1gcsnN6U2LygRV/yvlUN5JNvM70nt0d1M/jy4iYazw7
	iWWAkBHbziLIpB5OMw7O3er7+F5M2K1IHSyzzSKW4g==
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr27287414eec.26.1795916900802;
        Sat, 28 Nov 2026 17:48:20 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:20 -0800 (PST)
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
Subject: [PATCH linux-next 15/33] dt-bindings: clock: mt2701: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:27 +0900
Message-ID: <20261129014745.3375923-16-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174821_894679_82D263CC 
X-CRM114-Status: UNSURE (   9.51  )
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
- CLK_DDRPHY_NR
- CLK_INFRA_NR
- CLK_PERI_NR
- CLK_AUD_NR
- CLK_MM_NR
- CLK_IMG_NR
- CLK_VDEC_NR
- CLK_HIFSYS_NR
- CLK_ETHSYS_NR
- CLK_G3DSYS_NR
- CLK_BDP_NR

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt2701-clk.h | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/include/dt-bindings/clock/mt2701-clk.h b/include/dt-bindings/clock/mt2701-clk.h
index 6d531d5ae065..df501373f2ad 100644
--- a/include/dt-bindings/clock/mt2701-clk.h
+++ b/include/dt-bindings/clock/mt2701-clk.h
@@ -168,7 +168,6 @@
 #define CLK_TOP_AUD_EXT2			156
 #define CLK_TOP_NFI1X_PAD			157
 #define CLK_TOP_AXISEL_D4			158
-#define CLK_TOP_NR				159
 
 /* APMIXEDSYS */
 
@@ -186,12 +185,10 @@
 #define CLK_APMIXED_AUD2PLL			12
 #define CLK_APMIXED_TVD2PLL			13
 #define CLK_APMIXED_HDMI_REF			14
-#define CLK_APMIXED_NR				15
 
 /* DDRPHY */
 
 #define CLK_DDRPHY_VENCPLL			1
-#define CLK_DDRPHY_NR				2
 
 /* INFRACFG */
 
@@ -215,7 +212,6 @@
 #define CLK_INFRA_DDCCI				18
 #define CLK_INFRA_CLK_13M			19
 #define CLK_INFRA_CPUSEL                        20
-#define CLK_INFRA_NR				21
 
 /* PERICFG */
 
@@ -269,7 +265,6 @@
 #define CLK_PERI_UART1_SEL			46
 #define CLK_PERI_UART2_SEL			47
 #define CLK_PERI_UART3_SEL			48
-#define CLK_PERI_NR				49
 
 /* AUDIO */
 
@@ -346,7 +341,6 @@
 #define CLK_AUD_MEM_ASRC5			68
 #define CLK_AUD_DSD_ENC				69
 #define CLK_AUD_ASRC_BRG			70
-#define CLK_AUD_NR				71
 
 /* MMSYS */
 
@@ -385,7 +379,6 @@
 #define CLK_MM_HDMI_AUDIO			32
 #define CLK_MM_HDMI_SPDIF			33
 #define CLK_MM_TVE_FMM				34
-#define CLK_MM_NR				35
 
 /* IMGSYS */
 
@@ -395,13 +388,11 @@
 #define CLK_IMG_JPGDEC				4
 #define CLK_IMG_VENC_LT				5
 #define CLK_IMG_VENC				6
-#define CLK_IMG_NR				7
 
 /* VDEC */
 
 #define CLK_VDEC_CKGEN				1
 #define CLK_VDEC_LARB				2
-#define CLK_VDEC_NR				3
 
 /* HIFSYS */
 
@@ -410,7 +401,6 @@
 #define CLK_HIFSYS_PCIE0			3
 #define CLK_HIFSYS_PCIE1			4
 #define CLK_HIFSYS_PCIE2			5
-#define CLK_HIFSYS_NR				6
 
 /* ETHSYS */
 #define CLK_ETHSYS_HSDMA			1
@@ -421,11 +411,9 @@
 #define CLK_ETHSYS_GDMA				6
 #define CLK_ETHSYS_I2S				7
 #define CLK_ETHSYS_CRYPTO			8
-#define CLK_ETHSYS_NR				9
 
 /* G3DSYS */
 #define CLK_G3DSYS_CORE				1
-#define CLK_G3DSYS_NR				2
 
 /* BDP */
 
@@ -479,6 +467,5 @@
 #define CLK_BDP_LARBRT_DRAM			47
 #define CLK_BDP_TMDS_SYN			48
 #define CLK_BDP_HDMI_MON			49
-#define CLK_BDP_NR				50
 
 #endif /* _DT_BINDINGS_CLK_MT2701_H */
-- 
2.56.0


