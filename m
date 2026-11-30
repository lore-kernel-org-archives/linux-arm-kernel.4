Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E7E606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=blbwuf9g;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=azMTGA92
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=; b=blbwuf9gfcfNIv
	DOYBJGQSs/xsyon1kqWZ62saolrWS5MvfSGEftmlDARnwZpLeQy+9KSZJvndrCdcwD9/B3adA1YfA
	isCmdetrsRJatDHUxG2XPGcnOP9PqtPWGpjOZaC37RJJ/56L8LK8QQaTb9CcblNoIWmtQTvFed/W6
	goCw/ilc/HLOtcm8HsGhYPT/L4/W7E56ZJAcEB9lC3rg/6uZDzViTC3hAD4V2d9hs+5FyR42MV/fT
	MJxIbaVxrX2xqpi71bXgV6Ea+SBzugZyfrCIm0aa9CREHTYISAavI3OMAMGKVRUeO1F4ygmvPuCZE
	CoMKf8XjpPjJibfn5WNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwuV-00000003n6x-3NmK;
	Mon, 30 Nov 2026 08:38:55 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwuS-00000003n5f-0QCq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:38:54 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so546507a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796027931; x=1796632731; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
        b=azMTGA92iQ5YJovdqpTXCx9Qm2rdUOVqMkgE/S3YHFRJ79DtHfgPeFt4rLT0uNNq5f
         v0FL5qrjEO2gvJ8HQihzssAwvpePNPPENyPQuXfzWnQqIjMqY4UL5Q2Rds1os3YBSKSk
         ULe6ugIjTRM/3WYtWvbbn7zTQwoSIuT00rI5w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027931; x=1796632731;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
        b=B/QK9ZF+rp+U+gHJqO8pYzgJnL38R9dZlg4t3u8GaGOS/MPHijUV4tK7VMNNzxtBCA
         JLbH+ww1lc1hj0HIc0zC1XYTtcwjZJh+RDSZJJKZqur2ysHySQlaTgIR3bC5PFdp4c26
         RNgwl+gZhTStX3J2OrHS9X6b5b54TO16DYVQoPgJ8rseVBNnEm7d4p2cvRej1KloaEqE
         sMZaq9+yA1s8KmI4ePPvAn3D9E/u50/0U1mGHoblLWE0J8dXWnS0VU27ByDe1HgnHkDv
         LYHgP5dYSsEnoQEVqcwwqxE23HKsj78SCKEWhLGIRYSrDFtXLLMCMQ+rA7vz1DDcEw++
         bs3Q==
X-Forwarded-Encrypted: i=1; AL+hErGm3tLgDh2l6PIDelRcvlCkeKFfsSMphpLtqzkHyENtatv5MA07NO5ERydk43m3cXgefbSyRyCQYUlmBX6N8YfT@lists.infradead.org
X-Gm-Message-State: APuU4Z90j8jPFo1mT0TD3Hj4ruP0dwpg5rsskFekRBr7H1cYrwaOKjmI
	WiSCcUyuOap4sd/L0oDqB7vkTANO5Mgparhgjwq6I/KIi3nxRgyP7RkO0XKLRnEmUw==
X-Gm-Gg: AZFdTZcmWfc5POY/XckATbjaInxVy/yTR6Q0XmBuuKRGDeIXWm/TTIalpUP5sRBr5w9
	PmyFKDJYJ+87jYkGiy3GLkwgK1LmwvmjpGodFCupV1obF3neRrxsJk57/p10ro8bcNquKlU/7TJ
	HLSaowC9mR36d+z4y1CWwHcuy77erUNi1GotToXvxF+jlWICGIjeV1IRMMwoKNlJP7T+S5UIqqO
	LnImYotZPS+YIDiwPshTZpY2fEAghcdpWOiWXBAK36guybINxpr29PqikNsER17lZBu1nJt9Q9m
	8BbZkIolUL4mXua1UhjY0a1VOSoj3FTpTxNQKaAmhZ17rdxqYh/nOsF1w6QhqxYZ38RtPgvp+c8
	HpmqohEoWTRHxcDmcTAdb+oZjXb58ZOssWMdEcXv1vlBPJnqJes7r1ips7xzYVGSwQViMK0HEw+
	O2iAGTJwaaclGoj7hFwXke6V3HHDLomKUlPEkhxfiGKGDcJk9HoGaGvFcxAyjzZ8YhBd09doQ96
	3fs1+tvw04bHvRDDzybblSy3cFww7/q5TguHkFUV6ENdItc7chFqYGRydTP1Pd/smU7WQAxNhNQ
	9QLGYUngBHNy1vj9f/A4af+3BrWwos57ysoUghc65UnoS22rL/QogLMtvck=
X-Received: by 2002:a17:90b:3d92:b0:3ac:7842:bd50 with SMTP id 98e67ed59e1d1-3b41c8dd1a2mr32187751a91.15.1796027931344;
        Mon, 30 Nov 2026 00:38:51 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-cde6cea770asm17852585a12.3.2026.11.30.00.38.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:51 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Liu Ying <victor.liu@nxp.com>, 
 Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>, 
 Lucas Stach <l.stach@pengutronix.de>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Chen-Yu Tsai <wenst@chromium.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-sunxi@lists.linux.dev, imx@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126071314.253890-1-wenst@chromium.org>
References: <20261126071314.253890-1-wenst@chromium.org>
Subject: Re: (subset) [PATCH RFT v4 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792598.2912928.2659530476666190290.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:45 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003852_460062_6A4CDB2F 
X-CRM114-Status: UNSURE (   9.15  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 15:12:48 +0800, Chen-Yu Tsai wrote:
> This is v4 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v3:
> - Expanded drm_fb_dma_get_gem_clipped_addr() kernel-doc to explain clipping
>   and added an inline comment highlighting the clipped source coordinates
>   (Thomas)
> - Collected Reviewed-by tags on patches 1-3 and Tested-by on patch 3
>   (Thomas, Jernej)
> - Link to v3: https://lore.kernel.org/all/20261124074041.115251-1-wenst@chromium.org/
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>


