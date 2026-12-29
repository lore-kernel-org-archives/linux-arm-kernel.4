Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919D5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WqqRZluF;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DLw7sIod
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:From:To:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NaQzlcs0iUxWZB4PMhLelXa8ssdLz+5ifZI+dF8oyGc=; b=WqqRZluFbo5uZE
	Ue0sjNHYrbyXsGOndO8ilNeGm+5B2KBtWa9ufX1axY/8DyOQxzHhZNo8texBX/morerYG/AFGOWVS
	tUlTo+RB5ZmpM1wu620PYHgyisxJmpemwq4ongqHeaeTlKGrcaIKEYAzZ8a7xPDBmZzOBlzb2WV3I
	vOGe3uDHqK/36dddEtSl1jqAelGJ4CWKhjalFs/1aNqhPhgPvdVH8m+GH8KEcqpWLyfybJD9i4F54
	hv4pn1ragWKn1GDaaPK9qU1dxqZYG3uie1z47UFxrdp6uL1bLti/JuTvp9eDokFG7ShPV3PtK1aIE
	Yqsg39V/5ZckYMOp60bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiT0i-00000003gca-2mrb;
	Tue, 29 Dec 2026 08:56:48 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiT0f-00000003gbD-2zff;
	Tue, 29 Dec 2026 08:56:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 62821C12D6E;
	Tue, 29 Dec 2026 08:56:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D960160772;
	Tue, 29 Dec 2026 08:56:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C61B11550051;
	Tue, 29 Dec 2026 09:56:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798534598; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NaQzlcs0iUxWZB4PMhLelXa8ssdLz+5ifZI+dF8oyGc=;
	b=DLw7sIodCbDZ1eJR4IYI0oO0s3Y83R0mFiRbIbof9aiQG05J/+lDIabscKnQxTeZNFHs9j
	xBva3b2P9NBO8tuoAJRD13oNLqZqOyAmJrFmQ75Mxd5VX3xUjyEo79BZHHtDIkTwIpNXOC
	uhnpqY0lQdM2eyUPBbUex12FHSH8OnfuAvkmIrUJlwymUNvDZiMza+0+CylXgQqkqkzqd4
	XwfnJbVBMPlrk68RWCV+0NpiXGrivF1X6piLxxYxi5UP4SdOl+RKoJApTXl4ACFLy8GeXu
	YgVRVXKpOMd6Zm0a35djM+r4Z3jp/sZWghkuZrVR0asjUd0xDI+VFv2bs2yaOg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 09:56:31 +0100
Message-Id: <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
Cc: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>,
 <hjc@rock-chips.com>, <heiko@sntech.de>, <airlied@gmail.com>,
 <daniel@ffwll.ch>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-kernel@vger.kernel.org>
To: "Sasha Levin" <sashal@kernel.org>, <patches@lists.linux.dev>,
 <stable@vger.kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH AUTOSEL 7.3-6.18] drm/rockchip: rk3066_hdmi: Convert to
 devm_drm_bridge_alloc() API
X-Mailer: aerc 0.22.0
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-439-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-439-sashal@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_005645_897766_EB1F1C50 
X-CRM114-Status: GOOD (  14.68  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 21, 2026 at 5:55 PM CET, Sasha Levin wrote:
> From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
>
> [ Upstream commit 5c0cdbee4fa4a621f871d6dc825e759db08a1a4a ]
>
> Bridge drivers are expected to use devm_drm_bridge_alloc() instead of
> devm_kzalloc() for allocating and partially initializing a private
> driver struct embedding a struct drm_bridge.
>
> Perform the API conversion and drop the now redundant manual
> initialization of the drm_bridge funcs pointer, following the pattern
> established by commit 9c399719cfb9 ("drm: convert many bridge drivers
> from devm_kzalloc() to devm_drm_bridge_alloc() API").
>
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> Acked-by: Maxime Ripard <mripard@kernel.org>
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Link: https://patch.msgid.link/20261001-bridge-alloc-conv-v1-1-f0a1fe040a=
86@collabora.com
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>
> LLM Generated explanations, may be completely bogus:
>
> I've finished the investigation and am writing up the verdict. In v7.3.6
> this "conversion" is really the fix for a crash when the RK3066 HDMI
> driver binds.

Uh? I'm not aware of any bugs fixed by this patch and I don't see why it
should be in a stable branch. It's converting from an old to a new API, so
it's a good patch but not a fix AFAIK.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

