Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC61A606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 15:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JfLLxR+y;
	dkim=pass (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=0KRCl3LX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F2bAllJZEQQaow56Qp7ENJsYRQU/YtB/pU8SBfoagAk=; b=JfLLxR+yEylqsqWrEqu+GYNhoY
	FDjk76dWhv7i6bkKrpUVYfDqbuRwBy/GYGHE3CtGgTFiBORw3I+sINWGbV3Nxs4aI8LzNf2dCH3px
	3xiiTUS6+YRfBzHQ+eF+rOqZduck5QQ9N40dLjHup/V7BoK0a/xgA1TU5eGKyWgskQN86SaYlQDNM
	8j7GJmViGArNW2G4IPEBltRwKV9fEA25LkGtKsfh+24o6m35KBLT+TP+BIyzmG3fJ/6DBtyGVvvOQ
	FJ0Dg4SRPWqSSRMymbko06Cgr1jgVsjAKOw8r2+E0gPbIAp08uo2gbkc8Znng8CCZ3387YkoFF6/u
	z7y+5VoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrSS-00000002ZkY-0YY6;
	Sat, 05 Dec 2026 15:13:52 +0000
Received: from out-54.mta0.migadu.com ([2001:41d0:1004:224b::36] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrSO-00000002Zja-2pkq
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 15:13:51 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Ubxs3QCk06CjWQ0wPUVYzljx8W5MGPzReteclOU6Jb8=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483625; v=1; x=1797088425;
 b=0KRCl3LXCAgtto8a0DqIKvjNAMWsUbEVTnhxQcx3IgBQPYi7Mg+K4RFJMZZbcrxiFFHUHfIf
 oi8LeJTVqmZIueGGEdaYuZi9rTJ709+VjizMEWwD4/FVuyySLjK0I3r5SsP9B4De4lpvzZ0i+Ma
 tb6odYAOwjrdBfKX5GDjRWpYObY8hOLp6S1J/dTryCyByfb4g4/m+XOULrZpEt8Gmv1GaNT3z4w
 jeBgnpiXtjp3sVYK40v2SGwq+HicBDn2JGTQGya1XxJDeZJ7I+B8ZvbQSOo104iWOOznU8xRGtz
 kqdzO7cGLBlI4JPEZiXZUPDxhtXLZ4x/kCHzvhJ4WQ1LQ==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9d7478db39c02602;
	Sat, 05 Dec 2026 15:13:45 +0000
X-Mizu-Trace-ID: 9d7478db39c02602
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org
Subject: [RFC PATCH v2 0/3] drm/meson: add HDMI support for GXLX2
Date: Sun,  6 Dec 2026 00:13:14 +0900
Message-ID: <20261205151317.4017910-1-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_071349_063908_3184EEB6 
X-CRM114-Status: UNSURE (   7.02  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil and Ronald,

Following Neil's rebase request, I ported the July GXLX2 HDMI RFC to
Ronald's v6 HDMI TX PHY series [1]. GXLX2 (S905L3) combines a GXL-like
display pipeline with a directly mapped HDMI controller and TOP block.

Changes since the July RFC [2]:
- Describe the GXLX2 HHI PHY provider alongside the HDMI TX binding.
- Move the PHY rate table and provider matching into the dedicated PHY
  and HHI drivers. Keep the DRM changes focused on controller access.

I built and booted this stack on a FiberHome HG680-LC with a local board
DT. The binding and board DTB checks passed. The HDMI console worked at
1080p60. XFCE worked at 1080p75 and at 2560x1440 at both 59.95 and
74.97 Hz. The latter mode has a 304.250 MHz pixel clock and exercises
the GXLX2-specific 297 MHz PHY table entry. At 1440p59.95 I also heard
both channels over HDMI with 48 kHz, 16-bit ALSA playback. 4K output
remains unverified on this stack.

To reproduce the tested stack, start at linux-next commit
6d582d78fad9d828e575ca0cdcff8ea47a77220b, apply Ronald's v6 [1] and
the independent DW-HDMI regmap range fix [3], then apply this series.

[1] https://lore.kernel.org/all/20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr/
[2] https://lore.kernel.org/all/20260718111527.119231-1-zinan@mieulab.com/
[3] https://lore.kernel.org/all/20260718090710.70534-1-zinan@mieulab.com/

Thanks,
Zinan

