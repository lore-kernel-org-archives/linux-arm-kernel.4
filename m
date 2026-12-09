Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D673606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jVMBBMAv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU7PcLN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z4e49SAjJ6y5mUPPq3EBvH9dCFZSsdxNEC+m5KHOuQI=; b=jVMBBMAv3aXtWyLe5NPGm6LbOf
	WCrGTvvn97d5R3BOigs0iEa5rqplXIvsGEJAEA5DbSDsHdebY/IgyM8XrpnTqsJf6JJuUQU4wvHOj
	jGIhL1AgryCnH455xfNshoRnlUUEdTqFvjo0hz/TO6Y5jzcG7xCT4GjYoO0ns0T7peq6o0r2FYOve
	LKf9S6hM/cBLLaVpBHWG6bKiE+HJb82M/ltOfwNfqcU+PxoVficvMMzelvGgTAT3WwC+xDjxtjJHf
	RmQfcU/0wtQ9ahuIVjd8XZkTyZJPaUVvbGVHOhBO5u5L9NQmLam+HWoVh973uwM6Hz89xZGJ+OOBg
	2wGMzg8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCvO-0000000BDE3-35Pk;
	Wed, 09 Dec 2026 08:21:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCv2-0000000BD83-2hV7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:21:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C73061FA9;
	Wed,  9 Dec 2026 08:20:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2572E1F00A07;
	Wed,  9 Dec 2026 08:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804455;
	bh=z4e49SAjJ6y5mUPPq3EBvH9dCFZSsdxNEC+m5KHOuQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VU7PcLN/aElFP04K1AtdZMywcWQJI53NQbz229DJdom3FbzGkSbu2/oAKI/jsaVjb
	 Lun09IFQ3QMrrDFfgbVAOEQgL1VwpFh/v34mDNtuKNRIoemwrx0m8f8+VA84w3GP0N
	 RTUJjPHSRjPRicuMgpZUeK82ALiLAKNT/fkwRK11+C1aH/eCRrW/P8dV6H5oNLD0TW
	 N4HwoItE+9QVaxg6RPU7tIwSoWnrBE3g2F+j2Rxor8CU7DgXGFSS4jqIoLIIlIqGUT
	 Ycrrt3XWI3XXEckmSn+aJueGapWa5USVLOrwIAPEmNra1TXqO4jQV7Np4casxWGEgh
	 yB2xQXOlCL6pA==
Date: Wed, 9 Dec 2026 09:20:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, 
	Alexandre TORGUE <alexandre.torgue@foss.st.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] dt-bindings: power: st: add STM32MP PM domain
Message-ID: <20261209-transparent-imported-husky-53b2bf@quoll>
References: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
 <20261203181556.v3.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203181556.v3.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 06:15:59PM +0100, Patrick Delaunay wrote:
> Document the STM32MP D1 functional-dependency power domain.
> 
> Some peripherals assigned to CPU1 rely on RCC clocks that are available
> only while the Cortex-A35 cluster is active. Model this dependency as
> a child of the PSCI cluster domain, which represents the PWR CPU domain
> powered from VDD_CPU.
> 
> The D1 domain does not control a separate power switch. Device wakeup
> routing is handled separately through EXTI1 and the retention power
> domain.
> 
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> ---
> 
> (no changes since v2)
> 
> Changes in v2:
> - update commit message
> - update binding description
> - move additionalProperties after required
> - rename "power-domain-d1" to generic name "power-controller"
> - remove "generic" in binding title
> 
>  .../bindings/power/st,stm32mp-pm-domain.yaml  | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> 
> diff --git a/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> new file mode 100644
> index 000000000000..b4118e1e5a38
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> @@ -0,0 +1,48 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/power/st,stm32mp-pm-domain.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: STM32MP power domain
> +
> +maintainers:
> +  - Patrick Delaunay <patrick.delaunay@foss.st.com>
> +
> +allOf:
> +  - $ref: /schemas/power/power-domain.yaml#
> +
> +description: |
> +  The STM32MP SoCs contain a D1 domain for PWR and RCC, which defines the
> +  devices assigned by RIFSC to CPU1, the Cortex A cluster powered by VDD_CPU.
> +  the devices in this domain are functional and clocked by RCC only when the
> +  cluster domain is active, not in Idle state. The devices in this domain are
> +  not powered by VDD_CPU and are wake-up capable in Stop1 low power modes.

Same comments as before, as previous explanation was unreadable. Please
respond using "normal" email clients, so text is properly wrapped.

I understand zero from this:
https://lore.kernel.org/lkml/7493faea-092a-412b-8332-8fd68d20057e@foss.st.com/
because it is just one big flow of text.

This device does nothing, your drivers do nothing. Express the
dependency of devices on final power domains without intermediaries.

Best regards,
Krzysztof


