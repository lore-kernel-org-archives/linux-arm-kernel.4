Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA22C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 10:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pLgLQTCB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+eS/LFD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=73k39MBz5GdI2fpFdMXwEzWeUo8Dzr0pBSwQQ7hSHag=; b=pLgLQTCBV6zu4E
	Gz7Zdk+XTNh9cUrgY61MMghMwIClMbZtubJGT7s37tmvsw7O4whDYX/g3DxcULj0gzho0V/xwxFsd
	P9sJz5IwawA5npT2mqAfZjM5j1V/O4DRWQO9aDqPf2mww6snmyPhjBXq0MXa101Ql9synvbenCcXp
	DSWs+dpQjWm0+GJsMEPHPpN2viv9rvQB22G5UgKCqN86iwYzYB0sxM4d/aousYH4oY9/KtyinbNNG
	HdaNWLB3lxnr/xOLXz7VY1twMmyc7hJX4pm49aNOCcrct9VeryBwCs0w74Kz+vAPjYsbrLAysL0dP
	W6iGL+FA+X4b2iz4+ybw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4AR-0000000EBPu-0qZ1;
	Thu, 03 Dec 2026 10:35:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4AQ-0000000EBPi-0TUS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 10:35:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0125D40E84;
	Thu,  3 Dec 2026 10:35:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26D0D1F000C1;
	Thu,  3 Dec 2026 10:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294155;
	bh=73k39MBz5GdI2fpFdMXwEzWeUo8Dzr0pBSwQQ7hSHag=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=K+eS/LFDRNuKNqPhp4pX7EsED34gOlQtXTxbPVUrs2ECf4flY841LAc0GoEm529zG
	 XdyiL6DJohfoGsHZq8z+lgjRgTG7mQ28YWvSklLFfkra9/AjXXYTSkuXEqSUKaazQc
	 lJMsFMzbMUea0BIqjbqLW9FNCkARO4hvpVQbNTNjzfPhzkGOM/JQjjMJab+BYKerTz
	 De+z7SP5ZJ8d+j8Qq4JBl4x74VDCLv5NP6o9huiCZe0/kmAGaoIHAhcp1kzBJl+OOe
	 ugiw7XTjEYp1ouRJSVpRgimV1Z7w9OjTTxTauSCf22BoNf8Qrt7MSFDmCOfEkzW2k0
	 raCS5PV/PvtVg==
From: Chen-Yu Tsai <wens@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Ivan Pfarher <ipfarher@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261203-orangepi-zero-plus2-fixes-v2-0-286df6b782f4@gmail.com>
References: <20261203-orangepi-zero-plus2-fixes-v2-0-286df6b782f4@gmail.com>
Subject: Re: [PATCH v2 0/4] ARM: dts: allwinner: orangepi-zero-plus2: Fix
 Bluetooth and USB gadget
Message-Id: <179629415391.248055.3801816760177446069.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 18:35:53 +0800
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

On Thu, 03 Dec 2026 10:04:14 +0100, Ivan Pfarher wrote:
> On the Orange Pi Zero Plus2, neither the Bluetooth part of the AP6212
> module nor the micro USB port in peripheral mode work with the current
> device trees. The board exists with an H3 and with an H5; it is the same
> board, only the SoC differs. The H5 fixes from v1 have been applied
> (bfa27cff7430, 4fb04f870eb6 in sunxi/dt-for-7.5). This series does the
> same for the H3 version, moves the common parts to a shared dtsi and
> then adds Bluetooth there:
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/4] ARM: dts: allwinner: orangepi-zero-plus2: Add LPO clock for AP6212
      https://git.kernel.org/sunxi/linux/c/2fcc8d41d283
[2/4] ARM: dts: allwinner: orangepi-zero-plus2: Fix USB peripheral mode
      https://git.kernel.org/sunxi/linux/c/3150e2466136
[3/4] ARM: dts: allwinner: orangepi-zero-plus2: Share common board parts
      https://git.kernel.org/sunxi/linux/c/51234c979d75
[4/4] ARM: dts: allwinner: orangepi-zero-plus2: Add AP6212 Bluetooth
      https://git.kernel.org/sunxi/linux/c/c5a0d9156d5d

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


