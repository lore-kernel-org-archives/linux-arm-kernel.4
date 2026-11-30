Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16B1606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UDaiCVuU;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ev7FOYGo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=; b=UDaiCVuUvXmL+d
	7EqWR3NjlRtxUIwuhRPFkNmO/CMxg9GZa7UlkrsBvhr7p1OvAtlqTkfUOWGnrx57msmKGL6YGqlqE
	zxui35tK5MmcEbsZj+JQprGP+OviWp+TzIREE5OGCQp+qcDhIXZc/C441hvbbbQaoSEe6szMtt3uE
	4JR0d4/N/c10nqytXq1pL09ThGVREGR0/cId94Xg60s1FumYfciK5xf5sBvECW4l7xxf3Jfq2R4+v
	OtGuoPKHzFBdOA1ZZ4TpFjg7WujS5+SUvxBRsArlC390VUV0+k2Xhs3EXkfwTeQ1G2ZL/UJcis6tQ
	McblGAje3drueQKOobhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwuV-00000003n6q-2kQU;
	Mon, 30 Nov 2026 08:38:55 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwuM-00000003n5F-343z
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:38:54 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b402824d07so6531649a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796027925; x=1796632725; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
        b=ev7FOYGo2FqhhwjTp7t5hfpvBaMD2/LRbL3U62Joc97kv/qAbBcp8wfr5kwyqWt9V6
         HBTSkMdfGsf8f0ksTcNSeiyiorgtBRqdPtHlHAXlopESIvVI5IkHKiFLn+aBahe58ZPL
         jG+10uTpFCWTOTL1NFJJsmKtbbjQ6+7p2uk3Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027925; x=1796632725;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
        b=0qeW00DwAfXbgwoBW5SRPsbykewguT8igr/8G9C1VEzvfLfCH1DsTgy+GkJiil0LBU
         /wU+1/io9dRBQxmi+3jbQk7+Pur1urOF8XZwBwy1SPb2RBhc3OCu7fRqVuHsHkG1IGFX
         +yutXHLSdpEyKogzB8n5ZvdBkxIhdJuandkI+UD45Bz2MlKa3Hm/cOK7wnIBuKHqfDsS
         1IhjVfZaAPHMZxLvxKOGxd2pQnlQsdJ9jSPUVDqnJFzj3saYhaFpF0zggi3qBDQG6jwS
         redOkImTqMHikYw+SKIKURcrif6hWuv+RYiZg9coMCuhziFVEhssaMBxCCGU/Arw2JPm
         j8sg==
X-Forwarded-Encrypted: i=1; AL+hErE/y9FF1aoMy/cyee/ky5HOdLyEWgN8nicMR+nQVly+yTxucYETDkuNP+jrFNKF3rIwCOGjfkWh4FoQ5/90FLWc@lists.infradead.org
X-Gm-Message-State: APuU4Z8l2Q8krGurfPf0cOTAlZtJrqOWOSBqgTU5+1Iv5Ib41XH4bHHr
	6DwSD44o8CY56hDJfYrYjQ9rJzimZp243yvnXi7WfxMDKmmcavW0AcWo2saJD0hDaQ==
X-Gm-Gg: AZFdTZd8rVGuQQqP7lFS8uB4JH0b6f85SmvRHatVzMQLAYxbz4XaFw4n/TyEJf9ouDn
	YMgnz0jQPhUqww5P9NZBJv6r5jexcz3QSclZl3OoRDymJ9uRZzgSDM11gbdOXvNIYCatxSoIdiA
	UMDvNI3ZEZvRUd09zoPIRPdoObdz0CeIFXzG3RVLcuOWjRqXei7U82GTaSC9EB+Vb8Z6fLa2Q4y
	Xe18rFbKMDkfzHLVKzf0qgBb4w/e0YhjuybNW5LqUQmjr8Jt8B2jJHhajn+KGJluk7TuwN9syAW
	1bSvhgVhvck1Ypi+JN2xM1ADAbHOx0eVQoMj0z1aR5/eZOulwHozr6Ur4ALn95yBZoTuO9YAqXR
	Fo9s7DgYmiAxRG4UEkvMbY0JGzX5rXN4/u9RFrk+Gbu/1XNz0YpxYUd8YDi17TmdzF0RPrUqS89
	j+apzU4l+AP0Gs3WxZLb9CRVhGFlFbWoKa/tW/LEUEucedPzFj8ObtX3f16XsnN4lo2Crv6o0Ct
	6in2CwZdc51QHYLfzw2N+TZOyJ0qDbKH0SN+D2eiZetXwSHwUzi7gMjSIVn7f9gVCY79SuUVbqV
	VvdU/UU0MgGqYYiltYNBDlZ0uIlmyzUVWtHqQ3Zicc9czQlgNc521l/m4IU=
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr32150891a91.13.1796027925630;
        Mon, 30 Nov 2026 00:38:45 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-cde6cfebdbasm17436353a12.13.2026.11.30.00.38.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:45 -0800 (PST)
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
In-Reply-To: <20260916033327.3054126-1-wenst@chromium.org>
References: <20260916033327.3054126-1-wenst@chromium.org>
Subject: Re: [PATCH RFT v2 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792025.2912928.9665601046842881869.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003846_815227_E7FD6194 
X-CRM114-Status: GOOD (  11.01  )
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

On Wed, 16 Sep 2026 11:33:21 +0800, Chen-Yu Tsai wrote:
> This is v2 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v1:
> - Add and use new drm_framebuffer_get_block_offset() helper (Thomas)
> 
> 
> This series adds a helper to retrieve the buffer starting address of a
> "clipped" framebuffer. This contrasts with drm_fb_dma_get_gem_addr(),
> which gives the address of the full buffer.
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a
[4/5] drm/imx/dc: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)
[5/5] drm/imx/dcss: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>


