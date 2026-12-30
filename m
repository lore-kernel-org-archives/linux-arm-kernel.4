Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27DE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bKGNQybi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIkWHJMn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=; b=bKGNQybiEwzZ1k
	RS2hOQG/39NU3Oqa8S5xm/pb3hoQJc6QGKP93GxGqHfvbA7qXhjQL7znTzJwzH1KZHy/QGiSdrfBe
	aQlIF30x31A5T+ZKWPJt8npzz4lfxk9TXhnkVmP/NFSkEp6FX9gPV/lzwunBwYAELhEHj1ONREVKj
	aBfkUjIaXn4INkZalD6UssHszZnR8LhLLO/LebCfuNy3mdY1gGZTYo/qVB5miTGnJikcoLM6UFfVe
	uUtZskIO2Zo3/K+rz/2jocIIXBN/8q5ipa2OxI77VVKomkMZdXJpWHFkiFTM4PGk53jZlh7ClciL9
	tPte7b3n0V0T2HmAtJTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNh-00000005N6F-2fOC;
	Wed, 30 Dec 2026 09:54:05 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqNa-00000005N1D-2RfU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:53:59 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8f29820c39fso2155434b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624438; x=1799229238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
        b=MIkWHJMnJJP+lOsRn/CCWSf0rVAQO5rosJmIGQYvoSs7N/DNx1ws9zrt+2zy8KUiYr
         HWU+ohyNEsqxhZQicJgVEEAdKeqhR3och0Lg0wmlmvNd4XB1a1ShGlTKzwGKApJWWkQA
         YUMdNIN7JGo84ZuUoNkETy4W6rt9tuhGplc1FBZlz//kKQhBd43i4JGIIMgDn6Jh1ptZ
         XkUUIxPG9j4opGSevfkmbDiu0oGz5P/3ySqG5GMjeVCpPkR3yyUHUb3hN7cXXSm4FA2k
         qjYVl2R51qL8gE8j7sdCG9YaLVQFI7SNrYWWcg7SaFH0FxR8KfnjUDuw3oB204VcBjPI
         QF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624438; x=1799229238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFI2FCNz3/OUUYdNi78KpI03W5/ZsojwTumlWb4jMac=;
        b=DwMIAz/aQUL1eT+e2hxaD0xixhzdJ+0GXdelayI2bAH/bKGE7y/NGOKb2QRZQZ830A
         4pQHYBq4dCv9UywD7UbPGiaN5/8OitfFr5Zf/oKyYFbPPX3vV71Zq6PYS6gaglVWQQk8
         NySYLbP3Tz2fctBP9EeCddEfgWx4XbrtSSrG7eHjPp91//FnKNDSsum6YJlFKYUF+hAM
         rIaHj0YB8fCv3xDn1sj/Z4/vXxQn0zPV6KZ2K+W6B+WYO5GF1aBWMRM3kTSucwqABltF
         lax/1kQ3KJ9LdKzTRCW5TU1kEU5AS38xCijDd2PzI6DRrHJHQ4OI+gP9RmC5UVJ6eNtu
         l1Ag==
X-Forwarded-Encrypted: i=1; AL+hErEHBgi0ktUTUn8Z7nts77cxH165kYZGW6ED1iht6+5Qb/1Oq8cyO2OvQlNveeOwTWJnzsArZBWZtr+xj2YguBLO@lists.infradead.org
X-Gm-Message-State: AB4q+uFejrCkTrk1bQrKBJZ0dsy/zAHEGbnP8yWo+71rfr/CufMga4yi
	hLjmhcwLP31wedrCTrFlae/o5y+E2rZ5G92sRYCtP7WCLQjfKXGPdK/D
X-Gm-Gg: AZFdTZdJ0F9ASNM6ZXy8IjMgpiyzjkmUYFikyqAsISXjwkyaq7feiHb8pLRkRETzTg0
	AHufMsJqTvq9M0gKELhOB+NAVlJl9m0GsLSKUWDxwSJvolMvSw48GVCoxPrUf9j6ltf/PhtWHcS
	w4qBE7L6o2kt/6kiH/3ttZe8+H6FLs/Gt5gPhRd9nBIya/tS1Em4SLLQ3lTaG3cwaBC4G33O9OO
	a8VRjZdc0M0exx7HbIiX7N31fwFg6U0MTMBhmjN+OI0zzVWdglddfzaOB0EXn9+AVIKFLPLttYn
	sL5VpvwdHZWxt0SH+9cF6h2AkXpGc8ONODnc81lM7T+aUhU/iAGplagQAmcRCgnZ6XxyLFA2DJK
	6T0svSzrZkrbmKMv+QXEY1c6Np0abE+k7PkiSuoM+HUxaaZw4cbdTjp79Ph0YrfQFsIuU0V/56g
	ze4bV2yUA3CK3LSm4Epj8q/6Fid9/KJa9/TziWBkiF0GUxAjisyjwIYsURnPee0q5K1WY2yqQoj
	0evXg1FkeE2KFpjXAHE3sQy4y8+mcGVZz97F8nVLXS0pEEN1uHjl/TmO4MWHLcn/nnTm7YRzZJN
	d85Tjmx9OvfClQvRRUQZeioPwU/WDo5k7KhCiCP5OE8ifqaJ2QMsyu4mAPki5wQ7Q7cMKJ2eH1Y
	cT20JzbyC9cJmrl5zhYPCOL6a5Ra1GO3Tn6hP3PEIwMEupQMlvwLQOJ/qtVTdRfRQ3VX0luG4R+
	uB9MtDwKxabp4=
X-Received: by 2002:a05:6a00:181b:b0:8f2:50bc:d27c with SMTP id d2e1a72fcca58-8f274daf8e5mr20904612b3a.54.1798624437638;
        Wed, 30 Dec 2026 01:53:57 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:57 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: codecs: es8328: Allow arbitrary SYSCLK in consumer mode
Date: Wed, 30 Dec 2026 16:53:12 +0700
Message-ID: <20261230095312.164558-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095312.164558-1-phucduc.bui@gmail.com>
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_015358_646433_1C84EDA8 
X-CRM114-Status: GOOD (  12.26  )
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

es8328_set_sysclk() currently rejects frequencies outside the predefined
MCLK ratio tables regardless of clock role. In consumer mode, BCLK and
LRCLK come from the CPU DAI, so predefined SYSCLK constraints are not
needed.

Allow arbitrary frequencies in consumer mode by clearing sysclk_constraints
and mclk_ratios, while continuing to return -EINVAL in provider mode.

Fixes: 45749c918129 ("ASoC: es8328: Support more sample rates")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/es8328.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/es8328.c b/sound/soc/codecs/es8328.c
index 5a0fd72bd00a..74ae1eeb2783 100644
--- a/sound/soc/codecs/es8328.c
+++ b/sound/soc/codecs/es8328.c
@@ -599,7 +599,11 @@ static int es8328_set_sysclk(struct snd_soc_dai *codec_dai,
 		es8328->mclk_ratios = ratios_12288;
 		break;
 	default:
-		return -EINVAL;
+		if (es8328->provider)
+			return -EINVAL;
+		es8328->sysclk_constraints = NULL;
+		es8328->mclk_ratios = NULL;
+		break;
 	}
 
 	es8328->mclkdiv2 = mclkdiv2;
-- 
2.43.0


