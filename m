Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380C9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 08:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d11UwYMH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObpoEyvy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GR2XLc9/hoTw0u1e4hIEMI5641D6RaaFfe0FPoHqzkY=; b=d11UwYMH3jg+Ai
	GlO2dFC7sZSHFZAmb4B+oWArIJI0/xIhdN3sAEEY7HVyHo7Btjm9tNnFQjlVwPwj3kkqEUQYoJyYy
	zBZ+3fHpWpGsWrbc3VINh6GcyWlT5tvFZKPnNNGwUphfj0YhDMB+wsgm56Z81wUHpRxSLwP1VhzNC
	UiytQ0pLrqZsECfLVLTVPpOAuGfbG9LS1qY65C1TrSlvIzeVKW1s/iNSMo10hbl/AuacvmUE+K5jd
	4InoZLmOURZHCEU0DQqG+AezmpBITRPDHPWN2i2f1P0KhbKGe8GHGmu8mWiatoH4lU6TUoowjFmEs
	FSjkV1g4uNaiSHzwUuAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh15G-0000000G9bg-1C63;
	Fri, 25 Dec 2026 08:55:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh15E-0000000G9ba-39bg
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 08:55:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E5B740565;
	Fri, 25 Dec 2026 08:55:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A30E1F000DA;
	Fri, 25 Dec 2026 08:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188928;
	bh=GR2XLc9/hoTw0u1e4hIEMI5641D6RaaFfe0FPoHqzkY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ObpoEyvyEm6VRPEupajHulD8QWtt/xUCjYgjJQNkyWYt0tetPNYFKPrDulqKr96tN
	 IUCg3JH8h5IgoprIccQWHrUd67Ba1l4uowXFp4JwlkRGhXDEOEWrOoTlqtdNwD7DEl
	 2l493rw45RbcfPy5WIh8N9uzTkrzHNoE9oBEAuM+WIa9BSdhneGqZ5U7CrjeUnoo7m
	 l2jguLYrh4JIReW71bI+LVWM09tLaOn4e6YsqC5E9/CzfjyPwFaaaQzr0exjC7m3ry
	 iZp57CfGSU1mixw3QCTTfoM/ITp8uMfCNy51Ly5cTxsjyPCYBTAJIstF2JsN3KxGWb
	 /YI/Q8bJX3z/g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/6] dt-bindings: arm: samsung: add Exynos2400 and
 Galaxy S24 (e1s)
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nitescu Ion Laurentiu <me@nyl.ro>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Linus Walleij <linusw@kernel.org>, Tomasz Figa <tomasz.figa@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <949198be008452dfc94595f9cbbf461a6dedd9b5.1798121855.git.me@nyl.ro>
References: <cover.1798121855.git.me@nyl.ro>
 <949198be008452dfc94595f9cbbf461a6dedd9b5.1798121855.git.me@nyl.ro>
Date: Fri, 25 Dec 2026 09:55:24 +0100
Message-Id: <179818892435.33409.7695376578219695679.b4-reply@b4>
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-24 17:06 +0200, Nitescu Ion Laurentiu wrote:
> Document the Samsung Exynos2400 SoC and the Galaxy S24 (SM-S921B, e1s)
> board compatible strings.

Recently, for Exynos SoCs, we switched to naming based on SoC Id, rather
the marketing name, partially because marketing names tend to conflict
with older designs - you are catching up here with exynos3250 for
example.

You also should update the chip Id driver in this patch.


Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

