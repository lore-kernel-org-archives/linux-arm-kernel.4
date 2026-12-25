Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE020606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 14:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KmbbrBva;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVt5KsnS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=; b=KmbbrBvaeRqBzd
	neKUpAz+AX+LhV12szzLsOFKEv+C5ECnGL4MrTXPjw6xfVaowGbqP+gQ+ks9DVzny+an0JMdmDHVL
	B4GXxQ/Wej9bx8zyElUGuEdic8eHRPN7OXhzhxdnULa5IAIPYgC9BlEzVmuY07LKEdqXObaXsJ5ld
	LrxIygwrMILz4RXsDRiyfGyaD5F9F4swtusEQ/HOIAOGG8KV9OpRK6lu9+FwiD7ZVD/GEF1Y8xQXF
	y6DG8oy7CEw6OfdfqLIOMg83rNkvS4MK6SziySfwitwIQXML9PolZ7wc1pR3Cj0ph/6Eql47tmY+u
	MjhNEyAxT3dX/VuzZMVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6jD-0000000GSYL-3nzr;
	Fri, 25 Dec 2026 14:57:07 +0000
Received: from mail-dy2-x0a.google.com ([2607:f8b0:4864:36::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh6jB-0000000GSXd-1AMD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 14:57:07 +0000
Received: by mail-dy2-x0a.google.com with SMTP id 5a478bee46e88-38a757dabf8so1262785eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 06:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210624; x=1798815424; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
        b=EVt5KsnSQYekvHCqtSgwoZVoluRyweMJBHhzsXewOeVOmLvXxdl2bSieaxaKCmS1Dq
         2e60ODXE0XhHDSRrMfFPTYzGzuYVHat7iOYW6EA7lQvjJjaoAIcfcF7/VLylHT+MMiBY
         9MbtYgmrMW2BRWrX/hiR7YsUbfZUD/wVEJfi4XPiEiyeeai/RCg/h9vv84W6ukdshG+w
         3f6DvJWkY1TXXSeUipmiTUPK4UpzmVQVAIb3dZfgE2jcmSupWUK5nNcktmkp1lepw+Yy
         fLi+5BEG1kh8TAOssFPBQBuD3kHpvN/RJH8rha/yw7RI4pNFTbZ+UY//LriOxnpTbwSy
         CmRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210624; x=1798815424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LN+y7pN2yA8sLI+sDY3G3W1mVnp5H8TWu7xX/k6xDO8=;
        b=UKizmQL8F7r9E4y6FsS2wUKcoXsot9uHIPsPccmWLkzjNHA7LGr3YtTvmXvGk0D8lC
         vLjRYvwrfjSQV+EAlAnHPd/ttJ6a5JI4Jtysg8emRn3LGnvWlFz1iDLFgai8S/jKpYgC
         AxI+veGk2h1oS2CL3/xzPgiiTLTpzKVoSezapLafa9kpnZ4XTp5KTLlW+3fdIPgnhiKQ
         frMRxocQOKX1LhfxI4tSLvIP87RW59pfv9atr25Rc5EfLzTeiO3LTTsVVQ6a2prVZA8B
         7LQ9gVXcrw8kgkht2ZK48RoZfU9nddmyBY5RX1hykraoDE3KBWAcn9PWn6gJ3W23FeoN
         ETzA==
X-Forwarded-Encrypted: i=1; AL+hErHJMCrtlafQbFtsHgwa+yLj51Apz0k+ejTe0yhXXk0idtAgrawG/wfWrebx6C6h9BCQsaeib3zsNvH2NijNOZ+f@lists.infradead.org
X-Gm-Message-State: AB4q+uFdKU2etObQDvMY83rnN8Wu6uTylGA/K1kM60IoUJ+PugKrzSrt
	7Qwl+Hb8gB4OW6K/U/kPmyt/M9sNXDVLgA9QWyWqzRUyVUQRosHZUvxX
X-Gm-Gg: AZFdTZdyDdoldT+jMr5Msa4Au57YUOgO8ZHrXKzgXVWZuHj2JlZ13xAdH98AyQQABri
	O1JCRup31Q+gW8HUioE0iUD47bZYEmv1RePwGBoZX6WZVavqBQs9+NdgWSOM/jCxS8PWSNHQyE8
	bYrqa39NSXL18x8grExQzbCS3vK6q9F5kguLdguv5s+vyuWl2obIfZy7NZ5/eiJLV7mzuVD/vwz
	rQ2w3J0kQs60jEpvTnaqFALsaKmLNIMcOn1Uq8fb58m5VmPHmQgSYHZaRxhqKk/gdtp07IyURe5
	HEd9vCQ+lRXcxRx5xS1NwAlGCOEBuu7D8Qcr4H5c1ryWu4xsjXIg9gk8wSVLuzTtLjjdYfCb522
	l+8sYdk2mYjKvXnXdf053PX9InntU3AzrtwRIiQiTSdmEUQz7I9T1mvSC6WT+Tu4mhKCB2Pr/qq
	cLkv5Bg390spCKGz6G1T7lDukdH517+GmZfxF5n7div6xByiUNE7Jq2kRGA4vGEuGCmvDeu8Do7
	iIbnOxKj2iMgei+AmWKZVVLlHxNMZo8hPvs6tUL9quMPHYyhxRzL4503XxXoakMYT6SZd605GA5
	2JEN+Aq6uIfnC79zs31v/tvWiyB+ua4OaEI29g/sDkhmGQgfVTU9XUKVz+6phCKaE38RTfpOd7Y
	v
X-Received: by 2002:a05:7300:434b:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38b27831528mr16352472eec.18.1798210623678;
        Fri, 25 Dec 2026 06:57:03 -0800 (PST)
Received: from server.lan ([103.213.4.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm58724035eec.4.2026.12.25.06.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:57:03 -0800 (PST)
From: Coia Prant <coiaprant@gmail.com>
To: heiko@sntech.de
Cc: andrew@lunn.ch,
	bigfoot@classfun.cn,
	coiaprant@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	frank-w@public-files.de,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	pgwipeout@gmail.com,
	robh@kernel.org
Subject: Re: (subset) [PATCH v3 0/6] arm64: dts: rockchip: fix GMAC clocks and USB OTG power on RK3568 boards
Date: Fri, 25 Dec 2026 22:56:50 +0800
Message-ID: <20261225145649.3883587-2-coiaprant@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179538782477.3150822.9311810146574826911.b4-ty@b4>
References: <179538782477.3150822.9311810146574826911.b4-ty@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_065705_319638_36F08E56 
X-CRM114-Status: UNSURE (   8.30  )
X-CRM114-Notice: Please train this message.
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

Hi Heiko,

Thanks for applying the series.

I noticed that patch 5 ("arm64: dts: rockchip: fix USB OTG power on Photonicat in battery mode") was not included in the applied subset.

Could you share your thoughts on that patch? If there are any concerns or changes you'd like to see, I'd be happy to update it accordingly.

Thanks!

Best regards,
Coia Prant

