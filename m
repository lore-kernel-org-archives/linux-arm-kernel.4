Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC8B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 09:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lTc+S1jL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRs/IZ6k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5IyArfNArE5x47k/2xeXO3/oPhT9UMqWp/0XvHiI7y0=; b=lTc+S1jLxCBnq0
	ZmGUkyTNepxIQDv3mRFIaaS39eDoIw2GSMdb2KEOH+yNfqytmcTtbLf3ZvzUkMiNSRxtq8POChdli
	hWinjSt1Dp/qIr6FhEl1dEUT4QbK8mDdBKufebXZ0rQgMtHtqsYgKu48Dn7cFqJuYd9ZbqAOsq7k9
	L/Q4bMAiZRR6qPyJDdShTlqPjf4RlhgzaOpvFLnefjF9wM7ZaRYXOhduAoacXy17T8Z3V1PAhG7dL
	JCDwuPoze0pKX9FUJzWJYcF00M1Xkqtky6IibIsccw2ZTGnSXAkeJbBqPAfj0Zk06/g/rwAHunrL3
	Dp9z5qoEGTeUpHxcT6uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfxj-00000004Rhj-0eBR;
	Sun, 13 Dec 2026 09:33:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfxG-00000004RMK-2Pdh
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 09:33:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0AEDC61894;
	Sun, 13 Dec 2026 09:33:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C285F1F01806;
	Sun, 13 Dec 2026 09:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154397;
	bh=5IyArfNArE5x47k/2xeXO3/oPhT9UMqWp/0XvHiI7y0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JRs/IZ6kVunDi88ekgQLYIcEa6M0lTucPhKrxIKUFTktMJWzPj3a/dDYDi9A4mW5i
	 pO8KLQmSTOwyge9jRcMOYvjTv21o+WVU/6gq4QjiNwVVFZh5qQTwiL5+4sB4hr4tKA
	 lvpVqanlISJCFR3S3hcnS/UaE70+p4fO7jxQA3kvE9R4sE88fWzV88Un576/2JfxRw
	 cxoQU9PrN+L0yyt29cEw/GM6x5hTwq359pLAAOa7qvFLL6a7an2/go9eQ0U/yT1Pa/
	 ZjShNPcsKdsM9ShPtXJXLb1PXKCdT2YQ62r6sWjI4q9xbEge8hd1mZvprLLkaNWm+t
	 ENI3V9N9V7MNw==
From: Chen-Yu Tsai <wens@kernel.org>
To: Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Alastair D'Silva <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andre Przywara <andre.przywara@arm.com>, 
 Daniel Golle <daniel@makrotopia.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261130005242.3366676-1-alastair@d-silva.org>
References: <20261130005242.3366676-1-alastair@d-silva.org>
Subject: Re: [PATCH v2] arm64: dts: allwinner: sun60i-a733: Add PCK-600
 power domain controller
Message-Id: <179715439554.448095.2797118508382568931.b4-ty@kernel.org>
Date: Sun, 13 Dec 2026 17:33:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 11:52:42 +1100, Alastair D'Silva wrote:
> Add the PCK-600 power domain controller node to sun60i-a733.dtsi.
> The 0xb000 register window covers the 11 power domains (0x1000 each).
> 
> 

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/1] arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain controller
      https://git.kernel.org/sunxi/linux/c/2f8e02bf2c90

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


