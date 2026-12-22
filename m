Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31810606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tc0NNx0l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SacKE7vv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+4xZSYCKYGWqgJSa+r0LtlYc0R1C8sQ5Fo0ULZsTGto=; b=tc0NNx0lCXD+wd
	KiVyTiffD8uzrMsAXaVuBu6Q7NcRdVKiqQfdnbUM5a6gkLZOGT3ySiHSykpOAyA2c+8VOr02xff0V
	fANgYC/3TCyqUpbgSqDgu/pBlSVOcnWpZVsl7TnJF3bDBOADGxTs3t9r9KKZp5YoAQl7mSiUi0kf0
	GCosi51UVl+d5mBF/zkR/qQW6Y8bBrQjLEPNpFcmEcBH3q+b0PaI5csApsjBP5Hzk3Vc1B+T/sHRc
	xy+gHNAqrRaNvwfAHCFfSwqKGi66ej8iqr4M9ldDjGjuxr/nJD9izfZpXjDsxg3T1lywmkC8mYXZ3
	zmD1TwQ2c+at6tmPfxMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxMx-0000000AQzR-3ghX;
	Tue, 22 Dec 2026 10:45:23 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxMv-0000000AQyj-3S2s
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:45:23 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so814687a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797936320; x=1798541120; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4xZSYCKYGWqgJSa+r0LtlYc0R1C8sQ5Fo0ULZsTGto=;
        b=SacKE7vvCIj56pE1qpiyVIUqvZ0pVmuhnlCMbQbbWcJL47o0VCPf6IepOoK3KI1iM4
         r2lQAxDyFyMTWYxXVOeYt7ItzQzG81cbxP0ngGcyolEiSQpiOZb1dwVrzfOHWBTNMnde
         IP1MThWQ0momARREXid/8XkHu2FORVd/oIpt1kz/OH2rIEV62W2x6OE1DKGivEdtyQCs
         0I2XwTNpjYef3dH+KcZMTD0vS0vdFebwMDl4fH3+SgfGJMBsfjwI4fTNEAetoCUqCE9A
         QqSC3mB33CTCLJvXev+8/FJ7zpYrQwrPvKxprXSMqGCJr8E2wxD7OJ+8XpJOb+Yli4H0
         guMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936320; x=1798541120;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+4xZSYCKYGWqgJSa+r0LtlYc0R1C8sQ5Fo0ULZsTGto=;
        b=REikmTdtwUH+EPOsIbPXsKVxYYuIQXIUlBS7+rnSDfqyG66aJITFuKslyS5SJxhWBg
         TQqkMd8OBrVYl8d9J0DVvWrNqWE3d/jo7HmXCecueO16klFDx7AyR2kB1vVeCx54jgtU
         GhR4B4ynRusp06s6boOBKtWucNbqKdoTRpnLFK5c5N30nnjhN+4SgTUlA6qj9yMZWvXl
         oM/qg9m6hdhUYDGFEFgD6PwhBamXep+LGigt1/ifAfUcceCziQRIFl4ongta2FDDGttk
         4y0Vzd7uAJs9hCZ78OkujQTr1651rHCqofyHubg7utmMPylbvaJ+VGrzODMlWL0EBRB4
         q3xw==
X-Forwarded-Encrypted: i=1; AL+hErGnDhHb6i6Z/xkx8bQLR9Ut7e6+WWBEw4VcA2LkvJ8o4mpv7OLUg75AheGiUIj+rruPoAPix+YKumKQh1uBNpw9@lists.infradead.org
X-Gm-Message-State: AB4q+uGkwMUs4nxSx3dca1Y2xZa6Qff7L0C8/kt8vmFpP469TljFm0l7
	0Rej6KZrceFlj93nhyU1FfJ+vzgXF7ypAmCAZLka5bdZdtia0EuwyEfq
