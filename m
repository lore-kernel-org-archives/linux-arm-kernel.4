Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B106606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B+ZWyTOP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkdJh4h4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gK83FtVLEROqIAg9UG9gCLU5pVBfoxsg77XSr+0WyyE=; b=B+ZWyTOP3hCYPY
	Z8mqVWXrKbtjI9jF7v9cyLtO+rooG66WtbCAUL8dZrCTYEvQii1w71RaYIxfth2+0rL8hY8Oz/evv
	AWDqOWA65Dh4kUom6+TcmoIkeKqFNqBxqtzWNpKWd/WkzHtq5V/G5RWgezadbd2/n6MOXE5+n4JQI
	Utw8DEzXocj6DQOXR+m3YNWaK9dkqMo/0W+GjJUoadXqN6ioWCRmDlSLQFlK55YYxhsCzdY1m/nVX
	FGnGYR+qmbIIXut3kcy9WSbZcZst+5GEjJdHsZvwOZcL4gZ0mmjntR3ZdLj03O1oUNBaBNB8ltr1K
	e0mJS5lykNTP/G0dd2Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xact9-00000006mJB-1jFn;
	Mon, 07 Dec 2026 17:52:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xact6-00000006mGt-1UuY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:52:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B3A7060E84;
	Mon,  7 Dec 2026 17:52:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29AD51F00936;
	Mon,  7 Dec 2026 17:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665951;
	bh=gK83FtVLEROqIAg9UG9gCLU5pVBfoxsg77XSr+0WyyE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YkdJh4h4UiippoSRQOmwxv8DljC6KWpnqFOmeQ4z3Nyeg4lkQ29bC75J5V4mrv2LK
	 OvIWQ1HQM4tabmIuixByVdhHbirEdfeKJErur+IQKiZseZ9zdq1ovP+rfZsCTTvj21
	 l055r4Vh2BdlkF6b9CQSdEeaAtKTtahFOcz4ZjZ5Rc1OBf0UovAk5YZixiv+3HoAn3
	 2d60m4LPD8rs6MeERWGv4Z7MNv/k7MY7X3UgVH8+kA49UY2R30e93i7AhO/Q+WvP4V
	 r/xExL1mut42aysozR19sOtRt2rLJkdnJO0lWlyVztL/HaP0fIrn7qTu2zfHk2R15+
	 yif2DkauSZyCA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Yang Siyuan <hsyysy@163.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261117094551.13555-1-hsyysy@163.com>
References: <20261117092024.12163-1-hsyysy@163.com>
 <20261117094551.13555-1-hsyysy@163.com>
Subject: Re: [PATCH v2] arm64: dts: allwinner: rg35xx: keep RTL8821CS
 powered during suspend
Message-Id: <179666594992.1978496.10029909559444598355.b4-ty@kernel.org>
Date: Tue, 08 Dec 2026 01:52:29 +0800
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 17:45:51 +0800, Yang Siyuan wrote:
> The RTL8821CS SDIO WiFi on the RG35XX Plus/SP is soldered and powered by
> CLDO4.  rtw88's SDIO suspend callback asks the MMC host to keep power
> during system suspend:
> 
>     rtw88_8821cs mmc1:0001:1: Failed to host PM flag MMC_PM_KEEP_POWER
> 
> sdio_set_host_pm_flags() only accepts MMC_PM_KEEP_POWER when the host's
> pm_caps contains it, and mmc_of_parse() sets that flag from the
> "keep-power-in-suspend" DT property.  Without it, the first s2idle
> suspend aborts with -EINVAL before the system can enter suspend.
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/1] arm64: dts: allwinner: rg35xx: keep RTL8821CS powered during suspend
      https://git.kernel.org/sunxi/linux/c/2a36207d0e7b

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


