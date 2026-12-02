Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0B0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xyPYmpxu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCV+Bydh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ochz2RQX22EH2sgmFHWJophKQL9fIqNZgDmN2MycCGw=; b=xyPYmpxuAMJpBi2ksygvYHISxe
	FfX5flidRP15A4kCGKncAZmCGmsNLGMF8ms7LQfo48RJYoQL8px/OeKDexR9f0VWS7ZsJ8A3x3Ucx
	rNAOQmE00vVXPCseP+6ZzZmv6Q7ut9SwJv1ZpMPLvQuWpXyd21TSSe6sA3QnkAnutVtIa+ZAwYPaT
	+Tv29MuBxPHRpojZj1n/gOL+G8tKDxD9Us5Ba//JvVbddlCB6sUMpBkemWgJcKivDwgF4bVfOh1o/
	sQHgNmcmtu9DPBMEQHELzU/7R5ger8al7OK5L4kuLQ0VQuw9B41djAET2lN/dlK4N6745PytMLWWl
	8iu/L5rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlQc-0000000Bm7x-1Qy0;
	Wed, 02 Dec 2026 14:35:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlQW-0000000Bm7b-2kaq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:35:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6532F454B5;
	Wed,  2 Dec 2026 14:35:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707271F00927;
	Wed,  2 Dec 2026 14:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222120;
	bh=ochz2RQX22EH2sgmFHWJophKQL9fIqNZgDmN2MycCGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gCV+BydhmzhiRfVAaTOlwgi3oL/Z6upnUI+XqCQf5Ix2otDw5gXqd5xMW/Pf1+Hyq
	 VWXG4Zi3LEK4UR6k2QarVHg1lxh3Pb4LydzlP5sIZKQ9YuGW0d8s/siZ8LZtKuw0Jl
	 pG36ck96rPbk9+efnFNPDIvTLRxGnTOmC+cbp7hVsPWiN66pejsHqA+aUFkCZmKYmm
	 +dJgum0v1RFiX2/qD119EMH3z4uT+35XY4qGCuiI7PBWwgADUfWGYHHNsjLNyS219r
	 oQyXx7pd9SDS6kuAfSd8/rrEhGd58xV9+X6sVbQPPukmhCzLgum4f9hK3Yd1F3sRPd
	 rUjNXp0kPT5DQ==
Date: Wed, 2 Dec 2026 15:35:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: mailbox: add Marvell MHU
Message-ID: <20261202-greedy-ubiquitous-muskrat-0d42f9@quoll>
References: <20261201112804.92793-1-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201112804.92793-1-paul.cercueil@bootlin.com>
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

On Tue, Dec 01, 2026 at 12:28:03PM +0100, Paul Cercueil wrote:
> From: George Cherian <gcherian@marvell.com>
> 
> Marvell Message Handling Unit is a mailbox controller present in
> Marvell OcteonTx and OcteonTX2 SoC family.
> 
> Signed-off-by: George Cherian <gcherian@marvell.com>
> Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---
> 
> v5: Add a marvell,mhu base string, since the MHU units in the
>     OcteonTX/TX2/CN10K are basically the same thing, or maybe even the
>     exact same thing.
> 
> v3-v4: No change
> 
> v2:
>  - Fix binding path in MAINTAINERS file
>  - Move MAINTAINERS entry so that it's in alphabetical order
>  - Fix formatting of DT example
> ---
>  .../bindings/mailbox/marvell,mhu.yaml         | 63 +++++++++++++++++++
>  MAINTAINERS                                   |  6 ++
>  2 files changed, 69 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> 
> diff --git a/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> new file mode 100644
> index 000000000000..43f1d5fa5b4c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> @@ -0,0 +1,63 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mailbox/marvell,mhu.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Marvell Message Handling Unit
> +
> +maintainers:
> +  - Sujeet Baranwal <sbaranwal@marvell.com>
> +  - George Cherian <gcherian@marvell.com>
> +
> +description:
> +  The Control-Processors Cluster (CPC) provides Arm-platform specification
> +  entities for managing the system. One of the CPC processors is the System
> +  Control Processor (SCP). The SCP is responsible, among others, for booting
> +  the chip, clock and power initialization, controlling power consumption
> +  through DVFS, monitoring temperature sensors and controlling AVS. The SCP,
> +  as each XCP, contains mailboxes for software-to-software communications.
> +  Mailbox writes cause an interrupt to the local XCP core or to the AP.
> +  This driver exposes AP-SCP Message Handling Unit to the system, providing
> +  the mailbox communication mechanism to the system, with the intention
> +  of plugging into the SCMI framework. It is designed to work with Marvell
> +  OcteonTX and OcteonTX2-based platforms.
> +  The mailbox has no other usage than SCMI communication. In case of
> +  configurations running without SCMI support it should be disabled.
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - marvell,octeontx-mhu
> +          - marvell,octeontx2-mhu
> +          - marvell,cn10-mhu
> +      - const: marvell,mhu

No, compatibility between marvell,octeontx2-mhu and
marvell,octeontx-mhu, and most likely marvell,cn10-mhu.

Best regards,
Krzysztof