X-Gm-Gg: AZFdTZeLpA2H4sIvxTZ+7LTf4eK5/zLlWd4QI/O10y9WQXsCauGd2QOhcvFEM2HRLwk
	lEp3uDCyW6xz1yJID6KOq8sKmlg0Y3IICElsuHcvi/YUE+aTATy9vu2eHLDF96aMzC4MH/yAlG8
	uci/FWRdpU4DlOGQNUBau6FoklipvknR5z9wVipEHoIK0IjuBZQhr8b/tbsZm0fuNoyRkNzYAD7
	BBGgXy4vzKTgGQACvor+fJTiKgUV/720WOXBOI+2EtwUoJdILTG58X6qB97DWga1f4SL2A0tlT9
	r/G4iABkmSyldn1iZPcMCSLd3TW468XwrsPyxNTlp7d/6XSiW2kkCg+c8mXxDbVLZXgpx0uc8w1
	qL9M9DDHP+gyRlTO7UiSZ8F+EXu7LbXcCr1Y3QdQJm9eFd3k19XHX1H31DNk5TZOesiq7zFWPKv
	/XdLpyK9daBXftaiw41YThYHe3TSrehNkwsZ3wR3/0GTnVz+C2dmjdn0T6m8TbirmRX84Cq8GgG
	bS9B2gvXZqBwNWi0VUbIx0tKNTQcvJi1rHapJ+Ukh7CKGsQEhdJ+oFp2t08RhSNzkNeON1mNiQE
	37iHsApXs40kgQBJI/iuEs7XCGHGQ5H0uUaHN2KLT2Kv4WP9pG0UV/bG5vcU
X-Received: by 2002:a05:6402:c50f:10b0:6ba:1f74:ba6b with SMTP id 4fb4d7f45d1cf-6d300559067mr657587a12.36.1797936319324;
        Tue, 22 Dec 2026 02:45:19 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:caa3:62ff:fee9:5900])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce448267e3sm2732670a12.22.2026.12.22.02.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:45:17 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: stefandoesinger@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org
Subject: Re: [PATCH v2 00/24] ARM: zte: Add support for Sanechips ZX279128S and ZTE ZXHN H3600
Date: Tue, 22 Dec 2026 11:45:16 +0100
Message-Id: <20261222104516.1868934-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261214074718.1278248-1-ghahramani.navid@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <20261106190828.3823287-1-isasmendi.agus@gmail.com> <taToYWqTRsyGXzOXNcd5Qw@gmail.com> <20261110153522.1620088-1-isasmendi.agus@gmail.com> <20261113003635.3664249-1-ghahramani.navid@gmail.com> <20261119103738.3525992-1-isasmendi.agus@gmail.com> <20261214074718.1278248-1-ghahramani.navid@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_024521_869815_01FCDDF5 
X-CRM114-Status: GOOD (  20.16  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Navid,

Sorry to hear about your unit, and thanks for testing the BMU fix.

On Mon, Dec 14, 2026 at 07:47, Navid Ghahremani wrote:
> For mainline the writes need a home. Do you know which block sits at
> 0x00a20000? If it belongs to the PCIe side, the host driver could do
> them when the node is dma-coherent.

I have no documentation for it.  From the values, it looks like bus
configuration: 0x80/0x84 are a window over the DDR, and 0x78/0x88 look
like cache attribute overrides, one byte per master or group of
masters.  With them set, that DMA seems to go through the ACP.

I don't think it belongs to the PCIe side.  The WLAN ring of the switch
becomes coherent with the same setting, and when I cleared the
attribute bytes one at a time, the byte that PCIe0 needs was also the
one that changed the ring.  So it would be odd for the PCIe driver to
own it, and it has to be set before any of these devices does DMA.

I put the writes in init_machine in mach-zte, with a small DT node for
the block, like mach-mvebu does for its coherency fabric.  If Arnd or
Stefan prefer another place, that is easy to move.

> > I can send it to you.
>
> Yes please.

I'll send you both privately, since the lock is only meant for your
OpenWrt PR: the lock first and the coherent writes on top, so you can
test them in that order.  I saw in your other mail that the coherent
setup already works on your unit with the L2 off.  If it also works
with the L2 on and the lock, those patches can go to the list later.

Thanks for the review of the offload RFC too, I'll answer it there.

Agustin

