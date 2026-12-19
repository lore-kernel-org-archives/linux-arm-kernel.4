Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B8C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 20:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MS7Jedhe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuA+UCLo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+fk+DYYUqX+pKZmvbTDTdpn0twA4I6nnKM9Bd/WuW+E=; b=MS7JedhezxhURK
	A1gIFnTVOXMtQDnRxZe5pHkl15MuwAR8jrS+zDrOOFrg0WbQarPdDEkbsz5n/iooYSMpUQ1uDt+rh
	wZYf1MsIik24f7KK0RAUWqucwOftyQHGQ3L+7CXX2zNpK/BH8KrQpKWvM1rVKGm5H4G9MiEMjVm2F
	e0hv1BoU/K/77OCS349hrwJ7j/pzhL230HDx7N6tMTSrqoklhGf5A+rjGATFlqauBYY+KuGkvbiK+
	0LtT40xWv7HnktQb50lT/sxzx6cXC+kFnknlmAYdym9EHx4+T5S1jMj6ypXO/N1FelPHihBnkEplL
	yI1ayxgRjBXGmw0XRXlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf1CJ-00000005KBs-103m;
	Sat, 19 Dec 2026 20:38:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf1CH-00000005KBg-3t3v
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 20:38:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D59EC60171;
	Sat, 19 Dec 2026 20:38:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A68B1F000DA;
	Sat, 19 Dec 2026 20:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712708;
	bh=+fk+DYYUqX+pKZmvbTDTdpn0twA4I6nnKM9Bd/WuW+E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BuA+UCLoSJjKZDKh4JvnMJ1PPnisV7cfLr2vDcDmodbop3y9eTVi2RMXmerfJ48Cb
	 vplY0lny66Z8XB/8lGNhED0gspPeiajp7B2cuYLvl0W4s7fUxhLWwDz6OS2Dh1T3XQ
	 MqJiJRmcyrgFNQiubmoz9IjqDKM0GlZYekUdXcAyzqAcySEkysyAHJ93yzcZlwoPC5
	 XtMM95nas3PhHazwRUzSHoGgcd1vzAHBKM7zd+A5vrtdrOzcIP4wxVgJODxGTd688o
	 JcZmX6nV0l6kyA2a56KnTaJ54OBrk8ijzHIJ08nbNLQiiQu7dhf8APb0ygzxaYswRw
	 mpqYEcA7BIwcg==
Date: Sat, 19 Dec 2026 12:38:27 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Cc: filipp.dunsky@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Linus
 Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Hans
 Ulli Kroll <ulli.kroll@googlemail.com>, Russell King
 <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn
 <willemb@google.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 0/3] Add Cortina Systems CS7542 network
 engine support
Message-ID: <20261219123827.0bca951a@kernel.org>
In-Reply-To: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 20:51:59 +0300 Fil Dunsky via B4 Relay wrote:
> This series adds support for the three GMACs in the Cortina CS7542
> network engine. It depends on the reset IDs and provider in CS7542
> global-controls v7.

Same story as the MDIO series, plus not sure if the sashiko review
was already answered in previous iterations?
-- 
pw-bot: defer

