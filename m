Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6675F606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q6Q1pC5W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=rcfFqEul;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JMdvqi12
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WAyhgOiEg47yZkQ+lklA7rpbL0IGBrQXrOvj4lW6Bic=; b=Q6Q1pC5WgISM2U
	dtoZCyINDLSnVT6N7blOU3ck+iomyeJgcuRSwX2qNqN6puL821rAGJ/TLdxB/3aFkNL3M1Se/FBuz
	q5GS9QiZJk8Fv5v+ZBJRUS+7xut8kOaNEuPhn+UBN65z5QD0GFTPQ8rbQ3rNeo1kaKMtCjQx3QPxV
	xNpd57S5Rm3QFqa685Fa1fTbuHQPe7AKyy6Yt25e0CJd4qzV30TDja3D+oy3cNK1OMcGx+169+WMt
	fLjC1sRXsKjUQqik3sUi/P7SAZ7H2Uzmxt/7SRBo9qt6N/N8JXs8DlvBHdOPHaxq85DdQ1wm99Ttx
	CqEqGQoStjcZpjGp0TAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayCz-00000009etl-2S9v;
	Tue, 08 Dec 2026 16:38:29 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayCw-00000009ery-1gAb
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 08 Dec 2026 16:38:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=WAyhgOiEg47yZkQ+lklA7rpbL0IGBrQXrOvj4lW6Bic=; b=rcfFqEul4ORzST5b21MuEfcWtI
	gORhpCbCSY3Uy+i3o0sLsSGwTSPp2i4xPaekt6k3IeAH8dF7TMI928Ct2Bkz/mYyYKs5n6QjiqTr1
	qmYiLbYblhJm4B+yYRxwPF8RdMZlO6AXcS4PXDS7jrMEPGx2jbwAgjwSbD651FVis8imqnm9o5kko
	197aZwCT0EmwxhCh+Dqo97IECDm6b5UI60iw6U4auviD4oJLFqFrAd/JnYev/idGJ1i6oq10lzODg
	79zMJSD3YZOHyXYEAp1/1W6X1zB9dv5DVEaAxYcXPrKN4kuA+P4+Zaip1Kh58vgthSUGSusyWloen
	/zLVoDRA==;
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayCs-0000000HaaO-3hEN
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:38:24 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso42881395e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747899; x=1797352699; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WAyhgOiEg47yZkQ+lklA7rpbL0IGBrQXrOvj4lW6Bic=;
        b=JMdvqi12tgevmpJHxne2DaAEM37IxS8DJrX0PPJIUmk3b1WIlhVWwTQhTXS5Wq3w7j
         6t9qiNvTZ2Xn4Jv3KArysEsRL2k22nSjAGk7dghO5/FvM7JgRKEezTo/JBIzUBbhPWtJ
         kh4Wjp+8OeF8DYI0FTtts+5jL0F4SRGMQTGK7zR7hmrMCXCweaaoSBJFueosyBqqhSQr
         9SjvM8JoIyyStvy6WIYsEEdZhmA2eOMwEg7b6BLGI+czZtlubyHZIrZkE5vX41AFqqVC
         yqT60c5+G2ZEoT/7d5dINJ/BBtamZRx61h0GABtCsfDIB8fPE55XCboLdFoeE1mOxqmU
         lDfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747899; x=1797352699;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WAyhgOiEg47yZkQ+lklA7rpbL0IGBrQXrOvj4lW6Bic=;
        b=sKWP2czKmMrxZhiQru6a4melaxYytGf9wNKp6ZXU5Xo3KG6SN8SwpROtEmRv0CvCSS
         2Ry8N+wDoI+usuHH2ofQjfD0V77s0ycYHDLCdx65iSBkUj9sxcnILdUFs8lyXbJhFKAw
         SRk1hyErfIYHEUGMgx4MJRgAboVxokiPOOn2ThnZrNJwBdEdDqc7xsRVl1w7xe6BOyxw
         4mmY3UhrEUFACghHEtWuIbwsjKNwt/Sy9Sjjb5nosQ6aGWHJYGnWYKb/T9EAbBXB0Lvj
         mI0B+M0yy9G6lJK7UnehRMIE9ydHVusW9DQH8bWNGq4B485Vxk7zi1OIBjcxj551pH+g
         Lmqw==
