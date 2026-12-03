Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29ED606A6A2
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZGN5GazA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeFd+/Tn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9jpXXeUZk+TrU765zpd+SVRFM93Tox7Gcb0rOw/T3vU=; b=ZGN5GazA5hcC3D
	RAHy81UcI0s0SIFvsLidVsj9ldUYYejpEkV+sK/RORHqNovn0oYdjMqCs+gc4QJ7Wvn7xkHyP3143
	sBdfK2lu9+ZpxfB60QvkGkn7sfa5j7OybEFyMVJ3SW8mcvaXiIgkmBXE5VOKH/JlywPmaQ7qdd6Uf
	IBMO0Z2X2Lhi6Dj6i1vV1hSwyP5IOPY9Rl1AStItQb19UbGginL/K3uy/hJlbCKtLspm0qQqsVgDq
	6MxxOt8GKUOONOctrTWm9/5CPKrtDVtUs5c5QrOtr6m3onTrSQEF2ByLoWgj26+DM4YbljtnxQza+
	xX9TaYJMiYETqkS5bR4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZE4w-0000000FzF7-0Ikx;
	Thu, 03 Dec 2026 21:10:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZE4u-0000000FzEj-3HcH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 21:10:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3540F416D4;
	Thu,  3 Dec 2026 21:10:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFD961F000CE;
	Thu,  3 Dec 2026 21:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332256;
	bh=9jpXXeUZk+TrU765zpd+SVRFM93Tox7Gcb0rOw/T3vU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FeFd+/Tnnwkh5lkRvfF3NGSNQAZn8LM+euqfOlK2BcSzUbrGRqVpGw0TOgcUS8NCT
	 iOo0DsSp0LVVh6TlBCBvJldSPH9sQ7mp5hsN4jpUI7QvHt0yicz9s+lsCMMOF9jWKe
	 kR7oNEMqEepAqB5jPS4kE+Ko6+1A9pvrV4Z8U/NNMIm+E+brs4KEKgthHvAhYlTzNQ
	 79v1zIsn4H51PJGfuQRoF+vw/sCb7ON4dLCHLWTO1NjJdpM8vkwm2xcnksE0qILNTu
	 KwTcCBylMiSlvRYNttlvcL0++eGSfvQvp0IF8G8wjGogGotF3LOi0E0xc8B3OAOPLG
	 vMX2IKGH97ytg==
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
Subject: Re: [PATCH] arm64: dts: apple: Fix property-order dt-check-style warnings for PMGR
Date: Thu,  3 Dec 2026 22:11:02 +0100
Message-ID: <179633215470.35928.828719386605329883.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261114-pmgr-dt-fixes-v1-1-97043a460e59@kernel.org>
References: <20261114-pmgr-dt-fixes-v1-1-97043a460e59@kernel.org>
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

On Sat, 14 Nov 2026 16:26:29 +0100, Sven Peter wrote:
> Fix the following dt-check-style warnings by moving apple,always-on
> to the end:
> 
>   arch/arm64/boot/dts/apple/t600x-pmgr.dtsi:238: [property-order] property 'power-domains' out of canonical order (should sort before 'apple,always-on')

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/1] arm64: dts: apple: Fix property-order dt-check-style warnings for PMGR
      https://github.com/AsahiLinux/linux/commit/5893d67e7bbe

Best regards,
-- 
Sven Peter <sven@kernel.org>


