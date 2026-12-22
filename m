Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC40C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 17:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nRfd079G;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fwrAkt1Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VEFX66r51XEZ+vzt2B6iFvdOz+IO9UmsPejP3zb7xgY=; b=nRfd079G3Xo9n/dkhgLGryj8Eq
	bZvPUOjXRus0bdtDiaH4oW03bjeKoeik951ajVDfPdoI2D7bi01EXCBmotX8psrdoNJRg5D8G7q5z
	ipcb3kvWG999AY9DfYPuhZlVJPfNqcAqpWB8Pt+IBb1u8Se1DOSv5NgYlmV/773r2vDbBHFaSF2GR
	58o/2nXHlXQQKbIv1cXWB5S5kcfZdATutOvCfAq5YtMB80A53ynEdwdzWvUERhkzsv3/xLAU6Vvdr
	as7yGHA6y7evyzqze4UwUgvkb99uDA3+T4QpPqz+TnXA4iA0aKZaD7YolpIi37UD0gzi7H1n2E4r3
	tPvX6LGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Ic-0000000B9m8-2o1a;
	Tue, 22 Dec 2026 17:05:18 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3IZ-0000000B9jx-0XcX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 17:05:17 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso714839f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 09:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959113; x=1798563913; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VEFX66r51XEZ+vzt2B6iFvdOz+IO9UmsPejP3zb7xgY=;
        b=fwrAkt1ZXcX0Z7gspTrxkftMSuJEpP8qyWlOdghd52DWuksXzaSoqbSfJoyjRb2v2j
         tzaGL66kPOyUtWPQaKpMtkQfDvUwwU6JbPwbZFo6LrQUgBDiLvgxoGbV7sZTTjXySWxv
         n0q8YDjfkJR9jj+rXtTy6U3FN6/l10jM4ZduWoMuQpT2CWoRvkNeBL1a0ZVufZyahPBw
         xXP8EKs/6d4p3ZxuxqSuAndnUgOVuRGz3mc+6xEqv3Iq2MdhsIwuXLJ65Wn2HhGQFGPs
         tmD/jdTVZBesHTibDu4e/H2M2kRVmJciyAVj6HyYYSw2CULwLO3J4lSDOCS9Wdc8keZP
         My1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959113; x=1798563913;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VEFX66r51XEZ+vzt2B6iFvdOz+IO9UmsPejP3zb7xgY=;
        b=iokFq+wKct8bI7tFnnHdvISaBML/i/GwCXbXXHIqsj/J8QKY+V2U1Im8oUQoX8TZui
         K5Ogzs1jQNmlKOSN5RmYXLU7p3ugjayicYJLnZfHtJloXdBjva3camAzC6kxXvZJhsAd
         YKxWR7M8p7aXU9z3dkRrUx6ldmpxjar0diIbIPZXCTbo8FAQX5J8FLH27BkvSeKKlqjq
         c3QXjqhhNmOAyETuyOQoiIUQEEBU2bIcl+uQlUcla2Aady8LPTScDeS5IMlIKNMJGR1S
         HBb8djmMzjK9VKGfuraAbU/eqIPp+rxPh4cLfpU3blT90wgbtWe4R2qAYGEezFXQrSFl
         aNTA==
X-Forwarded-Encrypted: i=1; AL+hErHXn+NySDpuUKbr60zTzj8haTehPQZX0aTvBpK34pqkAz+RmWb6tGlnpcdfJm4eb0OV2qO6wtYQCLyQ8egidvER@lists.infradead.org
X-Gm-Message-State: AB4q+uHPbfOAxnKeXbyPGA1bJQ46bUoMzhsfmq7gmf8cxYGuwrDVOcgn
	1Bucym6wphZSaiVyviIUAuoh8065EaWoVdnm2OqlKD5FG35Z1jcCp5eMqiQrWIkiiRk=
