Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF1D606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=edBmxYmb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyAcNghZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W952jAAA1mdGisEsKZUvmXPagDHxDZZoXIheGoBiamw=; b=edBmxYmb1RLx0I
	DiRHA9qfkKrvCDBO5VJwDL0FXxpOKJ96MfhGD93s3TrF/pj8c9FaC0vVaSTZC2HLMjOcBcJ4Etmz2
	sSTrf29wWQI1WIXE6fC+ghME+tpQJyYVQQXBycHMJxmC+HHt7qStrzTudGSauGB3ROBdP/6sCjptr
	wGirlBSV5wXljYk+YarhonjpHc10NB67ucb4J+9RQLCq2tPDF8saCrFna4saVapvpB+Y398ZgFgnW
	d4yQzQQPaIDxtngvq6OXmzoQ9I1I6SCj4vRNUGGJJrTTQfo7hs96Bnq8PTSkAUBDngsO6g0wuiSjW
	woUOthG1vNWhHyQ9KcQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFyX-00000006fye-1OWE;
	Tue, 01 Dec 2026 05:00:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFyU-00000006fyR-0KQl
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:00:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 241C860D83;
	Tue,  1 Dec 2026 05:00:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECAFB1F000C1;
	Tue,  1 Dec 2026 05:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796101216;
	bh=W952jAAA1mdGisEsKZUvmXPagDHxDZZoXIheGoBiamw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FyAcNghZugYjwLtqZTkB/9mGVN8qgn4J7HOzlPRtIT9qJpLNyBDrrofoPrIyDIg5H
	 ybJYr3URUw66Tq7wB9UG53uLTNkpmg9rfYQiUxCzyUtFxvspCMbqR8fhlAMlp23MRI
	 PtATsnb9HGYByoBciKVyPynF86n2iEe5UbRu5kIBQjj4pGKgbhNiKSEczAFZQFSRm0
	 0KtT2gYBaRAQWxGD7RDpZHmrdz58Z4GaXo7b1XM6m0Bt27dSPjhAUDWTO8q8JUP9Tu
	 51aLRe5ZV4YUt2jRaAjknvrHXkV3YslvWo/BQuzenLxKKyYp2uPyPOKmF3Z/EGMn/J
	 X6W6hmMXTcziA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Linus Walleij <linusw@kernel.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261130-samsung-pinctrl-busclk-v2-1-52e7897cd54e@linaro.org>
References: <20261130-samsung-pinctrl-busclk-v2-1-52e7897cd54e@linaro.org>
Subject: Re: [PATCH v2] pinctrl: samsung: keep bus clock enabled
Message-Id: <179610121199.59657.2239886737034593176.b4-ty@b4>
Date: Tue, 01 Dec 2026 06:00:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 16:31:31 +0000, André Draszik wrote:
> pinctrl: samsung: keep bus clock enabled

Applied, thanks!

[1/1] pinctrl: samsung: keep bus clock enabled
      https://git.kernel.org/pinctrl/samsung/c/d795f062a8d693600b8bda45ad820ac39ef2b9e9

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>


