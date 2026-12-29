Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CA8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dvrYUu1v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS2V4F1d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sMqWojYVyjkY7OlnVdy/cSE4m8490YURTCG7KNRP684=; b=dvrYUu1vn2lnz5wlRePxEycg/M
	OCH0JWpAYexmq70y3NBdsDXx7gAGxZ+asvGIkEYqXrRw49/HEe4ws0auLPua09oaTrBBdDf/UUqH3
	PWjk9XJiX565HPLYCCZo9akiSiJsjX/OD2xyFc68sLemldPrcQWpjQHDLdyJW5lMUgf9nEyxm4pp9
	EkHPKUEOie7j2zbeyz3ZCkuys/tvusT5/wsErHcKH+WADbyRM+WnYMBAmsh/Fkt6BqWhKSzbPCtvl
	JFBLnkbs9cvR66GMH1L0xOvqvOwtNqcKqWSZqIihElF5O0L0t8zB4D5B5tuQ3gR+y5aJ7/asM8oxS
	iJAmloEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiS9s-00000003Zp5-1dsH;
	Tue, 29 Dec 2026 08:02:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiS9r-00000003Zoo-0PQR;
	Tue, 29 Dec 2026 08:02:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2E628612EC;
	Tue, 29 Dec 2026 08:02:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D791F000D9;
	Tue, 29 Dec 2026 08:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531329;
	bh=sMqWojYVyjkY7OlnVdy/cSE4m8490YURTCG7KNRP684=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mS2V4F1daMj8MNDMG4lXXce42UOyI+uxxf64NnVLt8GE3i/CYk8uoRQWRzJkwlM3A
	 ppnpn1UJDKwHVEmWy104tcvxZIKSZlH7h3di8l8sPx5XbGP1QpQlJurAG0MxUELNQH
	 1oXEuM0R+Rmkn3PEmyr7u5qAhPaGzrlt0FhJ4QaSCkBcNxCugauNGM0KPUe3OXwZ7v
	 ZeIgZzY59+AdtOwuYbq0pH1NULp1/kJAPRoLqGS5n4DXE6CQrjSChVPLJ4IEw2DYz3
	 t7qIcbtxXz8LUTqXjqGwb0+tka9OxikzvGYmur2cKf3v/lp9Ur16nZlV7+GASWtM6y
	 94MMTKaPl1AAw==
Date: Tue, 29 Dec 2026 09:02:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Brad Fitzpatrick <brad@danga.com>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
Message-ID: <20261229-shapeless-eagle-of-swiftness-0219ab@quoll>
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
 <20261228-bradfitz-vop2-endpoint-interface-id-v3-2-71187a4b0368@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-bradfitz-vop2-endpoint-interface-id-v3-2-71187a4b0368@danga.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 10:25:49PM +0000, Brad Fitzpatrick wrote:
> The LTS revision of the NanoPi R3S is distinct hardware from the original
> (FriendlyELEC's comparison shows it gained an HDMI output, a speaker
> interface, and a third button), so it gets its own board compatible
> for the upcoming board dts.
> 
> Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> ---

<form letter>
This is a friendly reminder during the review process.

It looks like you received a tag and forgot to add it.

If you do not know the process, here is a short explanation:
Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here. However, there's no
need to repost patches *only* to add the tags. The upstream maintainer
will do that for tags received on the version they apply.

Please read:
https://elixir.bootlin.com/linux/v6.12-rc3/source/Documentation/process/submitting-patches.rst#L577

If a tag was not added on purpose, please state in the patch changelog
or cover letter why and what changed.
</form letter>

Best regards,
Krzysztof


