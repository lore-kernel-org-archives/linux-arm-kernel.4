Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BEF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 05:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qvtKzHJB;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ePksY8ex
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1QdipOktYDrV0twsnDezu+GJvMocLyfmc7equQZf1iU=; b=qvtKzHJB7xtQIJ
	DJMUZn9qVLsVPcpvDFh9KqaFN56CUTFZvnP14SM9pPZ1hV1unVAoluHsTW31tuY8iGaqfE45t3usm
	9HWBfuWulhp4tyfEcdWc6kpUrTrSvBqgB4Ddymi76uOhzlTAJdUXosmD1f/eDIWuuH8zl8g6mr/lc
	xFlhk5zdQcP0TZPVE760+6WFjyf717DZ63hBUhpzR8jqSZsXQCRYzL6l3wUxuoyhIeaHCO22RJkey
	IFCxiNpj0gEPqgm6IV35aV8HBQ8rV+sZMX4QL8us8TvMqYNPf4ipTApvcwxrFGr71LOON0iC6l2MC
	WvCKtTvQ5MC+S3ZtC4BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWpK-0000000DuLL-3In5;
	Thu, 10 Dec 2026 05:36:22 +0000
Received: from mail-pj2-x05.google.com ([2607:f8b0:4864:39::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWpH-0000000DuKR-3qpN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 05:36:21 +0000
Received: by mail-pj2-x05.google.com with SMTP id d9443c01a7336-2f066a193bbso13863475ad.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 21:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796880979; x=1797485779; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1QdipOktYDrV0twsnDezu+GJvMocLyfmc7equQZf1iU=;
        b=ePksY8exC5dA/c7CGGtGDZvvSiw3Jvae7QJO4rK5Nql5tdoyTj/0LnjOWOAupR7yxW
         ii5gTtMAA+R2dabRiJ5yifNfjqi22YZKqwe11ZcDimHHC1gRJrsgkW34OZ+gC1t8PGOW
         ncks/1S3fKH2F8Y9GSeppJkR0mtQDmIx/ep8pxTuBvoJ4G+nwzsKMnGbU/OwrtLoSgsr
         egQDgBfas86n/3E1MBPq68cgIQAap7zIMzcMNWO8feHxfXlQOQ9BySP6dsyDU/TiqJ6u
         pI11Wo+9rBx/+Yf+M84Clsx0/kGfgQjbhQo8VGXdj2GWaNZ1Dx7Sr13PvV/QkECix4He
         ztNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880979; x=1797485779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1QdipOktYDrV0twsnDezu+GJvMocLyfmc7equQZf1iU=;
        b=cpxfdeAp6XYF73iZz6UDv2kEd49/Y4GaA6TgVaSDjvDN5e1Xvl0C5IRAloiBz+IXjt
         K7PPAGPMoyXX4khXJ0yWrgTYNpFeE77RJkqsikO2w4H1b3hKu0JpQEBgJyiokj6I/7S5
         blHJuT3gCPZH26CHuRA+12/ql2Knwf2Y1zRb8ZBL0ywQcTG8pagD6+IuCFtgmi718eV6
         fBPKvyTwDzXE13QJj43cUZeijnphAj+vDVOhIkP3lz5+D298dOj2nQVntspDier44tkb
         tvMApsaTdSuAwWiRryIPULe5ZoJTKpX3RYrtry+SNUCwfDYBXcA3Y1FEiM536/9KbUzm
         erkQ==
X-Forwarded-Encrypted: i=1; AL+hErEbp1yrug6LybIsMF55i73N1oqVXe1iAopieg4GU9z8+rbrWEnDgdMd0awIa/ioibYI9zGFlDS3M0qs0UkNpFqq@lists.infradead.org
X-Gm-Message-State: AB4q+uFHleLhVORyQtAbQs2+ZLVyR4P3XyQAR6IKzbtcS1I3bx1uETiP
	P8wYmy1T10lspod/l9lVIEjD++BCXD/F+KBevLVyo+HeT9TD/h5U7M/kOZA8fXjsBw==
X-Gm-Gg: AZFdTZcGe4QGHYIr+dNGdp+YsFforJCwV/Djr80tw/FS5Twp9vkHOgAtosA6++jTHv4
	QRfpqUk02M8ksbRUfIUbfAWH8ZKO+/LgTv9RoVwnBca09T+OJ9sAqsXuA3dgquRmTXOJGm46wH3
	BrRrlrGiz8gE97FJs0EzWIHkL2gjlSjXEOvrngW4MCu/ygp+6YkjjrSct8gEYnlmUTNAJcEnUyj
	UsMZ/qb2etc5VcP4qgudEhBV9vRWpQpq7sldfA8uuUQsNhCUDmw61opnjk1GX+eWPvxpONvrG3+
	1jX0z8flv/6p7nosCoNLeyiVKjdROoMIeVES5/r36s+1UODB/DytmS9dXG4bm1eHFLr/Tyk07pR
	Fy+c2qdAzkSDt8s8pPr1zpWK7SoIBdIMsAafY1wu9Lwa6kEtLNKBU5hgaT0lWbPqQ+iPHFgojGX
	e/nKf/2dtPujMsvrSIo/Sqgt3rlATw7YMvDaWEGtiwwi8LUCov2t/m6d98RujJqZIloQqZP46xw
	LQqyOkQeJlGMe0+NRBONllWgpuFkTQFEy5MoRQ7l7dC0+x3RKryl5cvEuxW7DVXwC4N/CZ1mjej
	XYbitAP42w4ZffEm+7GUAsJIctuqsdOi73WoILF0S8xXd4LqXtBZ1kX0oLOa3S58Y9vJlH/x+b8
	/zWpVr7NjU8jdo5glORk=
X-Received: by 2002:a17:903:1585:b0:2f0:a113:4e46 with SMTP id d9443c01a7336-2f42c56e27bmr51451915ad.48.1796880978777;
        Wed, 09 Dec 2026 21:36:18 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde68sm30736595ad.52.2026.12.09.21.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:36:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next 2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
Date: Thu, 10 Dec 2026 12:36:13 +0700
Message-ID: <20261210053613.855139-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179687388934.3148.6963013045124008222@kernel.org>
References: <be42fb213842b0e3dab92cfefb8a3a238c559ead.1796744156.git.jjc@jclark.com> <179687388934.3148.6963013045124008222@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_213619_965016_6DF427A5 
X-CRM114-Status: GOOD (  17.83  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Low]
>
> Are these comments accurate?
[...]
> Could the two comments be reworded to match what ts_status_lock actually
> covers?

Yes, I'll fix them in v2.

> [Severity: Medium]
> The only place hw->tx_ts is emptied is dwxgmac2_core_init(), which runs
> from stmmac_hw_setup() on open and resume.
[...]
> Should hw->tx_ts also be reset on these paths, for example wherever the
> TX descriptors are freed and when priv->hwts_tx_en changes?

This is an existing bug: on these paths TX timestamps already get out
of step, with the uncollected ones left in the MAC's TX timestamp FIFO.
This patch doesn't make it worse. Fixing it means changing how the TX
path matches timestamps to packets, which has nothing to do with
external timestamps, so I think it would be better in a separate
patch.

> [Severity: Medium]
>
> When hw->tx_ts is full, this drops the oldest held timestamp. Can that
> attach timestamps to the wrong packets?
[...]
> Would it be better to drop the new capture when the queue is full, as the
> hardware does?

Yes, I'll fix this in v2.

> [Severity: Medium]
>
> This adds a caller of dwxgmac2_timestamp_status() on TX completion, and the
> call is not gated on XGMAC_TSIE.
[...]
> Can it race with a cross-timestamp like this?

As with 1/3, the race is a bug in how stmmac_enable() switches
channels on and off, so I think it would be better in a separate patch.
The cross-timestamp returning success without its snapshot is an
existing bug in smtg_crosststamp(), fixed separately by:

https://lore.kernel.org/netdev/20261209121054.695949-1-jjc@jclark.com/

James

pw-bot: cr

