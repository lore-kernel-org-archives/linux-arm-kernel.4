Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1CD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 10:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F+mrPBIx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNLD+YOM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z68UkE3s0QAmMgVNy/tSo8U9QTz6vEHMxx31EEC4SfY=; b=F+mrPBIxUPd7GLj8xUDxaQ4oK2
	qF+/RCaYOPGYOixOcv39fNPH4duwUvzYg5A9pkFhxru2Bx3iNtkyM71ePJY6DwS2tRq0d2I5kEqLa
	XJko3cYONcsFxGtSCpQrwPazdm5DdfkYs1IiWWjk35j7AjMFOrVkbSVehFkuFNtFIzud0Ty6sGiwN
	iGzEBkdITz1/q+owb4Do+UTq487kbAydzdYhAT/TJQ6BNx4EI0OlDdRNeej9j980MIH+/QwdyysHt
	L9aX7x3h4YYjUdnzLFKX7DI2zTT+OLh+19cV35iQg3wQqk1REwp7UbOMPXkCiVomHF1d111ruddfR
	6YfkHGow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwHM-00000002OAO-0YBx;
	Sat, 02 Jan 2027 10:24:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwHK-00000002OA5-2ujn
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 10:24:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C6F3401F3;
	Sat,  2 Jan 2027 10:24:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28B41F000CA;
	Sat,  2 Jan 2027 10:24:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885442;
	bh=Z68UkE3s0QAmMgVNy/tSo8U9QTz6vEHMxx31EEC4SfY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YNLD+YOM4FVpp46tclkfGTCooEB7VVSgA3j53KzFFR6JZevFaEJ1wG3QEtKcDUoEH
	 BhXxzdkmv62EDFUGNpPh/10ux0QWu6wtftqrdlwKo7GKgQ3T4APyQchRJyJ9h1Oqn0
	 uU11UQut87MFxxdQeb5Xl7aEz+9+kVjFjWZ5qvkfPLW1o1lqZ/xIsAIeIyebp5rSUW
	 f8x7Cf1Mh35eJ4P2l0OrTMOdrvA4OeLzYfHsyhx5S/wzWMTPnJUmBNlbnOH+A7I2qj
	 43lGX+i/hi03J86PP1qzcbhQoBYM1VJH4sCXsGgV23B/VwoYtJrXrng01Urx0KCiw9
	 1NtEuHS0iqy/A==
Date: Sat, 2 Jan 2027 11:23:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Liu Yufei <lyf98405@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Wei Xu <xuwei5@hisilicon.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/4] dt-bindings: arm: hisilicon: Document Hi3516CV610
 SoC and DEMB board
Message-ID: <20270102-hairy-furious-junglefowl-9bb85b@quoll>
References: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
 <20270102-b4-hi3516cv610-soc-v1-1-266fddf12163@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20270102-b4-hi3516cv610-soc-v1-1-266fddf12163@gmail.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Jan 02, 2027 at 10:06:32AM +0800, Liu Yufei wrote:
> Document the HiSilicon Hi3516CV610 SoC and Hi3516CV610 DEMB evaluation
> board compatibles.
> 
> Signed-off-by: Liu Yufei <lyf98405@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/hisilicon/hisilicon.yaml | 5 +++++
>  1 file changed, 5 insertions(+)

Hisilicon was one of the platforms with highest number of dtbs_check
warnings. Also many patches were stalled on the list, probably related
to the former.

Not sure if we want new platforms, until at least the number of warnings
improve.


Best regards,
Krzysztof


