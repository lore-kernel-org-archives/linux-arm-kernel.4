Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEE6606A338
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SAHDGQeI;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PfRENNDP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:MIME-Version:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=; b=SAHDGQeIPGWSYFvaURQmmh7bmk
	8H+5RnGmHEoRExVtZSuXlYq1sqBDkpTov2tYwRrO+uhZPZuIn5k3mmy+/OzAXiN0A9sGM9CQgpw/N
	y2LazHy8vKfNaDwOCQWnWAknUteNWLwzHcmTzs1Dws0RKBBXH3Sbp06XdeJvgKwwEi80ezyBrf308
	ZjooKFSnTHeqdWCgT3fa3wOY0DD6WTEsAkiSCyPrZvATQ3OeSveVYFFKip+d0astqD8zOh3+UH3jr
	9Ii3pDmJdb8PwBVYFxsFNtdlj0mUvhhMOK0O3/pnQaRW8dFxGABjQ6a+qgbzf18rjdb5q9ktdke/D
	IhvLVCkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsD-00000004MMY-3NYQ;
	Mon, 07 Dec 2026 01:50:37 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNsA-00000004MKz-3KVy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:50:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608233;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=;
	b=PfRENNDPYP3/j+hKmXHpYUhfgu7IZrdUtfGK709VqaIXPUhPwZ3NxQvST+VrwR52H0PCqu
	a8cDKB9ROPU3wczSDQ3eYvKoEw1k4OA9198z70wN7FjazESRqZ+sPqfj0Hiekx+hnteQrm
	dVnRdzGG7aDhBhEeiFhWD1JHG4aZC6M=
X-MC-Rep: binary re single
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-556-ga92h2EVNumoFlDEDXSGLA-1; Mon, 7 Dec 2026 01:50:29 +0000
X-MC-Unique: ga92h2EVNumoFlDEDXSGLA-1
X-Mimecast-MFC-AGG-ID: ga92h2EVNumoFlDEDXSGLA_1796608229
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so404609685a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:50:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608228; x=1797213028;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I8hj/R1SoTthjqDaxPA2sdujIvEAc6k3ph/jYhbHRLo=;
        b=d1upTFsiwWRwOOiVyCTEQHXBtDkOzCsSEDTtlaUgio+JT7z84R24R4lQBdwXYL0gBZ
         uvW1/lO3aiVJ21alkXMzVw8czi7D1NKCw2kPkQX1t0Ui4fB0t9cdvQnMvqWPZOztZviN
         YAC5qd1NBH1hlB+fJsYmDsP3BDfMVh+MZSJ+V8I8nCSf+5Wh0JxsdBHByK6y7tuw/TaQ
         w/SOPOgPUD6GN1MOqrx7kTYEnHvWg0wIh7HhB5ehWvKxGOVznrkNeA3bWj8EGEWtNi48
         1K8KcyerP3aahlz51ddwAvTiaxV//xAWw4g7eLKrX1wAUG5Zc0C0TF96TpPs2QtCXbyd
         qgSw==
X-Forwarded-Encrypted: i=1; AL+hErFfdkGKA0NN31xmUa4o/JCKG4K84IfAEbSzHQLfCeB3Co0QrO2tNGMopAnsrizDhdrDwNzcAWy8j+yER35BVX30@lists.infradead.org
X-Gm-Message-State: APuU4Z/N7yZzGL9hWUs9955UVFsYdYxQV2ZI+K4LMqy/nizK5Bauqohl
	e4A6MgocO6K+gOaADp2kH/Hr5grhKWiCvyaDTuG1LYGhbWCe802PQH/7pzZknX4uwjgXPCuOLvR
	pjz+/HJzIWhwhKxVB1jSMZyTXbiSFPKXvIp3HzM+gMJdcRVqKJ586PDXgZCvg73Lk9wkBd6D0No
	rd
