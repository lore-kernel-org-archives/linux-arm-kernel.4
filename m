Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABED606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4FUkH1sR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKRnSqIS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M9DKpc9TVCFqQuoqki8L0/gYP7lr30piWA6Z/0chL4g=; b=4FUkH1sRkr20kvNqaS9P+B/EEz
	vO24FGMU5vVJ6CDACsE4cwX1cULG5iFQVsmcDsPJ+t5XPEnGxTgxBYCb68bpsOU/cW98MfYuKDoU3
	HXxhtrI4hTS2ibjTSY+2NyuAkdTLhV493YZjCP43ntZXTfnk4CFElrLnysTO0r5LTRurU4mTR7Dhl
	Fsi9h4+as4OH6+HWEz6P1V5lUsvvAXgB+9nbAWALvnJSJQDe5PD/a52sXJ9oMxQTrxEHLZQZiRJWz
	TBwxqeUorJjDWLIM0VMArGn9Bw/Pl2BZMSynVwPuMdLXxRCo8ja7AH9p3pUYzQ7S4Do+PmT0UR7+Y
	AU9hs17w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawuu-00000009MN4-1Pcm;
	Tue, 08 Dec 2026 15:15:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawuq-00000009MML-0IiP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:15:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 312CA61EBA;
	Tue,  8 Dec 2026 15:15:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF441F00936;
	Tue,  8 Dec 2026 15:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742938;
	bh=M9DKpc9TVCFqQuoqki8L0/gYP7lr30piWA6Z/0chL4g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LKRnSqISTH+XMBIUqOBWHAcqW7TuD3zwH1dpviuB0Ud3wRLn18sWKcQs788FHtgEp
	 sFn11nnU86LRuBCxXB7x+9JpskqOSGS4H7RkeQ2xbFn68vx8a7wa+Hz+D/iZsXs9lk
	 Ab7meVBrXqoppDYxbOU1eOraRW++XkHpOvnOw5NPTv5IJgwufXRr4a03+EAF/jT1vW
	 voGH43jQiVFuS13QFaCqNCI637AoYcZvUqdJ+MtcY32xTgYFSJ76ZOPZ9GZ1eEdGwX
	 9xkOsf1biVRlsl2e48v5+q5QMu8idAoCff/mg2v9mwMoPgexVAjOpfQuo9F28XpAlB
	 +W3nUAm8Xq3hg==
Date: Tue, 8 Dec 2026 09:15:36 -0600
From: Rob Herring <robh@kernel.org>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: perf: Add Arteris FlexNoC interconnect
Message-ID: <20261208151536.GA89448-robh@kernel.org>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
 <20261130-flexnoc-pmu-v1-2-76c1ecf6f188@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-flexnoc-pmu-v1-2-76c1ecf6f188@mobileye.com>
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

On Mon, Nov 30, 2026 at 02:51:10PM +0200, Vladimir Kondratiev wrote:
> Add a Device Tree binding for the Arteris FlexNoC interconnect used by
> the performance monitoring driver. Each node describes a single service-
> network register range where hardware units (including packet probes) are
> discovered at runtime.
> 
> Document the optional "arteris,counter-bits" property for counter widths
> that cannot be read back from hardware, and the optional "label"
> property used to name the resulting PMUs.
> 
> Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> ---
>  .../devicetree/bindings/perf/arteris,flexnoc.yaml  | 74 ++++++++++++++++++++++
>  1 file changed, 74 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml b/Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml
> new file mode 100644
> index 000000000000..ed8f68da7062
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml
> @@ -0,0 +1,74 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/perf/arteris,flexnoc.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Arteris FlexNoC interconnect
> +
> +maintainers:
> +  - Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> +
> +description:
> +  An Arteris FlexNoC interconnect gives run-time access to the registers of
> +  its hardware units, such as observation probes, sideband managers and error
> +  loggers, through a service network. The units are mapped one after the
> +  other in a single register range, in blocks of 128 to 1024 bytes, each
> +  starting with the same identification registers. Units are discovered by
> +  reading those registers; a SoC usually has several FlexNoC instances, each
> +  with its own set of units. Packet probes with statistics counters are
> +  exposed as performance monitoring units.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - items:
> +          - enum:
> +              - mobileye,eyeq6h-flexnoc
> +          - const: arteris,flexnoc
> +      - const: arteris,flexnoc

Drop the single compatible.

Rob

