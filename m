Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE165606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0x5nbJ7J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDyRvXh/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wp437q6sFCe5KAcjsmRw/PkbfX6qArGBh/hFPTjXd2c=; b=0x5nbJ7JqVIk2j
	JjH2WVRQkXxkzqWOdTpp5r2CiHoZyuOieLa5C8Cd0QGRT2D0lnLBsK27rXxNMlmtyB9JklCJsRqwR
	WxUviKrZiZ91oDWQxZkH3sx2eNBduJ91hpITloJVJ/DuPYjFNfyGSWpypI0sVx8PaoWRQjvv0j/1b
	UBnro7HFVYbNCAZa7HY+98BV+cgZI+IO6aDlEMegWx8AlN9m9uZH5cztwysRp2bCtt6GfbQJttJjp
	005+iDlvpXvyctNgKONXJ0b1vNzhVopEUyWQWoaUfXi92v7PiAvQalzLPn2nw5hb85ArB+9/biKfh
	IB6lfkUf7G1qJQJS62yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTAZ-00000004nbA-2VrC;
	Mon, 07 Dec 2026 07:29:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTAY-00000004naM-2boX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:29:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 38C8F4227B;
	Mon,  7 Dec 2026 07:29:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384531F00A07;
	Mon,  7 Dec 2026 07:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628594;
	bh=wp437q6sFCe5KAcjsmRw/PkbfX6qArGBh/hFPTjXd2c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VDyRvXh/liKaWTwIRuL7suF7Vh55DfOWP6HNcR8EXyAHt9mYPCaFQgE6+Acc0Emwp
	 it9K5TkizBmMQJFisQjOgwn/DvxBEfUPWrhCnix/ZzrblZ68XfeLt1LR3REO5e+zpF
	 aqyibxGPl3A+kZLyYvDRRddmEB8/tKMrqzS9rWtKeu///cAztUsWXFgNnB8X3Dzn8T
	 j2Qq73lna3IM/VGldgE8KNPGrLdwYRwwadf3nAKk1DRqSQ13ZrHGLlu0d9FuqUCKDu
	 Pbh60Yth18doXzccgOphlNDCyjz3LoUokFYnrRznnSJc5W4P2Aj/B5mT9vGeuI9H4n
	 PDL8a7Kg+CYpg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM
 platform option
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
In-Reply-To: <20261204005905.29740-6-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-6-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:29:50 +0100
Message-Id: <179662859037.586375.3418248842983907128.b4-reply@b4>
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
> Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
> ARMv8.0 SoCs.
> 
> Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
> Chen Baozi <chenbaozi@phytium.com.cn>.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  arch/arm64/Kconfig.platforms | 8 ++++++++
>  1 file changed, 8 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