X-Gm-Gg: AZFdTZdpSVRF9fykvujBTUF4mD3yoLBcW5oLZLxqo3twVDuyR6+PFi4nIU+vlYsqy8A
	E+qZ+d8Mp8wpwWmm2rkW8+HrOUL3TPR1MIG7M2yMoTjR4bWUT5361Ch7y33ixlNVZFdKA6gE0gi
	5iI2MrY0nqUj9i2uBDYreXv9cqI9JULYKp8mZQX8vLaYLOsUsulUaAW3aK7ABtZ7iWiY/vZ4LfY
	iUanbHEM/Eow4HHOuPrv3bHNjOCTcn1uS9JzfO7/BBM1A5w6P++W59zbSpQFp9rfKuqwdW9nUcW
	6+J89FE6UfWlOc4uxsvdRgknb2qnKaXnJsZQUsMlM4KbyQ0steKu21+1REDyRk5Aco0E+HsXp6q
	x/PKABNCBSa5vCuLD47fPpMhZ8xmXA0CJiwKU8QOObEC61YZAWDC0X9Bf/YTxyqCUFihok1SiPF
	iQmWVyFhkCvpXbNwm7uVGQCynB7iznvEG+SRSO4VphiqW4d0ibArMOqVjVXsKpldioZedunMHph
	44RtGBTVT/vZseQA0j/JIi2UcG4uRohYGvcsVyjTMQr/mRfeUFWM4rcQWV9LDQi3VxCSgVav4DG
	rDOc3e220P+a9p1MoxWFmESYXUDMWA9AiaoWXz7vvbiCU/M=
X-Received: by 2002:a5d:64cf:0:b0:4f1:37a2:cc9 with SMTP id ffacd0b85a97d-4f137a20f24mr3717254f8f.36.1797959113250;
        Tue, 22 Dec 2026 09:05:13 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:12 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Subject: [PATCH v2 0/2] ASoC: meson: audin: extend register range to 1KB
Date: Tue, 22 Dec 2026 18:05:03 +0100
Message-Id: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAL+tKmsC/42NQQ6CQAxFr0K6dsxMgyCuvIdhUYYKNTqYDhAJ4
 e4CXsDlS95/f4bIKhzhksygPEqULqyAhwR8S6FhI/XKgBYzhy43NNQSjASvTJGNcmN09/DkUrR
 UFJktYJ2/le/y2dO38sdxqB7s+623Ga3EvtNp/x7d5v1xMzpjTW5dmmYuRzrTtaLpKZXy0XcvK
 Jdl+QKim1dE1QAAAA==
X-Change-ID: 20261217-audin-increase-reg-range-251420a99609
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1902; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=HFrdDTZyFyZgvWTBh5kX2lOAtRg7VaomOZ14NSl7IA8=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa4/ON/969KZelr5fXNivvXrfLGdu3xxiaBj6TER0z
 jG5kx7SHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZiIVB3D/+ycjYu0nHseL1P+
 vl195xEtnlad2yJ1J5Y0Pm3NOzlPxJ2RYXaf9d7EygONb/99dEux3t9w8NPiI7faOeYYeHeve8l
 RwgAA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_090515_190729_1FD80D18 
X-CRM114-Status: GOOD (  12.64  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range, not 0x148 as it was originally
proposed when AUDIN driver was introduced [1].

This work has been tested on 'broonie/for-7.5' because [1] has already
been merged there.

A big thanks to Martin for the help in gathering this information from
the Amlogic team.

[1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/

Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Changes in v2:
- Dropped the 'Fixes:' label on the dt-bindings patch. [Krzysztof]
- Link to v1: https://patch.msgid.link/20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com

To: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-sound@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org

---
Valerio Setti (2):
      ASoC: dt-bindings: amlogic,gxbb-audin: extend register range to 1KB
      ASoC: meson: audin: extend regmap range to 1KB

 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 sound/soc/meson/audin.c                                         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: d4ca287397a87eed6b15ee2b744f647b927fffae
change-id: 20261217-audin-increase-reg-range-251420a99609

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>


