Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F9F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 21:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w42VVWc8;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CYqxEa/Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DVY1f3Bl0Tp2HogskkJ9jaCed7mI54Q5P5S4B4hPB+4=; b=w42VVWc8sDYOv4hbg+C0K7vVxT
	DQfkDED6Rblgrzs8n4CJOsMnqNYagQ0GTseVoN6nt/v/WQ9sYHQ0sokZ5ndcowkRbAlzfZPeU5T/a
	STPzeBhriyqVdt71bgZkhl3zqWk5gfmYLvvtjrh7/pRY91Ff4pSpAO74HSqUSPROFD2SHEKizsjPO
	JL6HuZU2j3fVQU4CoUcD/KTSxQRuutuOoKIHxzHzle429ZJo5CthomQvCW/W+R/PgevNmtV85elCS
	xwA9kytyyor7uV6cIeyvuYUMqdxOI2jILydPCSFv9J8CSxK1utkdBiKylC++Ipzkoy+7cCsWoJoUE
	eu/i9vGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8C2-000000020hH-3A06;
	Fri, 11 Dec 2026 21:30:18 +0000
Received: from mail-qv1-xf48.google.com ([2607:f8b0:4864:20::f48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8Bz-000000020gs-1Nfm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 21:30:17 +0000
Received: by mail-qv1-xf48.google.com with SMTP id 6a1803df08f44-921e1950a0dso20040896d6.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024613; x=1797629413; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DVY1f3Bl0Tp2HogskkJ9jaCed7mI54Q5P5S4B4hPB+4=;
        b=CYqxEa/ZWZKpMGEmaOwg4XdnbhNJbT5BSqbgze1lP1piRv4SMkoZXVlGX3ERFFEg3i
         w3EWkBnq9RUzUHemOG+H7HuR6KWCjSMbczXVSJPMP//hjGMKiP55MtNpOchUoNnGt1Xw
         Xu8yOBVaUQOAIE+KEgKlHLqrfREC6yGtsitfoqYgLuRBICgJhYVsqcg4hf97J7s/AvVJ
         4CDYgNd16CjcGuH4u8VG00Tb6Z6iRVUq9XSJuBja/67czceE/zNL/mx5IANae7zENRgX
         Qspbnx62GqA4wh39ckBBMxZ0cDr8nil24r1/7FPQ7skiW91KJUcbVGsmm266wkxjfxGt
         YM0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024613; x=1797629413;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVY1f3Bl0Tp2HogskkJ9jaCed7mI54Q5P5S4B4hPB+4=;
        b=sl/TKuAJVbPfduFA2XdZYEImS7SEodzrGbnhir6QJXAkfjSDAhn8uUHodvq+K02+fN
         zvZD0Qj02LoqjLYYp/jZS46ks+BJLm42N+xJSSxiDzPqItH0XsF1zJPO2JVHnEVDNAwL
         amNPVMIkQluUR/j/xitl22ogLX5TRtXmUjhHw1PZbLtgjUNLeKdHqAuAWs65vvzZ4v1v
         tu+uas0oC1VzVKhGHqpMTfYGCcyCUnfbDxtTzanl3600d1IVNraQS//3FBvdnMyoLixg
         HPDOUsxSYRoFooDuW+dDt8bC7YJwkPKtfqKok4IMovbeqv2j+Iewj0hWHyo2F6a0cK7e
         xtLQ==
X-Forwarded-Encrypted: i=1; AL+hErEfOIwwscMKDhj4jVJ+9DQimtRcaivbg8Cl0Ideq1b4cWaeoZPFSbtq6z1zSv1O0KjkegYT87uhUVJdC0pg+sxe@lists.infradead.org
X-Gm-Message-State: AB4q+uGwXRbljkcpgcTnTx/TNofs+BRgvGEcRGkRI5L7Elo6czty6dqS
	fM+jh+5s3/9nN0RvubalscoQm31u4/2W5S/gIgmno8XrNXB7bRL9siNU/HkigYA8i49+lI7caPt
	wuzj06vpgZQ==
X-Received: from qvbks24.prod.google.com ([2002:a05:6214:3118:b0:921:dad1:8136])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:576d:0:b0:921:a6be:8f56
 with SMTP id 6a1803df08f44-923e5789eccmr52909866d6.57.1797024613384; Fri, 11
 Dec 2026 13:30:13 -0800 (PST)
Date: Fri, 11 Dec 2026 16:30:12 -0500
In-Reply-To: <cover.1796460469.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <cover.1796460469.git.jjc@jclark.com>
Message-ID: <willemb.11d09d14f2bbf@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: stmmac: dwmac-socfpga: route the
 auxiliary snapshot trigger from the FPGA
From: Willem de Bruijn <willemb@google.com>
To: James Clark <jjc@jclark.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_133015_414292_81EF975D 
X-CRM114-Status: GOOD (  18.01  )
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
X-Spam-Status: No, score=-19.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

James Clark wrote:
> On Agilex 5, an external timestamp trigger driven by the FPGA design
> never reaches the EMAC. The EMAC's trigger input takes its signal from
> an HPS pin unless a bit in the System Manager selects the FPGA fabric.
> Nothing in the kernel sets that bit.
> 
> Patch 1 adds a boolean device tree property for an EMAC whose trigger
> is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
> from it.
> 
> Tested on a Terasic DE25-Nano, where the trigger can only come from the
> FPGA. External timestamp events on XGMAC cores also need a separate
> series, which will follow.
> 
> I used an LLM coding assistant to help prepare these patches.
> 
> Changes in v2:
> - Patch 2: set the bit in a set_phy_mode() for Agilex 5 (Maxime Chevallier)
> - Patch 2: note in the message that fpgaintf_en_3 was disabled during
>   the test
> - Link to v1: https://lore.kernel.org/netdev/cover.1796106489.git.jjc@jclark.com/
> 
> James Clark (2):
>   dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
>   net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
>     the FPGA
> 
>  .../bindings/net/altr,socfpga-stmmac.yaml     | 10 +++++++++
>  .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 21 ++++++++++++++++++-
>  2 files changed, 30 insertions(+), 1 deletion(-)
> 
> 
> base-commit: 62ae6527877e8012d85942763a8f3e9a66839e3e
> -- 
> 2.56.1
> 

Commits 9974fd11f05a and 92c4366a7bc8 (Agilex5 TSN GMAC support) have now
merged into net-next and conflict with Patch 2/2 in struct socfpga_dwmac.

Please rebase v3 onto current net-next (checking whether
socfpga_agilex5_tsn_gmac_ops should also wire up
socfpga_agilex5_set_phy_mode) and obtain a DT bindings ACK on Patch 1/2.

pw-bot: cr

