Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7197606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JwDtVxmP;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=U+aFZiIS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=; b=JwDtVxmPcbKK6Is5iE6cJXzaTi
	Rst0qxiBOGEemUvjSLFBCg/k2weBkxbMOvTKivgVAjTOmxfk3S25iPxO+AuOpFYQVsBQ04U6ugj9w
	Nha/nyEei7BlDER2ndWtyYcrUlSrZGVfr7P4Gb2ridbbhRF5GYAjPJacb0+wz0JyI/lOwEVGlzPKu
	jCipVmBOBV6vNZxmCMjdHIV8g5sfxTjnz6oIwHoJlcnAqQQT1dSSjx59DK2D6lIrwl+4Lc+use/Fe
	A7qGPdCJkqUSz4QU2KVh0U2OTBRvwG3A5WboxOIwEzGNmgIx721/Z8ya6RePgJ/k/FW/HncaEiN7w
	h8JJ1ePw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc17V-00000000t1X-1c0a;
	Fri, 11 Dec 2026 13:57:09 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc17S-00000000t0d-0nuY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:57:07 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c55b2b09e44so155859266b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796997424; x=1797602224; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=U+aFZiISO9blDWcaX7jxdBsv5gcEZfzsZkV/Fw67gVmzPWrD8R1YC0kZLP0TNw7eQh
         0b8RLmqafDdqkxVOm8uMUHLxkuxlV8rVFVH5rAWZez2unM0UUypwC6PG63jOdzKbQgvD
         vA9ujOBfB2v2DxgA9lpSG7Y9lXUMB4W4L3xjE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997424; x=1797602224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
        b=s+feP5hVlfIDdtvlQyg2janayUYa45yuIiEKuQZsQQ4umYaQ00u0bszq+wDUxnpWCg
         IhzaA1JXV/V/q1yvLEt1nqV4aQlck8mu0q2hw9hYHTjy3kAGHdk7SUVKfnrzjWOUuwMn
         HF2sHlfIDy0O/Nl1LgRFVwPiul5Q6WfE/ZP5BbXZatq20GaXAAXy6QFbM1RRq+saw6Gh
         /6uw9755SnGFgCmNX1Chg1eg05s34jSn3/7ZfXl71ZlsnWcZf1/y5g9AqG3uBJLSoeCO
         S4FpE70P+eHNgziJeJIDyvvR9oGg7hTYmWkDfM9z39/ztE+mHFbvSfMVyPFi+TXIoY1t
         k4ug==
X-Forwarded-Encrypted: i=1; AL+hErEtZZ3Nwy4Y8AhpQJp3N7tLsHmBmYG1TmPHFUN9j/0aXyOtaeWeZxcDRKNCioKX+1tKzkMVRMuROFeUYGyhWpTd@lists.infradead.org
X-Gm-Message-State: AB4q+uHURQSG4Qw+g83xKM27kLw27kba0wwhIv7abLF3unEnhqdlxtuM
	DtGgFb6yyIJvrXl42v2WYO3/ZiWU73yC25I59bTuGueqrl8Nfuaj0hi1e9xXM/kyFRw=
X-Gm-Gg: AZFdTZdg0IpLxUR+BKTwsTkA5pmyu9noCAK1MjK7fcQ3Enhbg01LEDvJcLglrB+3Mhl
	+WviRGZUV57RUPeVPx9s/WFpue/8gQHJqDSX9gjGucPVT2qn3I5zqCxW1mPU5ZzVRIuLphnTAu5
	awLcAXMMzuke85bnQg4GDn/oT6fJFNrV8X9y4HXKoDht4XJEUvf2XD6Zr0GDQ9p3ddNHYU/+61s
	i9w9oo2e42FcOYhXzIsQCAIi5poZkp2o7u915sK/8L0wL2zVQlBlYWnv/iMBQVf8EBild/4IIDH
	JpAr+csCRKbS3iy3gti/TnAXoHTQVCWJri5lnA5Gsf5ZNCzGWx797y0Fk3A4QiZ0NxaJYv0kSBB
	UBwd52h7FKAlO5+ZDcs03Drhhy2XEAwiGI9tjGUvYCX5jGFEtMYcuwj/nmO5rt7oLOU+HXXKL73
	kP1K7c7u+LA9xHTHnKpFcw3HtiRe3tAcw0YqV7as9xT5zLlp9oEJh6PuqueeLmsoO6JmqQXHl4P
	FPA6mb2AB0cCzjRe9uRFOMDlxbBy/jVzZwi5cz2qTKpqdPBdSKawNcO7q12Hge4WD4+O/6bfcxy
	OPSQZY3xEC8OZGxEkjbq40graAjxgnyXcb58Y2zd3fjdOnyirShA2hFaEp2b8Ktw5l54bCiyGtj
	k7ySk27TG89ntbkqFxWnReCYPj7NrJU2FWyb/S4aqKDTGH/0DkEV/V6Q/f4Ege3lEp6FvNYJAUq
	s8a8l746g1MDZNMMZU84Mj0e7OtQndXdhPmoEavzGSlviHeFo=
X-Received: by 2002:a17:907:3d44:b0:c55:9359:ee5a with SMTP id a640c23a62f3a-c55d0cc1ec5mr201824666b.4.1796997424055;
        Fri, 11 Dec 2026 05:57:04 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:03 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 14:56:52 +0100
Message-ID: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055706_257754_BD2EBFF2 
X-CRM114-Status: GOOD (  13.51  )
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

The reset line of the Synaptics R63353 panel is active low, as in the
example of the binding, but the driver drives it with inverted values
and the only board using it declares the line as active high.

Fix both. The driver patch adds a polarity quirk, so that it keeps
working with the existing device trees. The DT patch must be applied
after it.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board, with the old and the new device
tree.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/

Changes in v2:
- Add the polarity quirk for the existing device trees
- Drop the Fixes tag. The patch must not be applied without the
  driver fix
- Add the polarity quirk for the existing device trees

Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpio/gpiolib-of.c                                 | 8 ++++++++
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 3 files changed, 13 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity

-- 
2.43.0


