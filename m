Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F46606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YkzWLMMB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TCiKKtN8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=; b=YkzWLMMBKEoHzF
	jUk3m1rTTxcycm/xOPEcWBKaZw0SlSkcAGPD6iwVTMx4LvPfdLCx9UoypLW6YqX4o/Sq5e6uzrUKg
	0VelcgHUxwApJHwM+qhd3HZcAvhCh9TO7gL2C1dFJB1F10em8/ERlNyUybCTRteCtLpyNsO/PyEIT
	XV5k7wGmKnWSoILxp72eiWe6L5E7pRGbIhgsHMbka/TR62ki8gSmc+SedCzkXDpPt44uMsEg1IU5d
	rMAovNTvJghr6lIOiq3B+kRI7VNkv1M2eqROiuvYp9Vd4UywQznUIvAaSeCxc66ljPKZCodhOspRQ
	Dnp0O6XiEFy1c/s7D9hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyV8-00000000WrB-28mZ;
	Fri, 11 Dec 2026 11:09:22 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyV5-00000000WqB-3Vkl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:09:21 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-3874cf36e63so1121035eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 03:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987358; x=1797592158; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=TCiKKtN8plVMOGCq9Wuf3Q1RSI6Rdv8XIbN1Q2sTf7swOrPCpZvbXzY4UOkfPK4I2m
         QaLKql9+37T3iXhRUJn7zh3ByGP5D6tyEjebPGpzXaT9XmniCT0BBWCc/xzcrhVTPm+K
         uIEDprYF4TVes0NjmLvGns+cRNkYQe59Nh7sn5wpUICwhdvOzcphLj1tM0xUVpVJmjRh
         7EMWtkQ3W1LPLTS52nckhyhJp4uI8ssXk0TfdxHYkogP/vVDMHte09mpaeh3VmL0H3iA
         Dv8e5Gse6CybfcNBPiUfIRm6+Rh4K5L3NRmqQ4KtHGr8JS6kY56SZXDfoysO4EPduOTR
         8CwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987358; x=1797592158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=bGzIDjhUnimIfL1XJGoSUxoYrIFUE6wUzudMl5i98IZDq8H6qg6/m9lHgnnA0YbNVg
         f13R97je0N1Vv/ARlY896mAUPuFMP8tawgiVdZLvSP+OxSB3DcUkTwG7Wl8bZ1cEbUGi
         xHDTUC7CGqJ8GDU7rD74uCAFUAN2Z7gr2C2ocjBb4CfWQcittKWzQ1XN2miMBmGxm79a
         vBDnmT4qPM1DORzylYx06A7D5eVtOGieoWcOiZhO2KQMy6q6e0eNAV0JylZt83HOk6e0
         LPAJ6tf+8lJdvSE8wC3XpscBNFrg65zbqp0WWIX0K/E1Ex3EGZA/8ds6ePzhsxrmi6fZ
         37fw==
X-Forwarded-Encrypted: i=1; AL+hErFX/BzdOhEGWYIJUFcQOJZkM/J3CKnFOjTwGKL6zjK919e069SE7dQJeczx00HMOyFl2J+big1NPmnq1qiYqrd4@lists.infradead.org
X-Gm-Message-State: AB4q+uEyhhkhd5tglGFSpxfxuI1EymVS7cn+HAe3NOOS3kyEJ/PkvyWr
	NJQhT560GNkRzlItbFwjPNUEIXLufEfqmAidBJsWUxWwcgFrCiutNjad
X-Gm-Gg: AZFdTZcZOsIoF3gtp+LhYCHnKavEyF+oFp3WHdErFh7vCc/vQf2md3UK8xgN6o1Cse+
	5wu84EGKsrEabSgMOvIsZaxz/MAfPRnBicpJeGI00vS3I9qtZ5Hr+jR1zPD3Vl4kfP/EyIPkAos
	HnaI7OlWtE8FasIXV/CcO+khsJoX8ITLv214jizCNV28MMFLJuCo8D2q6M6mK7xGKhoRVpw2J0u
	udJimMHJ/gwQuecV6B4AGqsuvyVej9iuYaA76UiOwile3fh/zeWT/MIKHreMihvhTDnSbVGfOJA
	rXVP0N6xpoMSheLIPMrnV7NhgEveUiqZwo6741rQ6tU/KHaXmuPkmOWZgpqntWyx11BqdxHyYDI
	qR/AxkqbV0XnQW22KEuo1Sbb+dVSOnqaLczCOHMWmsqZy61g4rQIERqtMLIcoS/Hl6rXaRLmw1v
	9MiQ+vImsHTeu3pg9471BDceaE0uPCWwISIt4DfduLOrmNLFr7f+ZnHyajUBT8DoZRVuWfzJnLd
	gtgVzM4AF0+3Lgi6GUBzTmsLhRU1hempzx29P2NCPx1c41ykM0wVwBGwVf/GVDj2FfKbly5gtJW
	V+f1Mnyup0aX1e2nm2Oj9D4Ivw5+5h5geNn6MqDsMDr/CNAK+9qUBvNN1dXEa188qrENvDtEyQR
	B93Q0Lp5yRBPQDnGLFzNScDsp55/R+1rPFz+qBY+cXGqAaTV4
X-Received: by 2002:a05:7300:6ca8:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-389e36aeff1mr1924423eec.38.1796987358272;
        Fri, 11 Dec 2026 03:09:18 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:2ed2:6e68:e959:a3ff])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf8dsm4784494eec.4.2026.12.11.03.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:09:17 -0800 (PST)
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
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Fri, 11 Dec 2026 08:09:02 -0300
Message-ID: <20261211110903.39412-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org> <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com> <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_030919_868526_74BF38EF 
X-CRM114-Status: GOOD (  10.29  )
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

Hi Alastair,

On Fri, Dec 11, 2026 at 09:17:38PM +1100, Alastair D'Silva wrote:
> Thanks, I have rebased v3 onto your v4 PHY series and kept the
> standalone "allwinner,sun60i-a733-usb-phy" compatible with the three
> clocks.

Thanks for the rebase, and sorry for the noise. I was testing
against Enzo's v3, which still used three interrupt cells.
Good to know v7 passes without warnings.

Thanks,
Vinicius

