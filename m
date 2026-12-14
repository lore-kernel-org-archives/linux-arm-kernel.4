Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68BA606A6AD
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WwiObaBb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4ssHG86
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Kt9TanRE511E4LrgPeXNAjStcyLm5swKH3u8EJVP8pA=; b=WwiObaBb2aykcAO4V7XdnqhFU8
	5EN0pyHjeCUryo/sZWcDO1eRn2UNfO27ip+cbbxV+ejqTkkDcVkftgIbGSSs8QveIbj0Pbuw37bZX
	WNlGRjo9jhWdLOWBPvU57trTn1z5iclA9WitOU6WOoQqNjuuzk+AoR0+DL8iBNCTujR6fdDttz4PU
	wWaeZ0izncZOnHZriAlxkWQ/qY88NWfSqyNO2BN6UH9o+hi9Hjnwwxyvb4jicvPwWCMg+a/vPIrhW
	7mn3Logvt+jgQ+L8WvVOZrATk6+rOjMot5evS37oFWOBRxQql5dZtcOTOFMVsKT7BSIE1AqUcz9ND
	MylcXjoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBIV-00000008gBK-3fTU;
	Mon, 14 Dec 2026 19:01:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBIV-00000008gBB-0euc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:01:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AEE42409C5;
	Mon, 14 Dec 2026 19:01:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550EF1F01564;
	Mon, 14 Dec 2026 19:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274878;
	bh=Kt9TanRE511E4LrgPeXNAjStcyLm5swKH3u8EJVP8pA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E4ssHG86AR/RG9O9RVc315mrwyh/LlW/vDpTA9DPu9UzC3n6uaw2FUjIkiRGjWExS
	 uwe0RuqdILhIbo8U3XacSf97GRSomj2zN+GhUfilC53ZqIRH4VOHimhuu79GwOS9HO
	 wZQPaoOfWn72XwHoe4qIa80E+mHQNzPHsuvCxkojx26UzBZl/qX/B7vp+eLzyOozJk
	 PNFRJNJD535v1NfA0yaHQ0MqxPHfSzzE/RaUBH7tr47/1N5NLS3xdDcvrxC7ro0vKl
	 j4rNSNunOjUjrCZPlJmy8cfIqx5ew/1DM0RZp799sxh+QEy5hidpWBXrlFfg+pL4xE
	 81kgg9pHrSxNw==
Date: Mon, 14 Dec 2026 13:01:15 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] dt-bindings: usb: generic-ehci: Restrict
 access-controllers to ST STM32MP2 SoC
Message-ID: <179727487308.1530878.7163642011410771107.robh@kernel.org>
References: <20261212180757.160633-1-marex@nabladev.com>
 <20261212180757.160633-2-marex@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212180757.160633-2-marex@nabladev.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 19:07:40 +0100, Marek Vasut wrote:
> Tighten the access-controllers DT property availability, restrict it
> only to ST STM32MP2 SoC, which is currently the only known user of it.
> Once more users start using access-controllers, the restriction can be
> losened here.
> 
> Signed-off-by: Marek Vasut <marex@nabladev.com>
> ---
> Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
> Cc: Conor Dooley <conor+dt@kernel.org>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
> Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
> Cc: Rob Herring <robh@kernel.org>
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-stm32@st-md-mailman.stormreply.com
> Cc: linux-usb@vger.kernel.org
> ---
> V2: Rebase on next-20261211
> ---
>  Documentation/devicetree/bindings/usb/generic-ehci.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


