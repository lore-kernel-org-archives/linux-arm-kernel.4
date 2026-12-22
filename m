Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8F6606A683
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VS/VPJc0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAJifrF9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7FpEZEhKygWc+ivpFNQ0M6CxchLRVKfuZE2l0+RjZuw=; b=VS/VPJc0maXsqV7JLyH81fmMUZ
	QD027PCudOIab919dnJnCDCkMz9L6WVU3NbgIqzUFQd1L5Re0jdn0M8KtlkTZtT+ZNH4XCh8C8ngl
	7vzXlQPhMtIofo/rQc6ZSXgcahxVugc3gtUT7TnfHNqjlkXSIKHeDOm+u+Ix+ccuUrP4uFxrQMCSa
	XoC/Q0vh/WuMsVqBVI+tbsZ7GWz2S2/qQHvuKzg36ZV21LOKaz+rK7570PCobtJ6iBKu39tLdHjvv
	DCY2/eXWxuXFYfHZhDujOCLQejfLiGGAURdBjtxLBv8N4xKmO7xq8vG29p3IzgUnem28m5Mt6nSRS
	xCjm7b8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvEZ-0000000A4kK-3Smh;
	Tue, 22 Dec 2026 08:28:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvEZ-0000000A4kE-1Qa0
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:28:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3F6B60A01;
	Tue, 22 Dec 2026 08:28:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D421F000D9;
	Tue, 22 Dec 2026 08:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928114;
	bh=7FpEZEhKygWc+ivpFNQ0M6CxchLRVKfuZE2l0+RjZuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IAJifrF9Hu4+bH7HX6lG046YWaIGOu1faAewaFSckQYIwoQNlGM/HOGJDzlvs6Vs/
	 W7QZ1AVN4QDhk9oix3o4Xqmg67Vzssm/2aepXN0BJtBdC0Nqo4La0OaSG+d7LFjjIQ
	 TfBVcUibnzXkQ6FYZyM3i1ViAbAxN1FzQlK9/RjmKsQO76SP2W3VslwKrwBVBX+E1Z
	 58SKVn5AaSaEiC/NRPl/YJzfuL/hAafUbSMhv7zhIAD6/7W9YtWh8mZo453DI472zq
	 6vu21Wf2+hSeX9KpPPXVwWhRQVBYRjlqWVdi/xTOU5Afu4Yt8NoAV6+OnCTHrRPZEn
	 1hkHLl3GIzYOg==
Date: Tue, 22 Dec 2026 09:28:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aiden Isik <aidenisik@member.fsf.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/5] dt-bindings: soc: samsung: exynos-sysreg: Add
 compatibles for Exynos5515
Message-ID: <20261222-weightless-vague-robin-d2ec7a@quoll>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
 <20261221-for-next-lucky7-v4-1-53db140646c2@member.fsf.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-for-next-lucky7-v4-1-53db140646c2@member.fsf.org>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 08:08:55PM +0000, Aiden Isik wrote:
> Add Exynos5515 compatibles for the following sysreg controllers:
> - top
> - peri
> - fsys
> 
> Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>

I won't take these until merge window finishes, so to clear DT patchwork
backlog:

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


