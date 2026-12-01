Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFD6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 23:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mdZjiAFx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yby3F6ZD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ohcvzDO85PYo7aHqr1pJDXyVQVN3kEUifrrHuqTsFVs=; b=mdZjiAFxzpnn4zRcU6SD2Kcuqw
	OLbmO/68skKtkB5oXmSuvBP6dyIQYSaZ43h+4GJEwoUMetvXGTRtjsTIN9n2CHQ0mLjjZ4wXKZ+uu
	+iQoGHXNtgFn0H2GsdVNLwF/hgiNVPcsoPd0O/zgDWowFvGFsNv0QUpeUPB9iMFpXBc7lZtbtt1rT
	pNoA3zcv43wuj6PzQ0dIw3M+vykKoXptSk6f6K3mk6gJbe/gqumhKPkEK3e5Jm4mebUY8zm9/Ge8y
	Q8aFBRnOcFIoeusHnfcUQHt0M+jPEZqTrAZaVTiBZ3d5yiCO4tZhB3PKjK5exjhFXIQKF+rGlXiR0
	gQ9+T/dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXH3-00000009eT8-3HZX;
	Tue, 01 Dec 2026 23:28:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXH1-00000009eSh-3g6V
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 23:28:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0654C62454;
	Tue,  1 Dec 2026 23:28:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4B11F00897;
	Tue,  1 Dec 2026 23:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167714;
	bh=ohcvzDO85PYo7aHqr1pJDXyVQVN3kEUifrrHuqTsFVs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yby3F6ZDNn1xUrsG+sLbQQ5o+GPo/saG9g4GmBXPaBHi1gV/Y7HKm5z/SsknUI9IZ
	 J/wKyrFguMrIUgSxyAHralCYQROz/AehlR9m3Ouh1YGgZFDtelfga0RKFpC6D4bYHa
	 SEdbqdJ50Bj7hH81wW/xlI0Fk6BjkCPryPF2A6wtKzqo2P9XyJQSJnTqoEn89iL9P8
	 fF3n32TKDmu8qAV0zDHqLlYSnzNVu8PgIb/jVRTOg9UkDBlowCt4DKyOQP/SYxKSV5
	 8cJfVdL5X5s5Sw6xtEqMD6sTLb0E+0SiP9PD9ZKZntlvkoMhBpdKGcrnxQjnvg7k5R
	 9astEQEsUs4Hw==
Date: Tue, 1 Dec 2026 17:28:28 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, Lee Jones <lee@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, mfd@lists.linux.dev,
	Conor Dooley <conor+dt@kernel.org>, Janne Grunau <j@jannau.net>,
	Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org,
	Neal Gompa <neal@gompa.dev>, asahi@lists.linux.dev,
	devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	Sasha Finkelstein <k@chaosmail.tech>, Sven Peter <sven@kernel.org>
Subject: Re: [PATCH 1/4] dt-bindings: spmi: apple,spmi: Add t8122-spmi
 compatible
Message-ID: <179616770819.764826.14750119123347845182.robh@kernel.org>
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
 <20261121-t8122-smc-dt-v1-1-898f3f5d6228@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121-t8122-smc-dt-v1-1-898f3f5d6228@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 21 Nov 2026 08:34:15 +0000, Michael Reeves wrote:
> From: Sasha Finkelstein <k@chaosmail.tech>
> 
> Add the apple,t8122-spmi compatible for the SPMI controller on the Apple
> M3 (T8122) SoC, which is compatible with apple,t8103-spmi.
> 
> Signed-off-by: Sasha Finkelstein <k@chaosmail.tech>
> Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
> ---
>  Documentation/devicetree/bindings/spmi/apple,spmi.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


