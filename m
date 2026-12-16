Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46790606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gJGxWSbT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TF+/uWLf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MXf9ox/cVlHOOtRSd6d3iTx2mB6hjLyl5UneD2bqwoY=; b=gJGxWSbT8Y+kcd
	n9ukhAg65orCP8q+eYu967U2rhoviyIvrJjxN84P3A97aBDNx3W/cSLXnl4s9TUnkwTsnHugvVK7s
	OFVewoWCUp1iZrxNkrk/b9VpdPDO+xJ8D2Y8E/fPGWOm8r2pC0GVRGBraOpn9rUbhnDyNb/VkWDQW
	LgU14/pjhG2lwb9bLFLmAxxaaGE3D1Gnll1+Fty+uQnM67TEW6lsuYyE5/Thxbo5reCZnMdcoSKXa
	3ewe84UVtd3TBEHMiKBx782tmNLtS4uNAhxfsJb8D10yXNsLxpkQgPvdf2bZ83csd3lxFbmtMF5iP
	WWSnIaG4U0A+txUerkxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnOg-0000000DbWE-1TNh;
	Wed, 16 Dec 2026 11:42:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnOR-0000000DbSG-2a4G
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:41:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E491E4092F;
	Wed, 16 Dec 2026 11:41:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53C1E1F01565;
	Wed, 16 Dec 2026 11:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421318;
	bh=MXf9ox/cVlHOOtRSd6d3iTx2mB6hjLyl5UneD2bqwoY=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=TF+/uWLf/3nzYsNBOroY1kfJUuK6uVO2gc6WFmC3AE93k/3kqqmRtpj7oOwk9qTGB
	 YijAQ0I8KHFpZyTOry7dRFxEHGFZY7G83MYAzXTkCT4nqL0FDZhAEnlUjWnQAM6Ip8
	 OBxinVTuHzqk89BJye1Mq3S0MdraIVL5q2DYxnOtbx7VcbebEXmUMkIzQFjsWdURg0
	 vXYrCPXyVW//xguH6zpzry5WHkKGUGD1ZM0Bm66T4sylylsl7yU6lK59tRslVlCIqF
	 nI9OWghozg6d25Fa6A5/C0NR49kVbtDlcBxBYGPEXGrnFoFeDRFJoOvUhYYHYq64AY
	 76prKD+YIc3ww==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
In-Reply-To: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
Subject: Re: (subset) [PATCH] dt-bindings: leds: sun50i-a100: Add Allwinner
 A733 compatible
Message-Id: <179742131468.48655.3111193188580297445.b4-ty@b4>
Date: Wed, 16 Dec 2026 11:41:54 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 22:04:26 +0700, Nguyen Minh Tien wrote:
> The A733 LED controller shares the A523 register interface and can use
> the existing A100 driver. Add its compatible with the A100 fallback.

Applied, thanks!

[1/1] dt-bindings: leds: sun50i-a100: Add Allwinner A733 compatible
      https://git.kernel.org/lee/leds/c/9ca627e352fc

--
Lee Jones [李琼斯]