X-Gm-Gg: AZFdTZeZ7SLkyE1JGccMTzXOc74hsAJJUi44bdbvbNXAilQFaB821L28ub5JpHjLlCh
	sE5ZLuBiqBrlEwnphMs1XwGOcIu/t/ihPfe+bqaPnBHn0g6mte0sAmN/y89gkO/NemaHS2wF/NO
	Jh+IPWHVLB6FnbLOxqncPKzaO+HjG7Eg8Lc672AbESPGARhVMePSb+HJuvbIx1tdxeDgiHIdYgQ
	tGFpFDWx9/+nhwPmXExx+jfS522v4jxqPmcjwDvBrqCJT7yzcMz7TLvUkW+Z8wqvf/9DqkBLLIA
	0cRpcQj8/fHMV9lbGcL5a5RYey0T/l34yoFSLnYrW8NgKcBKDW2tB/d9rTNe3R7baqSsJsalqhK
	1cASF6MBsYsLTS0kzQYA5HJXVPdoENM8h1qrrnL8ztXpJ0EQ9Sub5ROutFSemhxV0a83ePFeYNi
	WMaqWfySVWCu9UruKP5xHqHq9xyJcV+Mgsf2Jy16a/hpWKo3aDDRhR3brh
X-Received: by 2002:a05:620a:4492:b0:93f:3e39:efa1 with SMTP id af79cd13be357-94a827e2bc4mr1482467385a.23.1796608228388;
        Sun, 06 Dec 2026 17:50:28 -0800 (PST)
X-Received: by 2002:a05:620a:4492:b0:93f:3e39:efa1 with SMTP id af79cd13be357-94a827e2bc4mr1482463185a.23.1796608227772;
        Sun, 06 Dec 2026 17:50:27 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:26 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Subject: [PATCH v4 0/9] driver: core: add a shared sync_state helper for
 clocks, interconnects, power domains
Date: Sun, 06 Dec 2026 20:49:33 -0500
Message-Id: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJLQbEqxgWtfzCiKmmU4iGc
 HcrLr/FeyspokDpXKwUsYjKM2QcDwX50YUBLH022dLWxpaG/WNi/QTPmlwCn1zfVGjRVMZSjl4
 RN3nvw0v3t87XO3z6XWjbvmlqudtyAAAA
