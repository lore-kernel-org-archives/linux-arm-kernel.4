Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B11A606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 00:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j1BAO/Q8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPfoiK6T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dDmEK094R+OVYMRC0UgwU+6znM/UPGoKPFqplFNdY/A=; b=j1BAO/Q8PhI4+CUo0If4FW/wV+
	OgJfYail9/FtFKtXUoB0hL7NukjJrxLz7wF7c8PEYbPM/T97OfQvK35+9LPURe4BgwrWNT3RIb1/C
	s8N1YxeiT+WIAShYSzLxuZ7rWiQQz1BDYlPPoiACHeURvvP5aCQEOYqBxY4N7s3WsagN0l3J79NTa
	iNhJrz+7jdUEAOYuL26ly03TvAQj+Bjm1GdRJ/46dT29pkKGgFed+i8r+ac/tsJk5Md5+wdCn0eZt
	IJOWI+PwEZcLKBztMCY1bwPW0cfIeFI/FMqMn1KAs8Wni05/6MKJCKjo4I4Sku3ffujrd6wVdOQRQ
	VCblnD+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBsm-000000068Ld-1dXF;
	Tue, 01 Dec 2026 00:38:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBsl-000000068LR-0oNp
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 00:38:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 503BD600CF;
	Tue,  1 Dec 2026 00:38:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C131A1F00897;
	Tue,  1 Dec 2026 00:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796085486;
	bh=dDmEK094R+OVYMRC0UgwU+6znM/UPGoKPFqplFNdY/A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RPfoiK6TniEWkP2Z5HN+0T/fjLR0ZuZpkfUA9HIUVwrPPLZoxaK+jdBL48JhGdYua
	 4e0bWap6x6qB1TWtZVFVoOy0gH35HIzMtjW99igWLh/Fh2ublBF5kMdwDsi+j26uUr
	 LA+Mdm9elpYQlFME3/NIz+gYfhkCzHjYMA9GEbhewbf6fzibaDMNLu6OOm3D9pMk4m
	 k8CARtaGR3y6JFCmbBZf2989BtrhiHwMds1YDAFwpHHzFsFQTDiGe4c0emfMcucP+F
	 mSfkEeRWgdLWveD4fqA1MgqycKAPEwFsJ+JA6g44jW1Lx5yozEOb5bzLWrIqJkjn5L
	 JWLs3wr7JI/Vw==
Date: Tue, 1 Dec 2026 08:17:44 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Eric Dumazet <edumazet@google.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, Russell King <linux@armlinux.org.uk>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-kernel@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	"David S . Miller" <davem@davemloft.net>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <aw4SKM4LsnoGw_Of@xhacker>
References: <20261130165639.12839-1-jszhang@kernel.org>
 <20261130165639.12839-2-jszhang@kernel.org>
 <179606915917.2018397.10496358739035902308.robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179606915917.2018397.10496358739035902308.robh@kernel.org>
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

On Mon, Nov 30, 2026 at 02:11:02PM -0600, Rob Herring (Arm) wrote:
> 
> On Tue, 01 Dec 2026 00:56:38 +0800, Jisheng Zhang wrote:
> > Describe the Synaptics SL2610 integration of DWMAC 5.20. The PHY
> > interface mode and the routing of the shared MDC/MDIO signals are
> > controlled through system-controller registers.
> > 
> > Add the compatible to the common DWMAC schema and show a PHY connected
> > to MAC1's MDIO bus in the example.
> > 
> > Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> > ---
> >  .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
> >  .../bindings/net/syna,sl2610-dwmac.yaml       | 128 ++++++++++++++++++
> >  2 files changed, 129 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> > 
> 
> My bot found errors running 'make dt_binding_check' on your patch:
> 
> yamllint warnings/errors:
> 
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/net/syna,sl2610-dwmac.example.dts:24:18: fatal error: dt-bindings/clock/syna,sl2610.h: No such file or directory
>    24 |         #include <dt-bindings/clock/syna,sl2610.h>
>       |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

this depends on the SL2610 initial support series. I could remove
this dependency in v3

> compilation terminated.
> make[2]: *** [scripts/Makefile.dtbs:140: Documentation/devicetree/bindings/net/syna,sl2610-dwmac.example.dtb] Error 1
> make[2]: *** Waiting for unfinished jobs....
> make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1726: dt_binding_check] Error 2
> make: *** [Makefile:248: __sub-make] Error 2
> 
> doc reference errors (make refcheckdocs):
> 
> See https://patchwork.kernel.org/project/devicetree/patch/20261130165639.12839-2-jszhang@kernel.org
> 
> The base for the series is generally the latest rc1. A different dependency
> should be noted in *this* patch.
> 
> If you already ran 'make dt_binding_check' and didn't see the above
> error(s), then make sure 'yamllint' is installed and dt-schema is up to
> date:
> 
> pip3 install dtschema --upgrade
> 
> Please check and re-submit after running the above command yourself. Note
> that DT_SCHEMA_FILES can be set to your schema file to speed up checking
> your schema. However, it must be unset to test all examples with your schema.
> 

