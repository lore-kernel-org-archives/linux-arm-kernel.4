Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C588606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IqcGgBmK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVZ0taVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=; b=IqcGgBmKp8wafK
	Dd9U4dweXNAVdnaJ1HQN+SUpFLRUXej+PMXmPtOJ/V4LJOSVIHAExJS+aJOy3XyGMFXkbBBtzMBUz
	/umkux2tM5LV0ydQJop/cncbdOVwGoljJLR0bFDu9ENTaTxWAT9FlbDrUfqk16KCH7GzT1s9uWpwN
	nuSr9q5cNGlueiG1yEeB9cZp3ocHjN4TMIrsB6/RwBjmCsy5md5aZo+MZPG7Y1rWey4zFCZCHUrQn
	C7ZImt7TavbQ1F0a8F4kyMYNr4247CRu+T85E/YHTKKT1pamXCZTsbNZvCZJZSl5K8akkMAyAdsil
	IV5P6B8Y1+dvmgagOAKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMmj-0000000H8TN-3soU;
	Sat, 26 Dec 2026 08:05:49 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMlX-0000000H8Ep-0ssE
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:04:38 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2446519f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272273; x=1798877073; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
        b=GVZ0taVreUO1PocsHCHtOPnXK86QgyoLgn1bnsLycD+IHvBxxQ0JqTWU7GTVukmePJ
         gX3bAW5+3AO0B8MOZkw/CA2W5JNeTgygRuN/qBYUoWTUdmFksQH5riDpxL/23A7l8jZH
         /eKQWHPhh0CEtpnIf/ADCCK29nbVouzNybxsMxY5RheXFxUnALpvL3R1ccy8ItNG5Qg2
         iQNKGbdwlgNb+YVlEuffSKuWrwlnKj29AeLg16Lma45c72rfPAE1I4p5za9KMUsCEtvR
         XWjCPXNnUMfDcA0zRP0R/23IXFLxXZjsmVOAHqOiwNQSTwZi2BoRwKQ53CDwnbgtfStY
         zBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272273; x=1798877073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
        b=PHZi/IcRJw7JcKduAS6YEpkYp/euGG+SzksArkut9nRRmntCPvlC/u67nv5W28/zpR
         xfzm6qB8kkWayWNvISc+SmLKcbSdNEwmkf5ik2qFvEdnuelqFbqJ9XWhb/Qy9MeKLeJF
         qjJ/D4RIIq2tRSr4iDgSwZhs7Wxdpe9Vr8+atbAnkCMOf3WCVYiTI2RmX7dG1TaL66sP
         Qg8rCVQiB5iITinBIUdCHh/iZ+XXpH3JRD3agqlHhj02xMhxZ2+hNdQkUKgSOr73aqVv
         thVmNlAVlyaPFqTli4fgqUTJoSce9zy0/6WkxbwrfNiVhXYqpoO4J8eQfLwySqzaTRnw
         1eIQ==
X-Forwarded-Encrypted: i=1; AL+hErHngWsl9eaV0ZuPVX/+fRvZowrRPrCoYTLpLMYsspkPb5rlTf3K177n+qJ2osAK/ByaIawH9LOnugZtRVuw5n0H@lists.infradead.org
X-Gm-Message-State: AB4q+uEcplwVnmaK5AP4F8jfMPdHGIAR5771Cczab/dDGDPZyfR1lFpk
	wH4G0iOiSZRzoSiDMUV9omDQ93sswRse2yunj/tfj7IjgKEApL2vMfw=
X-Gm-Gg: AZFdTZeDiA4tiri0ONh2mdQFVpx84M5PCvVOFwPGFZmZJFsJ0hYBLZy4DcHGZZ5EHzq
	EGILnGxngX5YoK998ouARdMfK2w51hzsFcUsAH1IUz5Z0idQs/0Dn3gfcwOKGSmHx9lB5vESjYJ
	Dt5PbGHfN6tapPTRDyEySkILWTaUgJrCH8h6sWUNML9F2qLYfWulk67+kGxhkeNEPnlOOdu9pPu
	0avUHrZvVqxzFcfDkb1YixGZkNgmvprkJHePMM0t3VAev40HktkPx15GoAT2rDxgFfjobnk78b4
	PXrfqu2wOE1X88og63Ocksd9BS7Gt6QcF/6C0wdiaTpPZ+cU/oNNMymiHS2OHLaw3AFUaExyyz0
	tCP8tDpqK4zv4oqtTEAxyhqV0puwPXtJiWYGosDhJ9D+2rTyCPFAEHn31uUwzI9OoEgVzgjqLS+
	RXWj/1ct+s5K81rgCwWOQx2JHtiGcd+Dte0y77Rv8wUP96HBYm4Xu1T098c4lbbPfvcv1Xa9f10
	GgY8pmEGB67wHDP8aZD8GgWNvtP0aTX0YH4btxFeF9ibq1QBwOeBVUkER/1fwYMe3Zq2IccE4rh
	57KytZ/62ABwnGapVHk0w1/hSvZS001wL6nq7Fo9uEH6fxhBaboe8fYUgizol5XYYFxb5hL2G+n
	nq7kc+1xvcOiv63w6bbBA+CUtY1TcOg==
X-Received: by 2002:a05:600c:e554:b0:4bd:c1eb:19a1 with SMTP id 5b1f17b1804b1-4bdcf8cd934mr166942135e9.22.1798272272849;
        Sat, 26 Dec 2026 00:04:32 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm507405395e9.4.2026.12.26.00.04.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:31 -0800 (PST)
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
Subject: Re: [PATCH 16/27] drm/rockchip: dw_hdmi_qp: Wire up FRL operating mode
Date: Sat, 26 Dec 2026 09:04:09 +0100
Message-ID: <20261226080411.59917-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_000435_379627_FD3F7DAD 
X-CRM114-Status: GOOD (  14.86  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> +	if (conn_state->hdmi.frl_rate_per_lane) {
> +		s->frl_enabled = true;
> +		mode = PHY_HDMI_MODE_FRL;

On a ROCK 5B+ with an LG C1, sway going from 2560x1440@120 (TMDS) to
3840x2160@120 (FRL) failed every time I tried:

  FRL LTS:3 timed out
  POST_BUF_EMPTY irq err at vp0

I tested your branch of 12 December, not v1, but this function is the
same in both.

wlroots tests a mode with DRM_MODE_ATOMIC_TEST_ONLY before it commits
it. The test switches the PHY to FRL and updates hdmi->tmds_char_rate,
but frl_enabled is set in a state that is thrown away. The real commit
then finds the same rate, takes the early return above this hunk, and
keeps the old frl_enabled. So the frl-enable GPIO stayed off, and
ACLK_VOP stayed at 500 MHz.

What works for me is to fill in the CRTC state on every check, only call
phy_validate() there, and move phy_set_mode_ext() and phy_configure() to
atomic_mode_set(). With that, the same switch trains at 10 Gbps on 4
lanes and runs at 120 Hz:

https://github.com/beryllium-org/linux-beryllium/commit/49cdc635ea37

It needs a small fix in the PHY driver, where validate() ignores
submode. I'll send that one separately.

sashiko pointed at the same code [1]. This is how it shows up on
hardware.

The early return and the phy_configure() in atomic_check() are already in
7.4. Would you rather fold this into v2, or should I send a TMDS-only
version first?

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

[1] https://lore.kernel.org/all/sashiko-outbox-286167@kernel.org/

Regards,
Francesco

