Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DC8606F625
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 16:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3faQKwvz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p36q4wze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sNueAeAADV4lSmBBY9LLhGdeT5zklD9EGOgRYZnxJ4o=; b=3faQKwvzlt5oOP7YNkquifm49x
	cbMN7zo72GUNoQ3N2dlRB2y5l8mIY5NmRikxUvhXRBoWuMfG0bhnUkpFJiuFgfswmjht0dGHWJObU
	Zdzp8vvOHBjsKZ9N+zkfd0Z5+o+2L2x3/XkqrCFGzAFkHOaByJYVEro2bS1JIqQGRimENH1hH+h1q
	/vWz6FkBSjt6HlMIA2Qy562omh0kkRgs9Nl4YushuE6ygacO/G4KFE3GN/0Df0WxyWXdY2EeJ4uJb
	B5RVH7+Z6vyGwptMSgslwl5tJ6NOf0dUZ9gd3W7/uxAQV762324Sfeyr5lbBgQqvAlcYSkjJtIHC+
	Ak2RHEGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgOr-00000008ZQy-3Hg5;
	Mon, 21 Dec 2026 16:38:13 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgOo-00000008ZPT-0mBu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:38:11 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so2338497a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871089; x=1798475889; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNueAeAADV4lSmBBY9LLhGdeT5zklD9EGOgRYZnxJ4o=;
        b=p36q4wze6XNYTBJ0cJs8n/GRVCh4+yycWCMdDa5v5tWhZ6AUA4saMpjNeoq7Jtrss/
         BwAW5h6Sim2mBTxBqPUCK1lcrRgKqstAagCS6Bcgnq3rbYImR0yN/ElvE0aAraWm2/pQ
         BR45b2BL2UcMYe/XVezxIXRachMuuCYCve/jFHIjwG5PKfFXPdTZmSL9ddI2TvGNUPM6
         jYrlxdkJVdNlaJWGWzOHuPPOL4KtcUHYcRJuwlGbI4tUHOn2GTXFt2PfBJ95VRCI1ZIy
         ChlvUVyGS+FGYHkclJ1YsJLmdiztObww2EWx71LmCHFVa7137UoOVg2afmhSC98SJpXG
         qBeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871089; x=1798475889;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNueAeAADV4lSmBBY9LLhGdeT5zklD9EGOgRYZnxJ4o=;
        b=M+/Elbx8anpn3raURUFgb5ybnsolvN7xbj95MurITC6UnkmhP0yLuSYE1OiSZiUo19
         7N7MMA1HYbHvyUWV7OTOUQdJd9XnBqKBDi5rfkqRnUT+EEXW4RD01HKtH2A5dG3SgSTr
         V3Un5pyWRBdedEWsm8SsiQPpH0SHnoId55AYWSEbDLtQTdG3arWnOwH0JEiAY6n4ggNn
         0FdipfiPXOyPXSpgBVOVjoquXU8d+4Da2XDOdiAX+lygMkrMeV3Kzz8sqvXUPSX3dRT7
         8DNGhF7KLS/e1/CZ7B6aCMccpeeEvLpBhigTnewc9PkM8dvqvWk/AthRLO4NhIcEEvLr
         oP8g==
X-Forwarded-Encrypted: i=1; AL+hErFU+YyjjE4vjvt/CLwFLKC6E+C2l69QXt60NhVe0YZ6mHLf/mdow1VnMEfaPusTSnCEtyLZZ4MnlbXGQLs9eF1Z@lists.infradead.org
X-Gm-Message-State: AB4q+uHUXWFKvQy1XVRsSTZRRUTbSI/QOuvQWgLSBMl8GJ448IbReCuZ
	2lDWQEQUaeJdFpFv3ismHlr1J9Mvt753FLjQ6g8/Kxu99+Agsqo1YjLc
X-Gm-Gg: AZFdTZcJVCNyjUZsfl9MwAHCNHZ+S1+scRawMUKfL0lEwW/hLnF17xMEnVPbLB5cFhT
	FDhw6L9nsbMPK7t0cfoFSFPbxBhB+3+yg6oqoGdxNk7H+pdqtFMYatForWYP+zYVDEDWsnGF7op
	ZukgMtPslerc6Oqa7bJOj2zt4ng7SmQZkq50UrucMfd+f4vhmHC98zuS4SeGiIRJ8trEuVMXnXq
	0OZR7oWBdL+ZTTvPTiO6cTm62i236o8WNClNH7rUFRYAnHkuZ6t27PWwFF11YDq3X0lvNCySayo
	MPW1TryJdWUbI0YSdUPy6But5Rbxbt4QXXgkT2iRAQ9S16avQiryQHknollymOt79Ged6I0tn6q
	78qhpD6blTBJQIe44LomwAKVkjukDLjh/Pp0u/0QIZ88dzI3FN9fU8Fr7H0xmhzHX1SKeq/rgta
	f2p20mJGl5rKuR1atjdHAQRNFe7BcDlTkAHqy0V4II4deXj08oRru7dYrn7crEz7Xjn+XmvYS3c
	Hwofkdkkf17/10y8wDMizl6ou3xoeZmWBm8+ioMD5l8YtLQvxjTiMbw3FZ/vCkY6ffEV9+wLfKk
	CI06MO044p84KG5UbgWX8nL0xHhrN0h4aF7Y8fYaNgGW4Yf1PPHBx3dCpNgtUm24SCzeYOwMJlB
	HZir8UHvAROCUBez0fRqZnO0xWJ/hXNzoI4KesJvIxZppL9tUmAdSayF9feI730AKkvghhBuXpc
	UfHxnttcqPdbU=
X-Received: by 2002:a17:90b:4a41:b0:3bb:9565:8ba7 with SMTP id 98e67ed59e1d1-3bb95658ca2mr2013749a91.30.1797871088491;
        Mon, 21 Dec 2026 08:38:08 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-f1ff-b52f-fe05-2019-2640.dynamic-ip6.hinet.net. [2001:b011:2019:f1ff:b52f:fe05:2019:2640])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm8249663a91.8.2026.12.21.08.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:38:08 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Kaustabh Chakraborty <kauschluss@disroot.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 0/2] drm/exynos: Fix runtime PM usage counter underflows
Date: Tue, 22 Dec 2026 00:37:58 +0800
Message-Id: <20261221163800.14863-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_083810_513851_DFCCC830 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two places where the FIMD and DECON drivers drop a runtime PM reference
they do not hold.

Found with a Coccinelle script that checks runtime PM get/put balance on
error paths.

Yiwei Lin (2):
  drm/exynos: fimd: Fix runtime PM usage counter underflow
  drm/exynos: decon: Fix double disable on unbind

 drivers/gpu/drm/exynos/exynos5433_drm_decon.c | 2 --
 drivers/gpu/drm/exynos/exynos7_drm_decon.c    | 2 --
 drivers/gpu/drm/exynos/exynos_drm_fimd.c      | 4 ++--
 3 files changed, 2 insertions(+), 6 deletions(-)

-- 
2.34.1


