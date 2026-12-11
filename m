Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05E7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rRIARsGW;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Sp/a/WoY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=; b=rRIARsGWxuBopVr71gk4YmzTgQ
	r8uPzPYAaG9kFZ+qp7ij8igjzl3uSu+tBK26lIhMwlpjLWegkigFrVKABih4Z2Z3VkVWV1L6Uh6ft
	bm1jh58PLSgVHTzpTd/rwf5+I9fbQQHmkcoo4NfPG0sxWL+RYpwddYi+j+8BiWdWzbuTZFZc4qhMr
	Sre91tIBk/BSPqfBmaoCXe+XIceZ22mxYYR+eo6rE7Z8FVc8MayJsiC8j0WtKPjruz0wr/xNnTVb3
	xRx/SG/N8cz5c92z66YUKkQSGsrgCtzmR955moSDABr2mZfq35VkOXHsqc9OoijFRTk7cQtzavbAu
	ARqwaxmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxg4-00000000ONN-331a;
	Fri, 11 Dec 2026 10:16:36 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxg2-00000000OMC-1FeZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:16:35 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4934215e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796984192; x=1797588992; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
        b=Sp/a/WoYnhvZsJcGkPB3DyTv9xA8Hq1T3JOjuXOARoTw8J470fsuOKu7qTMEfvPKNu
         HCEcv0k4JPKYIklEfHyb3byFQ5DxTj+O6ATm3jfe9gz5ZU1XFnEB2JZB5xYFQZdgHliq
         mkStx5gzWZbBXxFWWB5167VlHTBPVhYJ5qCKg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984192; x=1797588992;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90AVnZXi4C1BtXxy/SjNPpOMI7IEbVDNQHYgCAAXoCs=;
        b=PjC/opH2JPJ8Wm1G/gQBD3dwRAeirPUnkGnisbUJIjx7GDc50ErTMMhauc35QBaJ+g
         HYm4Zt7aAMsR6KDiSgOEYi7QxGx6CTNkgS0mFGYuwuQT61gDTkkb9ztmR2apUO4O19fK
         kolxI1Xmok5KolNblcFRAPGYUnhabOSOu6RZDTUE9k2v1BUBSfS4m+SaVubXKMS145Pn
         ru+e8sKkTMeBYYSe9A7H0wsxSJv4EcRARsjraISVS+GTPajH+DBop1DR1W0y2Fw6SW5T
         kHr3QLRrZuOsrDg3kJ6zUxwBms3IQoLoaHHrWeCCYGLH2y9g5opFy/30oeqVT8aPAvLD
         Ihgw==
X-Forwarded-Encrypted: i=1; AL+hErHLcUc5Tn78sVzBJzmCVPt0NmnzyThr00SOcxIp/K0SQ6eiY9RyuVa1Nn1OP0zjgAhm7Uh8wJtj95k9tTBpaYXm@lists.infradead.org
X-Gm-Message-State: APuU4Z+qggJGX2qSleCRb7jtLtqvav80JLN0i+sPdXOTv41B8Im/r5Lq
	SynopXRRGJanTmgjiMIu7iBuiRRj/VkG++7YbycN4h1cXRw8Fg0ChIh7UHRbcT+xJd0=
X-Gm-Gg: AZFdTZcS2ZalFTtc28D4JGvNWZk7l2+cxMurVCvlEO+URP1DWRgMwupQplLXVq9Sn9V
	S5ZYPk1rasKPlBDNBeaRMR7NkEKcoC7Nonod59Xk9/7JA0RkhGEnQi+vkXEsGp+0nxFMrpNKkC1
	pjBIrdivI5T2dQeGS2k6dX793veJsuV+aPq4RoF0VUi03r8rV2iWj+tEBKLM1BdizusEVBLCFN/
	PlTa7EDgf707weNeMl7ENcJx6v6pnLV4mVa/jZJXbrOyPYeJEwraGfOlBnkNyG0ntm7MRgFxKZ7
	B73EL0jsPk4T3kaz2NeZaR8rhReelGdB0nu8ChulpZDTp8GHe9OSBlCF+E0o/V+ErJtNNzNRyJB
	UiFmK1kEePHcQCybyhYcPoHpzKjO/+OiypbDP0yMsN1dBcButO7SAGgvtXxFLGoB/8d9P7a5+p4
	AA+/taqWufJJdYsNOHzhNyh+Lx6eCDsa9FZ8OiPv2fZcXrkU6h1Pxm5LsoUIV0PSRZRe9236eAu
	kZiGb9MSir6WBKx7lqJFPwv5Wv0MLJeRn0uuq1fUzjfsvIWirBPIfBytHsg6F1NFGNIkbbDmCCC
	8py2Fm8CPYXIKULXiz5kliSUR2Egk5DUZSPdfJMcryaIG8AJZtqAzB7h4amPJCxHOm+C9Gon+12
	VoAAWC5liASMCEDWVtOiXM+wG608vlho2pYcwQEbPP05OlW4V2Ts=
X-Received: by 2002:a05:600c:3f18:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc27b7486dmr33876785e9.16.1796984192029;
        Fri, 11 Dec 2026 02:16:32 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:16:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 11:16:13 +0100
Message-ID: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_021634_369024_0A2BA748 
X-CRM114-Status: GOOD (  11.68  )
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

Fix both. The two patches depend on each other, since the panel stays
in reset when only one of them is applied. The board is the only user
of the driver in mainline.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/


Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity-misc

-- 
2.43.0


