Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C6E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0d4uw/ib;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cENLsWRR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w/70lQ8cfa6y3jaGiQyb4tdOx1ewER4pNNhJWgplRII=; b=0d4uw/ibouRUIc
	x6uNLd/gec9ZodT4kWiJHK2jVDUKSMgcR5Sfr2cATt9kSHW3aWy4WA0IZcvRR7cSfkNfZfKDMUkHX
	oDYIJT78iV+3QG2MooN1NFMyXYq6w32dL+4kLedmA7qkZUILvNxb+8X+VcwYH5npunyoTBdOsUZQt
	Jz6PuwOu4UxwmfP8XMerlCkKL4Z2kzrHqgozzPkY119gjkC8WhBm5ER0Fj9F855PM7oNKVbOmFz8V
	YSaBrXVRoAVbV5l/c/kBDiKn3ag2jZO1C4mKBdw2ylxLdOim5k0m/o4joj/0g0eRYv+YBnjE3kQ9t
	ZvpO5GTEFpMADhoHcbcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT88-00000004mFy-0dRP;
	Mon, 07 Dec 2026 07:27:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT86-00000004mFU-2CqY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:27:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C9AC4418B9;
	Mon,  7 Dec 2026 07:27:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A4A1F0093B;
	Mon,  7 Dec 2026 07:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628441;
	bh=w/70lQ8cfa6y3jaGiQyb4tdOx1ewER4pNNhJWgplRII=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cENLsWRR9GeLBLUQvY7SxCVWaTSk3FqcpCxcl79CLebfwfG+AB3G0EUmcrCf1WuDy
	 BHD3YrBD/vbZaT1I0Sco0wCNwLm0ACWiD/873YLqMUkk7VLOKDyIB56hABTeELh2GW
	 54IhQuN59gaXX7E+1GM6MX0mGn9DsInTwjyuqSGlsomOidvspMFu7u84xI48PdrVhK
	 RyQiXn5yYcdonmOmVqv+Zib0Yle3udgYcJzXVtC559viFH6lLpFLtX7pUcnlZsALZP
	 thlrSlbf288b8opmNaZ32D8E4lgB9+vn/S05+uFxKoF0mDvmorHsqi6/3GWzTHSkpa
	 izjSRXsPpAk4w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and
 FTC664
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
In-Reply-To: <20261204005905.29740-3-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-3-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:27:18 +0100
Message-Id: <179662843832.586375.16307107719286957378.b4-reply@b4>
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

On 2026-12-04 08:58 +0800, Harry Bit wrote:
> Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
> cores integrated in PE220x SoCs.
> 
> Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

