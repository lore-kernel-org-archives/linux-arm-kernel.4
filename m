Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFD0606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f3GhJh9v;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GiMVXmPJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ps/JGSYNNG+nQMrC38xQscq/Wtp/r1ehe/yf+DnEdwU=; b=f3GhJh9v8Zdjpu
	AYgLCVAu+7/KAGJB4sc5j4u4IYYO6iWAVu2vdLOw5MX6OhqmnvbLOEToEXX7mvyJDlRvYQyG/REu3
	eQkzuJsfDdinrflijmx0nCzMemHoyUoW6oXLCklwBM1/KBlhJ8g1gsyPJ4A4cL/kjZItf/UKerLUm
	k7zbKduLF57QHGDcG3KPDTUZHWNLoABeQASUMJy+BxRJYdC2CM6asFSjTf5J2p+pAiJcF7s4ONaVN
	920YHQWRrRFLTK8FBUtYtrUGpmEeChk7MBGaju60f+4w2OI3VQ6Upd2SCteE0ZNrVeBUhLQQJaHVG
	diPEU3RCiebqDKV5zBNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6Bz-00000005b1j-2ans;
	Sun, 20 Dec 2026 01:58:31 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6Br-00000005b0C-0oSP
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:58:24 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso2032888a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797731902; x=1798336702; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ps/JGSYNNG+nQMrC38xQscq/Wtp/r1ehe/yf+DnEdwU=;
        b=GiMVXmPJH9hR+sHbSAL/KB5MHmt99RXonj6b9wqTrc9hBAKitcAOaFI0VAd/hgtuxD
         zmQEh5pNO2kxyk8wM/TEPwAJNaAcSAgOngIYocAu0xyveOQh+NyOtd1/mSC5KI3s6iH3
         eC3dAl/0q72WQTw1OCR0FmJEhwFszUklRzQf/Dy7HqHHOeA1ZYx1Uqt8kHKQmAqNUIPc
         4puwcaOhwVz0VIM7Bt93KbVNpuGzylgnK5gjN6FlXDCaYT0QormG+DebL0oQm+5f6gBU
         YNCOC0EGXuS+89xYFAZ4gtnEzpydTPa/li5rF2xNune41F4499Ws8yySBxfIf8MHGYCk
         hKlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731902; x=1798336702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ps/JGSYNNG+nQMrC38xQscq/Wtp/r1ehe/yf+DnEdwU=;
        b=WB7BxhCbWTJsAUUcCavpWvXeDaPfL9osJx0q1Sn6tdSbjGhKAP2g+EjwSlxT7qhhv3
         QHsCiUJmYYO3LMmC1JiODQHSq4izdFtsch1TcW69ugFkpXZ1w7Z24MIqBybNTp9UvxCP
         mdCg7lMRlH0ny7bOBYyG1x/xbjE6rwauxZ0fSDAM5feKBgN7j3iqLFm2yJt6l9mBIf6Z
         2LV1lJ7mTfvigmIJOT1r/oVqcBbzCzdYzVHNcYlDfy3Vnj2RTdEqMyqWzD4Z7r0xibW+
         GI0pkwIc1F0TSjFBGOSAzKJgAQQxHSuH4H141/Ze2lsVwbHdjNLiZrS34Pif4pARWpqv
         nZCg==
X-Forwarded-Encrypted: i=1; AL+hErGsULJX2IbNRDv9qtEKqZzGdRqb4zk/aZCFDwwE6qjecd9WK4TSwW2IwFiADLqupankc8wSe/gean6R2GhGWoY/@lists.infradead.org
X-Gm-Message-State: AB4q+uHI290sc4Qf98eR9TzlDIY5RtBlqWTv8yUgGkr3guYAplHHmMTs
	2ZTkbj3xszaiF6OoTgghrdSPwm60EsMN9A8fEeV4oKFsCjG7lXUittjqUB2OSv2Naw==
X-Gm-Gg: AZFdTZclSLvuX6m7XWIQCZaGPnaTu2XzOYkXuU73FgyXzoe/E0oeXK7phWhEB0iUlot
	t7drXxscCyT6xH99lmaMQ1rUNRNwQ6LbI/matuJzPCMeqNRHotmPS5l1SBLS68jg4Y5ZBoS8liG
	+rh73Xz25XkMqg802/nKDVM9hJ8Dig58MFcPshiwURYgX4T8DMi/o+VNR3k7BZgfZ0ixBFI8SEF
	Vh6MESHqLwCRKfA6ku+koOBOcWejw+M0OTXnB3Xdx0998jlJk+P+P1M15wmb3jypkeUFegdPFmu
	GltTJI4G81jeBVhBVjGkdfeGaT0LfUacS7ixNPEquPBqbcvIme+EEuKYecUqLuOYSCSKHCi1X98
	qgY+/zCTYA+55pE4KZWH5nOX6IdSkwcGIk2yKWCwVgoACUt8+nWVF8B/lgvpoyOPfd0GRUkH9ov
	dcZR1X/qMj0uCDmqfZakc/rcB2TeIeStl8iO0rFOLMjvaSEjp2M1Ie/lzmP+XbmBeIZB3PwJBr0
	d1A23u1SVtKA/7huyNZoBUoKS1G+TrvS7LEXq4X1sYqCKXdHevdEUOn5/YHBuv3Bqq+y/EmdXfw
	6smmw6vHwWkrtd1PEu9QC+SL4izDAMoHG2CHFK4SVVngX9Xah7ItpAJEp1GgOUDe4Kt89dS57b6
	NFAd3ylxi7+bW0IyxksCm6yqmGNp75YuhQe/VrLA=
X-Received: by 2002:a05:6a21:3291:b0:42e:2ca5:8bbb with SMTP id adf61e73a8af0-42e2ca58fb3mr257799637.51.1797731902188;
        Sat, 19 Dec 2026 17:58:22 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm2469360a12.19.2026.12.19.17.58.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:58:21 -0800 (PST)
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
Subject: Re: [PATCH net-next v2 2/3] net: stmmac: xgmac: collect TX timestamps in the timestamp interrupt handler
Date: Sun, 20 Dec 2026 08:58:15 +0700
Message-ID: <20261220015815.1754035-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179772744516.3147.10897384623152776659@kernel.org>
References: <895f5d21fd82e348787a37c901bf5d3cd098f873.1797505982.git.jjc@jclark.com> <179772744516.3147.10897384623152776659@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_175823_242796_749808DE 
X-CRM114-Status: UNSURE (   7.33  )
X-CRM114-Notice: Please train this message.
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

> [Severity: Medium]
> Does the locking actually enforce the exclusion this comment describes?
[...]
> Is something else expected to keep STMMAC_FLAG_EXT_SNAPSHOT_EN and PTP_ACR
> stable while dwxgmac2_timestamp_status() drains the snapshot FIFO?

No, nothing else keeps STMMAC_FLAG_EXT_SNAPSHOT_EN and PTP_ACR stable
while the snapshots are read. As with 1/3, this is the same bug in how
stmmac_enable() switches channels on and off, so I think it is better
done as a separate patch.

James

