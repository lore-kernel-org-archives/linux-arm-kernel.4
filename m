Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AE4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ujgc4OrA;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AC5DrYqU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=; b=ujgc4OrA2c8mTT
	GhjlJHK15mVgGnevLCrv2PbGuClt5+q1z90hdkfvfulCDlIq2dMnO9dAYSEYhvXkCpZ5uZXsCL1Qb
	LPHQM/7+NXrsudatPvXn+Nm9GAQyUCb0fmDCxJB8LdusMbuPAHr/DBXn76OnPUPKTWnvMu3KLqVwc
	FGWHMv//w07lTNnBIVCWMS/nvWs08W4wKSWK8feJu6tj9kkCfyOEIHTjQ3RpHQMkMI7+vOponTTB1
	CTO6+VdBQZ3km24l0Odi4mwYMwJn1QQxnClYb6uu6f1X4VJ5OYxiuYCwu12zMga0WuTZo9abLtTTS
	m3UFTa6EodlzPUfGFYcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD2a-0000000BFEk-1zcK;
	Wed, 09 Dec 2026 08:28:44 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD2R-0000000BFAw-1gAH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:28:43 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4b467581b98so2826965e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 00:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796804912; x=1797409712; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=;
        b=AC5DrYqUSJAeIlG9KulNZadjtHWNO9gOIHnJuxbuQPbUKOzu5zd7vdLPGqZ4gwafWy
         iuLdlquO49IDZJShaoxjVJDiCcCN8J+Neh6XsjzLFF2YZS0gwSbXPb6YdCGtHgSfV8mD
         dOgC5Dhi7ZxhXL7/2v1ntZQW981OMcIZU8h2p3cvzkg5qxaIrW3EJCcjepz5pxJjN4kc
         Hs/Aq9JvF7V4z+Wtmp4Te5DwQDSUrOUL8EE8d40VevrTtFQoUyi6RAecwgnvkDgWdYrH
         O6HNS3y2H+4y3r2N7Jkt3wQo8zfSD2OoheCCkmcM00B1ql8eR2MQ/jmSfdC3Mjl8dDqZ
         UMZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804912; x=1797409712;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=;
        b=oMf96haiPrCJY/eZ/GlxXrCJVxlyRbU5CJNY1B1hRsvAFOmRrBDIIwYtHkDn8Rid+o
         asGcLTBQgJvEN3aTUEiGHG9puynzKlUb8lpTuywkPEKoytVIv938Gzp+P9Nh+9LNfavW
         K87fL3H04Sl8YbAVCrtROjPsPB90lA/wT5FuRibs7fUjLPZkV6l/2N/NJ2zx31/BOqd+
         guZqi4/xfJM4vHdQVbjK9CNK6Qp9TXhy43ukFKGTcenImFqHF4TtezEw1JlBN3pPFZzY
         WUzeD6OirI2z4vIcRy4cCTImCRL9C5etGQ1ypLapL8CF4VJ61aBhB7TYIiVXQeMe1pLW
         w3AQ==
X-Forwarded-Encrypted: i=1; AL+hErFg1jWVkhZ1a4m4cFdx5Hm4oY3UNxN5ZYptNiafJwmc6FXQL3s4e5PMEWduk5HjxLZ5K80+1/ElxmKz5ebtDHMm@lists.infradead.org
X-Gm-Message-State: APuU4Z+ca7nY/Ix8baSpWcH1tKF/hKhA0IvAI/lUdv43XxqEJw/0qRUg
	KTtvd1FuIsaARxDMnaXJ3KSKHpctQ/5KvsWHb0J1IrUzfoq3Fp5JmD5fnwN3oMTYQUI=
X-Gm-Gg: AZFdTZeF2DJvIah2bmjhHOhtZ7nzE+wMsYSIYq6hQ69vfSJ2SqWoCRjqA4VpiMLmwqG
	xyWbGM0gK0S/flOB+AkqyTGd1lyYO9E14ZIi5f2pN0TljOo1QnIpfF2o/PvXD6dcYn3ubFFJLNz
	C8MVwkHeLULdFxco5A47Ixsl6sBYX+nJlox+uhWd5AqusiVfmBeRzKpJdZQpvUByJ9sMSv3U/zw
	4ImLNvyfMDKKya1767wk8h99Q+JiUHTMTqkZn+KKrpStTKoFw6CRkX1SBWqOgqtZMdLn6NDrcz6
	ET8xLZjRHlhzXna2IU707EaZ81+dhw7KesEgpq1Us1kAgKV3fEOQhdYSFp8iwE1GQJiRlwI6O3s
	976tuPAM3fxKSR3eRaL8l5HKFHsswmHXspOXZVqlt8PvN08qgZVjEHpPAu2hx/z9pfQ9W/Y17PH
	4nj2E4ArkJSWOaobp5ByinHCTBqCZkCjdTZMArVyKktGqfPuRfHRgQW+3+VMqnMjef0g7U3pnp3
	g68Qvcy+yw6kghsnsRXf95RRpp+AvWUfvoqeSIWRfGV0NOdJ5Bpo6mFcGBCM5vVeQEOnawmsUUF
	UbCHwy+UvhejgBUMs7kHO32/zepeeW6ahYnpIQ51iN0W6+0MpFs=
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc0ecc4d19mr35575425e9.4.1796804911512;
        Wed, 09 Dec 2026 00:28:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed6441esm20044785e9.0.2026.12.09.00.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:28:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Zinan Zhou <zinan@mieulab.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
References: <20260718090710.70534-1-zinan@mieulab.com>
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
Message-Id: <179680491056.738493.7254228410067024072.b4-ty@b4>
Date: Wed, 09 Dec 2026 09:28:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_002840_435948_E2A250EE 
X-CRM114-Status: UNSURE (   7.66  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, 18 Jul 2026 18:07:10 +0900, Zinan Zhou wrote:
> The DesignWare HDMI regmap declares 0x10000 as its inclusive maximum
> register. A regmap traversal can consequently read one byte past the
> directly mapped G12A 64 KiB resource. It also treats the Meson TOP window
> from offset 0x8000 as DWC registers. On the older indirect interface, the
> address is truncated to 16 bits and aliases register zero.
> 
> Limit the regmap to 0x7e12, the last register defined by the supported
> Synopsys HDMI controller. This also keeps register iteration below the
> Meson TOP register window at offset 0x8000.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-fixes)

[1/1] drm/meson: constrain the DW-HDMI regmap range
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8ae1fdeacbe4c5b690e0bd4eba43003bd18f6079

-- 
Neil


