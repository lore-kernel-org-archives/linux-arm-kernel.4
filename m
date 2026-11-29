Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50E4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GOAosOcC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MboVnEeI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZwyYxAcmu9btF+5iGVqm9gn1QtTpplmJfe18H7F+m7Q=; b=GOAosOcC8yHB28PatELK7gB1IR
	Mw70FRx6CFiTf4Yf/LQ+DCnSeAPUCCyEXoJckhvJJ/3n8vK6UfbFAzWRSBt4Zhb3syZA8uX4bnuVC
	XfHsJTSGciujqqEynRABT6vyWl8MjcNV562ddnIOK0LJy5yw/2WEMUOkwGGi4gQshuGekeNp6gm9V
	870f7ioWauG1hnzYnsZ960IMYWLFmliL+wvPz520wrRz04GCCw5g1wc1goQJlMxNxxM2Sfr9getpH
	3mHHr6mwZg5qBdVzBN1hnPFlymN7/Gcfo/MIKtWh/JCwvlQlpy5w4XRzUWSMTRE7rAFsNypGkftTv
	rDbQ+fRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcRv-00000001rTR-3Igi;
	Sun, 29 Nov 2026 10:48:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcRt-00000001rTD-3i1a;
	Sun, 29 Nov 2026 10:48:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 17E7460F91;
	Sun, 29 Nov 2026 10:48:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 998961F000C1;
	Sun, 29 Nov 2026 10:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795949280;
	bh=ZwyYxAcmu9btF+5iGVqm9gn1QtTpplmJfe18H7F+m7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MboVnEeI/ILKYpqP1ztEc65BbcmatQCqhImm+Nkf8Qaj6FTrDxxsOONYE+pn+tb9h
	 TrKwJxf9HG+V9qnTM2OiCEZ2NXPvdpzS255fYJiwJiJv9Zl9pm1i2khEosB4BCdpYq
	 6uAqqzt6O8kGvhLThYy1kC3cZZHBqVxPpEie/ccz42dkdIAuOxW413ABTwYRcY3iDy
	 8dGCBEfj2qfpuUcZnlaQlw2hiOG6gwUFnHX1fGGyh9oJHxVilh5/yAHIXwLxZIGQz7
	 Z90eoXze023+GHOFDsulT/C/WpeaXUv9o6OQ4Ad41nyQm5LmNYVFEBVhQfJGR558Yi
	 Ew1Uxn6R1EnCg==
Date: Sun, 29 Nov 2026 11:47:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jose Nieto <jnieto.alaber@gmail.com>
Cc: Corentin Labbe <clabbe@baylibre.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v14 26/30] dt-bindings: crypto: amlogic,gxl-crypto: keep
 standard property order
Message-ID: <20261129-transparent-tanuki-from-arcadia-9f1d93@quoll>
References: <20261126193241.1471372-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-27-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127120103.1532882-27-jnieto.alaber@gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:00:59PM +0100, Jose Nieto wrote:
> List clocks before interrupts, following the usual ordering of the crypto
> bindings.

Honestly, we don't do this for each binding. Feel free to fix all style
issues in entire subsystem, though, although this one here is way too
trivial. clocks can be after interrupts, unlike for example a bit more
important compatible placement.

Best regards,
Krzysztof


