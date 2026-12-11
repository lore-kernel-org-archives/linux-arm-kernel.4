Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EAA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fcWqlLTH;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=GuSj7s3C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5JPpFY0hECrEe9mCnFOBWYTmJnbrH34kIgbOGhGkD9I=; b=fcWqlLTH4iYKui
	0Dl75bOAXyCt6nyZIayUiJT6s/JXaf903K/UwIqaVt5YCbE9tG//DsFDbimvaRelZ5fpiKn4W6QTg
	hrBottsW6Z9umnCGmDB55zASrC04/Lq2j5i7gJqvaPCFYeF2PQtK9AMN5ddwWjulYBsYp02G3yAoq
	91kATEGz9r7KRGXz7Rk1pp0CIbykx0MRqfr1z1MEzU1wVn5t7+JMI9iAmh5zIepQuyRAO2yA7DAe4
	7D1zJ7sCTpKPlB61x4nsM1pkk+w7/5ahsjykVbaPMjRlnav+3z2WF1gmEj0x1X+V45MuodNsxP7CQ
	TrAEdzAY98PcuZU4NnZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8ro-000000024Hk-2YPs;
	Fri, 11 Dec 2026 22:13:28 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8rm-000000024HN-1zSp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:13:27 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 0B1E54015B;
	Sat, 12 Dec 2026 09:13:14 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797027194;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5JPpFY0hECrEe9mCnFOBWYTmJnbrH34kIgbOGhGkD9I=;
	b=GuSj7s3CWmjbotTSuxNRwU+lFuII6ZiHaLJXzoLW28MMb9wpGfAkmPHkO4c6AjLsaoDIwD
	kTFYGFkMmukTA6IFTkLVtRdSBsd8FPbQ6hJkIa/r3GVKIKxn9shYhKGM/N/+7WlzM3K0Pi
	kQHF1FiSdoGpxU76d40hUMv3OhSUYDX5+Z/KcEi5e48Z9BjV1xlKK0PgzQExpezzZhgBbL
	sqNQbVskGmW+ke0uVwAgHiRVelzN5tsPt77O+xuThL9E+03erKFtpwdTtrimD5KpMf2B6V
	6HW0Li50Ql+tHfkaAA6fKSWt+XSFlRrgrlDU5Fru7vWXsb5QRRsSAhMgpb2sZw==
X-GPT-Reason: This is a legitimate personal/professional correspondence.
	The email is a direct reply to a technical discussion regarding
	a Linux kernel patch (dt-bindings), and the sender's domain (d-silva.org)
	matches the recipient's personal domain (alastair@d-silva.org),
	indicating a trusted, established communication channel. There
	are no phishing indicators, no marketing content, no external links,
	and no urgency tactics; it follows a standard technical peer-to-peer
	workflow.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Daniel Golle <daniel@makrotopia.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 2/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add A733 MSI-Lite0 clocks
Date: Sat, 12 Dec 2026 09:13:13 +1100
Message-ID: <20261211221313.1154022-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207205542.GA3317366-robh@kernel.org>
References: <20261130013002.3513695-1-alastair@d-silva.org> <20261130013002.3513695-3-alastair@d-silva.org> <20261207205542.GA3317366-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_141326_799265_2FEFA325 
X-CRM114-Status: GOOD (  12.29  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob,

On Mon, Dec 07, 2026 at 02:55:42PM -0600, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 12:29:57PM +1100, Alastair D'Silva wrote:
> > On the Allwinner A733 SoC, GMAC0 sits behind the shared MSI-Lite0 bus
> > fabric, which is gated by ahb-msi-lite0 and mbus-msi-lite0. Without
> > consumers holding references to these gates, clk_disable_unused() shuts
> > down the shared fabric and breaks GMAC0 link-up and DMA.
> > 
> > Allow ahb-msi-lite0 and mbus-msi-lite0 as additional clocks on
> > allwinner,sun60i-a733-gmac210 so masters behind MSI-Lite0 can reference
> > them directly instead of marking the clocks critical in the CCU driver.
> 
> As mentioned elsewhere, these look like bus/interconnect clocks, not 
> clocks that go to the h/w block.

We originally asked to mark ahb-msi-lite0 and mbus-msi-lite0 as
CLK_IS_CRITICAL in ccu-sun60i-a733.c, but received pushback on keeping
them enabled unconditionally in the CCU driver.

The A733 has no interconnect driver yet. Would wrapping GMAC0 (and any
other masters behind MSI-Lite0) in a "simple-pm-bus" node that holds
<&ccu CLK_AHB_MSI_LITE0> and <&ccu CLK_MBUS_MSI_LITE0> be acceptable?

For context, the in-flight A733 USB2 and USB3 bindings (not yet
accepted) currently list <&ccu CLK_MBUS_MSI_LITE2> directly in the
peripheral clocks. We can align those too if simple-pm-bus (or another
bus/interconnect binding) is preferred.

Alastair

