Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22A8606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D1+tQksB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQJmP0rj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/kBP91leavo4pmW0rYFEDL8QfwUlIL07ws7igPylXOs=; b=D1+tQksBD7rgIM
	b0pOfSiLNLVsHdCfzPBlKPwjgweWicMDJynOQFSsfp++iVAcwyxYOBu2mUJULycOUty/KvbDT6tBX
	XuUHVqSWd2qk0kkJbawu8a3WbM/cKaoHi2bmMy8utuQ8N9Lxsw/jqI5h/RRzrEIbbWe13+aTg11M2
	Ev4djY9DjF2e9Hw1O3INpIA5s1QZz6Nkwwa1iA8/CDJw1d01d/zcPv0PupThUNPDkjfGe0boPOX3a
	0B9DvK50++DeyFOiX0QeEgTQcHRM+mGG5gbpMZuqBi+wlC6M6pD31Mq1cDUq4Cthph0CawW/0QV0G
	vsfZmGQZTr/5w1pPGC3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY17n-00000004dKV-2c3Q;
	Mon, 30 Nov 2026 13:08:55 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY17g-00000004dGr-1BGs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:08:50 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f04fab527eso78333785ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044127; x=1796648927; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/kBP91leavo4pmW0rYFEDL8QfwUlIL07ws7igPylXOs=;
        b=ZQJmP0rjJhsBFbaILZPvxDD8CqDzkZN4WDZA6keZVDOLEEEc9uzV0rCGll8EmNnBLe
         yGNo+vIbHYU6mup0wHfRb7JgV1foFxCSJm6VJ/3vWJAUHjX/uIrXh4ffFcVWV6Xb688L
         8AHe+FFT3u4hPkYDorCCzo4JmyPwrpdq4kyDlhlojDvfyEyqSUXuPVMWvmHUSrFxGEqx
         20wYYCkKevl1Jp3Vmp7HbukfFvkXE42Rg7Q2PR2lKwvGrxYOv7oWIO9riwGZLsox3z8b
         qTls3xfHU8YwhGGY0euxW+/FOr4tesuevhOeK3gUku1uUlUTivz425I5Jy7dNgh+nHpx
         nyIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044127; x=1796648927;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kBP91leavo4pmW0rYFEDL8QfwUlIL07ws7igPylXOs=;
        b=KDUFXYJzLKewaNjA9A16diXAve3wAmxGdNkLMek8+mKNvlSs5qEF8oX1NWa4TLbJjW
         DuW+l9fahgaFy9pCjnsGO6BuEupOxVWkp3pKyqbZIy68tKv1MGYVwQaSSGj6VjZx9BV8
         qWV0mpx+YNUmhaO3ZW6q26cP9n+09ajd5/aEB++JRYI+yvt8rmzHryAj3JoRfY23qsa2
         8Vp1YBvffXiQsLsnDS+XPZGssifESOgYjhGBBYM6CCq8PpYTcYrj7cbIrOF+stNEWaiX
         S/e8Dx4DTBIJAOiUQbGV8WpPF12yTZCvKNCUjg0/62hsV/Xm5eSwBIOWlBg4QuKDq1VQ
         PeJA==
X-Forwarded-Encrypted: i=1; AL+hErHPODE7bgLL3eOMyrJ4f/XP1sO2kSirch1nZoFVaqPeru6jMTJ6EdOJyI06/4gJweqx87qKr8FEXyngsqkhUcR3@lists.infradead.org
X-Gm-Message-State: APuU4Z+pPhcF292qhxbBZ1MvKJkHPBYZ2DcHsVv4F23sXLUZ7BjsqNFO
	z28pvQozfrlgcc/3K4mtMUJPCT51VnbcWE5trwmmjo7vgD7CYMgaE2t9jKU0oqIs
