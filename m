Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99AFD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VMH1gVtw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evaXUYa+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TCwAzLmBHBkPS/9Ye+3Kbfqzu0FLQ04+ileEGo+bEmE=; b=VMH1gVtw0sifYhDrLzmc76lJxX
	z4IpBIFIGz3aJEN6xLKEBGr+yVauBE3Xyp5UuiLwIxbOZgHutAII+c3gR6X/cs9yGe82A1l/fEfib
	wmXh4FnHQ5K8lQ1NxVHgDgh/ZXDiDGGCtmKIOwPHgChAI0WpVKqLlLpge9B/FzLbu3LPp7pDFic51
	orxISqFyxQWbFAvQ6lRTkZrHdEaOaPuZ+bpoR07m/H0cy0mLqLGoVRvmAQ1H6rg4tjfeOH9Pa2vMn
	KQqADR8KYOAtN5nltOl/z6rqmkfFso4gjZ/nos4SyRweo8foMPUYD1N7cGLa+dEHjMNbnwvJ/ErVj
	VF4GWJEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUrG-00000009RPv-3Ama;
	Tue, 01 Dec 2026 20:53:50 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUrG-00000009RPp-063n
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:53:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 230B96175B;
	Tue,  1 Dec 2026 20:53:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E36E1F00893;
	Tue,  1 Dec 2026 20:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158428;
	bh=TCwAzLmBHBkPS/9Ye+3Kbfqzu0FLQ04+ileEGo+bEmE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=evaXUYa+5OVlr/Bj+RRd96urXr/oBydqepm41r8XBi0B9T7KUvm4yCZ1N17uFHOKQ
	 U/4V4ckTw0lwvZsSQtBWX6sTVD67gKvZ6wCG/2qNcyd3If5N73+y0l0JjAHm5pBREY
	 V+xscRVCz5GfF/x2BamQWyifqnZKozEZ62wz5aOfmp00Ye8TbFEHnsc7QXJHu4Eyg2
	 WWSpaV/ozb7xrUq83eCSLFrE5CxeNQNJCXI/EkfKdKbtumORfa/9GwYN3jmmgIrIMY
	 9W/s2NasN5f4zjMYXbYQO7uy+FQOCRn1GFMaf2QxlwrYJS0tu92lZ4DI4k0aO5ktLq
	 IWvjAE7paC4gA==
Date: Tue, 1 Dec 2026 14:53:42 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Joy Zou <joy.zou@oss.nxp.com>
Cc: imx@lists.linux.dev, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Sascha Hauer <s.hauer@pengutronix.de>, Jacky Bai <ping.bai@nxp.com>,
	Frank Li <Frank.Li@nxp.com>, Conor Dooley <conor+dt@kernel.org>,
	Ye Li <ye.li@nxp.com>, Peng Fan <peng.fan@nxp.com>,
	linux-arm-kernel@lists.infradead.org,
	Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>
Subject: Re: [PATCH v2 1/3] dt-bindings: arm: fsl: add i.MX937 FRDM board
Message-ID: <179615842234.3869171.12917778925433950083.robh@kernel.org>
References: <20261120-b4-imx937-frdm-v2-0-5e27ceec02df@oss.nxp.com>
 <20261120-b4-imx937-frdm-v2-1-5e27ceec02df@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120-b4-imx937-frdm-v2-1-5e27ceec02df@oss.nxp.com>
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


On Fri, 20 Nov 2026 19:09:48 +0800, Joy Zou wrote:
> Add DT compatible string for NXP i.MX937 FRDM board.
> 
> Most software on the i.MX937 is compatible with the i.MX952
> including SCMI and pinctrl.
> 
> Add the fsl,imx952-frdm compatible string to reuse the existing
> support and avoid code duplication.
> 
> Signed-off-by: Joy Zou <joy.zou@oss.nxp.com>
> ---
> Changes in v2:
> 1. add description explaining why the i.MX952 compatible string is included.
> 2. remove document for imx952-frdm compatible string.
> ---
>  Documentation/devicetree/bindings/arm/fsl.yaml | 7 +++++++
>  1 file changed, 7 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


