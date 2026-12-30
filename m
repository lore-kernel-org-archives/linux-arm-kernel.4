Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EC5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 07:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EV2fVoxk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiKtvZlz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v52+60jnPOAf2rKm5As6+MvEs93+lm6LBh71xTf3QDQ=; b=EV2fVoxkT2wtXXySyuILjIil59
	b6JB01cncsTYWH26nez59sDEbRR/SJxSbTpQImEteD3mLHZy2+blXMVOotXUgL8n2J5SY1n0rsPES
	Hj6IQi7XZBXiuoKlY9mYcdcFqbiP4/ivrxzYPefF0jVF+98JSfA6ydxr62wMeJ0KiqPAdimIjHfe5
	JtJxucVkKreZZ1SsZLDT83rogH7beS7b1p+EYDDZ5uizOvBS0qYzE4GgegZkoE5xc6EAVnDE+l4+1
	ohWREb8U1FdnU1YKegBZf7E4wC6+YqlRHhcUA+/jdx/UpbewKuQtx9GKOYLn8Laj67rYaHKXjSRwb
	LTsi3SAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioXv-00000005Ahr-2TSw;
	Wed, 30 Dec 2026 07:56:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioXu-00000005Ahg-0tQl;
	Wed, 30 Dec 2026 07:56:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 936904041A;
	Wed, 30 Dec 2026 07:56:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 158471F000DA;
	Wed, 30 Dec 2026 07:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617389;
	bh=v52+60jnPOAf2rKm5As6+MvEs93+lm6LBh71xTf3QDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eiKtvZlzP9ZnK6c2wJEOVFkYhpwRyvFX9OI4XYCvJquFSCwEVKo/iziMTmypPYb4n
	 iG8pU5hQJbfe/L8djBB8tY92YuRkWvAOWJQhp1qBrrJCCPvCMIJh1EF/E94F+89MVH
	 dS5i2vRJ3DJHQQUS7i8SmKGgfpQWwNbB4hCEFCrAHQHpsmHIwtGwjh0zhT7UG8qtk3
	 y1SC9UacF+774kne7+EhTC8cIv+Q0+vH4NJzL9x0ieZaFyXQoMDJQ6rnv9LCtHi76W
	 9d+2Kp9DeGSxF0fjNJycqGpnGsvB0f7lOGM83NmJrAE5pJyDxPDLQzQ1Qmigx6En4z
	 AzJ9p016U4sHw==
Date: Wed, 30 Dec 2026 08:56:24 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yaozhong Li <yaozhonguwl@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Joseph Chen <chenjh@rock-chips.com>, 
	Chris Zhong <zyw@rock-chips.com>, Zhang Qing <zhangqing@rock-chips.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 1/3] dt-bindings: mfd: rk8xx: add board level power
 hold GPIOs
Message-ID: <20261230-reliable-pistachio-cricket-4bc59d@quoll>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
 <20261229070025.647-2-yaozhonguwl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229070025.647-2-yaozhonguwl@gmail.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 03:00:23PM +0800, Yaozhong Li wrote:
> Some boards route "power hold" lines from the SoC into the board's power
> circuitry. Those lines have to be held asserted while the system is
> running and released before the PMIC shutdown request is written,
> otherwise the rails can drop and come back up instead of staying off.
> 
> Add power-hold-gpios to describe those lines and power-hold-delay-ms for
> the settle time. The driver reads them for every RK8xx variant that is
> the system power controller, so define them once, in a schema shared by
> the seven RK8xx bindings, and reference it from each. The bindings
> switch to unevaluatedProperties: false so that the shared properties are
> allowed, except rk817, which keeps additionalProperties: false and lists
> the two properties: it also references dai-common, of which it only
> allows a subset.
> 
> The GPIO array is bounded at two entries. Firefly's vendor kernel
> handles exactly two such lines, pmic,hold-gpio and pmic,stby-gpio, and
> its board files use one or both of them with an RK808 or an RK818.
> The delay applies once after the last GPIO is released, so limit it to
> a single value even on boards with two GPIOs.
> 
> The lines are released from the PMIC's power-off path, so they are only
> meaningful when the PMIC is the system power controller. Require that.
> A board adding these lines is expected to switch to the generic
> system-power-controller property at the same time, so the deprecated
> rockchip,system-power-controller spelling is not accepted here.
> 
> Claude Code and OpenAI Codex assisted with this patch.

This belongs to the changelog, not commit msg.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


