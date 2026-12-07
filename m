Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C2E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 22:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WLXMQSMF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYaoztxo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1yPGqAw1NPOGdYo5WnocIb873JCIP3n2FzWQu4QM2vQ=; b=WLXMQSMFXggteaWoWGvIiujTlg
	J016286Hh6TNxS8yDty6vbAcsQiIZ9dBvSaN4iWhpxJon0y72KdTuHwAY6to4ev2ZKDjbpkd1PQnn
	twaDH/w/yFEOmS67SkeiVfl+dw/nr+nLjWpL+lxDaIbjR9cRm/XV+6GhuwBPd3Ti0bG7IzMuaFg+E
	mmqUrxRjtJopCwM/12zc4McyalSP3ZYmaBl6wio4dJ0KI6PJn3XkJdzpATnilmla8iz56Qo2ZFy2z
	gPkradjwvoBxoB3IfxfUMYZErlzQcgNhxMfg/VtQmDQBySUZQoH/I3OqficlcdqnE1M40oJT8We5A
	k85ReuYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahKw-00000007f4E-35Wc;
	Mon, 07 Dec 2026 22:37:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahKv-00000007f2s-0ifl
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 22:37:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B488611C6;
	Mon,  7 Dec 2026 22:37:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134D21F00936;
	Mon,  7 Dec 2026 22:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683052;
	bh=1yPGqAw1NPOGdYo5WnocIb873JCIP3n2FzWQu4QM2vQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CYaoztxocVX12xR/GD8nIHMLIwURC3cao0OPRuJ7x92IVUS3WJMwlwnYebo0fy7AU
	 CaN01EFWnusfjpcFCMRIGNSMTyVrjf62zOrytqIFMfwGI/8PaUGdzH/XEr+YDAkwUT
	 SwD/smsV3tmHD4EW8fY2IfAK0a7MBLsOY5OPYTJKf4ICTQxZdvtL/7SAahAfQ5MxIF
	 lOsQHLerQuwv1ZotatmOhsiObTrHRiEpwONqWZDgQjM0YUBGa0m+mDt2hspRNDtdjz
	 gc7y14IgPP5250MMSM/0dM0YGOFDqa8/W3yx0Rx5oU3OYWBlG+Zp9W+UG8HduB//2g
	 Vhv5OVeMdjP3A==
Date: Mon, 7 Dec 2026 16:37:30 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: linux-pm@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev, Vasily Khoruzhick <anarsoul@gmail.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, devicetree@vger.kernel.org,
	Lukasz Luba <lukasz.luba@arm.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Juan Manuel =?iso-8859-1?Q?L=F3pez?= Carrillo <juanmanuellopezcarrillo@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Zhang Rui <rui.zhang@intel.com>, Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-kernel@vger.kernel.org, Yangtao Li <tiny.windzz@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>
Subject: Re: [PATCH v7 1/5] dt-bindings: thermal: sun8i: Add A523 THS0/1
 controllers
Message-ID: <179668304957.3546916.8459088302451954835.robh@kernel.org>
References: <cover.1796378254.git.iuncuim@gmail.com>
 <05f62012c04954682f3090459e680de14e6eea37.1796378254.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <05f62012c04954682f3090459e680de14e6eea37.1796378254.git.iuncuim@gmail.com>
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


On Fri, 04 Dec 2026 18:43:02 +0800, Mikhail Kalashnikov wrote:
> The A523 has two thermal controllers built from the same register block,
> but they are wired differently and are not interchangeable in the device
> tree, so they need separate compatibles:
> 
>   * THS0 has a single sensor (DRAM) and is addressed without a sensor
>     index, i.e. #thermal-sensor-cells = <0>. It uses CLK_GPADC0 and its
>     own interrupt.
>   * THS1 has four sensors (big CPU cluster, little CPU cluster, GPU and
>     NPU) that are addressed by index, i.e. #thermal-sensor-cells = <1>.
>     It uses CLK_GPADC1 and its own interrupt.
> 
> A single compatible cannot describe both: #thermal-sensor-cells differs
> between them, and the driver also needs the sensor count to tell which
> calibration fields in the eFuse belong to which controller.
> 
> Both controllers share the bus clock and the reset line, and both take
> their calibration data from the same two nvmem cells.
> 
> The calibration data for both thermal controllers (THS0, THS1) is split
> across two nvmem cells at different offsets, requiring the two cells
> to be read and merged. To maintain backward compatibility, the name of
> the old cell remains "calibration" and the new cell is named
> "calibration-second-part".
> 
> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
> ---
>  .../thermal/allwinner,sun8i-a83t-ths.yaml     | 34 +++++++++++++++++--
>  1 file changed, 31 insertions(+), 3 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


