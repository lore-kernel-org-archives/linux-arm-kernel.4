Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDE6606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sWr8oDkd;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bgIbqq3E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=; b=sWr8oDkdNMp0Y/
	z/LWBnvdkClR+awjti8qWBK2/kEsCC3tecq895vNM/qzJKbQ91BlA0haEGvPvWQDJb0Z1J/5Rmn2p
	wNxg/U2pNYY9pr5KlCU21c2FX4vnCklI1tseN1qx91Xk4EwqUvS4c4mp74z/nwtsRE6fvD9FWKvUF
	AkLvhzavNjdWbR4f6luK/h9Fx80/KvixPnKkO43fXR8BPY+A+B7lGx8JiHfn0Y2KdWL1WLnCGL0eM
	O9jDn76zCizTSfZzTOLO6R8pdxZ9eOzkN54hM3yVpkQior1eVGimuSH8bXo65UwzQkRcTMHC+EUCM
	b11u0xhmX5Et3Us/X5Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxH-0000000FsrK-2yY1;
	Thu, 03 Dec 2026 19:58:59 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwz-0000000FsUX-2jXR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:45 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso1145305e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327920; x=1796932720; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
        b=bgIbqq3E6W5Ynet8gaEPD1ZfrRJT8ns+/S+pqswYitK7aChK5aWx2RIyXDlALeJzEi
         yGOnat8pDia2UOleA/VMQowHIZ2hK62/FE/wOM/FwxgAgu8tBWwxx4E0E0gzNsXG9MEr
         AUk7fkHEfC5z/yCiJfDWJq9iYUXbI2j5AsHxWz1mL/e1WaWBYCyGow2HoG2nqo2jO2Fy
         3ie9WWyhHlheNCkD2i9CcUBYDQhrOwQ+x27kE5GNfqv3V+cpI9fjdpT61wU42Ta84ymp
         UGT3wIGpbDRGzm+peYkRjnKrYqZrFsN9HJBbKBOkb8DOKcz8r7DL6uYSsFQnmhoMQs8r
         bu0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327920; x=1796932720;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fazHmJFMgCRFWI73Jwqyl5/gohqcyMZWvRUybbN3UDA=;
        b=R6SNKu1uSPq1xxVPLbEBtJDVXKhwUxAV+2V64T8LTdO3aCBlDj64SdUEdwKJQ4qUaq
         /MSOvnpXyKJOnCtjTL/bfnujfkLpxgpPVTbIR0AsOTcKh7w5J5dw2foKW/oves3Cz+PA
         5cR9oNNl6G65PTCM3dotOohUmOfivjEcJaJqbjYkH22jm2BxpuXvAtHueR5lvATOPIkL
         fSHRY6Cu79qGvxVURW/ac2/M3GkE1FofXfOJpau/MGAZpCZjyXjvN6ajYfrxueRxXie4
         P+JVwZDhU4tmCYjvY2vLHk5vy2bFwwV83NRMmO/mJwKWMU4yyZyKFsuT5qxX0AEIxf5c
         qkAw==
X-Forwarded-Encrypted: i=1; AL+hErEzLSQFIofXUzPP4fVpCXm0fn2rsg6/gL0yYx5ux6d5mOiGyLwXT3qZk9cK4cKdgGxtdG1+9jqg3xbrCO5E7b77@lists.infradead.org
X-Gm-Message-State: APuU4Z836jHgum2hjlXsHRFeyWb0Y8xyK8DzD0eQCSg9fCeQMyO1rGTh
	QiJDcSRwenANKeA5Az0WydaB00e5moSCl7JLPpxaEwVybtH+IvF5bJemywMezQsfluo=
X-Gm-Gg: AZFdTZc9LIgY9ZHq2HcfONjxvLn5yL3ZyPyJkYT3ogFRs0ueNm8LJZuYVNr+dK6S3+t
	FuFaiJYxuRhxqCan+qw4T8sh/cytB1FT4gI/jn2O0T31ECmQK3cGcwpsI3ORgohpopc3xHXyQcL
	XyblXUsi1DBC0I9R8D7wP0RJCfwJm27tISCtfXbinCabX/39/GiDHPzvXQ4LkChdCLbE4/15pjT
	0B0SA5SqnREMkYC6VqZDW8igi29rBWYYQgyqfxa5kLKe8euqq7FpZG186/2s6SCUswsdlpwtB87
	yLp+3875dDzlxSzBJ4Oe4Bt4OgLryz9T0iCFRJfGH1XHPuHmqgtNAV43ZK7NPRoXixZekL7vskL
	O4VkSVN/Hx/rloSR8sK72mSv6qcVITUeDk6oWTnq+Xh7I0NJuxC3Ysjra3y0XDB81TzLotSM4OP
	nOoIQX/QNVU0KvQaAyUlOvGVmcj2uklUoa13bLSbPvrtYJpAaufo9WoDjZHokQEcWoNVyTwNoAd
	JMHZtuzMpmezZrjLYO2YRuEBGWYmNg8QSiRhW0gd2SoaIDnVTgYw+nhKPjDR4k2lrFNALqBeZxq
	teg7wgzt2BFq1BiWCeUue4zAW+HGPJKM+ag21CB7sf5CTZCyGQk=
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr908271025e9.31.1796327919640;
        Thu, 03 Dec 2026 11:58:39 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:39 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:56 +0100
Subject: [PATCH v3 8/9] drm/meson: clear pending primary updates while
 disabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-8-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1080;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=DkX+3wMHaN+dsicCYvWtRZVapel6tq9E31O19zpJzKM=;
 b=JIOURxTa4ebIYMByqnqUI8F7/p88WSlbXmLQeWrfrUX4wyMXvnxyulMwrDU5R8HX2aENNTslb
 JW/0kqV8KzTAM4LO4iCipaXvtw/Oq08FecPAiJeChbOsEKDBJ3cS8Gt
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_115841_708363_5F924604 
X-CRM114-Status: GOOD (  10.04  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A flush with the primary plane disabled leaves its commit flag set.
When the plane is enabled again, an IRQ can consume its new register
cache before atomic_flush publishes the update.

Clear the pending flag at each vsync after handling OSD1, including
when the plane is disabled.

Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..19412d0d7432 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
+	priv->viu.osd[0].commit = false;
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 

-- 
2.34.1


