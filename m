Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A065606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uJXMOQ8G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raduiBrh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=; b=uJXMOQ8GEeFr8dIasSzckspzwE
	2XPJHSZetrmRj9Bjdv7tNLnMikC0gggmy4n7+3aciHmaZvpNFvs8EoMqc0psjkOFXOQyMuanSpPJB
	Wsb5CJLz9SqFLubfcKLq0237cMX6OdQgc61gA8L8m1T+1/RD4oPY2x4+Boknzzzt7NsD3Q3zIDwCK
	dJl0uo3NAwsHMVJZ2zoOVmOGoRxpFDNAKvDobwtoEiwebuT/zqdOzHCSu68RJN0722BGgmvjm9EdW
	DlMiCd67szV1CFVw4HUeQYE3zgdrXKM2sssMOMHtQwZL+u8nbxBaZou9mvS0bttjj428KCjTU1aYu
	rx9N9Mwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdspt-0000000EdYe-1KEp;
	Wed, 16 Dec 2026 17:30:41 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdspn-0000000EdW7-355L
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:30:39 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-68093fbb824so2006313d50.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442234; cv=none;
        d=google.com; s=arc-20260327;
        b=Jkfnm/nl/ZNouyHEJ14fFSnv31kUJadudchtZCtpZiKDwXmSGd3xTf8CnMioSJvHEg
         C4++bTmNmSm8kwpivgxLadyn1LTSjJcOs1GGCIbdVQPYMRprtPkCXVkuvze6SyGgr12p
         I5BYrZisQN0fKeqn2XSAuK5qlcL4uSmNxmPkxx5RfyNpkWC4omdpkMmVC7ArVgb7aiPU
         rdbTgQOw5h2SGm4Xlo28NOytxn+rZ9ojdmUAjBSox+sW1vSVmQtf/iILHW/NXcNISfqO
         /oRBuDaxvl9GktaL2EvzgprsdgVfjtf5b+f3avShluHo7NCKhv+Jt55E/AhTGpMaHZTL
         hNyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        fh=fJIQubHT10UCwV3j2XOyGh0Rjk2r3nWTZcIDne33ZV4=;
        b=KffWsWemy1RvjNr45sYhqBnkt1hQLKXymkCPiOmoFbDoZfhY8X3oUv8F1ZuwvhneAz
         xfikB3h463U8Ed3aZYq3im+PbmQvaJvOLR5FwZeNyY3fRWoW3R9RRY07rwaEc+MK/ZSb
         YErycQ3O6Zp+m1RxNnXt2OqFSTgcYeDr244wsIKHFr8AcZG9Ty3e4JluR3bf545SKWTX
         g3BdePjMhbPhYv9VyEbAbHVfxz/aM8ZGCLKRsGKeGz6ya/xB4IMzvCKLo0/8E2EyKheZ
         Z3HFbXyFYAJzKv1TTCWqz0TgiyiRl8C078lAphM6mXfL8wgMCtlrVtI8PH8gStOMxFid
         eVtg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442234; x=1798047034; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        b=raduiBrhOnxy9RigeEdMo/vWgW4xgZ2z2m0TNypYwQ/ASB2dy9Dv0AMfK2e++yD1i9
         cLkS4UHn6JSgsnG3OOBkNw2BHeaZ4Kw8S3reItnfQpq6bwOIVSDM6vpoQrFoNnumJyz0
         fRt84Tjek3LpCJ9T+s6nhPowhvSgR278xGSxv9eGLd0tM7clw43lFBlHVpeZ17V6JwZ0
         K5tNE3p0ss1hvMu77v7N9rsV3BG5ki6wsTOUsCKQhBLScPRlef6YWe1MiKbLM0ittsi5
         t3QAQwB3Z7DKb44OmLIojByzUacnkF9c8NshbFcLvLCPNdUgQTnuZD8hAOGqXBZh3uFi
         fGrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442234; x=1798047034;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+bqB8Xze3bndpScpE1+nZODYAECsxAEXgjA7eU7T2Io=;
        b=hURaPC9P+l88Rz+pjMLj46CR9hO/PfbVvn8aewxgmsO7Lmu1n55kvIz+tZ/4TBxEf1
         mv9IKF8FYp2TZFgFs1TKb8M1XvEEH9FN2zSy6nv40h/ljKa37ESZ5kLxB3pYPWS26sdu
         On/DC7U+GojtHdhkdfWnyikBs0fasADg0LpIgzXSW42PnKHznjTLBanYIOWNeWmehst/
         pN6DkqJsw8FGxRutOot/LAhbeoeE2EnJsPAeBsnCAHXst5uussWwnooKkgbFB3ADXMjo
         xwEu2SNzHzU2MhazFqdb9/QNXB3PsgahTtKmVjUaKUxNEAmdtxDMf7o//OONafw1IEIj
         5qzw==
