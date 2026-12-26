Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72987606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A8QsvFZ/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Um8YKznF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=; b=A8QsvFZ/SFIAoe
	RWqD5DqpcCrzBy8A6vZ+BWQIjNsbMAvYNXRBl1my3XrYAMbOHGi5lva+oFLuRSsTpEpZaGeEmhtFf
	BN/t/aNlDZgE10pNDMMMZuJRxM1sbwJ185vw8GlGfhDgsFlbVqgb/a2pSe23FzydHFPBQWZSENyk8
	7xo8cAAVwZ4cr2xq/cxV/yrF31HoEcy9/XDzW2XOxESdlQcr/KwzvxiLcKQicIEIFOslYy7XfMnMK
	BKNob8t1Smo0CdlXXhMB7YmmmBShBkcFrnLaXqzEKy6HD2BxBa9UJ00sczHmg4NZRo2nJi89itKF4
	xfskkJiBgHB+DfP3j1jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmf-0000000H8SL-1Rz0;
	Sat, 26 Dec 2026 08:05:45 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMlu-0000000H8K1-1MKi
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:05:00 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso36640785e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272296; x=1798877096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
        b=Um8YKznF8hmjvmO2A+ztz6rSf8gz5lXrljvY7bGj57/v8fG+fhLURRZFfmG4QTTSr8
         elqGwMAnIgOQh0ojbuQwOf1xyAFPAesDFqdQA7aX9ZCjnA65Mvc924vdfts4RszqCKtw
         isWsYjbXRa1lxZYnwRVO/TUNHB5heRj+n8aU/tY1QNGAiUCzSBbNEy8BH5IwRBi2ZmP5
         FDILJS1FyJ2/nnwDfTdCCOfp8jVzgBHGOd80Ub8r2vxX/J/EbaQZVGNChIKaJgmxhtTs
         o2J4ZF1CvmE7YdJ46qjzTVNwrLFoA7sfaO6saVygagwmkoNpCyliQQfzhMrg9Wh8wu1Y
         6YPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272296; x=1798877096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cYKenBFilRPtVDmx349MtMVwGeOnbCAFBwCD3m79aMg=;
        b=Hly7BqgDeb6LYENZ5BYRihxTcf7OnuvMBDKVAjeWOwTCE/x5JzLUCtH8QbPYx0iTO4
         Dbmm06KysAQUQ/FzyWsNQjLF1lFL09hwvP3cgFTeW9Jww5M6Pw0+x5ms1ziVgbfLURt5
         s+F024RTUrZ1jEaU5vdnr3flLH2mWCcX/caW/iaBWmBiUFLeaK2W0TSE+xx9QbtESjSl
         v2NhAF0gJPZn4iHRAcG9cdx1pJzXTt2KVdsGBN2KVh5Pq8SMCED/2DlGkUR4ANw0DMU0
         AsaDCpGpDpMLvohoeDRwGoEauQIKTSh85/CLO94EUu1xZh0xcD/SasCUD4Z2pppFjuH9
         fpRA==
X-Forwarded-Encrypted: i=1; AL+hErFYbqyso2FBJH17XnKSVSviAFXcI6rYLrGVUty+9c/PhZLUlAlVD+zmdxXWNfG/udLVCCx+iV6CFCQ1cOfPEEyj@lists.infradead.org
X-Gm-Message-State: AB4q+uEzIWmyMClz1u849Bk17b+2aFO1ZUsL4n22J4Djm6qdJNiXcobi
	uxfxrJTiXke0IEKGEBLQzcXuyhyjKkVRiF3X7L/tLxacjkSVFOazli4=
X-Gm-Gg: AZFdTZef3VMNTy9TNCOWuNwgAeTJJmfEIuhj74iZyHUGDtOfDkzcUVrRfRcAFuZlklm
	d9odrnT/lRALHtf4LQ36cOrIr5WtVcn03uI8f4MbjiXIziqR98qaQ1RO00ruqPHSsTBwW+aipRw
	mevhyQJUy50ZXB8pxSFG4CdZDOAAcp1LTAeVg+rX+vTlRuvVAFDtkviydlWUXH64HEIq/hmEq3Z
	82Tq5bgaLOhxM4q6qCXGmmKl7FY0D+bF5quypPDzWO47v6VVmFzRPa0QFP+XhE3Z+HkXK97D70r
	yyNt6QXXvQvgo8a3K5eLWhhc6vl1rAdij0Zr8Y1eDUZ6JS7Ib6Js/MbCvrnoUq7aJA1OivJZvTN
	z9A1YwhkC1CS2AAY+aRxC5RRo7GdXbtiuPSZyhIc+cBS4dtjH+vmggLHE0+jkKqXqq+JRSyJ0dU
	83+9o8AxCPtNk2V35q5LYwVmSOkE+OW32wrB5Rfb2qT1ZB1Ku0bDz2bXGo0ktKBBLaUbipq3q8M
	dwBcgK6iL/I8fSlh6PLpVOVIzZ57lG366SUGDFm1EeN6VTcoNSmGECol5+ba1x2Ozus9X5PXV03
	Ig00kFw9nrk3fH+U7Oh93JMVTnIZ1VwdsUXcQ0r14eUlBD4uKtHinEtPpGq0/BK0Ri7BTfbv4so
	xu8RsqhykyFW1SekVhKVrFbJ/Ce8qSQ==
X-Received: by 2002:a05:600c:3b01:b0:4bd:c003:33a4 with SMTP id 5b1f17b1804b1-4bdcf85ea4amr230080135e9.1.1798272296392;
        Sat, 26 Dec 2026 00:04:56 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm537674155e9.3.2026.12.26.00.04.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:55 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	kernel@collabora.com,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1 FRL mode validation
Date: Sat, 26 Dec 2026 09:04:43 +0100
Message-ID: <20261226080445.59967-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000458_409982_DFAB329D 
X-CRM114-Status: GOOD (  10.79  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> +	return hdmi_frl_config_from_bandwidth(frl_gbps,
> +					      &conn_state->hdmi.frl_rate_per_lane,
> +					      &conn_state->hdmi.frl_lanes);

These two can change while the mode, the bpc and the format stay the
same, for example when a new EDID moves a mode from TMDS to FRL.
drm_atomic_helper_connector_hdmi_check() doesn't compare them, so there
is no modeset and the link keeps its old setup. sashiko reported this as
well [1][2].

I carry this on top of your branch. Feel free to fold it in:

@@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector *connector,
 	if (old_conn_state->hdmi.broadcast_rgb != new_conn_state->hdmi.broadcast_rgb ||
 	    old_conn_state->hdmi.output_bpc != new_conn_state->hdmi.output_bpc ||
-	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format) {
+	    old_conn_state->hdmi.output_format != new_conn_state->hdmi.output_format ||
+	    old_conn_state->hdmi.frl_rate_per_lane != new_conn_state->hdmi.frl_rate_per_lane ||
+	    old_conn_state->hdmi.frl_lanes != new_conn_state->hdmi.frl_lanes) {

This comes from reading the code. I run with the change, but I haven't
tested that EDID switch by itself.

I worked on this with the help of an LLM (Claude).

[1] https://lore.kernel.org/all/sashiko-outbox-286157@kernel.org/
[2] https://lore.kernel.org/all/sashiko-outbox-286165@kernel.org/

Regards,
Francesco

