Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A660C60A261D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JVHjMx2n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHsHvJZQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e+vv9iEsMGk4iIFDKsllpJDrrgcfm6guFroH4pOo7xQ=; b=JVHjMx2nhTXTWz8nrmUkm4jlN8
	cP3jmQBAjlhqjJvUNbHf2dY0PHAfNPmd7zQcpzKEZlfwLS1DJ3NRaFmikv+gFjx/XVaNusA6FAjMG
	BWwYwDNme7RPtU6hm6HloRwEcaYxRvsgeS7yuEbk0cmhwU++w/d8ve0XYH7CmOX0P4RYa2rdZ/77a
	FVMMLbUhyKljb6E6DtTbSFSS7gpUubNy8sZNOpFPMg+MQWshOzkMYbxWpGLO4tdawTMpSizR5hYC5
	PlAHXrQtIIjM6CdTsngtDPRQD11rjELWcqD/sbCDHTpdRKCppYqzQAaRvaeh4RI36fbP9SyGr6OTR
	p4KgJPgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaw0u-00000009D5p-3jDS;
	Tue, 08 Dec 2026 14:17:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaw0f-00000009D5B-3KSi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:17:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 43B9E4497B;
	Tue,  8 Dec 2026 14:17:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D8DB1F0092B;
	Tue,  8 Dec 2026 14:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739457;
	bh=e+vv9iEsMGk4iIFDKsllpJDrrgcfm6guFroH4pOo7xQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AHsHvJZQxMSPH/Pei889j/RnQDXdT8lGtBJLQFYSLgZC9ib4B06Z6FoMUoul5anFY
	 jeW7OsciMDrlnc5xW1IC/EZ3GgIUGoF3q0SFvSygZ1NziixreWhzvYjMqe9TMpjg46
	 ymC2A0+RYqpLl84b2MiRl8rTVbJjGomYHj3WY0rUxaZsLibSZgtXeOoAEnZNM95kew
	 3WBMEBwrGON7R++2P76yrrWA4GJBle+XoW6p6LW6g4u6OA8V6qdxuRHQtYjNlZSrQb
	 I6zxhtZp+bhrZGeUbWGxCAOYuMvOo8ArVUgtOoToirXkbVYwjZcc2R9Fci88i8Ernw
	 UAtuqPUt7KwWQ==
Date: Tue, 8 Dec 2026 08:17:34 -0600
From: Rob Herring <robh@kernel.org>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 STM
Message-ID: <20261208141734.GA3785387-robh@kernel.org>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:11:33PM +0800, Jie Gan wrote:
> On the Qualcomm Hawi and Maili SoCs, a CoreSight System Trace Macrocell
> (STM) is owned by the Qualcomm Embedded Co-Processor (QECP). Its control
> registers are only accessible from the QECP, which configures, enables
> and disables the STM on request of the operating system. The stimulus
> ports remain accessible to the operating system for writing trace data.
> 
> Add a binding for this STM. Both the control register region and the
> stimulus port region are described, as for the generic CoreSight STM.
> The control registers are only accessible from the QECP, whose firmware
> identifies the STM by their base address. The firmware service used to
> control the STM is fixed for each SoC, so it is implied by the SoC
> specific compatible rather than described in the devicetree.
> 
> The Maili STM is compatible with the Hawi one and uses the Hawi
> compatible as fallback.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
>  .../bindings/arm/qcom,coresight-qecp-stm.yaml      | 76 ++++++++++++++++++++++
>  1 file changed, 76 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
> new file mode 100644
> index 000000000000..1461ee294739
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
> @@ -0,0 +1,76 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-stm.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm QECP owned CoreSight STM
> +
> +maintainers:
> +  - Jie Gan <jie.gan@oss.qualcomm.com>
> +
> +description: |
> +  The System Trace Macrocell (STM) is a CoreSight trace source for software
> +  instrumentation, made up of memory mapped writes to its stimulus ports.
> +
> +  On some Qualcomm SoCs the STM is owned by the Qualcomm Embedded
> +  Co-Processor (QECP). Its control registers are only accessible from the
> +  QECP, which configures, enables and disables the STM on request of the
> +  operating system. The stimulus ports remain accessible to the operating
> +  system for writing trace data.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - const: qcom,hawi-qecp-stm
> +      - items:
> +          - enum:
> +              - qcom,maili-qecp-stm
> +          - const: qcom,hawi-qecp-stm
> +
> +  reg:
> +    items:
> +      - description:
> +          STM control register region. The registers are only accessible
> +          from the QECP.
> +      - description: STM stimulus port region.
> +
> +  reg-names:
> +    items:
> +      - const: stm-base
> +      - const: stm-stimulus-base

'stm' and 'base' are redundant. Perhaps 'ctrl' and 'stimulus'.

