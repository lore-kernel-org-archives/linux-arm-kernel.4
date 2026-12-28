Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EF3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S1q9E3aD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEaRTqgy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3dSRGTQajk5QANHXIAVNV/Z4XZ9COQiX5U3nLm3qwaA=; b=S1q9E3aDq1/vywi3Cdy3GidERx
	EGR1a2XnTKrMaE7E+TJWeHunCkq0lnlJmiTQtPnvS4ug49ESo2juPmjgJopJoc6Y7XdlgrRaC6pTv
	XDGI+qtseAIQjFQw80zlmPfrbjwt0D8rDLPJVLXBANXg9S6IVPbAQtXcMpGKuitbh0VujJkOAJpKh
	ERKIdoEiPv6zCGrbkUXt+8nDz8lr0fecUG29bvXROKOvuzcrfvqekV8JZZHGrVFl3R17FwnH5Kl4P
	gQ5lXp3LUPxZkB30aIzU1ogGUC86SX6V0m2e28R0sy02EHRBC/AdDLiKGqiL6MsWeQrv/g1ghBxpB
	TpNfXvPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi82b-00000001ukR-0ygT;
	Mon, 28 Dec 2026 10:33:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi82V-00000001uiw-3yZG;
	Mon, 28 Dec 2026 10:33:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1C8A4169F;
	Mon, 28 Dec 2026 10:33:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0201F000DD;
	Mon, 28 Dec 2026 10:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798453995;
	bh=3dSRGTQajk5QANHXIAVNV/Z4XZ9COQiX5U3nLm3qwaA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MEaRTqgyOf6YJ1D1w1B91aduWMCF1wRKDI/Zjc6ayoWz1Wan4vuyKZg68jbxNBcxn
	 3vKXeZAZIZw6hXuxiyYeL0OjHd4DLDwlKbOMeoZgJh6posUvespr41PLevurtpVEVK
	 Xa97mSpXiM3lkGf6Oi70+BpMFS8JCEmCcOWjAG1LXncnGdPwu6+OwLkCWCCHWonTUn
	 +tJUgYnJ7Q4NL1eB35n7Z4CmmDVJ+9M83qN9WxNCr89G5DJ+SEr+mfIQ1qnrP/7Mq7
	 UmiG1KN7RvXkha1OcMjxuY7qlp/KeULMDdfwcfd/hO34pTxNS+sHFtKvdJzpJrFUyQ
	 +5aaU2AOcp80Q==
Date: Mon, 28 Dec 2026 11:33:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Brad Fitzpatrick <brad@danga.com>
Cc: David Airlie <airlied@gmail.com>, linux-rockchip@lists.infradead.org, 
	Sandy Huang <hjc@rock-chips.com>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Simona Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org, 
	Andy Yan <andyshrk@163.com>, Maxime Ripard <mripard@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	Damon Ding <damon.ding@rock-chips.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Subject: Re: [PATCH v2 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
Message-ID: <20261228-innocent-defiant-hippo-63cbbc@quoll>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-2-5b0e8bfa7c11@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-2-5b0e8bfa7c11@danga.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 27 Dec 2026 16:14:11 +0000, Brad Fitzpatrick wrote:
> The LTS revision of the NanoPi R3S is distinct hardware from the original
> (FriendlyELEC's comparison shows it gained an HDMI output, a speaker
> interface, and a third button), so it gets its own board compatible
> for the upcoming board dts.
> 
> Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





