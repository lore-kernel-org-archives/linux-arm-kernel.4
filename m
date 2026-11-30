Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C99606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dy2v8i2j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVS+/ZRI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Subject:Message-Id:
	References:In-Reply-To:To:Cc:From:MIME-Version:Content-Transfer-Encoding:
	Content-Type:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F56WQrgPobbqIOR2NvO9d77pb5lyXi+/+KgtqxYBOAA=; b=Dy2v8i2jA7gZWPrQZnz7n5iQNJ
	YaRYEYm3vdsOipd3etFf4avcRj2Gr2p7QDEtfBCvuQYJAATLLMkQ4Co/euESCvPCpQ1/9TUKOLZJK
	pCjIj2EDhanvM/fcUzq+Ov99G9Hd7Cet0K+6dCjOq6MOAnBPQU27XolYFbxXyymWzmz0pMyNM9DE5
	uVth2O/BTpuH1qH0aLnl9NmLXv3zCz9xKQ5zGUhbb+EuWBum3FvPuhu4/hKCUSaSz6RyogfdFJ3eb
	6jIZ55QOZP+v5StJh9dQwmOdfJdykBbBV+xZw5wAoBYH1HooAG5JrJkVe2/JcKsQr5lBLT0Mea5bv
	R0vrYPKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7iN-00000005mY0-3TkB;
	Mon, 30 Nov 2026 20:11:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7iL-00000005mXl-2ZtP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:11:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BB1D361CB9;
	Mon, 30 Nov 2026 20:11:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A421F000C1;
	Mon, 30 Nov 2026 20:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069464;
	bh=F56WQrgPobbqIOR2NvO9d77pb5lyXi+/+KgtqxYBOAA=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=dVS+/ZRIiDCprrmTaJ5tGfmzdCPYBjbTJtc4EStse0h5orcsudyh9wha75EYtzaHc
	 /OfQekoBKOTAOd5w7fVnj+xFUSxoyIOsAinAi4WOYU4oKD8mrP8TSzNOkBJL91rZvE
	 doO5RsHKQncuFbqUAdfEtJYIda9gNoH/YwuK5eIFJrqyKL76AdLc7Sfboy44Q6YGp3
	 q2k07BkodqM4GkZed7Tp6ofvUbTZ7j5yM8X87HQiZOImFR2HmHl7xVhF2JY9n8YAFt
	 2SBGgUM2IU002Dxh/0PDoZ7AB90mVxF8N/RgNOX006/QXcRcLf6N131xSzgwMWTHEu
	 wV50hjE05QyCA==
Date: Mon, 30 Nov 2026 14:11:02 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Eric Dumazet <edumazet@google.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, netdev@vger.kernel.org, 
 Russell King <linux@armlinux.org.uk>, Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 Jakub Kicinski <kuba@kernel.org>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 "David S . Miller" <davem@davemloft.net>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Paolo Abeni <pabeni@redhat.com>
To: Jisheng Zhang <jszhang@kernel.org>
In-Reply-To: <20261130165639.12839-2-jszhang@kernel.org>
References: <20261130165639.12839-1-jszhang@kernel.org>
 <20261130165639.12839-2-jszhang@kernel.org>
Message-Id: <179606915917.2018397.10496358739035902308.robh@kernel.org>
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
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


On Tue, 01 Dec 2026 00:56:38 +0800, Jisheng Zhang wrote:
> Describe the Synaptics SL2610 integration of DWMAC 5.20. The PHY
> interface mode and the routing of the shared MDC/MDIO signals are
> controlled through system-controller registers.
> 
> Add the compatible to the common DWMAC schema and show a PHY connected
> to MAC1's MDIO bus in the example.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
>  .../bindings/net/syna,sl2610-dwmac.yaml       | 128 ++++++++++++++++++
>  2 files changed, 129 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> 

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/net/syna,sl2610-dwmac.example.dts:24:18: fatal error: dt-bindings/clock/syna,sl2610.h: No such file or directory
   24 |         #include <dt-bindings/clock/syna,sl2610.h>
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [scripts/Makefile.dtbs:140: Documentation/devicetree/bindings/net/syna,sl2610-dwmac.example.dtb] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1726: dt_binding_check] Error 2
make: *** [Makefile:248: __sub-make] Error 2

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261130165639.12839-2-jszhang@kernel.org

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.


