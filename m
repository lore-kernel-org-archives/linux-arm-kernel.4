Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7B7606A689
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DTiiN3Kn;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=f6us/9kw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=; b=DTiiN3KnZNxDY+
	fbC/IrR8fI/w5RukvUWCcAzBMZnHOhMVDWLc7vANDHiQcngHuc943mbYlI9b8XMhvhPTGB5tcRQl2
	TAVyP1H4WjzCm3G4HiX9F3LCBbP1ocC8A3kKl+5LxvsRpgANcEcxajB1ti8sYicBeHtNl0l3S12Ec
	Ma1MOTx14t/h9NIsvi02c1qOteNlCxWd5qjeqGK+hzYH2kVwBppW5Y1iNuUYzuMqZpznuRHjdKfSE
	mYcwK3J1wYKWkrGTS6tStHi37BrWl8tBClEzktFPAX5+12mF3LAvrg2axzOtPxn4Gf0JEfdZjHLru
	fHOSR4MQq1dglF+K02mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9v-00000004Gsz-3LH7;
	Tue, 29 Dec 2026 16:34:47 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9n-00000004Gpc-1NJs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:34:40 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso50206185e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562077; x=1799166877; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
        b=f6us/9kwEWYBjQvBDsAenleRmk1SsvHhvRrh3rYkZ2wJhV2rU2vh4CeYOOV8D1SeGF
         zMUW2qotS01iOCQWcRXCbjE74MXf1Ea+vrYInc+LehD9oSq7rzUFICnsiHc0ueoGF6iM
         X8yDHwe8DTqFdthf6c/Tn09ysdA73DaI/2/K0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562077; x=1799166877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
        b=ny5l933TU6ujvZAzrdOF8qQBD8Xyg9W7eHKJiiDP5k4yEYZjnWeu0zpYaipJZwbOOc
         EF9VKYyItcSv7vswisEALEP9jIv203gkCjdp6RuN+bPJ9WOhtrHclVfgnYQG4C4eoKi+
         D53gqb8WqRWA2mjEX5t+f6g2PjuflSSksxqC1Oqv/FZGtMLus1RtsUid9ZNSuEmAkrRS
         C5HJGJUjYVbksJHrs9stJx5l8LO0CM0bXKho1kqXq1dGC5zmpmI1+T4vTcKqJrVmi7iP
         2H7owKnwPMr66gzrwNfJ4Gwon5RxBJT9KDfQ7fsmvieHjRw9lZ5BAKcQO5mQY0BRaISz
         XY+Q==
X-Forwarded-Encrypted: i=1; AL+hErFRw1nOZraPFC/Mvm79qwYRddnBwWy7CHVn4PPB8oVOxVMH6N3ri43+z4/xOKFTqXNGLx1oTy6x591fuJKBQ3wl@lists.infradead.org
X-Gm-Message-State: AB4q+uHGy+t2YEpzFEGXm5B8EH8rY+5iS25g0rSmzcLTkO5A5n88Bud/
	hU0ixLjdfjrl/bnATxgJIoR80oZwVUHbakXQbKrWyWqVx5GavcvJ8j0ebwUrTXtxqq8=
X-Gm-Gg: AZFdTZcfz+zXZHXcQOtcnjk0UvVgZWn5tJdZugxltKAMzBJSECTePG2tFlf8vg9aKQp
	YEC8s+/gcrZN07xh4fInyPPlw7oaVQ7zdenmbxJFzqiWy4suL1G97oEMGxB350Ur+1/OtQW51/+
	T44HDUMmCV9nhOFp4iAn/BIsycVu3PHELyqjvFa0FhAIfHUh3YFRyxfICtsU7c8yokFjqTwW7cA
	KmbKu1A0WujQbAJwzJrs1C19WwHiZT/syzZsJXZRIgNjN0WlHTx3BoN963rDD87Uzj3ylsPX1ig
	UefzzLWCJEJRObqv2rN/tCCXkEVmTSKFgmICfOsQwgg3HxY9xaLpMz41BSaRryIy0fEWw2Lt8+j
	GYKvNiG8K2jqlf3WCOBG2Xbbf6NAmyVNx3bByj3HAfdyPtKfUXJRPDk6f30yFItlNf2SPsmOOwq
	jiDuNblaeuDI/wvJv1SkaUD+vBY1bfOxxHEJZ62fHUOkAhDRZiaOEIixadC1V978xY4Wi+K0jlD
	5diejlif5Vf+CpmNGPwZRttucje2cfIGo2jJ7/CHFKpCpbyzDXc7ARcHTQa5vL4XLe35ZuwVGYc
	pWnb5NqfqJl60UfUw8AwlqYXfjmftCW2GDZ/Pl1iWlgJPXq/MikbxxQW9fiWDQT/HWB61ofo9F2
	MfYJHReDHNacghLmejvuCXvUIQhh3NZGY6IvNJcz/TrbV3ADQNRCX05N3nohk5uFRUUMoAqcvG2
	1/L1vK8VaP19CXYOIFLDaKqLULDoB28IY4QzNU4vwcgMFY
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id 5b1f17b1804b1-4bdcf8d76a3mr385321395e9.25.1798562077481;
        Tue, 29 Dec 2026 08:34:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/6] drm/lcdif: Enable runtime PM before creating the initial state
Date: Tue, 29 Dec 2026 17:34:08 +0100
Message-ID: <20261229163429.400131-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_083439_404103_EEF90B03 
X-CRM114-Status: GOOD (  13.63  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hooks called to create the initial state may access the hardware,
which requires runtime PM to be enabled. Enable it before
drm_mode_config_create_initial_state().

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/mxsfb/lcdif_drv.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 2be5a76e936f..8e263e6589e6 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -187,29 +187,34 @@ static int lcdif_load(struct drm_device *drm)
 	drm->mode_config.funcs		= &lcdif_mode_config_funcs;
 	drm->mode_config.helper_private	= &lcdif_mode_config_helpers;
 
+	/* The hardware is accessed when the initial state is created */
+	pm_runtime_enable(drm->dev);
+
 	ret = drm_mode_config_create_initial_state(drm);
 	if (ret)
-		return ret;
+		goto err_pm_disable;
 
 	ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
-		return ret;
+		goto err_pm_disable;
 	lcdif->irq = ret;
 
 	ret = devm_request_irq(drm->dev, lcdif->irq, lcdif_irq_handler, 0,
 			       drm->driver->name, drm);
 	if (ret < 0) {
 		dev_err(drm->dev, "Failed to install IRQ handler\n");
-		return ret;
+		goto err_pm_disable;
 	}
 
 	drm_kms_helper_poll_init(drm);
 
 	drm_helper_hpd_irq_event(drm);
 
-	pm_runtime_enable(drm->dev);
-
 	return 0;
+
+err_pm_disable:
+	pm_runtime_disable(drm->dev);
+	return ret;
 }
 
 static void lcdif_unload(struct drm_device *drm)
-- 
2.43.0


