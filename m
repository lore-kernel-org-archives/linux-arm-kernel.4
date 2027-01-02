Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE271606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 00:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=34V3Jcgr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGQJxZA+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=; b=34V3Jcgrrz7ufvbBYunt8s84tW
	MXKsOVW4AcTZPKIzZlGnqZtcnDETzg22eTFvHqzQAlWP+HwcCAd5pnPATUYA5ZgANmy5LvD2HdFQL
	Xmy72G3Vq6Xjz6VJBrsltFQcxvs6nB4LvsEx6US8/3IyZOvomzQ33eCFKrU9lrteoLHZiTddib43e
	Frmsicwl89233z7HLOUmFb12rLAqRYCiYukLYDKkXjFzxfT3BasuwzeDEqXMDrXcf8Pn2HKQmtEQd
	hFhHregyeTtw+PHsHthFvPwUQxludb05A35GGhgOOhIsVT2txSbnVp0y2rLgJKKYMcEVl3lSTOCv7
	uyUcVfSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjnQt-000000021vq-27DM;
	Sat, 02 Jan 2027 00:57:19 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjnQr-000000021vC-0WqA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 00:57:18 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7982805f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 16:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798851435; x=1799456235; darn=lists.infradead.org;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=UGQJxZA+HwIWGfYKGjjNuSJZ4KKhhRvlKMkqIEpqyXtBn05NlJOky24CBqZAq4Ry1V
         BEX9H/eLiZQobDLR5b0tyb6iyxNobOCKgwQcLAiHNwvZ4vmHljtCpDFTWgjTwngyo3/t
         22Y1mILE7Qf8okSRO2FjfnN/NtGRA3Imz2z9nCnIDcM9cjfAiJCElnUNns5d3HwSiLco
         lPZQf8ak8wackuTfn5yaAf0OXreEtXUXGG9EsYsY2PiPj2ks1mZLpgJf8UE6+SBcPiwA
         A8BwW2XmLvo0htDoTDB7CiL6Y1fQs3Z7ODrhsj6FdKQUrcVcao5ELxOeDfHGmmWjTOys
         eNpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798851435; x=1799456235;
        h=message-id:date:content-transfer-encoding:content-type:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tttmDUv8MC3qC5sMCCwDeDngsCMXHV05+OS54elRaR4=;
        b=vgdlMVJXt97koZ1u29V7Dl9Qn6vBQHzb9bA7aRFgcYgjD4hpaSDgarFOuQ9zk6kdQB
         NceMDAWVA5nX6TCDWLWr+e+NKVVj29govnqhBzQJ0eQ8poWiug9Xb6eus4UFb4D3HQAV
         1deSSULWWS0gq5hvXdjNnIDb2fkvECShQb53e6exSOJG3Sq0Gk4/HPKknvkPQetbZyEi
         KFaTe2YTlR8rrhiWCvB0/gLoLMOGb5GsxE1iq66GPibwJeQ5cmWqvag1YG1ri03UY3SH
         IixwVD8enw8z7auNyMfMsiTJiQqMvA6QGuS+r2wmR6eh0/URUQwv5v4KbQXEHASim3gg
         6oFg==
X-Forwarded-Encrypted: i=1; AL+hErHD0ubkXFEbQHPBadkpLi3Yia24peKQ6sbLOcqG4sQ0NnC7l1OWlKpeED1vtcbSYo54fsh/8UFwVGlUk42doW1E@lists.infradead.org
X-Gm-Message-State: AB4q+uF4Ly4SUkmysL6tw0PzAvaJeTYwCCBGTHHiqq3wNC40YS7u6m40
	2atW2O4eWnH8fqEsq5YvMl1gh+MchO+SFzy5fk6R7v5A/CTonmR1OiUnyfFz2XXbkoOQESvm
X-Gm-Gg: AZFdTZdE4dRSxVmLtFWOA6tmKRziRk4W+GpB36atWVPUucGpoLDIsVAtsDHzr0ybyT2
	dpBYnm3VK5pKNYP2DoSEICCFqS7iqcntwLo8VTNAnSEBQXSZLFSGd6kfqHFSHlZRqWQ5JMWXpEm
	DKWo4YF5Qki/G6A6KseqXlmbZN83Di/TFtgI2MbJPDtp768mjbubuiw96wZh/q2GvD89DxtALwf
	UfzfM/sw85JtRo36C9UD8JKKSSzKdxI5IbWvarrfd03x3IssFlgRBK66gEnvKE1EWleS3DkASSZ
	LfM4/iFDO/F2lUHvwL2AQHnDGyDYiJcoKqfWwFCMwNJrEu7eGrr0FUIHUHVcoYblfokG10bJd5C
	vKu3ixTjFi3Ad2j5RiRYdS5nsZY+Ie3bU6yTlWR5Jq8l6vdj2JcVk0AA+/fxYarnVYYfnL2M5md
	xz9wrOVhudpQwmNL60t2DwjtNAC6r7O/Gc40fu38cXbBAfbkAs40rp15lqMIp0R3GCaR0sUxdkY
	QhH40octCH4xrpjE6XO3hcAaB5UNIb+nWzGPbrhBDGdFZ5SPL6Jiyc66zZQ6Rtp2kOLRQl4DyoP
	Mid0pTcdzRCqhk0LUuzHceEpMViP1rltca9i/rIo2H799Y6qNhd0RYGQF2wK9iupn8ohqQiKAZA
	IbHS+JXHa/1XCpdm0oFgtl4kVteFZtsePrHenz7lizLQNIOGMXUYn0s++/3qnnqprkZ6qPtvMj7
	4d08jadmSh+KWZSXL9FO1CW/AOWX7cicERK888PbBJ8mExsaFouyKAast4Aj7qMMGbOIehYUKIa
	SVDRBksOzc=
X-Received: by 2002:a05:6000:4402:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4f00deef6b2mr41771671f8f.36.1798851434617;
        Fri, 01 Jan 2027 16:57:14 -0800 (PST)
Received: from localhost (static.85-10-207-145.clients.your-server.de. [85.10.207.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm85226326f8f.19.2027.01.01.16.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 16:57:13 -0800 (PST)
From: Gleb Pesin <dormancygrace@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 netfilter-devel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: fix stale and unbound offloaded flows
In-Reply-To: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
References: <20261231-mtk-ppe-flow-fixes-v1-0-4db1d50e6e8e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Date: Sat, 02 Jan 2027 00:57:11 -0000
Message-ID: <179885143186.1368188.13283738655713485273@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_165717_161989_C1B87106 
X-CRM114-Status: UNSURE (   6.18  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please do not apply this version. Patch 1 removes the flows too early
for blocks bound by tc: destroying the filters then fails and their
offload counters stay raised. I will send a v2 after testing it.

pw-bot: changes-requested

