Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9891606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TqwezVqB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2JtHbhB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YEjlJZ8IbNecnpqCyUcKn/d9sgSMBpD2kbzbVmI09I4=; b=TqwezVqBAgyGwb
	/AWHxD5d7ciPo9WwQDcdngDgaO5gd1lxpAkgFM2hUJq9keDm5xgMkNBZqHGjuhL065aBhYBVdazfl
	nICNzR+ErMRXMfAcHVzfuFoQ5cQASaPJqzZk6JqMnyiiS+6vs5tpSvzaC0/O4xAL27KX1IWyPMgLg
	9aOGfePSkk/dqmiAfQO+lIe3g5zTWe3rSJdjwpJ9+tEgGoLukYM7gyT9oh7kz6iCvv7TzYjNjQMaC
	YgDt+WiRAMUUD3W6mzHCS/pA1AhbmSkd2w/kZqw7GfQedHawvq/lKyVtG9RAY+R7O2ah1teVXV4bI
	xWfucIJDP46W91lFH3mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ72H-0000000Els6-2lxY;
	Thu, 03 Dec 2026 13:39:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ72A-0000000Elop-0U5s
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:39:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8DBA6623B3;
	Thu,  3 Dec 2026 13:39:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634BC1F00926;
	Thu,  3 Dec 2026 13:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305177;
	bh=YEjlJZ8IbNecnpqCyUcKn/d9sgSMBpD2kbzbVmI09I4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=H2JtHbhBfwAQ67uHF/NuQM8VDFHjfCGDfeWWNHbJMCdaj1mrHl5W4LCzmmo+Gob4/
	 +RjL1b2y1cS+R/t03CqZPsL2HuwO1RySsPOymlzZyc+Za3IuOl+B/MTlXt4JZWUYvv
	 m4zFW+fm/AK0ndzV62JruWTPdVybOoBvRI/0AdBdRKidqJTqaR8C4aTNS5Rc4yhgBF
	 /x6oAuUClRLNaRFlXgSUk8z/uf1v3pzbE0tJe/41SAGsPdZx+et4R6omUNIiqVyle0
	 UZ2ZxWXYZKWe0BspcwobwrgDrw6+n66smXRAHjOSOVeZQHZXfj/SnBJQ50t3DdJJYu
	 2kWEFT9bhl2Kg==
From: Chen-Yu Tsai <wens@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Pengpeng Hou <hppiscas@163.com>
Cc: Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261203034317.62287-1-hppiscas@163.com>
References: <20261203034317.62287-1-hppiscas@163.com>
Subject: Re: [PATCH v2] clk: sunxi-ng: a523: export the MCU CCU OF module
 alias
Message-Id: <179630517517.293011.5495030642966759587.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:39:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 11:43:17 +0800, Pengpeng Hou wrote:
> The A523 MCU CCU driver uses sun55i_a523_mcu_ccu_ids for OF matching.
> Export that table so an OF modalias can load the module for the MCU
> clock controller.
> 
> 

Applied to sunxi/clk-for-7.5 in sunxi, thanks!

[1/1] clk: sunxi-ng: a523: export the MCU CCU OF module alias
      https://git.kernel.org/sunxi/linux/c/0e3103bd95f2

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


