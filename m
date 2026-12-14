Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24420606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 18:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DZleaRfr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV70GrGc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SOVU6PjBpOB8Mfwt5IV49INf39jfhgKt3CWv/oFAPJ8=; b=DZleaRfrZ8srIP+P4Lhc60JzRi
	9zdY1BNJpeY9m9GRIIjyU3fN/Wemd146rM95+BzTCdcAx5PgXvuNc7HrhSck6/otk9U/OfZqt5/J1
	CsrOAPN1064nuLnLmuzIgT9daEKxajUQVjkXcWgpsnj/q3QzKbP0mcpL1KqE7DxggZKHksN7JL2wR
	YIhU3tZpcE5WUiy0DgWri/hOvIWDk8rawUirZRyPMe4Bg/RJc7zDXt+DCOuCgg7dzt8hIiF9586CA
	h9/Rp8cRQe9Nm9bGB3+G5iO1hvgbWKVdAbbssJ4KGRjaNf9jm/CdiiGW0CH+UNG9fueAk3L5TmtoP
	Sx2pGubQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBER-00000008fkP-0T9y;
	Mon, 14 Dec 2026 18:57:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdBEP-00000008fk9-3GqO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 18:57:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88775601D9;
	Mon, 14 Dec 2026 18:57:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36F31F00936;
	Mon, 14 Dec 2026 18:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274624;
	bh=SOVU6PjBpOB8Mfwt5IV49INf39jfhgKt3CWv/oFAPJ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LV70GrGcO+UhYk5Wf1jmgLdasga2PF3SyxvrAOdAD9qQiLBTE32xb9CbhVuho2xdF
	 odBDa9sUMGKdlX+RUa5kPnaQYnv96TnxLGN1RNF+YL0YkHUaKEwmiTqRxot1ArvOF2
	 qTZOKwC8O16TrZnQO4EALPY+eJhrsTF+G7BQKfPxIcR6QOoYaMqC+8mblYcejrMHi1
	 LeM7IqBQbxrFWMxyRsZeP2NhfyI6EVQh68kX2xhhMDUEinBnFVn/78dic2UtHlQgFm
	 rZhHfHAKeNi+JXubP8NArIYw7skdxcToxhrKCc5MM5YC9nPlIW/mDm1ckNLTORKm/s
	 msueDoAJ9fQsw==
Date: Mon, 14 Dec 2026 12:57:01 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Cc: devicetree@vger.kernel.org, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-usb@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 1/2] dt-bindings: usb: generic-ohci: Restrict
 access-controllers to ST STM32MP2 SoC
Message-ID: <179727462141.1480785.13940464962214081007.robh@kernel.org>
References: <20261212180757.160633-1-marex@nabladev.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212180757.160633-1-marex@nabladev.com>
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


On Sat, 12 Dec 2026 19:07:39 +0100, Marek Vasut wrote:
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
>  Documentation/devicetree/bindings/usb/generic-ohci.yaml | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


