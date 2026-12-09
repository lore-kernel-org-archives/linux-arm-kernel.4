Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE80B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 04:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ca+e8a6k;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WSbTo3za
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=; b=ca+e8a6kF/zWuIvtX8gQ13n9yI
	I2NEkdq4pyRBfyV2EmbJWh9y2767XbRVkA2mGFQP/EM72KAUJCxLExIef5Oygk/gdhgntkiAxhio1
	jQhoHl3x3YXapJYyrhiDPvZK2ECB87gYa7OElV0lKrt2Sax9uNVeBJFOzJhGCn6n+dPC2sHiIVSa3
	/5eblTBW29gjMvfh2d52+xavkF2IJFthoIUft9szV8IvEvLwvwYAT6os7RvGSdsPaZVg0ihQkDg7R
	50PAU+uC4ZhkyOoVSVMzh1Xj+8/mFfuTcnrmFx/IwpZNvhBrLyWWj+NdzW41ZWh0l5Q7EFCGpeSmp
	mWxqK5eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb97B-0000000Ap5Q-2Hhq;
	Wed, 09 Dec 2026 04:17:13 +0000
Received: from mail-qv1-xf45.google.com ([2607:f8b0:4864:20::f45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb978-0000000Ap57-3BWt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 04:17:12 +0000
Received: by mail-qv1-xf45.google.com with SMTP id 6a1803df08f44-921dd972129so10765876d6.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 20:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796789828; x=1797394628; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
        b=WSbTo3zaUL3LeCBbjZfpjVgIdHIqG/53v8W0r4uAlG6KhEAEmhzwO0cg1O/xfSnvzd
         hrwObDd6FAKgK/G5jBA0u1/qWFj4YxW8IZE2z4e8aVqIgNKlCw3cnrBBFc4dMTzJNn9Q
         w/ycAVgKU4B/GavVr1FZJLsHWyLG0yS4f/m+dflebJzI8Wy3fmb0WeU4GB5rcG0CW19S
         OwdTTIifbOQ9VspX9bcePcRXG07LeHHnhzWTR38Gyty7cMnnroh6QLj2Ru9M2eQ/rvdf
         PigSilBrrRG8bQpae2CzODnQKhJH9Vax6eUidfJOTgp2+ZuXFF20yHybxqkZBkyNXwgr
         29mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789828; x=1797394628;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
        b=MJO3XjfEOa+Q3qtdGf142KtTvi4pNestlBtezp5fdZUnsJ4mb2bZ8bA4FfKEtIDoOh
         ENnkAoQVll7MF+Ez4RG6pkNQI5LwP5qdE1btrvdKf8reDsNeNuzQg96ULAoDlA6deB5y
         dXTiEM2WPrtJbefw68lYjU+CgQ0Sa2TWUMm5pWADCZAIWw17dvq+xkLxe8OIsXEl0CFe
         eCAv+BAIH/MNRd5inGWY9uBnQlk4QSt1vncsDmxQ1UaCuHHwQOxIsGeIZlpbhRo8xjb/
         IV11mhwMWr63dcVTzqaTq/xcQ08cwiqmTrCpIGvHfkqzhbu4KLvOAhHktP4mfaQvp4pl
         f7Sw==
X-Forwarded-Encrypted: i=1; AL+hErE5Q7Mi+Onibwy3uR32TYB8JlYsAjOkhUArmRGZ95GwX3Ftz3UI3B/liOCVtiG4j9Ob1yKFxo0V2Qepo6zvtImt@lists.infradead.org
X-Gm-Message-State: APuU4Z+9FbJzJk0Z0dR8R+9drmdR9lvCGbOuL1vuvlnU+HTt8zw5SrgT
	8sD0sHBSyEhYlDAndQcBxnYBURypq5DMlGheuFVq4eky7cSG78bv1eU/8wIL2mRRzn3Km2XwKqo
	9eSnwKeA9Tg==
X-Received: from qtbq23-n1.prod.google.com ([2002:a05:622b:117:10b0:53b:fb6b:5bc0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1211:b0:55d:3198:255e
 with SMTP id d75a77b69052e-55e7d9119f6mr18348421cf.8.1796789828160; Tue, 08
 Dec 2026 20:17:08 -0800 (PST)
Date: Tue, 08 Dec 2026 23:17:07 -0500
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130013002.3513695-1-alastair@d-silva.org>
Message-ID: <willemb.e6f72de7df25@google.com>
Subject: Re: [PATCH v2 0/7] net: stmmac: dwmac-sun55i: Enable Orange Pi 4 Pro
 GMAC0 Ethernet
From: Willem de Bruijn <willemb@google.com>
To: "Alastair D'Silva" <alastair@d-silva.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Richard Cochran <richardcochran@gmail.com>, 
	Maxime Ripard <mripard@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com, 
	"Alastair D'Silva" <alastair@d-silva.org>
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_201710_839341_154D8E2C 
X-CRM114-Status: UNSURE (   8.56  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alastair D'Silva wrote:
> This series enables Gigabit Ethernet (GMAC0) on the Allwinner A733
> Xunlong Orange Pi 4 Pro board on top of linux-next/master and BayLibre's
> A733 GMAC210 series.
> 
> The goal is working 1000BASE-T RGMII Ethernet with mainline drivers and
> bindings. Tested on the Orange Pi 4 Pro with a YT8531 PHY (DHCP, ping,
> and iperf3 at 1Gbps/Full).

Please rebase and resubmit with target net-next.

Without that patchwork could not run its tests. 

