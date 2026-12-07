Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB58606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sv0treL6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyzBDw0H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X5uQQPLUeZK89Chf/wWDGMWQZaLI2KhGZpQHLxCeXg0=; b=sv0treL6W0vsXN
	bE7K4TjtK5k/uFDgXRkJskD1ylhnmmaaH4DwFpRNFu0MOKVlAS3odqqwBMdWHZcmQwd/6XZ2XDy1K
	8LGqXfRPh/PGML1il6gAJPfnjDFlaPIsMhdjh1hYA0aTJXc96CY5CPilyT6WbpLiLtzu43QLKyzsT
	T0hxP1YPmMj33F1zAhaBRagh6m53W7ME2HT0/QQh6r7c0/AajijsvegRn/JddKZVHCw37Ov9uucy+
	lUj24T/51/JJKNpOiejgeCjlLgUHxeS1jCLxHtOnFd/PAfEBy7D435EB9F0NOqaxK2LLyHjmoOIaN
	uckt8VACrGOUr30wBobA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTC0-00000004nyh-3jPO;
	Mon, 07 Dec 2026 07:31:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTBz-00000004nyH-3zmS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:31:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 57DAA6144B;
	Mon,  7 Dec 2026 07:31:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3DC1F00A12;
	Mon,  7 Dec 2026 07:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628683;
	bh=X5uQQPLUeZK89Chf/wWDGMWQZaLI2KhGZpQHLxCeXg0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OyzBDw0HwiT+jURQ7I5AV726HiZPehY8k8tL564QijrZY4igF/A9KhtJY5//poRQU
	 xCTb/8baZ+g/1oetzCkQXIuF7lyLV5tkra8O8ZFe3EQP6wNRThDySvvCDHTRC9FSmh
	 fbCG75OPZlZsHZZ6YLTbwDgbg2j10HmAzdSKWm9ZwmOZMCPKv7EjpJ7LCRLdhKfe0w
	 GqtSqD33+rku1P8PbheLqNTm/3AUQYBUcOCVcq+t2YmR+qoJQ8+VitUb8ROuWTZPrX
	 imD7ms+1EOwDcuHEWvA2qPDkypJpH+xOffFwijZnWUMzuVcM331GPc78O9xJh7gCmJ
	 RO2pIr4ykLSrg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 8/9] arm64: defconfig: enable ARCH_PHYTIUM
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
In-Reply-To: <20261204005905.29740-9-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-9-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:31:19 +0100
Message-Id: <179662867949.586375.16910791634332455491.b4-reply@b4>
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
> Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
> Trees are built by default.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  arch/arm64/configs/defconfig | 1 +
>  1 file changed, 1 insertion(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

