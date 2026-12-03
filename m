Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61390606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0GF14K4E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiEz1ugl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PvF/cr513seIF2U9Wmh5Bq6sRwgK7bOxZ0hQyG/VT6M=; b=0GF14K4E5gNQN3
	P2QytppHfeDAItzvM1VI9fSCHFt4dPtv+wjUx+apUC0b1cRMGEUN7V6bbi0AO3luzgKVzwLJ+MsIK
	cfWnHMYoIzafmdbhUFx3FWvSFHZO1hIiZu6OZspMiFrTLHzmwUv11fEkoZcX5P8sAjkjv0gf3AHn7
	T+INgA1eNQz76uBv5mcVxdH6U5pWdIhGeJovSW7sj4mt6ZJB8mM8UibeCK09zUW9FKxLST88ufv9c
	ffPro324GTHiHKDpWO40aEOQvk1gpR3W4EIOulk6xpAWOayIQHvXNGNUuidPuvRL7WneO5bc+qNpn
	L5a5Rj8iL1RJuOtpdiUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZE4Q-0000000FzCH-4342;
	Thu, 03 Dec 2026 21:10:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZE4P-0000000FzCB-1DTe
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 21:10:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 69056618A7;
	Thu,  3 Dec 2026 21:10:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2EE51F0092B;
	Thu,  3 Dec 2026 21:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332224;
	bh=PvF/cr513seIF2U9Wmh5Bq6sRwgK7bOxZ0hQyG/VT6M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WiEz1uglEdlAU0I90ttp+rU2h6mauGbWX/m9XIxNg6xuX1P9QOnU0Q1oPVHxi+6Mo
	 Yj74sMI1FBhHQHVmPTaVtuBPgRf2fHtbEKvm0OA6raUvrQ1Pl72aSIeXpBLW+8IZFI
	 jBibNJ7B5bS1ql6Oib0o1F88v7GnNqIPHOOOXFC+7xcBLOGr+RDnamaD8OS1Me9VSZ
	 jaBf9wp4mgDlV5sc4Wx88fLi2zGq02CxS/CkqFT9TpowFII8UKEAFHO2MG4LTZxSyA
	 oaXiOE4D76KJByEB1yXAaDAxMYzCB7xN199BUX3DPvLrrh79NfBKO+cbU2IU8r6GFA
	 /qCnHvwUy7KVg==
From: Sven Peter <sven@kernel.org>
To: Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sasha Finkelstein <k@chaosmail.tech>,
	Lee Jones <lee@kernel.org>,
	Michael Reeves <michael.reeves077@gmail.com>
Cc: Sven Peter <sven@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: (subset) [PATCH 0/4] arm64: dts: apple: t8122: Add SMC and NUB SPMI device tree nodes
Date: Thu,  3 Dec 2026 22:10:31 +0100
Message-ID: <179633215469.35928.14067100508861678749.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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

On Sat, 21 Nov 2026 08:34:14 +0000, Michael Reeves wrote:
> This series adds the System Management Controller and its NUB SPMI
> bindings and device tree nodes for the Apple M3 (T8122) SoC.
> 
> The SMC node includes its ASC mailbox, GPIO, hwmon, reboot, and RTC
> child nodes.
> 
> It is based off apple-soc/dt-7.5.
> 
> [...]

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[3/4] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
      https://github.com/AsahiLinux/linux/commit/ab8224429ddd
[4/4] arm64: dts: apple: t8122: Add SMC and its mailbox
      https://github.com/AsahiLinux/linux/commit/ffbcfb46cc0e

Best regards,
-- 
Sven Peter <sven@kernel.org>