X-Change-ID: 20261201-clk-sync-state-8ad73e9e7312
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Xuyang Dong <dongxuyang@eswincomputing.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=5083; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=GylXVyfTu0AhZqOGeiRIBnaGGFCwKf4dhk0u5HjSrWk=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBM7LdYorm5uuYnaWXjnJIawiRly3Ura30aN96fKP7
 Rv7Aio6SlkYxLgYZMUUWZbkGhVEpK6yvXdHkwVmDisTyBAGLk4BmMgKcUaGY9/9ip+qXpl+p8r7
 rW7K6vrH6U57I6anKWvrP/Rc2JS8jOGfPvOVK8+m/5VLNOidMu15tf881wSNpVOFF37PNt6v4nW
 dAQA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: uGHYzlhsqz-ZTlObuI4PjpNiDZpfZlosgfKQQeIHEoU_1796608229
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_175034_899652_54D36EB7 
X-CRM114-Status: GOOD (  13.11  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core
only allows a single sync_state callback per device. At the 2026 Linux
Plumbers Conference in Prague, the discussion settled on rather than
having each framework install its own (mutually exclusive) callback,
the clk, icc and genpd subsystems all install this one shared callback.
Because they install the same function pointer, there is no collision,
and every relevant framework gets a chance to run its sync_state
handling once all consumers of dev have probed.

Merge strategy:
- My suggestion is for subsystems to leave an Acked-by, and merge all of
  this through the driver core.

Changes since v3:
- Drop the list in the driver core; move to a shared helper based on the
  LPC discussions.
- Export genpd_sync_state()
- Allow icc_sync_state() to be called for any device
- Have interconnect framework set icc_sync_state() for all providers
- Link to v3: https://lore.kernel.org/all/20260626-clk-sync-state-v1-0-4156d8196dc8@redhat.com/

Link: https://lpc.events/event/20/contributions/2504/
Signed-off-by: Brian Masney <bmasney@redhat.com>
---
Brian Masney (9):
      clk: implement sync_state support
      pmdomain: core: export genpd_sync_state()
      interconnect: allow sync_state to be called for any device
      driver: core: add dev_shared_sync_state()
      clk: set sync_state callback for all clk providers
      clk: qcom: remove icc_sync_state() callbacks
      pmdomain: core: use dev_shared_sync_state instead of genpd_sync_state
      interconnect: configure all providers to use dev_shared_sync_state()
      interconnect: remove icc_sync_state() callback from all drivers

 drivers/base/core.c                    |  30 ++++++++
 drivers/clk/clk.c                      | 132 +++++++++++++++++++++++++++++----
 drivers/clk/qcom/apss-ipq5424.c        |   1 -
 drivers/clk/qcom/clk-cbf-8996.c        |   3 -
 drivers/clk/qcom/gcc-ipq5332.c         |   1 -
 drivers/clk/qcom/gcc-ipq5424.c         |   1 -
 drivers/clk/qcom/gcc-ipq9574.c         |   1 -
 drivers/clk/qcom/gcc-ipq9650.c         |   1 -
 drivers/clk/qcom/nsscc-ipq5424.c       |   1 -
 drivers/clk/qcom/nsscc-ipq9574.c       |   1 -
 drivers/interconnect/core.c            |  32 ++++++--
 drivers/interconnect/imx/imx8mq.c      |   1 -
 drivers/interconnect/mediatek/mt8183.c |   1 -
 drivers/interconnect/mediatek/mt8195.c |   1 -
 drivers/interconnect/mediatek/mt8196.c |   1 -
 drivers/interconnect/qcom/eliza.c      |   1 -
 drivers/interconnect/qcom/glymur.c     |   1 -
 drivers/interconnect/qcom/hawi.c       |   1 -
 drivers/interconnect/qcom/kaanapali.c  |   1 -
 drivers/interconnect/qcom/kuno.c       |   1 -
 drivers/interconnect/qcom/maili.c      |   1 -
 drivers/interconnect/qcom/milos.c      |   1 -
 drivers/interconnect/qcom/msm8909.c    |   1 -
 drivers/interconnect/qcom/msm8937.c    |   1 -
 drivers/interconnect/qcom/msm8939.c    |   1 -
 drivers/interconnect/qcom/msm8974.c    |   1 -
 drivers/interconnect/qcom/msm8976.c    |   1 -
 drivers/interconnect/qcom/msm8996.c    |   1 -
 drivers/interconnect/qcom/nord.c       |   1 -
 drivers/interconnect/qcom/osm-l3.c     |   1 -
 drivers/interconnect/qcom/qcm2290.c    |   1 -
 drivers/interconnect/qcom/qcs615.c     |   1 -
 drivers/interconnect/qcom/qcs8300.c    |   1 -
 drivers/interconnect/qcom/sa8775p.c    |   1 -
 drivers/interconnect/qcom/sar2130p.c   |   1 -
 drivers/interconnect/qcom/sc7180.c     |   1 -
 drivers/interconnect/qcom/sc7280.c     |   1 -
 drivers/interconnect/qcom/sc8180x.c    |   1 -
 drivers/interconnect/qcom/sc8280xp.c   |   1 -
 drivers/interconnect/qcom/sdm670.c     |   1 -
 drivers/interconnect/qcom/sdm845.c     |   1 -
 drivers/interconnect/qcom/sdx55.c      |   1 -
 drivers/interconnect/qcom/sdx65.c      |   1 -
 drivers/interconnect/qcom/sdx75.c      |   1 -
 drivers/interconnect/qcom/shikra.c     |   1 -
 drivers/interconnect/qcom/sm6115.c     |   1 -
 drivers/interconnect/qcom/sm6350.c     |   1 -
 drivers/interconnect/qcom/sm7150.c     |   1 -
 drivers/interconnect/qcom/sm8250.c     |   1 -
 drivers/interconnect/qcom/sm8350.c     |   1 -
 drivers/interconnect/qcom/sm8450.c     |   1 -
 drivers/interconnect/qcom/sm8550.c     |   1 -
 drivers/interconnect/qcom/sm8650.c     |   1 -
 drivers/interconnect/qcom/sm8750.c     |   1 -
 drivers/interconnect/qcom/x1e80100.c   |   1 -
 drivers/interconnect/samsung/exynos.c  |   1 -
 drivers/pmdomain/core.c                |   7 +-
 include/linux/clk.h                    |  14 ++++
 include/linux/device.h                 |   2 +
 include/linux/pm_domain.h              |   3 +
 60 files changed, 199 insertions(+), 76 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git riscv-dt-fixes
change-id: 20261201-clk-sync-state-8ad73e9e7312

Best regards,
--  
Brian Masney <bmasney@redhat.com>


