Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419F6606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DKdW12sq;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VdX7Bxba
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zN2oufsgdrjsK5crWuMl6b2cZDb2oarIEBrjcu1kXyU=; b=DKdW12sq7W5VXD
	NrIdxW50wOWdlT0/J6hOcn3fP4I223WrFf2i6Xf5NvB/q0SxU9ff8AgYw83os0E2IpBC/UP5uoqon
	/kryGouOHl04LrJtrG0CJpscxGRjVMwnJxD+ccbXVJ6198nUcjb5/0k172arGBuNGVbdTWl5lhr7X
	eBvH5JAbrNu32gHbdbOTGQQ+VAxOfFkgA6ebi8KPtid8kfB67AChp+ltCl57IFsiGyq5hfwU7OYRE
	mDfbqhyMM5dNtsn1il7wznKSSBipq0qB2xndKVIzTapAq0qu8v6e2G0onl3v1MWaxmUPhJPIe/gPC
	R4SWqA70a1yzCSPUK75w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVEO-000000057op-2pUe;
	Mon, 07 Dec 2026 09:42:00 +0000
Received: from mail-m254121.xmail.ntesmail.com ([103.129.254.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVEL-000000057oK-26L8;
	Mon, 07 Dec 2026 09:41:59 +0000
Received: from [172.16.12.48] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6ffdbc955;
	Mon, 7 Dec 2026 17:41:52 +0800 (GMT+08:00)
Message-ID: <90471fd0-37eb-4d5f-ae81-297077ef5db5@rock-chips.com>
Date: Mon, 7 Dec 2026 17:41:50 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: ricardo@pardini.net, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-3-49e5e73f3968@pardini.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24fe1912c03a4kunm161e01bb356df2
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSR1IVkkfGk8dHR1NQkJNGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=VdX7Bxbax1Sh1hUC4vbDykHfmgAzOx0SDds6z4G9LTu+x3jstVJTiliZpqzEqsWVwvlD/PPNd/KbIQn8CHHmAVwMOmjRQvb9X8aC9NHLPq9eSSnGR9h7YGcXHjXjTpLcm5LpLm+CZPeXPiSMZ8Shs0XjJrUo/JNtCnUXtV/M8ac=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=zN2oufsgdrjsK5crWuMl6b2cZDb2oarIEBrjcu1kXyU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014158_074690_4C687E49 
X-CRM114-Status: UNSURE (   6.23  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

在 2026/12/07 星期一 1:38, Ricardo Pardini via B4 Relay 写道:
> From: Ricardo Pardini <ricardo@pardini.net>
> 

...

> +
> +&sdhci {
> +	bus-width = <8>;
> +	no-sd;
> +	no-sdio;
> +	non-removable;
> +	mmc-hs200-1_8v;

This is redundant, as the sdhci driver already reads the supported bus
speeds from the capability register, except for HS400.

> +	status = "okay";
> +};
> +
> +&sdmmc {
> +	broken-cd;

no detect pin?

> +	bus-width = <4>;
> +	cap-sd-highspeed;
> +	disable-wp;
> +	max-frequency = <150000000>;
> +	no-mmc;
> +	no-sdio;
> +	sd-uhs-sdr104;
> +	vmmc-supply = <&vcc_3v3_sd_s0>;
> +	vqmmc-supply = <&vccio_sd_s0>;
> +	status = "okay";
> +};
> +

