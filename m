Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E21606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZMPjCQjI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnXwoQ5/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G3kye5v27WLvdjZ8eAVSC50SO/DXZAxepfxYXIiuSb0=; b=ZMPjCQjIWHzw7k7D8VbF7kLCaz
	EyO70DbmvvQ0v/uqGeXEJLRSKSaxJdaJpnzgQSCpgSIzjde4weYFFu1FJqSo7KeDQYE3PywRftY/u
	1m1WBxbdwQ2q4j5Q747dhlYLjHp8r5jwqyyDHSSEQaGaR4LC39hvm9xIfrGieL0jE2fqW0D09Tp6E
	cffJ64y3eE4m9W+zItHdrEmxg3Iz71aeLF/U55RDSUsewAbbxeOH27j6Cq7BSrILUAGkNN7/SX0jv
	lE2n+TcXniNpNzj2m+w2DNFZbfXnAGHjtAPH3MqsE2Bahs4ZRfjDTP6pR4qza2+pEe4+lWDtCIT/b
	abwYPCtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfadN-00000007id4-1FYM;
	Mon, 21 Dec 2026 10:28:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfadK-00000007icn-3bHf;
	Mon, 21 Dec 2026 10:28:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E2E30601EE;
	Mon, 21 Dec 2026 10:28:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A771F000D9;
	Mon, 21 Dec 2026 10:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848925;
	bh=G3kye5v27WLvdjZ8eAVSC50SO/DXZAxepfxYXIiuSb0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OnXwoQ5/ypjPhAOgG1d7CjYclR0ozeXfcFLUSKsIRhBUslcWqqLz2KVNvkGYrCRV/
	 4aPTEMQEivasCxn7jrQa4Jt68SBX0Y/cDOnNxNp1XdudUW6s95YfnUrRTypfNGLDnU
	 9SrlVuY+uoDeqmRFcM+c9roP6SqBmOLCKYk52St24pIMWLaMjagzYNKDX4xQG67TXp
	 2ZB97QKDpG1j/h717BfCF3fpVxaJDweG2rwquFYgzeePSj81I/cLHtXelQ4FAQoX8S
	 5Bmp6WM649Zf3m5o9Lt8l5jBHqSZVh3M3PQNb3CyEYGOmyIK7iN80SKgfYgUn0ZzN5
	 vYN7dPYkEktjA==
Date: Mon, 21 Dec 2026 11:28:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 3/3] arm64: dts: amlogic: a9: add CAN controller
Message-ID: <20261221-invincible-penguin-of-success-dfc6b3@quoll>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-4-zelong.dong@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208064513.857997-4-zelong.dong@amlogic.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:45:13PM +0800, zelong dong wrote:
> From: Zelong Dong <zelong.dong@amlogic.com>
> 
> Add the FlexCAN controller node for the Amlogic A9 SoC, together with
> the pinctrl groups for the CAN pins, and enable the controller on the
> BY401 board.
> 
> Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>
> ---
>  .../dts/amlogic/amlogic-a9-a311y3-by401.dts   |  7 +++++
>  arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi   | 31 +++++++++++++++++++
>  2 files changed, 38 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
> index a6b380ca47a5..58154f56e1e6 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
> @@ -38,3 +38,10 @@ secmon_reserved: secmon@5000000 {
>  &uart_b {
>  	status = "okay";
>  };
> +
> +&flexcan0 {

Are you sure you follow DTS coding style and dt-check-style?

Best regards,
Krzysztof


