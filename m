Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D46606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4+/5EDit;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/Ec1TSu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=; b=4+/5EDitpHdKX8
	9CGcXP+Oxeb8EBq+yJ85FUs7VJi+fOAD/xOG3OLFvZdBm4VzbazS39zmD6OBj1FPdZoTziu/QRCFE
	jVJAXTi4XF4Ci/4dejeFon7E0j44wxaxrmQmR9RytN0EgHpKUO5kRboX08Flrva1miCDksVCyBG8K
	AYoINVmqOahM7ufXmXPptCUHX/t47WC1OJWW20iI3ha7guZAC1cuT3QJEtRGmv0CzMwVNMUs8bfd9
	SLezaQhWuS3dGPwmphxz2xyjCKB3dLB+JU42VfnDlQLlC1UzruFT0DlMbEsKN3ffHD2etWMLKJmgG
	izpxwwIBvjsPzpa213hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNY-00000005N01-1vOs;
	Wed, 30 Dec 2026 09:53:56 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNT-00000005Mx6-2p0H
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:53:53 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f715e64388so42379785ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624431; x=1799229231; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=I/Ec1TSuVF7XhH3abBHkd35g1Dhm59xXnIGus6xHZQmmsZ+Ituz7ZZCHdBKHGcv0xR
         d5afg4l7QQmIBuUN+J3pyRgEN6YAiMfcuzjBdr53D/KxRUJIyDmy6btwZ2d94jesS8LM
         EHMjbrdF6IRJ0vQsa3Wh8x45ps2BFX+6Egq39GiVlPdq5myh8tDvmiUhqN4eP3v2FfPc
         d96qUoGywy+jchl8xaRPKSp2EPvyCvAnjepajGqSmDYJPiphNpCe1KwJsD8qETQHpQBp
         s9MFjxuGLV3gSALPX0Y4HXHeBALYOiVDR9WSQvTczXcgDXaxFDp/4WEuBNIg8D5CLzEa
         6grQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624431; x=1799229231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=pGkog8h13LJsbFNsmvVb+yRVx+Gir5ACsasdZtUmVfy0ng+Nm43QxooC1Vlou4ycYI
         euMe6XxjRcNXCVdOTVBA7o/yeqD04aLvPY06yX4Im6t5kHy6sXMO++sKHy/zJMDw0uoU
         ALAT7whgVnATkVcVYjkzzvi98ttFVvEvX2kHlh3XQ0uyCr+KM2dbEpjXsI7BT3NAel51
         Jv7jrupp/b8A5IamzAwc5K3QVoCBI//F//zQwco/YPrknKmcSNKudan7+dKiNmG2rjPi
         T+3hJCK/GrArzXShfnIHuZ6tu4JqrJxOhQ06tR1IrHiD5KtP4N8+5ztkwSlc0A0kxPo7
         iVxw==
X-Forwarded-Encrypted: i=1; AL+hErHcaw8zkGhK2u03QQKCUOog88AtJ8Ve4PCF8cuWyPE6CZJm1PGfa9hIgCYTfq8flop0QZcBIlY1oB8x+b7zLn+U@lists.infradead.org
X-Gm-Message-State: AB4q+uHNOLPcmpPRim6PrKLPeyXA9AGG7dH5kxCFRfcekhEGCQZ3tgeM
	1eK+hY1Ab7xUJOvI+OQNwqAep1QurC314pkO3M3VhlzENEeWG1/Qi2G4
X-Gm-Gg: AZFdTZc/hsB/LzBgrNLOyMrVkVQmMe70QqeChIWx49i/DxKHjwPxcrfmNFra4GRb/fw
	FN/cEgLfb7bq3M0Q564KZRBzT5oVs3OAUOtbexgvKmE1U8HxGnkqowU1AKJILGIElyKXmjcJwkp
	qkBF9d706APBhjSEG/VagH35gb5C3qIYbaWM4LSeEBjNFcoLTQ3Q60MwZxfQLfmcqswS2j3R73e
	/eDYgLMOQhp+E5oRru/8mhdAz9oPKPtzKhFkE/A/mIUKUsog6enYbPO8Hab81WBf5GJ+JUPg0lg
	mE+ULrq1DChgpsiAh17ceZg2RQRO+CL4352ZxSvqQiJVKPdiJa328g9dX2fxsOk1gXZxxO03RhM
	oT8aqHUW/gyhgs8czjuzHy9X6E+tfEsMSg+Q2VqnIGby1X8yZKCkNlH5P0dCSbPFaQkWcZocci3
	15Akpa8vbmZ/2N7C4ussYAo0TUhxURAqSMYO8qyP8+MFnb+qGZ2mPQrIyD/KywXRvJdAuWnjkh1
	Q0o4z4v4DchO3T8n9EZ9l/KfFtazuE7VuGoVtAIGJV02hemVBwcHxmg4GhawIwjzhUA7HxUwR0K
	fbZYuhtYItM9gh4XuTh/+NoAscfJqufZj3ytJmZwSeHWnbUdxQZAJXChM30z1UV66USvqD2MKcO
	j0K+rXcgJslklnf/Pd5yeefgDnhRGkfEjUVr5r5tp8zwfb8zmqqrAhzHN9qaDRlVQoQ==
X-Received: by 2002:a17:903:98f:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f7722fee26mr222961465ad.50.1798624430702;
        Wed, 30 Dec 2026 01:53:50 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:50 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
Date: Wed, 30 Dec 2026 16:53:11 +0700
Message-ID: <20261230095312.164558-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095312.164558-1-phucduc.bui@gmail.com>
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_015351_740687_3538F5AD 
X-CRM114-Status: GOOD (  14.06  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

The ES8388 MCLK on the Sige5 board is connected directly to the
SAI1_MCLK_M0 output, rather than to an external crystal or oscillator.
Its frequency can therefore be adjusted by the SAI1 controller
depending on the audio sample rate.

Currently, the device tree specifies system-clock-frequency as
12.288 MHz, which causes simple-card-utils to treat the clock as
fixed. Combined with mclk-fs = <256>, this adds a PCM constraint
that only allows a sample rate of 48 kHz.

Remove the system-clock-frequency property to avoid treating MCLK
as fixed and allow the clock frequency to be configured according
to the requested sample rate.

Fixes: f4a9c9fbf02c ("arm64: dts: rockchip: Add analog audio on RK3576 Sige5")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
index c5b2f22402f5..4308e6e712b6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -82,7 +82,6 @@ simple-audio-card,cpu {
 
 		simple-audio-card,codec {
 			sound-dai = <&es8388>;
-			system-clock-frequency = <12288000>;
 		};
 	};
 
-- 
2.43.0


