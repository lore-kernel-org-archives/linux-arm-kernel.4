Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4B3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 04:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cFWNWWfv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/qfya4e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TwImBMte2AwEnhcj7cpIIVap60/5f/golgKGIquFtlg=; b=cFWNWWfvdJRZ7X
	9cQ4OJmJ7bg15TpL0rDp9quvsFsMp/+dZJEHKuUnYG8TYjMTAIVpNg3Usb65pAw3m7HtbET5yxt0p
	WJn9EEKgOx+p4GKnJN/CUnTv9BL0nmTR14lxT8WcUmBxPn9Ha25aRrwzr/Xnx7FSvAaCRH/lhb7r4
	V4msuLVBh5TjSdYsnEy1JvM4m0fhw0GswWdYHBUGTPdYDnIEwW1N0Z2dngmzXZdWQJYth8aXYsG9r
	uo/aVH0W7HrvtfR4tfkfcRCY9+zHH6IpApmVhbu3U1E+ZMthq9v5dh80cH/pFrjcw5NJPPDmINUs2
	amtBCDEBmpY30nWdyhgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQDF-00000004a0C-0Ey4;
	Mon, 07 Dec 2026 04:20:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQDC-00000004a01-3QF0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 04:20:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 17900419F0;
	Mon,  7 Dec 2026 04:20:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2492C1F00A07;
	Mon,  7 Dec 2026 04:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617226;
	bh=TwImBMte2AwEnhcj7cpIIVap60/5f/golgKGIquFtlg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=D/qfya4e2UhyumlTnJi/VeCx44L8jQ8KHFFSpYixdyBAVORJWDv0dCSWe1DU1OyaM
	 YuQ6KEZdC4w2LwcVCtUAD+UoASOqccc2SosUxA6G7LRATNwH/9pcJZO5NPmbm2pUoc
	 VOjoHWTWICmYhV53HNVtD1tKEQdavzjRMUOfJ/pJ1IqG/Lm85MpvXOzYLT1n96Wm04
	 DUj1JjGI8YRIEeciJZkGEyi88Eg9w36EWEtl438hZSgUXljNFMpEeejQ5b+CMGeAVd
	 BGkF72AgMmFWbwM/PFAmj49okprVM5DJwrDG9AHrITn137msbL9CJmHKS1wGEJst0V
	 HCxJB3VNFfb7A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] dt-bindings: watchdog: samsung-wdt: Add Exynos7885
 compatible
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 David Virag <virag.david003@gmail.com>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
In-Reply-To: <20261204174814.453359-2-pmenzel@molgen.mpg.de>
References: <20261204174814.453359-1-pmenzel@molgen.mpg.de>
 <20261204174814.453359-2-pmenzel@molgen.mpg.de>
Date: Mon, 07 Dec 2026 05:20:22 +0100
Message-Id: <179661722233.531324.3663015382574465610.b4-reply@b4>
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

On 2026-12-04 18:48 +0100, Paul Menzel wrote:
> Document the watchdog of the Exynos7885 SoC. It has a bus clock and a
> separate source clock (OSCCLK) for the counter, and there is a single
> instance, whose reset is masked through the PMU. So, like the
> Exynos5515, it needs samsung,syscon-phandle but no samsung,cluster-index.
> 
> It is not compatible with samsung,exynos7-wdt: the PMU bits differ (24
> instead of 23), and it has the second clock.
> 
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
> 
> Notes:
>     Prepared with Claude Code (claude-opus-5-5): vendor source lookup, the change, the commit message, the schema checks and the test runs on the SM-T510.
> 
>  Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>

Comments from Sashiko.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

