Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1629606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 13:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=evFombwl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTInU1X6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vZjbnMaTn8xzKfkNcvw0EdjygVuFtli/bL0NR5wVY2c=; b=evFombwlUcRRan
	KHU+CsAuky8YvTgMdaLC6iphKL9t8O3MZDNzcAo1363HhYA3eKj9nPq5eAgUn1OCK8lz7tup4ipY/
	pJTrBsz/m/iMWSigTsXXvLsdifciWB2a339MCiJ0XJH5FzkLA2J0JK3n1iJ2Rn44/1faN5ninpHyi
	b4EVR1Psz9T6tTLNlYslyuDRasUdqFBqv5LU84M6gyMSePhdPHOpVhgd/YT8KuEZlnWSnU4i2lNbv
	fEPSYvs/ZxsWyQsrXQ4GdpwsKXbOuDcmp38yuxLnIyHOgi1+p2eVGtHX5wTgBXVJtnlLSCdaSCLWh
	dWq+hKK9toXmxCUIh4kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ76n-0000000EnBW-2NIg;
	Thu, 03 Dec 2026 13:44:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ76m-0000000EnAo-2D7R
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 13:44:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF15361276;
	Thu,  3 Dec 2026 13:44:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2641F00896;
	Thu,  3 Dec 2026 13:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305463;
	bh=vZjbnMaTn8xzKfkNcvw0EdjygVuFtli/bL0NR5wVY2c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TTInU1X6p6k3itykBGtg1t1Kki5nCzZqwWJC/DKeSD9LgH/IGteAk5ncvtQkGsvgx
	 6TO9YmQpC/W52tNxsCaialf4F1kC+Q/Q2y8qBeIH6zex4Cw6tXJP7hinAEPwSMuoxY
	 9K77Avfjo/RWO6V8qhSPBEgu4fmMYB5dsvWR0R2zXKpoIkzErcxqEz4XLC/q31S/pj
	 JrYvORIjqG0xVSyKLzy9a63U0caDZWPjdmYF6/3uxmC7YZCSLj0BIiVcEo1ohVyOt2
	 Orqwyra3NffglqjYOvWdQ1R/20+IzjJbK1AgSwlHR5CuKOWAv5APNARJ+DsTeDlTMw
	 psIGL8za7VplA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/3] dt-bindings: arm: cpus: add Phytium FTC310 and
 FTC664
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202083046.13304-3-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
 <20261202083046.13304-3-idleassetsd@gmail.com>
Date: Thu, 03 Dec 2026 14:44:18 +0100
Message-Id: <179630545883.127483.8772627317509751098.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 16:30 +0800, Harry Bit wrote:
> Document the CPU and PMU compatible strings for Phytium FTC310 and
> FTC664 ARMv8 cores integrated in PE220x SoCs.
> 
> Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
>  Documentation/devicetree/bindings/arm/pmu.yaml  | 2 ++
>  2 files changed, 4 insertions(+)
> 

Where is the rest of new SoC? Soc and board bindings, ARCH, maintainers
entry and so on. Please follow standard process of upstreaming new SoC
(see maintainer SoC profile).

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

