Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFE5606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 04:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oj3X8+NC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJ+AJy70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VDUWMTvwyF9Jd8bfojgbYjUpn8VpBiDIx9tzGsRKHjs=; b=oj3X8+NCVWdB4MWMuHJzFTh38M
	W/E0kC+5+CiXOojKTIwXBSYB7TtkONJBcMBHzMNE/xXALvtEZK9VNCGeU2MHig/OaZZhp1CLMHW4N
	OljCG6Kqe3raeShOYOGmKX4NoZeL2xlqN3eHm6JG62pQguhyOjDXIc5SmwrK35mGgkJhYBpjUxa3R
	L67pDljd5hOLNTEmjY1u7eb5sSJEwfMMvGqhQ8Q9rXYe9zzpcn5xDNOs0igUvI8+674y8/c8g/Soc
	Pb2VyCNIF+xLGFeM58LZr+asRL8SwLyzOY0jHyX2kYrgo6GdWoKGWpJO9ZQbu2lE0QxPudKkUaPLb
	OlIcVMvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsoD-00000003BRc-3bLu;
	Mon, 30 Nov 2026 04:16:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsoC-00000003BRW-2TyH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 04:16:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A3B5E6124B;
	Mon, 30 Nov 2026 04:16:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57CC1F000C1;
	Mon, 30 Nov 2026 04:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796012167;
	bh=VDUWMTvwyF9Jd8bfojgbYjUpn8VpBiDIx9tzGsRKHjs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UJ+AJy702S9LS19Ia4sVPvkW5JRXWzeGTV6HElfiOHgJ9B3jfZ7rEG76kxq0+9qZ4
	 tzJh1/x/NggnD9v/t3suugYZdd+8OpCWiXFRyMd5ny/mXtSFtKtRTST1GOAkDBUGRu
	 LTitqRknFQtOy+/exeJe95U6lOv4Db3C2kKX44aEn1c7J0tyLCfFbEbnvDeV0RdOlJ
	 zJ+aHKjnFzAjFW4hw3PGbZEaoAxr2JMgLuGk8VIskNxNyRF5YwZWfEYqbw2aZ9T4/k
	 c0igzueG/6Hl0n9ua+8EztRv83wssk53A+ytZLBw+cqsF1foSxZg7HTUqgv05abWac
	 etPHil+WTlosA==
Date: Mon, 30 Nov 2026 11:55:44 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Richard GENOUD <richard.genoud@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v2 13/13] arm64: dts: synaptics: add SL2610 family RDK
 boards
Message-ID: <awzzwBi7pYStA1DA@xhacker>
References: <20261115102401.3520-1-jszhang@kernel.org>
 <20261115102401.3520-14-jszhang@kernel.org>
 <0828126f-54fd-43af-94ee-35d1047378db@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0828126f-54fd-43af-94ee-35d1047378db@bootlin.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 09:16:45AM +0100, Richard GENOUD wrote:
> Le 15/11/2026 à 11:23, Jisheng Zhang a écrit :
> > Add device trees for the SL2611, SL2613, SL2615, SL2617 and SL2619
> > reference development kits. Share their common console, memory, pin
> > configuration and regulator descriptions and enable the populated
> > peripherals.
> > 
> > Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> > ---

<...>

> > +
> > +&sm_uart0 {
> > +	status = "okay";
> This will be needed at early boot, so please add:
> 	bootph-all;

AIUI, this is uboot only, I didn't see any linux kernel code to parse
and handle this property. What's more, only some imx and renesas
board dts added it after greping all arm64 and riscv dts. So I will
not add it.

BTW: I will send out a v3 this night. Spilit this series into
smaller as maintainers suggested.

Thanks

