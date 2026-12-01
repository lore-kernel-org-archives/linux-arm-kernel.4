Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBF6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mTf2Os8p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMt5t5/l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ED0hGnwMJt7FDjjWs5Fhil4qXG2wKOFRW+0Dja28lIc=; b=mTf2Os8pMqikz7
	kc+R+a3T3wwb4jYMnyY6T5FsZzNx4V1bCJ7MSXaTxK3/FS3Fd6MNhMjg+8UFkz7f2Hl861LE6jQmA
	3mpihoLN+bKvgiWIeZOmAHsNLAbcYOBlzzKYFSGNspeWWrwy6y52IQR+59CDsd0TZMLzVyAiAwEB5
	3imePpD3ypq+ZmMFk4HGL+fvPHqtaxJHx7Zl0dfepPdmFj0C7IQRmiFMJFqh5rXMuK8dKEx5OK6A0
	IjNyWYnX2COmeezGquTwOdXDvtJ+xqavoOMGrxB6Sz/G3OeXey7O1XSTqahlFoshdAGLOHoniLST9
	MnelR45beUFxrq1hlaig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOCH-00000008JXJ-16Wi;
	Tue, 01 Dec 2026 13:47:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOCG-00000008JWl-0YXb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:47:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5075062554;
	Tue,  1 Dec 2026 13:47:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5301F00898;
	Tue,  1 Dec 2026 13:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132823;
	bh=ED0hGnwMJt7FDjjWs5Fhil4qXG2wKOFRW+0Dja28lIc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EMt5t5/ltnFCDmgylHXHDuEMsKZyqkPKzZEtqfevwDNyo7wud1HZD0StXAUOmQkba
	 Wyv036AqcX29nWDBW0dYT4wJP8tsszoAiOEX+GfxGA5IqXRGyCx4LK9sA9/8wMfIvT
	 qluPW0c6Gr9K/iVi+VOrVqGWYbScGO3T573IbxI/VNcBFT7dxDOXsS4SmBn0md/NEL
	 zgvLE/0a1iS4iHJuBoa0xoeFVKCnVLYBYDTE8sulFlPhwXO1GzaJrTkZE8z7r2JWzs
	 mH9qIYHNkAdD2e8wwRVLN6zY9SVSF0UMmm2BH+vB0b0JJQ0ix09ynRRHUsoLSkpyDM
	 ymvULsdJ48CaQ==
From: Srinivas Kandagatla <srini@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Thomas Bourgoin <thomas.bourgoin@foss.st.com>, 
 Conor Dooley <conor.dooley@microchip.com>
In-Reply-To: <20261201-stm32-romem-v3-1-652f63020b62@foss.st.com>
References: <20261201-stm32-romem-v3-1-652f63020b62@foss.st.com>
Subject: Re: [PATCH v3] dt-bindings: nvmem: st,stm32-romem: align
 patternProperties regex on nvmem-deprecated-cells.yaml
Message-Id: <179613282073.203921.13242264509008721980.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 13:47:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 01 Dec 2026 10:48:30 +0100, Fabrice Gasnier wrote:
> The patternProperties key only matched node names of the form
> "name@address" ("^.*@[0-9a-f]+$"). It did not match nodes using the
> extra unit-address index used to disambiguate cells sharing the same
> reg, e.g. "trim-rd-cc1@1e8,4", causing dtbs_check failures such as:
> 
> efuse@44000000 (st,stm32mp25-bsec): Unevaluated properties are not
> allowed ('trim-rd-cc1@1e8,4', ...)
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: nvmem: st,stm32-romem: align patternProperties regex on nvmem-deprecated-cells.yaml
      commit: ee5c3ddebb830e81633abef0bc73db9dabfc4718

Best regards,
-- 
Srinivas Kandagatla <srini@kernel.org>


