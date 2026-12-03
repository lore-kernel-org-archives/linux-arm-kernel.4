Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B19606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l1nJov5k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNeXx1Eb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2PjFr70K5g8FX3zQEOIFU4GBxcBrTxpT627EwK4D1H8=; b=l1nJov5kAc4DXV
	WTUS2gAPZ+7vFp1miJoe/Ahr2hUfbBM5kTrhdA6ftdG58EviUluilOZuEhTik4mVjHW4UjOhHz0Gw
	XK6/tABzyYV+J4wp3mo5hNL24wOyvn8m2FhuU41RYJF4tTmuCXpHdPGFfnvkzfgwgEnAGaZIlbIgL
	9LwaQ83JbSsK4BPOP+Mfowt2k+UcJo5Wo7HeiDiQZW2YdiPmRniI9bkfrYQCS6jiD8wuDd3bM7jZQ
	9lXsm0djED1vEpbbtvgT6MPf92ypIuY72Ya8fe9wPWUrYoMOhcrV39OLaHrjbgYISHWz0KOE1VrPN
	//smbv9EvyJnfSJP6TqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7F1-0000000EosL-15AJ;
	Thu, 03 Dec 2026 13:52:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7Ez-0000000EosC-2EfL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:52:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1A9262891;
	Thu,  3 Dec 2026 13:52:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206F81F00898;
	Thu,  3 Dec 2026 13:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305972;
	bh=2PjFr70K5g8FX3zQEOIFU4GBxcBrTxpT627EwK4D1H8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XNeXx1EbXVW//mGUdCOi1hppR0Bd1KTFtzaSvcezOoMzzgNVFsg7wz+866ZoEkFFV
	 0oZanbYcYE6Hiz/WVSfFKU9zvHG/tIchpqQs/1nrmmCjaVWV9vU2AHwXykjiP+vNBt
	 c4h258HfrUtMAsDXs1ZDiYO0qcDeD5AJj/bJNEpry81nSn9RFzh0rTHpWRwmeshLy7
	 ziJ0mr80Ujb1WnjYeTf7IjHMpeBbSI8dIBcwPVY8sFvjB7HFbD25okC2g3sjF5XJIr
	 uf+WPK+g5SJ8pa02gOkkU+/37YzVC4AHGfV4WCa/pJckemwQE9EHz+ZNexuxH/ROx+
	 ycjN++ZjdB2Fg==
From: Chen-Yu Tsai <wens@kernel.org>
To: jernej.skrabec@gmail.com, samuel@sholland.org, 
 Tim Douglas <me@timdoug.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev
In-Reply-To: <20261201025741.74939-1-me@timdoug.com>
References: <20261201025741.74939-1-me@timdoug.com>
Subject: Re: [PATCH] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
Message-Id: <179630597089.296772.11586749523783079461.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 21:52:50 +0800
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

On Mon, 30 Nov 2026 21:57:41 -0500, Tim Douglas wrote:
> Add the Cortex-A7 PMU with one interrupt per core, GIC SPI 120-123.
> These match the arm-pmu IRQ resource (152-155) in the vendor 3.4 kernel
> and the PMU node in sun8i-h3.dtsi.
> 
> Tested on a Miyoo A30 (R16) with perf stat.
> 
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/1] ARM: dts: sun8i: a33: Add the Cortex-A7 PMU
      https://git.kernel.org/sunxi/linux/c/75daf142cf8a

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


