Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE47606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mNXpfv8O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrNzLYLE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CUcHeXv0JhN2XtqlDT4Fj7/Wuo3vXwBj3yS6hLastTw=; b=mNXpfv8OTplupb
	74bWm4bW5x5D7CajUoHBMyoATd3WhSdKDGNwD2FbbzSZ44MZfjImEGCdoxsIplNP+3t2HctCihoHd
	cxq3N2lLx+dHIYk/cnpHKgoazl+rQ+adlvBqlK9qc4lxA0RGrxm7w5o+xaUnZG5MRIIujf1liRpyX
	gD1d7dCYkf6XFd4eEbCR7rViEIO0SNwzJBbycKfsaWGy3mEZuImk61uWnp+95zB0U57z8lCERu/Bz
	3B9hCuTZEW/U6tHYdDiIR172zzX35jnL0SMd+vYt8Qb/yK3eK4Y9kEMyVL7pWhpd0gEf1GUB/2zA0
	dPhT9OCoIMC3L0W/HxIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZE8m-0000000FzZQ-3EmA;
	Thu, 03 Dec 2026 21:14:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZE8k-0000000FzZG-4BCN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 21:14:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6993D41972;
	Thu,  3 Dec 2026 21:14:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA9A41F000CE;
	Thu,  3 Dec 2026 21:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332494;
	bh=CUcHeXv0JhN2XtqlDT4Fj7/Wuo3vXwBj3yS6hLastTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DrNzLYLEzOavfFLpi6gKg0UQFlarUMsAoyaJxBGv5KUnQV1w/iX7K15NneZNk1ZN/
	 /2ZARMvcPru9h/tUK+cUyDxa19FE0mEp9rzDKuTKpiWTImMjoNES1KBggKxm5H5KJ7
	 7MJuwvsLJ4AmuWIFC4yNfDhsgD5yMGwk8omLOUI+KEXp5/DaOi2nvfyNSAdzwVaHyf
	 QOVrP7nV0AnbtqE6pUiPpOdNLFMXFN2IAxuunX6yWWmSdR2WaJ3Aw1hRxrTPxd1HQv
	 XwT8byLNYNq99FNsDaFDl8TwLaUSrVrjX35x+Na1EufmrhY2autM/HulqxEdf8YubJ
	 UWjdod1FHGpmg==
From: Sven Peter <sven@kernel.org>
To: Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hector Martin <marcan@marcan.st>,
	Michael Reeves <michael.reeves077@gmail.com>
Cc: Sven Peter <sven@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yureka Lilian <yureka@cyberchaos.dev>
Subject: Re: [PATCH v2 0/5] arm64: dts: apple: Add CPU frequency scaling and OPPs for M3 family
Date: Thu,  3 Dec 2026 22:14:39 +0100
Message-ID: <179633245355.36817.7733574664578974230.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261122-m3-cpufreq-opp-v2-0-3c19963f55ee@gmail.com>
References: <20261122-m3-cpufreq-opp-v2-0-3c19963f55ee@gmail.com>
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

On Sun, 22 Nov 2026 00:18:21 +0000, Michael Reeves wrote:
> This series adds CPU frequency scaling support, operating performance
> point tables, and asymmetric CPU capacity values for the following
> Apple M3 family SoCs:
> 
> - T8122 (M3)
> - T6030 (M3 Pro)
> - T6031 / T6034 (M3 Max)
> - T6032 (M3 Ultra)
> 
> [...]

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/5] dt-bindings: cpufreq: apple,cluster-cpufreq: Add M3 family compatibles
      https://github.com/AsahiLinux/linux/commit/41d8d6d44e03
[2/5] arm64: dts: apple: t8122: Add CPU frequency scaling and OPPs
      https://github.com/AsahiLinux/linux/commit/4e5d3e87f80c
[3/5] arm64: dts: apple: t6030: Add CPU frequency scaling and OPPs
      https://github.com/AsahiLinux/linux/commit/7c35a831d9c9
[4/5] arm64: dts: apple: t6031: Add CPU frequency scaling and OPPs
      https://github.com/AsahiLinux/linux/commit/b31e0c0c05e4
[5/5] arm64: dts: apple: t6032: Add CPU frequency scaling and OPPs
      https://github.com/AsahiLinux/linux/commit/62eaceef3d1c

Best regards,
-- 
Sven Peter <sven@kernel.org>