X-Gm-Gg: AZFdTZecBzZHewUaMv3Nw6Jm1dDp2Yr0sKpUch9gsFnZ1qYHsOW/kB+vhdm2JtJc8FI
	xLuExPa6m/1RxoNhSa3yMTMivoHSZcRNjd00A1Q5+CzqA8GLMBJ+AsKhVg5eySziNlXCuMoYqnf
	nl5fP75gAJqkvCMe/uhdbQlf9R8g2Ob8mXcutgXze8aHVsoGoU86nUauXSwsYcqNz0iu4KDeC7O
	IT/D/jSwUcnDybxkvV7Bom+j5RcHl7BMboJAh7zNnvfQMSXy9fMXVcVXOahO8IWOosrbcRJb58P
	t9c+/VBV9dpyWkcXCINiFDBhmTviFwO6OHHyDxOB5/LDE6eU5QalRXriwIB9na+yPZMt1ZQMB3a
	o0OSUY25x+NnC7W29ZQF5rmlfitpN8S5o4E/5y3KuCrk61Rp/McZSU4uvNyj8zzUPElo0AGBbWg
	XKEQCBzcu/L0u87gIWLpFUGPRItDTKUwjNpQyPqjsAozs9dffCgWgQ1q2gFS3akrIL69xUIMkcR
	XUXEy5Grmf78sH1/Fbr9+p8cWUfezvrgw61myCq1vumGrunYT6iDnyp1lbLv416ntJuAi8n22tW
	6q6pCPT0TcezmsEs7TTKI46Poy0zH4K1vK/A17h3aWLRWyNA9BZXo7ggCcVTBylU
X-Received: by 2002:a17:902:ea01:b0:2e5:98d7:8202 with SMTP id d9443c01a7336-2f03f1cf4f1mr351370515ad.13.1796044126555;
        Mon, 30 Nov 2026 05:08:46 -0800 (PST)
Received: from [192.168.1.102] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm166861755ad.22.2026.11.30.05.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:08:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: ethernet: mtk_wed: fix double free in
 mtk_wed_rx_reset
From: Zhi-Jun You <hujy652@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: hujy652@gmail.com, nbd@nbd.name, lorenzo@kernel.org, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, sujuan.chen@mediatek.com, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 sashiko-bot@kernel.org, stable@vger.kernel.org
In-Reply-To: <179586936991.3135.11080392761968621173@kernel.org>
References: <20261127-doublefree-v2-1-c0c6d3da3b52@gmail.com>
 <179586936991.3135.11080392761968621173@kernel.org>
