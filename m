Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04A2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f4FL5D8R;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TGj5qZ6A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WDoJXBfzQDRzpNikvrTlz2m7wkRpTjCSiQKxUm/6BsE=; b=f4FL5D8RUJiNyE
	tfhwtXKZSrzDOPVswAOx/AAhpFCZe2IrP2526a732s0hNf3rATJlEU2RWPw2cPWTxCVjQeOfnGBfs
	2n3fSGAttod6UwPMgE//cREW4jI3HgHQx8gDhrRJGGs1Q5k6E1yiTnVxZqe6xOZN02Ll/qYueMqwK
	N7M3iNib9tzx3vi5jL+NpNgfXTy+YXR3tLuNsn8O00tnQlRYQDtNKO0f9VZpBY5TzIrPe0zv0Edkw
	oP+pym+gq+nvCIrABgsFZ1hWp55l4MIs2pRe3ZWTt+YoXFOBkEgD9wrjsT6l86C6Pg+3OZpF/Mxmf
	koiBIIH462s6kO9CfweQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Er-00000001H1k-0042;
	Fri, 11 Dec 2026 16:12:53 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3En-00000001Gzi-17ZE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:12:50 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4aa5833c263so778919f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797005567; x=1797610367; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WDoJXBfzQDRzpNikvrTlz2m7wkRpTjCSiQKxUm/6BsE=;
        b=TGj5qZ6ASc+VaSSrIhm6TVLMB3FtnGWBHsRiuQxCYGqi8wQTdd1UDY5cSsptHZqLcj
         cOSVyIfIGNYDPmoN2R0o/skxvE04mUcNWVdt1LzjSgDa0R/SeEoBwVhm1MtofoiFkpu0
         crIWbFf1+i+IBtx2M2Sgb5lBt5u0sNGAgTakI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005567; x=1797610367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WDoJXBfzQDRzpNikvrTlz2m7wkRpTjCSiQKxUm/6BsE=;
        b=zg5j0GTfEber1prL/21kDbxnGyqBjTmqOo+RmIyjB3PBe8fBbzpCHC8AKTIL2avnBb
         ulClyWOpLyeKmJz1WZPQT4kvz8F0LvgKqgFsf7MW5+GG2gdR8Vc/aZ9B5CB3q63HGgjg
         D1kFwa5O9iWgMI29uvVj/47qDzGn/6wjV1cFVdykE93//6DZT6lbTXZZBpVdx6j505Rw
         ScvkVRDg61jIv8qkq6RKU0mwhwgM8upgtoMOggkI47Fb6Yr+lCt6qmJn+w46sMZ1Cehw
         OKcko44p4+qiX6GzZvpFdpvfJOR+j7Qtq8/7BA8HAmDOsZ8WYVs4drMKMexjSrCUUruf
         59fg==
X-Forwarded-Encrypted: i=1; AL+hErGW0VHTbQrgv92LdPr2jgVOnb05MogzqFcEzBellK4rx9o7nDujMO1alyBNdxgJAKZxe8k5hTfnXaHpXT93y2ur@lists.infradead.org
X-Gm-Message-State: AB4q+uH0ICSju001tTdo5UcH94Cep1oqZjD5T/t2TgFTb0K5163g+Hk4
	/sEjLbT9di7xGnp5bKbTJW9fd+Q9E4Oq4StGjDCQAbEok+KnrxXrx2aoSHD8kr28YI8=
X-Gm-Gg: AZFdTZeWW1Fvdq1huQGa7yflds40L1JQBXoPzNbIp+bAAUPcSnnUEzCcfuyw4+fsBUS
	378OtQfdYgm6SbITHuHmroUDGQH6xDWLIGCMomwDNrxlfFYQ63Ghi+H1S0VpCaqsr5qM1TKvprj
	FxcNN4txitgqFxdiqYxY7mXs16fkFolIR/UUiDQpLtQ5sekNEOw8+iD/SnQ6w27P4OU24GUXt7B
	w0q7peTZ43IeAgnRICrhP8r65rc81znrvmpnZ8l8LcmZv3dqae3UeXoccAled7LxPjyk5DxtssO
	D9m/kPzRDEEf8+gXYkcPNZyrtnTK4ibu2aSHyiYM+r1SObpJypY1XVFx8nEBWc1xPqqGZZucUyR
	Uz/4XprP8sOk3IWU4gdiUB5S33T+83S8COBGs6oGtTjqNTnszOoztGmh6SwmIFJlUks8egUAVNd
	bDD9pBDuhT7suYevQtlym/ZG/2bxbrH+6UkCc1PbcLPiCbtxEAAEfcd8F0N7Cb/6G0IX7io0YZu
	POR+CrGAEpHLyicHxPxjpQECi8KFgLoBnmBjCostUXCiu+yrZkcqB87LsFgdryOf27p0jRnytTc
	3H1vzkI3WlyAC5sbtz2o0Xut8h3uh/2Cy1jmtiGyhpa+JqTT7GnYAkMRE4zCGuk+TH9ZbJO7E3w
	szabtKDaOLEn66/vSUq1jXA3yFnCXGH8DXquX8VJ21AbTzlZ6aL9tPeRcBzy+va/cC2aved8tbp
	rH7YNZucJ/28+CSHQ+jPeQ
