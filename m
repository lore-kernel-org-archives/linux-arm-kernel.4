Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA569606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kkOI9QWI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+EEcTHO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d5PVrNvx1dXZqRy4/i9mXuF/j4DTZnTtc1L9BV0W7aE=; b=kkOI9QWIsXTUjGp3Dn/Zhs7JD3
	qA/dIndB9fSYrBdp7M7BTYodudr2/jh/yFN40wTjCkjUOB3HSXrXfLM8aT/CULg0OXFtbwBGV0tdR
	+H4BeWPBLpwoWWY7oddejyHgKiaee4FoAVSvpWroGm009TV80/MwZApn5QFnkPqKIx7F9tmHyZlsX
	ppeEQu8WT4VsMibtd0uxbtw9xqSeavooX9zInguTwlUrOCrn4Bn/7mOGZyThrkzZttwU7pwTWplgX
	DN3s9k2TNLyC7oa8vsHysdGm0IyYkbOmO0tdizP9K2+ZWKIi+UluPwLk9dxHPYHyVKSV1xCYSo3Ew
	VEFDz5Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEpC-000000095cr-3Oqq;
	Mon, 14 Dec 2026 22:47:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEpA-000000095cY-2wmy;
	Mon, 14 Dec 2026 22:47:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29E526023B;
	Mon, 14 Dec 2026 22:47:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 188FF1F00936;
	Mon, 14 Dec 2026 22:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288435;
	bh=d5PVrNvx1dXZqRy4/i9mXuF/j4DTZnTtc1L9BV0W7aE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d+EEcTHOaY/wBe+Nw7vPgyCQwLOWj8rUC7GZpnZG73+xjSLI8h/mQQzFWPuo7PfTv
	 Qc7LUFTslU6viPRnSC0XWbZqxioUBXPAKRStT886FsIy3d12SrIHsSZezuCofxw9Lj
	 hsF52Sd0CaBCETsrUC163omENLzePBOX6YshifuQAfQiOycRl96tUe4TqhiI6V1ozJ
	 KVVtN/cAN0kIEKnoxX6U5mtBqA79dboZE4RCxWLSyJdDsBT00iEuPmPAzLJePpyFvn
	 PCEYOv4sIn3jkhnYqUkzY2GVfIs8L1L2bfFAHAvXkenytuDKvI40p7pK/LItrirysE
	 7GZ2I82cQh4fA==
Date: Mon, 14 Dec 2026 23:47:11 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Wolfram Sang <wsa@kernel.org>, 
	Jensen Huang <jensenhuang@friendlyarm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-i2c@vger.kernel.org, kernel@collabora.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
Message-ID: <ayBx3ADXCZ459bfE@zenone.zhora.eu>
References: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On Fri, Nov 27, 2026 at 01:33:05PM +0100, Sebastian Reichel wrote:
> On the RK3576 Sige5 during shutdown the following trace appears on
> kernels with multi-core support and lockdep enabled:
> 
> [  167.961946] WARNING: kernel/irq_work.c:296 at irq_work_sync
> ...
> [  167.963902] Hardware name: ArmSoM Sige5 (DT)
> ...
> [  167.972228] Call trace:
> [  167.972445]  irq_work_sync+0xe8/0xf8 (P)
> [  167.972796]  disable_irq+0x44/0x60
> [  167.973101]  rk3x_i2c_xfer_common.isra.0+0x254/0x708
> [  167.973544]  rk3x_i2c_xfer_polling+0x20/0xa0
> [  167.973925]  __i2c_transfer+0x180/0x9d8
> [  167.974269]  i2c_transfer+0xc4/0x180
> [  167.974589]  regmap_i2c_read+0x64/0xc0
> [  167.974924]  _regmap_raw_read+0x120/0x468
> [  167.975283]  _regmap_bus_read+0x4c/0xa8
> [  167.975626]  _regmap_read+0x6c/0x260
> [  167.975945]  _regmap_update_bits+0x104/0x160
> [  167.976325]  regmap_update_bits_base+0x5c/0x90
> [  167.976720]  rk808_power_off+0x70/0x110
> ...
> 
> Avoid waiting for a handler from another CPU to finish to fix the
> problem. At shutdown time this won't happen as the other CPUs are
> already stopped. Apart from that disable_irq_nosync() still prevents new
> invocations of the handler, which is what avoids the spinlock recursion.
> A handler already running on another CPU is serialized against the poll
> loop via i2c->lock.
> 
> Cc: stable@vger.kernel.org
> Fixes: 19cde9c92b8d ("i2c: rk3x: fix potential spinlock recursion on poll")
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi

