Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048B5606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+jGG5kC;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=WU68Buyg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y5YeLQW6sQ1eut82i7RoVyOopuSEgRMJLsV/DiX99Uk=; b=3+jGG5kCt276UN
	rR+T/9ex1C6+0mip8Qnavy71qmvbww9L6l70U40ttRXMBCPnV1iZmoV2iAhKGfr36dP64esglGTNZ
	hyLzqZyujmp8mD51o+4GMXLvQy8WVDND3fw41xF3OQDqbX0AQVTG6wMCw09MdH4sUtnx+rApKgosC
	jkB2zbfzfFWF4Vq56j5y3wPTabO8kgQnJ87UtiqAwIX44sr78T+zvfGZasrrP2ZqnyNRzckkKin4q
	MNwiD5eVAEbuLVREvjnqLKt36IQk1Bsos4Am4Kc6GihHA7zODAmD3dgmJ2RNyKggVPIi/GaMeq8CN
	LHXyNPSGZMI04cfGysRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqW5-00000002rrQ-3GCi;
	Mon, 30 Nov 2026 01:49:17 +0000
Received: from mail-m83202.xmail.ntesmail.com ([156.224.83.202])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqW1-00000002rqt-417n;
	Mon, 30 Nov 2026 01:49:16 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566c69bf2;
	Mon, 30 Nov 2026 09:49:00 +0800 (GMT+08:00)
Message-ID: <1c5a8286-d61f-4c7c-b2ff-33aac9018abe@rock-chips.com>
Date: Mon, 30 Nov 2026 09:48:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>, Lucas Tanure <tanure@linux.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <20261129100436.290926-1-gahing@gahingwoo.com>
 <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa22a241fd303a7kunm7261fa97131dd6d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTENJVkIfTh1MGhpIH0gYTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=WU68BuygVuuKZf6FkxZrmw57Wr59VfBv+U1ikhHkgX+O0kFrGoNxuQDsZ0bxihryngY28HLkZn51eDReLA71SzXgvNR+eI/NKdUkDxHH0bK832AfUxjds0h1F4d2C6TmP9LI2mjNwXNImnWUoYBp0nugd+8vx0P+c6FJMyFnihg=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=Y5YeLQW6sQ1eut82i7RoVyOopuSEgRMJLsV/DiX99Uk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_174914_784291_056A8CD1 
X-CRM114-Status: GOOD (  20.00  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 11/30/2026 12:40 AM, Francesco Saverio Pavone wrote:
> Hi Jiaxing,
> 
> Thanks, that fills in a lot.
> 
>> A CM5-IO running Fedora (where rockchipdrm is built as a module) showed
>> none of these faults across 16 boots in September (7.3.0-rc3-next). I
>> suspect clk_disable_unused gates the VOP clocks before the module gets
>> a chance to load, though I haven't verified that yet.
> 
> With rockchipdrm built in, the VOP here binds at 0.23 s, with the two
> stall timeouts, long before the late initcalls that switch off unused
> clocks and power domains (around 2.8 s). So I built plain v7.4-rc4 with
> DRM_ROCKCHIP=m and booted it three times on the ROCK 5B+, changing only
> the command line:
> 
>  (nothing added)     no rk_iommu errors
>  clk_ignore_unused   no rk_iommu errors
>  pd_ignore_unused    two stall timeouts and a page fault at 13 s

For clk_ignore_unused and pd_ignore_unused, see this series:

https://lore.kernel.org/linux-clk/20260626-clk-sync-state-v1-0-4156d8196dc8@redhat.com/

> 
> In all three the module binds the VOP about 0.5 s after the late
> initcalls, and the bind itself is clean. So with a module it looks like
> the power domain being switched off, not the clocks, is what stops the
> firmware window. One boot each, and all three had
> drm_client_lib.active= set; a built-in kernel with that option still
> shows the timeouts at bind.
> 
> I have not seen POST_BUF_EMPTY or a bus error here, only the timeouts,
> plus the page fault line on plain mainline. On mainline the same pair
> comes back once about 13 s into the boot, which may be your "on every
> DRM enable".
> 
> Quiescing at ExitBootServices sounds like the practical fix for now,
> and it is probably worth raising with the firmware project for this
> board too. The identity mapping would be nicer, since it keeps the
> picture, but that is the get_resv_regions work in rockchip-iommu, and I
> would rather hear from Robin or Joerg whether they want it done that
> way.

This looks more like some kind of hack.
Why not just use iommu_map() to establish a 1:1 mapping?


-- 
Best, 
Chaoyi