X-Received: by 2002:a05:6000:2d12:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4e33ffa05ddmr3986908f8f.57.1797005567239;
        Fri, 11 Dec 2026 08:12:47 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-50-146.pool8288.interbusiness.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm6568922f8f.33.2026.12.11.08.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:12:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Yannick Fertre <yannick.fertre@foss.st.com>
Cc: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Philippe Cornu <philippe.cornu@foss.st.com>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 2/2] drm/stm: ltdc: select the pixel clock source
Date: Fri, 11 Dec 2026 17:12:34 +0100
Message-ID: <20261211161237.1651668-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
References: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_081249_369825_0265B818 
X-CRM114-Status: GOOD (  14.21  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On STM32MP235 and STM32MP255 the pixel clock is selected by the SYSCFG
mux referenced by the "ref" clock, whose reset value is the LVDS PHY
clock.

Select the LVDS PHY clock when the LTDC feeds the LVDS encoder, and the
LTDC kernel clock otherwise.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 drivers/gpu/drm/stm/ltdc.c | 21 +++++++++++++++++++++
 drivers/gpu/drm/stm/ltdc.h |  1 +
 2 files changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
index 5311e0b3e8dc..8da0d5e2c7d5 100644
--- a/drivers/gpu/drm/stm/ltdc.c
+++ b/drivers/gpu/drm/stm/ltdc.c
@@ -942,6 +942,20 @@ static void ltdc_crtc_mode_set_nofb(struct drm_crtc *crtc)
 			bus_formats = connector->display_info.bus_formats[0];
 	}
 
+	if (ldev->ref_clk) {
+		struct clk *parent = ldev->pixel_clk;
+
+		if (encoder && encoder->encoder_type == DRM_MODE_ENCODER_LVDS &&
+		    ldev->lvds_clk)
+			parent = ldev->lvds_clk;
+
+		ret = clk_set_parent(ldev->ref_clk, parent);
+		if (ret) {
+			drm_err(ddev, "Cannot set the pixel clock source: %d\n", ret);
+			return;
+		}
+	}
+
 	if (!pm_runtime_active(ddev->dev)) {
 		ret = pm_runtime_get_sync(ddev->dev);
 		if (ret) {
@@ -2005,6 +2019,13 @@ int ltdc_load(struct drm_device *ddev)
 	if (IS_ERR(ldev->lvds_clk))
 		ldev->lvds_clk = NULL;
 
+	ldev->ref_clk = devm_clk_get_optional(dev, "ref");
+	if (IS_ERR(ldev->ref_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(ldev->ref_clk),
+				    "Unable to get ref clock\n");
+		goto err;
+	}
+
 	rstc = devm_reset_control_get_exclusive(dev, NULL);
 
 	mutex_init(&ldev->err_lock);
diff --git a/drivers/gpu/drm/stm/ltdc.h b/drivers/gpu/drm/stm/ltdc.h
index 452352e645d7..b518f2a69a30 100644
--- a/drivers/gpu/drm/stm/ltdc.h
+++ b/drivers/gpu/drm/stm/ltdc.h
@@ -49,6 +49,7 @@ struct ltdc_device {
 	struct regmap *regmap;
 	struct clk *pixel_clk;	/* lcd pixel clock */
 	struct clk *lvds_clk;	/* lvds pixel clock */
+	struct clk *ref_clk;	/* pixel clock mux */
 	struct clk *bus_clk;	/* bus clock */
 	struct mutex err_lock;	/* protecting error_status */
 	struct ltdc_caps caps;
-- 
2.43.0


