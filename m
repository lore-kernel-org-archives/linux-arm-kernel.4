Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2DD606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 11:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ua9kVseQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=piuTZn98
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=; b=Ua9kVseQnnmhVK
	j1M3Hlj4SggS+lgMSckv0vlbGDIHKSrih8zEDPU+dgciNApAEOwMvfNMIUNqEuDB4aMvx3N3r44v4
	wHitVu9/ajjlXzZCvWREMCmLLhyHV/xXzuseV4nxcNBkfnOZzHVwbt78FRAGN0gAS3kCaXkwVro9G
	6m3hAAqgU8veml8yn8O3p8DW4idK3UFEACsLveQSXLzChEUhTai73pnrByj9Zs3GCQZWZ4ZfyXxpc
	wdPKTYDQn/AoNhIDZswS+mDFnarf4HPZDgaeHrjxzpY1BH1IVhXFb/6GNAZs1sAa0g88C0du59ejm
	PihDGhbzsDaLryMcj69A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzUl-00000004K1q-16lq;
	Mon, 30 Nov 2026 11:24:31 +0000
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzUi-00000004K0t-0AOG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 11:24:30 +0000
Received: by mail-vk1-xa34.google.com with SMTP id 71dfb90a1353d-5ec20398b05so8547808e0c.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 03:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037867; x=1796642667; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=piuTZn98l9vHVKLnH1vA+FQ087GHbyloLDkXpU5+vkSkw6AJ185Z2WZ2TJol3ZduPO
         hiUbW8JthtkgzIMCmsaib8vkrOzi1t8NS+zK6SGp0KOh/Zxy64zxMhX/nXtMkAcjiqvy
         vtQnpx6FGuIflW1/JD/x4fsyKnfahdnmRVfqUBcUr25ImC/p5Bu0i6ywk5e//m6s62t/
         KsKAvMAb1Lu2jUirAhxFu7lx8t7qXNp4Zb2lRu7n6qf0RVi56Qzdn8/oEZ6ZoPyjnXeu
         oTbU8LzG8/OrqysCosxZodMtJQj+dDhWSRa16wMbDcuqBI+ZLUcJX1H0az8Ky9Geqm5G
         sAHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037867; x=1796642667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=TT+ZIEBBJohN3KLAhuno3avS2fOnb05iv6B0h+zMAFGBSmLf87OKTIlCXhe6FUPaDM
         Sv7E/sF8urU8JAutlUc4Qn1zP+JLgqvXlBxBsYVPycfCp1eI7E9YUPilokHflCXOw154
         HzzAKdLtRj4Ll/VnOvyJgw5TkUk7EgyLq6QUq28qHsHBJyoRd/h1nR6QLK3nByURB+WN
         Rjd8/Z3kIBbDA55meBduvaajV27rSJ0n8bjEjSr7Icv/f3+1jCsA0/lkRzzd94l3P3/E
         5h96JsD6XCKUNYqlZIkp35nKu/D84yvOAlxhsPnE++gOBZ4udm23FEy/Oddp0xp5p1uZ
         PCKA==
X-Forwarded-Encrypted: i=1; AL+hErE3+B2w+9uOfz6jkYHaBTud9KieGNCvMk5CO8XIXP0MyYH4DsPSovieTwRO6JCsCOxlHFeE96+f3I5aZ61Kz8Df@lists.infradead.org
X-Gm-Message-State: APuU4Z9mU1fPp5nbfCRMboQootd8zoybZaSEqyEZQ7xVmSqUkb4IuEMy
	f+iM0QGJCLZJZfQI7xGP79q7ZaiIY+UFsGg5kGDOB/C8nXYL7vxTahTd
X-Gm-Gg: AZFdTZdzPs94n/sWU10NbZlUTN0vzrVomSeSoAo/ILsw9RNIgfN+kfVrdcuc88vAtXv
	Xbk0FNPcNlXTlEgdRJoxMuOTghzJlU0ppMqmUh9XkudKqZ5JtWS736qNtq3VvxJxcmBr8JcloSS
	TPzClYPC82+qYD0Auxvt96iFsMjA30s/Kfq3z+006E1D4+hHDY2oUtKWaXdFaKkMmfzMeVI/He8
	GAVm9HWf4mWKiVKMm/FuDAGrwNEAHcGblzik76V2tTeHqwC4wV+kE6+q+cSykGum177r9N8gWHx
	XWpzslkRMll688CDQhW94jzQjpuBOYib8cCgXu7Nk7FCNN4nrt8Pk9ExOK17s+LJ3uFlppcM+I7
	dG+ZtWKDsnfgUiSa25xI4g3u+BbM2OsmgQRLw6K/MEjUt5jTTUZxH5Ovzpe2wG0b68uj+RAhSRC
	h1n8WnSJlWo73HsR7617UR/MpCItqHcZoM3RXG/b6jRs7d5Gh8TxlXr4iJ0zdQynEw1m5Yge63x
	47AHQeLnK6EHoC5d7PLexjadAsbzGbM+D9Vml8v/2kViEzPt59ULipf2+ok3HE0+2vR8v7QDn8l
	+GJE1p8y3W9Pjv8TjTOgf0Nq5OY4aPTAeitMrCmUQQ58CmmVDDLr4FsOZzh9Uo/VXD2UmUmED1M
	/lfp6GCS8lwDkpn7uNF2OPuqVwNdYuqgn6hWOIn8dgvedndhdTotr5Q9nqoeYse3Y5aku0A==
X-Received: by 2002:a05:6122:4d08:b0:5ea:a1ad:6376 with SMTP id 71dfb90a1353d-5ee8adf13e9mr21512136e0c.1.1796037866718;
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b6641d6sm32480880e0c.17.2026.11.30.03.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon, 30 Nov 2026 08:24:08 -0300
Message-ID: <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-2-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_032428_805793_711F493E 
X-CRM114-Status: GOOD (  12.38  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addition
> to the two PHY reference clocks.

My A733 PHY binding v2 [1] already adds this compatible with the D1
fallback, and Krzysztof acked it. Your patch adds the same compatible
without the fallback and requires a third clock.

On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
left enabled by firmware, so this doesn't establish that the clock
is unnecessary.

Is there a manual reference or a test showing that the PHY needs
this clock explicitly? Could we keep the D1 fallback when combining
the binding changes, if it's still appropriate?

[1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius

