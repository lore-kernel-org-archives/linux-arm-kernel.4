Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA787606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W2EI9zne;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpDbRcsx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YHJ8PL9+P1ILRodecdFhRRkDkAlxrlSBc8QrtaiDZFE=; b=W2EI9znecI7brL
	C2SurE9KWliDeob/zR6kJWa0b3no05asVh4dR48gxaOyTQ4dntadbakJAgfiMvfPI/0dPs2Ur8o9A
	FcXPpBu/3Nco5HndYlTQsaRbIhJ36sboATd5oGS3HpNTzwuaJKRptEd7XtyHGXzoqlaqHKQ0PqLGy
	zjaozcU/c+OXeokWLE5eatBAReFf50lxjdmjylVxyO8GHOkJupsHgsAM1GW0QjkK6egI70sFJ1F1a
	cBHGp3Ze8sFVO3arO/dGHb8zknidTi4aIx+VJe+iGWYnEDe9saQHoPsPTkqb4YlFxq+0esIzTCP+U
	7fK6Z/Lw4nC2LMCqf12A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTCD-00000004o3J-0B4H;
	Mon, 07 Dec 2026 07:31:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTCB-00000004o3A-24C6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:31:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 42098413EF;
	Mon,  7 Dec 2026 07:31:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B2CE1F00936;
	Mon,  7 Dec 2026 07:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628695;
	bh=YHJ8PL9+P1ILRodecdFhRRkDkAlxrlSBc8QrtaiDZFE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mpDbRcsxs8xQReBLjJizjCxQo34GF7gYEnVgEApEwSyNj9SaYHAyvQ2q4w5mmmu7L
	 46994HiGFlqbO6M09a4jhLX/pnHxlLj98rB4aYc6hxyDj5ZaDTz3sslRN8fpic5T9C
	 7mI0cLWKE3GHEJ/ky3NdzB1wGH7EUdsVIPL3peBRmRA1We3xCBZf3Xz5TUE5NvdJU6
	 jgEW5vaLBEvkWorabdKYIbaPn1VUzPs0rI4tyWnx3V6uNmfVLHY+iF820Phh1HFDLA
	 2rJKpvXhexqfCuehyBh0xl70spoFqUlniwkw6BL3GeLnRyQ/7rB6TWM+2gVnAznMdi
	 Oh295crJuCt6Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204005905.29740-10-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-10-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:31:31 +0100
Message-Id: <179662869160.586375.1656668015380410424.b4-reply@b4>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-04 08:59 +0800, Harry Bit wrote:
> Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
> Device Tree binding and Device Tree sources.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  MAINTAINERS | 8 ++++++++
>  1 file changed, 8 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