Date: Mon, 30 Nov 2026 21:08:28 +0800
Message-Id: <179604410831.6583.1651714186941522401.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044129; l=5595;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=kRKv2nWqxY1EwVGsy0m5Jb25KLbbWfDQRrb7PoT5OMQ=;
 b=8UUO1T1nF6O4NwXIi6ivqYXoODlUA7psbva6Kdm3mdGIUObMSwlqLMxuHl0+1YAfLJ9Y4VQrL
 c9zfF5QAoiAAfIkSRJdRvp3ETruQqmNfdJbGmYF4HEjDi/zD+LZcs7N
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_050848_328162_1567EE57 
X-CRM114-Status: GOOD (  33.37  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-28 12:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message describes a different bug from the one the
>   new `dev->rx_buf_ring.desc = NULL` line fixes, and the only Fixes: tag…
> 
> Pre-existing issues:
> - [Medium] mtk_wed_rx_reset() frees the RX buffer-manager resources only
>   on full success.
> 
> --
> 
> net: ethernet: mtk_wed: fix double free in mtk_wed_rx_reset
> 
> mtk_wed_free_rx_buffer() already calls mtk_wed_hwrro_free_buffer(), so
> this patch removes the second mtk_wed_hwrro_free_buffer() call in
> mtk_wed_rx_reset(). It also sets dev->rx_buf_ring.desc, dev->hw_rro.desc
> and dev->hw_rro.pages to NULL after they are freed, so the existing NULL
> checks work.
> 
> Link: https://sashiko.dev/#/map/216156
> 
> > diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethernet/mediatek/mtk_wed.c
> > index 0bae252477987..0f215dd3d2d44 100644
> > --- a/drivers/net/ethernet/mediatek/mtk_wed.c
> > +++ b/drivers/net/ethernet/mediatek/mtk_wed.c
> 
> [ ... ]
> 
> > @@ -896,6 +898,7 @@ mtk_wed_free_rx_buffer(struct mtk_wed_device *dev)
> >  	dev->wlan.release_rx_buf(dev);
> >  	dma_free_coherent(dev->hw->dev, dev->rx_buf_ring.size * sizeof(*desc),
> >  			  desc, dev->rx_buf_ring.desc_phys);
> > +	dev->rx_buf_ring.desc = NULL;
> 
> [Severity: Medium]
> Does this line fix an older bug than the one the Fixes: tag names?
> 
> The commit message describes the duplicated mtk_wed_hwrro_free_buffer()
> call. Removing that call is enough to fix that bug. The only tag is:
> 
>     Fixes: 1543b8ff02f0 ("net: ethernet: mtk_wed: add wed 3.0 reset support")
> 
> The stale rx_buf_ring.desc pointer goes back further, to b08134c6e109
> ("net: ethernet: mtk_wed: add mtk_wed_rx_reset routine"). That commit added
> the mtk_wed_free_rx_buffer() call at the end of mtk_wed_rx_reset() and
> moved mtk_wed_rx_buffer_alloc() into mtk_wed_start(). It also affects WED
> v2 (MT7986/MT7915).
> 
> Before this patch, rx_buf_ring.desc stays dangling after a reset until the
> next successful mtk_wed_start(). There are two ways the restart can be
> skipped.
> 
> The first is mt7915_dma_start() with wed_reset=true returning early:
> 
> drivers/net/wireless/mediatek/mt76/mt7915/dma.c:mt7915_dma_start() {
>     ...
> 		ret = mt7915_mcu_wed_enable_rx_stats(dev);
> 		if (ret)
> 			return ret;
> 
> 		mtk_wed_device_start(&dev->mt76.mmio.wed, wed_irq_mask);
>     ...
> }
> 
> The second is mtk_wed_start() bailing out when dma_alloc_coherent() fails
> in mtk_wed_rx_buffer_alloc().
> 
> In either case, a later detach runs the free path again on the stale
> pointer:
> 
> __mtk_wed_detach()
>   mtk_wed_free_rx_rings()
>     mtk_wed_free_rx_buffer()
>       dev->wlan.release_rx_buf(dev);
>       dma_free_coherent(..., desc, ...);
> 
> With only 1543b8ff02f0 tagged, would stable trees that have b08134c6e109
> but not the hwrro code (such as 6.6.y) miss this part of the fix?
> 
> Would it make sense to add a Fixes: tag for b08134c6e109 and describe the
> reset->detach double free in the commit message?
> 
> Also, the commit message says dev->hw_rro.page, but the field is
> dev->hw_rro.pages.
ACK, I will update the commit message and fix tag.

Best regard,
Zhi-Jun

pw-bot: cr
> 
> >  
> >  	mtk_wed_hwrro_free_buffer(dev);
> >  }
> > @@ -1722,7 +1725,6 @@ mtk_wed_rx_reset(struct mtk_wed_device *dev)
> >  				   false);
> >  	}
> >  	mtk_wed_free_rx_buffer(dev);
> > -	mtk_wed_hwrro_free_buffer(dev);
> >  
> >  	return 0;
> >  }
> 
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch.
> mtk_wed_rx_reset() only reaches mtk_wed_free_rx_buffer() if every step
> succeeds. Both mtk_wed_mcu_send_msg() state change calls return early on
> error:
> 
> 	ret = mtk_wed_mcu_send_msg(wo, MTK_WED_MODULE_ID_WO,
> 				   MTK_WED_WO_CMD_CHANGE_STATE, &val,
> 				   sizeof(val), true);
> 	if (ret)
> 		return ret;
> 
> mtk_wed_reset_dma() then ignores the return value:
> 
> 	if (mtk_wed_get_rx_capa(dev))
> 		mtk_wed_rx_reset(dev);
> 
> After that, the WLAN reset flow calls mtk_wed_device_start() again. On
> mt7915 this goes through
> mt7915_dma_reset()->mt7915_dma_enable()->mt7915_dma_start().
> 
> mtk_wed_start() always calls mtk_wed_rx_buffer_alloc(). That function
> overwrites the live pointers without releasing them first:
> 
> 	dev->rx_buf_ring.desc = desc;
> 	dev->rx_buf_ring.desc_phys = desc_phys;
> 	dev->wlan.init_rx_buf(dev, dev->wlan.rx_npkt);
> 
> mtk_wed_hwrro_buffer_alloc() overwrites dev->hw_rro.pages and
> dev->hw_rro.desc in the same way.
> 
> If a firmware message fails during SER recovery, can this leak the old
> rx_buf_ring coherent ring? The same question applies to the hw_rro mapped
> pages, page_list and coherent ring, and to the RX buffers taken by the
> first init_rx_buf() call.
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-doublefree-v2-1-c0c6d3da3b52%40gmail.com
> 
> 