X-Forwarded-Encrypted: i=1; AL+hErFmrCN1fMT8XqxO5IYD0cl49rvo4kglDDy8Ew3tPXBjtd6TttZNUKvHKSjYvhr191cfqUcWxodIdWrOGdc2uNun@lists.infradead.org
X-Gm-Message-State: AB4q+uEgBYrmQvzz//1zbp7baJm7gQcj0tqcvyV526oFxL6attkPPQ5Z
	h4lOlQIYi98P/TMAIqi1cbAgqU6Hate7QCgpRMn/p0O8iVBelNw6HFQ7U4bmEYHhnKuRsNQS7Dq
	RfodLjBSwC0pArwKzWFjCy5t56P+yoYM=
X-Gm-Gg: AZFdTZdQRI/sUElD1k5xglVUZTWKVfmqX2mM2snq1cBxVBV9wkbgvyRgbtlym28xJRq
	s49cQ1Z4p5ZDpm0zlqNmN+xCErbBTQp9cq9tXtxPkVdNW3hwb86vJji6EOhch8BAcf65z/nBpvt
	XqvYritCWhg8c8bK0Kpcm9A7QuhYmqFwqBjWinSmWww5rQY09SfISf/0qC77DoiaYzxYkGTSR+c
	fdvHbnjZND1zFcR3+D5I6vQcETAq8H5h25reiTZ/bzA2XuupY58f7AR6InxICCnJrqqPwXVJT1e
	a/X2S1nvlz8/heeTrlMMpZa6u6S82gNmWBwUP2hvplOax81Ds0lCEM9R84FyYq3Ccevw6XZ0RMc
	HGbKjGxAfo2NrFa9vrQXO1YxDHFkagFZAKBOMmLPW8hD350mjXh35YnznRuc=
X-Received: by 2002:a05:690e:1348:b0:67d:ba77:6efa with SMTP id
 956f58d0204a3-680a5a7cfd2mr1059555d50.59.1797442234222; Wed, 16 Dec 2026
 09:30:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-mtk-ppe-mib-counting-v1-2-ed2b00f6ffc3@gmail.com> <179740248428.3136.3156921193530140172@kernel.org>
In-Reply-To: <179740248428.3136.3156921193530140172@kernel.org>
From: coderbri coderbri <coderbri@gmail.com>
Date: Wed, 16 Dec 2026 12:30:21 -0500
X-Gm-Features: Aa3M54pi_n_HEArMslXWjuQp8V9KIA_WN5OPNnGmZnSwCZhqeZiZSRBRenTyDkY
Message-ID: <CAMpyy8qYQtWjNthRKW0j+OqxT-r-nQkOBy1ZVou=J=mMfKZbdg@mail.gmail.com>
Subject: Re: [PATCH net-next 2/2] net: ethernet: mtk_eth_soc: set MIB counting
 before a PPE entry binds
To: netdev-bot+sashiko@kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_093037_988377_0F55C0FC 
X-CRM114-Status: UNSURE (   8.52  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> With this reordering, which ib1 does mtk_foe_entry_ib2() look at when it
> picks the ib2 word?

[...]

> Would it work to set MIB_CNT in entry's ib2 before the memcpy()?

Yes. With ib1 written after the bit, mtk_foe_entry_ib2() reads the
slot's previous ib1, and a type that puts ib2 elsewhere sends the bit
into another word. v2 sets the bit in the entry before the memcpy(), so
its offset comes from the new entry's type. That is also how MediaTek's
SDK driver stages it. Tested on MT7986: every freshly bound test flow
had the bit set in its ib2 and was counted.

v2:
https://lore.kernel.org/r/20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com

pw-bot: cr

