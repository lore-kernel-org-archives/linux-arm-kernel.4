Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F850606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=shHP51hM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Et7ZKqYt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9XPBRembQsJJSAOPeFsKoq57wGrafKDWwrIEOWGc3jQ=; b=shHP51hMY7qme3
	8DaCDnmLyU8Z9LITN1uNcK86U5edQeptTii7qLOfvvHWBSHWcHFIfH2XXE3ii4Gda8cWF2T1KkrCM
	VJpr+YpqlvLw1x89mHA4nvzRWDPA/dE+ASYKL/TZPgiIycSZfuhCHZWOmS7jsvYwdq8CVyVtkknvG
	SwWcYlxd+/AfzYyNk/VKeSKyZaKdGooqB3DjkY4dJYo+Zpegpx/Ekd6IKPY2gb98qCFDiDOR5E4at
	WkBVmMEPB5LobJNbLL4h4GnQG5GaX26ArEYHSAKw94ui105YvI+j2O4oiNZpq5xLkz6KDZSwJXIsH
	EtVPqNqCH8VTNjyN5fQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZE5X-0000000FzMG-1AvH;
	Thu, 03 Dec 2026 21:11:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZE5N-0000000FzLZ-1BuK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 21:11:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A59BC443CA;
	Thu,  3 Dec 2026 21:11:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3391F000C2;
	Thu,  3 Dec 2026 21:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332284;
	bh=9XPBRembQsJJSAOPeFsKoq57wGrafKDWwrIEOWGc3jQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Et7ZKqYt1jLJjMV09ip86pqW9iCT791w04n9bctPF+Lox7zyI2JCMwu0UO0U17xW8
	 HS/dvybfNfg+tet7Ttnk164OsA65HszMgyI1hNMN2AOKBmKIL7PfaGYJdakArNWn0z
	 wNprFzN0NCBr9hgzyLIMSYb72fTyudFEvdbG+/LuYNFDAw0mb7bR2s6bcJoqgzp3f2
	 pj9Na7DQ7ieNuUSQ0G7PzpoOJD3O9N8yisf0QR5UVsCVEGj3/6J/Dp2Vaa1qZhkISi
	 /M/Gq0aeH0t57nzUUs7BDOEjCBnYX0ooNUSER0ylZa/Ep7Tank+9XEz45jhCs3b5vZ
	 ZoG10aeFuDvGA==
From: Sven Peter <sven@kernel.org>
To: Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sven Peter <sven@kernel.org>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: apple: Lowercase hwmon node names
Date: Thu,  3 Dec 2026 22:11:27 +0100
Message-ID: <179633215471.35928.11169345970156527507.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261114-b4-hwmon-nodes-v1-1-7d0a9674e3ae@kernel.org>
References: <20261114-b4-hwmon-nodes-v1-1-7d0a9674e3ae@kernel.org>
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

On Sat, 14 Nov 2026 14:03:35 +0100, Sven Peter wrote:
> Fix the following dt-check-style strict warnings by using lower-case for
> hwmon node names:
> 
>   arch/arm64/boot/dts/apple/hwmon-common.dtsi:9: [node-name] node name "power-PSTR" is using discouraged style

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/1] arm64: dts: apple: Lowercase hwmon node names
      https://github.com/AsahiLinux/linux/commit/0d7d86bc125a

Best regards,
-- 
Sven Peter <sven@kernel.org>


