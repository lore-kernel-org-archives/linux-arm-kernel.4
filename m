Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D744A606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ECeQwvFx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEtHxB0e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nt1RpmdisYati2AIK79YfQPjQOBL/sDWU57Tl+lISZM=; b=ECeQwvFxn4Zupp07JBGkJjEbIj
	NDMT/PPd518AfVkcoZRNaM17xUJ0DToX4ec9S6dI+76Vm38kUFpLeQAFdjuarsHvZPKHcy0iH+MMK
	qNTFyxx7QTNvHuAO3ZjK19JL68M3VI4frqa/Vw4Zn7Ln/bQmneYmzS1vsQ+SLO5OEz8qkLVee5sgo
	ZYbEHgJCXzt7LawUdXeBNeAv9ujt5b/10bEQIYhbTkXPFQZty3gX+r73LPwISC5sgQxFBSdZBeAia
	E/jPFVxwa48yJamGFf9Wf97kdAZTLIPiqRcKNQJs0Yi6gZdVy4YA6IU/SQ4PK7k+IKHSMTEwjs0Y3
	lNTb+VTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvEr-0000000A4oi-3yps;
	Tue, 22 Dec 2026 08:28:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvEr-0000000A4oQ-0uqi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:28:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA8A660A01;
	Tue, 22 Dec 2026 08:28:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5C311F000D9;
	Tue, 22 Dec 2026 08:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928132;
	bh=nt1RpmdisYati2AIK79YfQPjQOBL/sDWU57Tl+lISZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LEtHxB0eZuqAGwl2GojeRdSAp0REAEi61KpcOidWogql2QadblHdVEpvE0ynWWuh9
	 TKY2X7g/7NHHZ39+txi0T1BYJ0f6HzbnSfwnWbsjW7d9WmMF74gDoL3SqXB8ecHcbr
	 v8eCZFPTipi/jlEp3ttV0F7fWD2loN5kHMhzTLk+lkq8cyrkbxbmBR1hRlzE1KTPek
	 m/K2vM+dRnW9Us4B/ImtmNdvAGsueRK1AKMv6IPXc+u0ivxRkJYk5vEzz0PlvwTPTm
	 8a/R+CiwkE7JlWk73HxhaxRuZTQKjpeWCWwo8Gh+ds7BhhP/C7674AFbW24KIgRv2Z
	 22YwrpjK/dnEQ==
Date: Tue, 22 Dec 2026 09:28:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aiden Isik <aidenisik@member.fsf.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, devicetree@vger.kernel.org, 
	Peter Griffin <peter.griffin@linaro.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/5] dt-bindings: arm: samsung: Add lucky7 board
 binding
Message-ID: <20261222-lovely-impressive-malamute-8abe75@quoll>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
 <20261221-for-next-lucky7-v4-3-53db140646c2@member.fsf.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221-for-next-lucky7-v4-3-53db140646c2@member.fsf.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 21 Dec 2026 20:08:57 +0000, Aiden Isik wrote:
> Add device tree binding for the Samsung Galaxy Watch FE (SM-R861/SM-R866)
> board, based on the Exynos5515 SoC.
> 
> Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
> ---
>  Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