X-Forwarded-Encrypted: i=1; AL+hErFIqj2BIAcFjhDFZfMLHffnI7ldr0p1J7a0jg3mpJ0oE/FSUyVSDr2ItfilKQrBNiv4EuUnxONqrirGJp0k/76s@lists.infradead.org
X-Gm-Message-State: APuU4Z/TWl9IDkWuOnYpuGB7zoG3varOzvVchjagB2d4vx+zWKi/y0Xa
	ZE16zdhtheXb3DTS3iGk7o50oHPw+9Q9O76KwvPuJ5OfyPWmxQ0EqHouNElu7zu0490=
X-Gm-Gg: AZFdTZe9s1ISvvgiJClbXgwe6gZSYKhQmtoRSl02lpZTEuBwiJ+KECDRqfdoFCs1szF
	/kkCtEV41tvVcJN5g9KMcbBbrE24vrDPOoiuxZNZnC1IzfJrCgMb7ETgF/xZsSOadJZHotn3svb
	qQUzipCzDYVOxAGxos/uHhM1FuvhjSClsMKA/NsWEL6+6GygN+Gjb7MT42NUx68QqbcM6JrH6Qm
	cO9L8KJkkBxpO8mxeK2podFeKvcJIxAvXgXyw1fpgU4ISDqUFH+3nhTaeb2JaFHbMW1+Ws9CdB9
	pR/x2E6Xi2z3zowlt7pfvzK65JmmUKXnt07fhS8NVY2bI1T67gQdpUz0Livs+93kFq7oYtJY+98
	64bwSmOdDOaJpTbYIRyQKQjylwn+jGgAHEXLRXMW1m1nzqgR+fXfT5Y65nalPUM7GnLs8q+41bz
	J4WbZmlHn3B2KIu71t2s0frb9DW8Ki11dZNY0Ra05p9n2GHumjqeewD4OOzNFkzbOZ3mazzwWaX
	4JWvdDT9ZzMlLn+z9PHva6JY7rXmDzxsmZzLAL82qozkb/VFKTdI7Oa3Jt/xXmAdbHQx2KVnZPo
	3jF4jJDqee6D5k7AzU6voqUBD/er4EiMI3nwqOCcdoDaLQNuXFU=
X-Received: by 2002:a05:600c:3e17:b0:4bb:a5f1:fc5f with SMTP id 5b1f17b1804b1-4bbeb8bc173mr280302565e9.26.1796747899053;
        Tue, 08 Dec 2026 08:38:19 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm82805995e9.8.2026.12.08.08.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:38:18 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
Subject: Re: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
Message-Id: <179674789832.2690485.16925213949889021712.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:38:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_163822_974826_D74AC5B1 
X-CRM114-Status: UNSURE (   9.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, 07 Dec 2026 17:10:44 +0100, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
> plane at (1000,600) was checked against a border drawn by the primary
> plane.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[01/11] drm/meson: honor framebuffer offsets for the primary plane
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/73a6f441e946b586dbe9862896f5575ddcf601f5
[02/11] drm/meson: isolate primary plane scaler setup
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/929ee42f26ced226416456e10e649759e687d577
[03/11] drm/meson: keep RGB scanout state per OSD
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/f73d19c83a67eda148846c75814fcaa28256a80e
[04/11] drm/meson: parameterize the G12A OSD color matrix setup
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/bbca4ffeaa05994d1091c7970125dd0d2a2c07b9
[05/11] drm/meson: handle primary plane zpos allocation failure
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e3e6d94ed89f061eb589d862bf417019c5611082
[06/11] drm/meson: select RGB plane registers by OSD index
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/81033b5f59b47d7f57a1c6a7b62d76f3edeaf3c0
[07/11] drm/meson: serialize OSD state updates with the IRQ
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/28eb538a479aa18706aa7e773a143615c934dce8
[08/11] drm/meson: publish pending plane updates with the flip event
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/031cb26cef4940867b5fa0b6a7c08504084bb0d0
[09/11] drm/meson: release canvas slots after stopping scanout
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8ec4b29ea6f1031df1a5c19c5859f9dc852e4fc2
[10/11] drm/rect: avoid overflow when clipping distant rectangles
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/423ff7801bfe7287caed7bee3e1df559497a58a3
[11/11] drm/meson: add a linear RGB overlay on G12A OSD2
        https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/1fc19b0580073a577dd996939b57365958ce7354

-- 
Neil


