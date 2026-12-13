Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4FA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NdaHHNO4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyCAohrz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kIMvCC9nkrtakLMxu0AyjRW3mEKx1lo6HHdA79er8/4=; b=NdaHHNO459tnQJ
	VmDstnzQPSiiOvSU7cKhfitGji7Sz+t0dgsRG4VdL7hTB+5Nl6EkMlxR/Wq2WVAOX3YyTmoeg7cqn
	KE1vS49YCImFiHL1/Ac87mRCvqKopmC8wL2KROvSIWnoHOfH8xAHabH4/7TZ6vhy9VWYiO7GV6feX
	aEfQOONWGR6ypYV4pE6BJi6P09XUXaEl7PfuWjbNmz7jqCRKZRky5ztGyggoZ1Zh7P76/UPakyw6m
	JUdKdWX16uX4z5zGVfyBBaxN8P4CjvZFX/kCjXIs0WciYVSy29F0YBBDHuO45XevTSMMoi2dmeqOJ
	D8DARTm85CJsrh0NAMTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq8p-00000005hTs-1YD6;
	Sun, 13 Dec 2026 20:25:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq8o-00000005hTh-48Uu
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:25:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8015740739;
	Sun, 13 Dec 2026 20:25:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771711F00936;
	Sun, 13 Dec 2026 20:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193554;
	bh=kIMvCC9nkrtakLMxu0AyjRW3mEKx1lo6HHdA79er8/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fyCAohrz9cW+vIjzaLHRn48N2T0eupm4NZHbGO43qgMyBJ7WVyHe1Wf1fAh0D7z89
	 07Bc1Y4Ea8rfu3nx/jQJqSyFcFG3PR+wk3LkBV9MGxh9ixGM3MxQPlPWHaEYvXSznC
	 bFFS8tCnKZS/8x3TNkZQHCftefMP404NBdboBl3NgiQ2SeTuDgqlJ8cG4phdt5C880
	 JbavmVvBxduwOfDUoSmPXw7Q2sxIWxvclNAY227YpsGrPEyNKfOxkqjxtVnmFo4rvU
	 DsAs1qb3ryAuJkbMMaNj8YrNGu2+plcwsdN3qj+dptMhBqZm0tNropvyCIdczLMJrp
	 9KlGBLQNez1VA==
From: Sasha Levin <sashal@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-next@vger.kernel.org
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from the first one that has IRQs
Date: Sun, 13 Dec 2026 15:25:51 -0500
Message-ID: <20261213202551.3974476-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213173918.1574091-1-sashal@kernel.org>
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com> <20261213173918.1574091-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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

On Sun, Dec 13, 2026 at 12:39:17PM -0500, Sasha Levin wrote:
> 88af039582e5 ("Merge branch 'devel' into for-next") resolves the
> conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
> per-controller IRQ register base") in sunxi_irq_base_reg() like this:

One more thing in that merge: allwinner,sun55i-a523-pinctrl.yaml still
has the conflict markers in it. Under input-debounce:

	    $ref: /schemas/types.yaml#/definitions/uint32-array
	<<<<<<< HEAD
	    minItems: 2
	    maxItems: 10
	=======
	    minItems: 1
	    maxItems: 11
	>>>>>>> devel

and in the a523/a733 block under allOf:

	        interrupts:
	<<<<<<< HEAD
	          minItems: 10
	          maxItems: 10
	=======
	          minItems: 11
	          maxItems: 11
	        input-debounce:
	          minItems: 2
	>>>>>>> devel

The file no longer parses, which is the dt_binding_check error in the
kernel test robot report on for-next [1]. It is not a false positive.

The merge made "interrupts" at the top of the file 1 to 10, so I'd
expect the same for input-debounce:

	    minItems: 1
	    maxItems: 10

and for the second one:

	        interrupts:
	          minItems: 10
	          maxItems: 10
	        input-debounce:
	          minItems: 2

With those two the file parses again and is the devel version plus the
three 11 -> 10 changes from f66cf5452334 ("dt-bindings: pinctrl:
sun55i-a523: one interrupt per implemented bank"). I don't have dtschema
here, so I have not run dt_binding_check on it.

[1] https://lore.kernel.org/all/20261213010400.SwAflD9U-lkp@intel.com/

-- 
Thanks,
Sasha

