Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8E1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qP66pJ4s;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf8sZr4z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J+Qj451c9MFjg0O0O7HiuznxkqXnhjcI0/ofxmvniZs=; b=qP66pJ4s7Un/oIcXkTzwPKJxsj
	1CcLEl+CfwxJTDtIqsXp0ML+VDZPCXwKtSbuZLzRuY3nj4+F/HQkS38jHH18RjSMaQ7ida3IrC25l
	iuDLwYJiroBUnQqFz/RkQWOK8WN0NWSDZbu9zuLfBd1Up1aoM8jhWiQo0cv8dWNFl1nVg1Sb/l9wC
	itAPsUuBqKJSA2lPKJnzVMqOtmkLLJkJi2w7x01iVDW3obmZd/EZYz3zFQtNJD/GevN9IFKXm2Iuw
	CpGOourEx6BsgYMNeA4Bqk0CF0bpxGtmnjfxgB/g+46CycBnxz0bKkX2VLNssen7J8PjgoMBuS2D0
	1TMUTAEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRXL-00000001Le9-2WMV;
	Fri, 18 Dec 2026 06:33:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRXH-00000001Lay-2NBG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:33:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07E814388B;
	Fri, 18 Dec 2026 06:33:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F8511F000D9;
	Fri, 18 Dec 2026 06:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575626;
	bh=J+Qj451c9MFjg0O0O7HiuznxkqXnhjcI0/ofxmvniZs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jf8sZr4zoOBOj0z8uviVOldjq633X8cJkBytq0kgtvtkuBR+euXyZm2oe6yotfujT
	 3CR00m4BPxXYlo5fqtmoVoG8Cvymp2Gm44525aEolG0rX8H1nSJCeSx2NPc6dH+kFn
	 UU8D1rxm9CBv0w0OUL8i9gF7V9e97zbhGapXaZ4p0nAedmE9Z0uB4rmZNjlZfAD/GP
	 fNh8ew5FeD0m/EUoBCkJWIwx5nr4a8QGn1EJ4aotzT3gIErF8C9FahMriIOYFpgbFz
	 u7tptQNE+0FtQX+CRQrv5qXNhlYSvrzlGyWc/W5qRDzxWlzwHFZL/I50wD2PjFRLlg
	 fxjpdQuWy3GxA==
Date: Fri, 18 Dec 2026 07:33:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Sven Schnelle <svens@linux.ibm.com>
Cc: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Hendrik Brueckner <brueckner@linux.ibm.com>, 
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 2/3] dt-bindings: firmware: ibm,sfa: add yaml
 documentation
Message-ID: <20261218-sweet-intrepid-millipede-fcc8ad@quoll>
References: <20261214204250.1165227-1-svens@linux.ibm.com>
 <20261214204250.1165227-3-svens@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214204250.1165227-3-svens@linux.ibm.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:42:45PM +0100, Sven Schnelle wrote:
> ARM guests on s390 provide a memory region which can be used to
> perform cryptographic/compression acceleration. Add the yaml file
> describing ibm,sfa. Also add the file to MAINTAINERS.
> 

A nit, subject: drop second/last, redundant "YAML documentation". The
"dt-bindings" prefix is already stating that these are
bindings/YAML/docs.
See also:
https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/devicetree/bindings/submitting-patches.rst#L23

> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
> ---
>  .../devicetree/bindings/firmware/ibm,sfa.yaml | 37 +++++++++++++++++++
>  MAINTAINERS                                   |  6 +++
>  2 files changed, 43 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
> 
> diff --git a/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml b/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
> new file mode 100644
> index 000000000000..9acb334496a8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
> @@ -0,0 +1,37 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/firmware/ibm,sfa.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: IBM Platform acceleration for ARM guests
> +
> +description:
> +  A memory region available on s390 in ARM guests used to perform hardware
> +  acceleration functions.

Memory region as reserved memory? Then location should be
reserved-memory dir.

> +
> +maintainers:
> +  - Sven Schnelle <svens@linux.ibm.com>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - ibm,sfa-v1.0-cpacf
> +      - ibm,sfa-v1.0-dfltcc
> +
> +  reg:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    accelerator@0 {
> +        compatible = "ibm,sfa-v1.0-cpacf";
> +        reg = <0x0 0x10000>;

Odd address at 0.

Best regards,
Krzysztof


